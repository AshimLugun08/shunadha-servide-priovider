// Domain models for Dashboard, Leads, Quick Services, Schedule & Wallet.

class DashboardStats {
  const DashboardStats({
    required this.totalBidsPlaced,
    required this.activeJobs,
    required this.wonContracts,
    required this.winRatePercent,
  });

  final int totalBidsPlaced;
  final int activeJobs;
  final int wonContracts;
  final double winRatePercent;
}

class LeadOpportunity {
  const LeadOpportunity({
    required this.id,
    required this.title,
    required this.tradeCategory,
    required this.customerName,
    required this.customerAvatarUrl,
    required this.coverImageUrl,
    required this.attachmentUrls,
    required this.locality,
    required this.city,
    required this.distanceKm,
    required this.minBudget,
    required this.maxBudget,
    required this.postedAt,
    required this.bidsCount,
    required this.requirementNote,
    required this.scopeItems,
    this.isUrgent = false,
    this.myBidAmount,
    this.myBidPitch,
  });

  final String id;
  final String title;
  final String tradeCategory;
  final String customerName;
  final String customerAvatarUrl;
  final String coverImageUrl;
  final List<String> attachmentUrls;
  final String locality;
  final String city;
  final double distanceKm;
  final int minBudget;
  final int maxBudget;
  final DateTime postedAt;
  final int bidsCount;
  final String requirementNote;
  final List<String> scopeItems;
  final bool isUrgent;
  final int? myBidAmount;
  final String? myBidPitch;

  bool get hasPlacedBid => myBidAmount != null;

  LeadOpportunity copyWith({
    int? bidsCount,
    int? myBidAmount,
    String? myBidPitch,
  }) =>
      LeadOpportunity(
        id: id,
        title: title,
        tradeCategory: tradeCategory,
        customerName: customerName,
        customerAvatarUrl: customerAvatarUrl,
        coverImageUrl: coverImageUrl,
        attachmentUrls: attachmentUrls,
        locality: locality,
        city: city,
        distanceKm: distanceKm,
        minBudget: minBudget,
        maxBudget: maxBudget,
        postedAt: postedAt,
        bidsCount: bidsCount ?? this.bidsCount,
        requirementNote: requirementNote,
        scopeItems: scopeItems,
        isUrgent: isUrgent,
        myBidAmount: myBidAmount ?? this.myBidAmount,
        myBidPitch: myBidPitch ?? this.myBidPitch,
      );
}

enum DeliveryMode {
  homeVisit('Home Visit'),
  studio('Studio / Parlour'),
  both('Home & Studio');

  const DeliveryMode(this.label);
  final String label;
}

class ServicePackageTier {
  const ServicePackageTier({
    required this.name,
    required this.price,
    required this.durationMinutes,
    required this.description,
  });

  final String name;
  final int price;
  final int durationMinutes;
  final String description;
}

class QuickServiceItem {
  const QuickServiceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.coverImageUrl,
    required this.basePrice,
    required this.durationMinutes,
    required this.deliveryMode,
    required this.isMonoPackSealed,
    required this.locality,
    required this.radiusKm,
    required this.packages,
    required this.inclusions,
    required this.exclusions,
    this.platformFeePercent = 12,
    this.isActive = true,
    this.bookingsCount = 0,
    this.rating = 4.8,
  });

  final String id;
  final String title;
  final String category;
  final String coverImageUrl;
  final int basePrice;
  final int durationMinutes;
  final DeliveryMode deliveryMode;
  final bool isMonoPackSealed;
  final String locality;
  final int radiusKm;
  final List<ServicePackageTier> packages;
  final List<String> inclusions;
  final List<String> exclusions;
  final int platformFeePercent;
  final bool isActive;
  final int bookingsCount;
  final double rating;

  int get vendorPayout => (basePrice * (100 - platformFeePercent) / 100).round();

  QuickServiceItem copyWith({bool? isActive}) => QuickServiceItem(
        id: id,
        title: title,
        category: category,
        coverImageUrl: coverImageUrl,
        basePrice: basePrice,
        durationMinutes: durationMinutes,
        deliveryMode: deliveryMode,
        isMonoPackSealed: isMonoPackSealed,
        locality: locality,
        radiusKm: radiusKm,
        packages: packages,
        inclusions: inclusions,
        exclusions: exclusions,
        platformFeePercent: platformFeePercent,
        isActive: isActive ?? this.isActive,
        bookingsCount: bookingsCount,
        rating: rating,
      );
}

