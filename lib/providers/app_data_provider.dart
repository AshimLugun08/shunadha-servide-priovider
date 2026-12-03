import 'package:flutter/foundation.dart';

import '../models/app_models.dart';
import '../services/mock_data.dart';

/// Central interactive state store for Leads, Services, Jobs, Wallet & KYC.
class AppDataProvider extends ChangeNotifier {
  AppDataProvider() {
    _seed();
  }

  int _bidCredits = 15;
  int _totalBidsPlaced = MockData.stats.totalBidsPlaced;
  final int _wonContracts = MockData.stats.wonContracts;

  int _availableBalance = 18450;
  final int _weekRevenue = 6200;
  final int _monthRevenue = 28900;
  int _lifetimeRevenue = 184500;
  final int _pendingClearance = 2150;

  late List<LeadOpportunity> _leads;
  late List<QuickServiceItem> _services;
  late List<ServiceJob> _jobs;
  late List<WalletTransaction> _transactions;
  late List<KycDocumentItem> _kycDocs;
  BankAccountDetails _bank = MockData.initialBank;

  void _seed() {
    _leads = MockData.initialLeads();
    _services = List.of(MockData.initialServices());
    _jobs = MockData.initialJobs();
    _transactions = MockData.initialTransactions();
    _kycDocs = List.of(MockData.initialKycDocs());
  }

  int get bidCredits => _bidCredits;
  int get availableBalance => _availableBalance;
  int get weekRevenue => _weekRevenue;
  int get monthRevenue => _monthRevenue;
  int get lifetimeRevenue => _lifetimeRevenue;
  int get pendingClearance => _pendingClearance;
  BankAccountDetails get bank => _bank;

  List<LeadOpportunity> get leads => List.unmodifiable(_leads);
  List<QuickServiceItem> get services => List.unmodifiable(_services);
  List<ServiceJob> get jobs => List.unmodifiable(_jobs);
  List<WalletTransaction> get transactions => List.unmodifiable(_transactions);
  List<KycDocumentItem> get kycDocs => List.unmodifiable(_kycDocs);

  DashboardStats get dashboardStats {
    final activeCount =
        _jobs.where((j) => j.status != JobLifecycleStatus.completed).length;
    final winRate = _totalBidsPlaced == 0
        ? 0.0
        : (_wonContracts / _totalBidsPlaced) * 100;
    return DashboardStats(
      totalBidsPlaced: _totalBidsPlaced,
      activeJobs: activeCount,
      wonContracts: _wonContracts,
      winRatePercent: winRate,
    );
  }

  ServiceJob? get currentOngoingJob {
    for (final job in _jobs) {
      if (job.status == JobLifecycleStatus.inProgress) return job;
    }
    for (final job in _jobs) {
      if (job.status == JobLifecycleStatus.scheduled) return job;
    }
    return null;
  }

  List<ServiceJob> jobsForDate(DateTime date) => _jobs
      .where((j) =>
          j.scheduledAt.year == date.year &&
          j.scheduledAt.month == date.month &&
          j.scheduledAt.day == date.day)
      .toList()
    ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

  bool hasJobsOnDate(DateTime date) => _jobs.any((j) =>
      j.scheduledAt.year == date.year &&
      j.scheduledAt.month == date.month &&
      j.scheduledAt.day == date.day);

