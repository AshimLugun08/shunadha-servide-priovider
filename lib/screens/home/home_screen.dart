import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../models/app_models.dart';
import '../../models/partner.dart';
import '../../providers/app_data_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../providers/partner_provider.dart';
import '../../services/launcher_service.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_network_image.dart';
import '../../widgets/status_pill.dart';
import '../auth/kyc_verification_screen.dart';
import '../opportunities/widgets/send_bid_sheet.dart';

/// Module 1: Home Dashboard with KYC callout, Quick Action pills, 2×2 Stats,
/// Current Ongoing Job card (OTP + Call + Maps), and Live Opportunities feed.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final partner = context.watch<PartnerProvider>().partner;
    final data = context.watch<AppDataProvider>();
    final verified = partner?.kycStatus == KycStatus.verified;
    final stats = data.dashboardStats;
    final ongoingJob = data.currentOngoingJob;
    final nearbyLeads = data.leads.take(4).toList();
    final t = Theme.of(context).textTheme;

    return RefreshIndicator(
      color: AppColors.primaryAction,
      backgroundColor: AppColors.surface,
      onRefresh: () async {
        await Future.wait([
          context.read<PartnerProvider>().load(),
          context.read<AppDataProvider>().refreshAll(),
        ]);
      },
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          // ── KYC Callout Bar ────────────────────────────────────────────
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const KycVerificationScreen()),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: verified ? AppColors.successBg : AppColors.warningBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: verified ? const Color(0xFFA7F3D0) : const Color(0xFFFDE68A),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    verified ? Icons.verified_rounded : Icons.info_outline_rounded,
                    size: 20,
                    color: verified ? AppColors.success : AppColors.warning,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      verified
                          ? 'KYC Verified • Instant Bank Payouts & Priority Leads Active'
                          : 'Complete your KYC documents to unlock Priority Leads',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: verified ? const Color(0xFF065F46) : const Color(0xFF92400E),
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textSecondary),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // ── Quick Action Bar (4 Pills) ─────────────────────────────────
          const _QuickActions(),
          const SizedBox(height: 18),

          // ── Performance Stats (2×2 Grid) ───────────────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Performance Overview', style: t.titleMedium),
              StatusPill(
                label: '★ ${partner?.rating.toStringAsFixed(1) ?? '4.9'} Rated',
                tone: PillTone.primary,
                dense: true,
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.75,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _StatTile(
                label: 'Total Bids Placed',
                value: '${stats.totalBidsPlaced}',
                icon: Icons.gavel_rounded,
                accent: AppColors.primaryAction,
              ),
              _StatTile(
                label: 'Active Jobs',
                value: '${stats.activeJobs}',
                icon: Icons.engineering_rounded,
                accent: AppColors.warning,
              ),
              _StatTile(
                label: 'Won Contracts',
                value: '${stats.wonContracts}',
                icon: Icons.emoji_events_rounded,
                accent: AppColors.success,
              ),
              _StatTile(
                label: 'Win Rate',
                value: '${stats.winRatePercent.toStringAsFixed(1)}%',
                icon: Icons.trending_up_rounded,
                accent: AppColors.accent,
              ),
            ],
          ),
          const SizedBox(height: 20),

          // ── Current Ongoing Job Card ───────────────────────────────────
          if (ongoingJob != null) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Current Ongoing Job', style: t.titleMedium),
                TextButton(
                  onPressed: () => context.read<NavigationProvider>().goTo(AppTab.schedule),
                  child: const Text('Full Schedule →'),
                ),
              ],
            ),
            _OngoingJobCard(job: ongoingJob),
            const SizedBox(height: 22),
          ],

          // ── Live Opportunities Horizontal Preview ──────────────────────
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Nearby Live Leads', style: t.titleMedium),
              TextButton(
                onPressed: () => context.read<NavigationProvider>().goTo(AppTab.leads),
                child: Text('View All (${data.leads.length}) →'),
              ),
            ],
          ),
          SizedBox(
            height: 256,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: nearbyLeads.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (ctx, i) => _MiniLeadCard(lead: nearbyLeads[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context) {
    final nav = context.read<NavigationProvider>();
    final items = [
      ('⚡', 'Live Leads', AppTab.leads),
      ('🔨', 'My Bids', AppTab.leads),
      ('✨', 'Quick Services', AppTab.services),
      ('💳', 'Wallet', AppTab.wallet),
    ];
    return AppCard(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: Row(
        children: [
          for (final (emoji, label, tab) in items)
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => nav.goTo(tab),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Column(
                    children: [
                      Container(
                        width: 46,
                        height: 46,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: AppColors.chipBackground,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: AppColors.chipBorder),
                        ),
                        child: Text(emoji, style: const TextStyle(fontSize: 21)),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.accent,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: accent),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _OngoingJobCard extends StatefulWidget {
  const _OngoingJobCard({required this.job});
  final ServiceJob job;

  @override
  State<_OngoingJobCard> createState() => _OngoingJobCardState();
}

class _OngoingJobCardState extends State<_OngoingJobCard> {
  final _otpCtrl = TextEditingController();

  @override
  void dispose() {
    _otpCtrl.dispose();
    super.dispose();
  }

  void _verifyOtp() {
    final job = widget.job;
    final provider = context.read<AppDataProvider>();
    final code = _otpCtrl.text.trim();
    final isStarting = job.status == JobLifecycleStatus.scheduled;

    final ok = isStarting
        ? provider.verifyStartOtp(jobId: job.id, otp: code)
        : provider.verifyCompletionOtp(jobId: job.id, otp: code);

    if (ok) {
      _otpCtrl.clear();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isStarting
                ? 'Start OTP verified! Job marked In Progress.'
                : 'Job completed! ${Formatters.currency(job.netPartnerEarnings)} credited to your Wallet.',
          ),
        ),
      );
    } else {
      final expected = isStarting ? job.startOtp : job.completionOtp;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.error,
          content: Text('Invalid OTP. (Demo code for this job: $expected)'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final job = widget.job;
    final isInProgress = job.status == JobLifecycleStatus.inProgress;
    final expectedOtp = isInProgress ? job.completionOtp : job.startOtp;
    final t = Theme.of(context).textTheme;

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AppNetworkImage(
                url: job.serviceImageUrl,
                width: double.infinity,
                height: 135,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                fallbackIcon: Icons.ac_unit_rounded,
                fallbackLabel: job.serviceTitle,
              ),
              Positioned(
                top: 12,
                left: 12,
                child: StatusPill(
                  label: job.status.label,
                  tone: isInProgress ? PillTone.warning : PillTone.primary,
                  icon: isInProgress ? Icons.timelapse_rounded : Icons.schedule_rounded,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.navy.withValues(alpha: 0.82),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    Formatters.distance(job.distanceKm),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    UserPhotoAvatar(
                      name: job.customerName,
                      imageUrl: job.customerAvatarUrl,
                      radius: 21,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(job.serviceTitle, style: t.titleSmall),
                          const SizedBox(height: 2),
                          Text(
                            '${job.customerName} • ${Formatters.dateTime(job.scheduledAt)}',
                            style: t.bodySmall,
                          ),
                        ],
                      ),
                    ),
                    Text(
                      Formatters.currency(job.amount),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined, size: 15, color: AppColors.textMuted),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        job.address,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: t.bodySmall?.copyWith(color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Secure OTP row
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: TextField(
                          controller: _otpCtrl,
                          keyboardType: TextInputType.number,
                          maxLength: 4,
                          decoration: InputDecoration(
                            counterText: '',
                            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                            hintText: isInProgress
                                ? 'End OTP (Demo: $expectedOtp)'
                                : 'Start OTP (Demo: $expectedOtp)',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 44,
                      child: FilledButton(
                        onPressed: _verifyOtp,
                        child: Text(isInProgress ? 'Complete' : 'Verify Start'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(minimumSize: const Size(0, 42)),
                        onPressed: () => LauncherService.call(job.customerPhone),
                        icon: const Icon(Icons.call_rounded, size: 17),
                        label: const Text('Call Client'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(minimumSize: const Size(0, 42)),
                        onPressed: () => LauncherService.navigateTo(
                          lat: job.lat,
                          lng: job.lng,
                          label: job.address,
                        ),
                        icon: const Icon(Icons.near_me_rounded, size: 17),
                        label: const Text('Navigate'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniLeadCard extends StatelessWidget {
  const _MiniLeadCard({required this.lead});
  final LeadOpportunity lead;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return SizedBox(
      width: 272,
      child: AppCard(
        padding: EdgeInsets.zero,
        onTap: () => showSendBidSheet(context, lead),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AppNetworkImage(
                  url: lead.coverImageUrl,
                  width: 272,
                  height: 108,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  fallbackLabel: lead.tradeCategory,
                ),
                if (lead.isUrgent)
                  const Positioned(
                    top: 10,
                    left: 10,
                    child: StatusPill(
                      label: 'Urgent',
                      tone: PillTone.error,
                      icon: Icons.local_fire_department_rounded,
                      dense: true,
                    ),
                  ),
                Positioned(
                  bottom: 8,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.navy.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      Formatters.budgetRange(lead.minBudget, lead.maxBudget),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lead.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: t.titleSmall?.copyWith(fontSize: 13.5),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${lead.locality} • ${Formatters.distance(lead.distanceKm)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: t.bodySmall,
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      height: 36,
                      child: FilledButton.tonal(
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          minimumSize: const Size(0, 36),
                        ),
                        onPressed: () => showSendBidSheet(context, lead),
                        child: Text(
                          lead.hasPlacedBid
                              ? 'Bid Sent (${Formatters.currency(lead.myBidAmount!)})'
                              : '⚡ Send Bid',
                          style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