enum JobLifecycleStatus {
  scheduled('Scheduled'),
  inProgress('In Progress'),
  completed('Completed');

  const JobLifecycleStatus(this.label);
  final String label;
}

class ServiceJob {
  const ServiceJob({
    required this.id,
    required this.bookingCode,
    required this.customerName,
    required this.customerPhone,
    required this.customerAvatarUrl,
    required this.serviceTitle,
    required this.packageName,
    required this.serviceImageUrl,
    required this.address,
    required this.distanceKm,
    required this.lat,
    required this.lng,
    required this.scheduledAt,
    required this.amount,
    required this.status,
    required this.startOtp,
    required this.completionOtp,
    this.beforePhotoUrl,
    this.afterPhotoUrl,
  });

  final String id;
  final String bookingCode;
  final String customerName;
  final String customerPhone;
  final String customerAvatarUrl;
  final String serviceTitle;
  final String packageName;
  final String serviceImageUrl;
  final String address;
  final double distanceKm;
  final double lat;
  final double lng;
  final DateTime scheduledAt;
  final int amount;
  final JobLifecycleStatus status;
  final String startOtp;
  final String completionOtp;
  final String? beforePhotoUrl;
  final String? afterPhotoUrl;

  int get gstAmount => (amount * 0.05).round();
  int get platformFee => (amount * 0.10).round();
  int get netPartnerEarnings => amount - platformFee;

  ServiceJob copyWith({
    JobLifecycleStatus? status,
    String? beforePhotoUrl,
    String? afterPhotoUrl,
  }) =>
      ServiceJob(
        id: id,
        bookingCode: bookingCode,
        customerName: customerName,
        customerPhone: customerPhone,
        customerAvatarUrl: customerAvatarUrl,
        serviceTitle: serviceTitle,
        packageName: packageName,
        serviceImageUrl: serviceImageUrl,
        address: address,
        distanceKm: distanceKm,
        lat: lat,
        lng: lng,
        scheduledAt: scheduledAt,
        amount: amount,
        status: status ?? this.status,
        startOtp: startOtp,
        completionOtp: completionOtp,
        beforePhotoUrl: beforePhotoUrl ?? this.beforePhotoUrl,
        afterPhotoUrl: afterPhotoUrl ?? this.afterPhotoUrl,
      );
}

enum LedgerType { credit, debit }

class WalletTransaction {
  const WalletTransaction({
    required this.id,
    required this.referenceNo,
    required this.title,
    required this.subtitle,
    required this.timestamp,
    required this.amount,
    required this.type,
    required this.statusLabel,
    this.bookingId,
  });

  final String id;
  final String referenceNo;
  final String title;
  final String subtitle;
  final DateTime timestamp;
  final int amount;
  final LedgerType type;
  final String statusLabel;
  final String? bookingId;
}

class BankAccountDetails {
  const BankAccountDetails({
    required this.bankName,
    required this.accountHolder,
    required this.accountNumber,
    required this.ifscCode,
    required this.upiId,
    this.isVerified = true,
  });

  final String bankName;
  final String accountHolder;
  final String accountNumber;
  final String ifscCode;
  final String upiId;
  final bool isVerified;
}

class KycDocumentItem {
  const KycDocumentItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.docNumber,
    required this.previewImageUrl,
    required this.status,
  });

  final String id;
  final String title;
  final String subtitle;
  final String docNumber;
  final String previewImageUrl;
  final String status; // 'Verified' | 'Pending' | 'Rejected'

  KycDocumentItem copyWith({String? previewImageUrl, String? status}) => KycDocumentItem(
        id: id,
        title: title,
        subtitle: subtitle,
        docNumber: docNumber,
        previewImageUrl: previewImageUrl ?? this.previewImageUrl,
        status: status ?? this.status,
      );
}