  Future<void> refreshAll() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    notifyListeners();
  }

  void buyCredits({required int credits, required int priceInr}) {
    _bidCredits += credits;
    notifyListeners();
  }

  /// Places a quotation on [leadId] and deducts 1 bid credit.
  bool submitBid({
    required String leadId,
    required int amount,
    required String slot,
    required String pitch,
  }) {
    if (_bidCredits <= 0) return false;
    final idx = _leads.indexWhere((l) => l.id == leadId);
    if (idx == -1) return false;

    final current = _leads[idx];
    if (!current.hasPlacedBid) {
      _bidCredits -= 1;
      _totalBidsPlaced += 1;
    }
    _leads[idx] = current.copyWith(
      bidsCount: current.hasPlacedBid ? current.bidsCount : current.bidsCount + 1,
      myBidAmount: amount,
      myBidPitch: '$slot • $pitch',
    );
    notifyListeners();
    return true;
  }

  void toggleServiceActive(String serviceId) {
    final idx = _services.indexWhere((s) => s.id == serviceId);
    if (idx == -1) return;
    _services[idx] = _services[idx].copyWith(isActive: !_services[idx].isActive);
    notifyListeners();
  }

  void addQuickService(QuickServiceItem item) {
    _services.insert(0, item);
    notifyListeners();
  }

  /// Verifies the customer's Start OTP (`Scheduled` → `In Progress`).
  bool verifyStartOtp({required String jobId, required String otp}) {
    final idx = _jobs.indexWhere((j) => j.id == jobId);
    if (idx == -1) return false;
    final job = _jobs[idx];
    if (otp.trim() != job.startOtp) return false;
    _jobs[idx] = job.copyWith(status: JobLifecycleStatus.inProgress);
    notifyListeners();
    return true;
  }

  /// Verifies the customer's Completion OTP (`In Progress` → `Completed`)
  /// and credits partner net payout to the wallet!
  bool verifyCompletionOtp({
    required String jobId,
    required String otp,
    String? beforePhotoUrl,
    String? afterPhotoUrl,
  }) {
    final idx = _jobs.indexWhere((j) => j.id == jobId);
    if (idx == -1) return false;
    final job = _jobs[idx];
    if (otp.trim() != job.completionOtp) return false;

    final completed = job.copyWith(
      status: JobLifecycleStatus.completed,
      beforePhotoUrl: beforePhotoUrl ?? job.beforePhotoUrl ?? MockData.imgAcRepair2,
      afterPhotoUrl: afterPhotoUrl ?? job.afterPhotoUrl ?? MockData.imgAcService,
    );
    _jobs[idx] = completed;

    final payout = completed.netPartnerEarnings;
    _availableBalance += payout;
    _lifetimeRevenue += payout;
    _transactions.insert(
      0,
      WalletTransaction(
        id: 'TX-${DateTime.now().millisecondsSinceEpoch}',
        referenceNo: 'UTR${DateTime.now().millisecondsSinceEpoch.toString().substring(4)}',
        bookingId: completed.bookingCode,
        title: 'Job Payout • ${completed.serviceTitle}',
        subtitle: 'Customer: ${completed.customerName}',
        timestamp: DateTime.now(),
        amount: payout,
        type: LedgerType.credit,
        statusLabel: 'Credited',
      ),
    );
    notifyListeners();
    return true;
  }

  void attachJobPhotos({
    required String jobId,
    String? beforePhotoUrl,
    String? afterPhotoUrl,
  }) {
    final idx = _jobs.indexWhere((j) => j.id == jobId);
    if (idx == -1) return;
    _jobs[idx] = _jobs[idx].copyWith(
      beforePhotoUrl: beforePhotoUrl,
      afterPhotoUrl: afterPhotoUrl,
    );
    notifyListeners();
  }

  bool withdrawToBank(int amount) {
    if (amount <= 0 || amount > _availableBalance) return false;
    _availableBalance -= amount;
    final masked = _bank.accountNumber.length > 4
        ? _bank.accountNumber.substring(_bank.accountNumber.length - 4)
        : _bank.accountNumber;
    _transactions.insert(
      0,
      WalletTransaction(
        id: 'TX-${DateTime.now().millisecondsSinceEpoch}',
        referenceNo: 'IMPS${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}',
        title: 'Instant Bank Settlement • ${_bank.bankName} ****$masked',
        subtitle: 'Transferred via IMPS / UPI (${_bank.upiId})',
        timestamp: DateTime.now(),
        amount: amount,
        type: LedgerType.debit,
        statusLabel: 'Completed',
      ),
    );
    notifyListeners();
    return true;
  }

  void updateBankDetails(BankAccountDetails details) {
    _bank = details;
    notifyListeners();
  }

  void updateKycDoc(String id, {String? previewImageUrl, String? status}) {
    final idx = _kycDocs.indexWhere((d) => d.id == id);
    if (idx == -1) return;
    _kycDocs[idx] = _kycDocs[idx].copyWith(
      previewImageUrl: previewImageUrl,
      status: status,
    );
    notifyListeners();
  }
}
