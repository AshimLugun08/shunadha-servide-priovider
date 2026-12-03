import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_colors.dart';
import '../../core/utils/formatters.dart';
import '../../models/app_models.dart';
import '../../providers/app_data_provider.dart';
import '../../providers/navigation_provider.dart';
import '../../services/mock_data.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_network_image.dart';
import '../../widgets/status_pill.dart';

/// Module 3: Quick Services Catalog & Service Bookings with cover images,
/// Mono-Pack hygiene badge, package accordion, and "+ Add Quick Service" modal.
class MyServicesScreen extends StatefulWidget {
  const MyServicesScreen({super.key});

  @override
  State<MyServicesScreen> createState() => _MyServicesScreenState();
}

class _MyServicesScreenState extends State<MyServicesScreen> {
  int _segment = 0; // 0 = Services Catalog, 1 = Service Bookings

  void _openAddServiceModal(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _AddQuickServiceSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final data = context.watch<AppDataProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: _segment == 0
          ? FloatingActionButton.extended(
              backgroundColor: AppColors.primaryAction,
              foregroundColor: Colors.white,
              onPressed: () => _openAddServiceModal(context),
              icon: const Icon(Icons.add_rounded),
              label: const Text(
                'Add Quick Service',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            )
          : null,
      body: RefreshIndicator(
        color: AppColors.primaryAction,
        backgroundColor: AppColors.surface,
        onRefresh: data.refreshAll,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 92),
          children: [
            SegmentedButton<int>(
              segments: [
                ButtonSegment(
                  value: 0,
                  icon: const Icon(Icons.auto_awesome_rounded, size: 18),
                  label: Text('Services Catalog (${data.services.length})'),
                ),
                ButtonSegment(
                  value: 1,
                  icon: const Icon(Icons.bookmark_added_rounded, size: 18),
                  label: Text('Bookings (${data.jobs.length})'),
                ),
              ],
              selected: {_segment},
              onSelectionChanged: (s) => setState(() => _segment = s.first),
            ),
            const SizedBox(height: 16),
            if (_segment == 0)
              for (final svc in data.services) ...[
                _ServiceCatalogCard(service: svc),
                const SizedBox(height: 14),
              ]
            else
              for (final job in data.jobs) ...[
                _ServiceBookingTile(job: job),
                const SizedBox(height: 12),
              ],
          ],
        ),
      ),
    );
  }
}

class _ServiceCatalogCard extends StatelessWidget {
  const _ServiceCatalogCard({required this.service});
  final QuickServiceItem service;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;

    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ColorFiltered(
                colorFilter: service.isActive
                    ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply)
                    : const ColorFilter.mode(Colors.grey, BlendMode.saturation),
                child: AppNetworkImage(
                  url: service.coverImageUrl,
                  width: double.infinity,
                  height: 155,
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  fallbackLabel: service.category,
                ),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: StatusPill(
                  label: service.category,
                  tone: PillTone.primary,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.navy.withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '★ ${service.rating} (${service.bookingsCount})',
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
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        service.title,
                        style: t.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Switch(
                      value: service.isActive,
                      onChanged: (_) =>
                          context.read<AppDataProvider>().toggleServiceActive(service.id),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    if (service.isMonoPackSealed)
                      const StatusPill(
                        label: '🔒 100% Sealed Mono-Pack',
                        tone: PillTone.success,
                        dense: true,
                      ),
                    StatusPill(
                      label: '🏠 ${service.deliveryMode.label}',
                      tone: PillTone.primary,
                      dense: true,
                    ),
                    StatusPill(
                      label: service.isActive ? 'Live in Catalog' : 'Paused',
                      tone: service.isActive ? PillTone.success : PillTone.neutral,
                      dense: true,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Customer price vs Vendor payout box
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: AppColors.chipBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.chipBorder),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Customer Base Price',
                            style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                          ),
                          Text(
                            Formatters.currency(service.basePrice),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                      Container(width: 1, height: 28, color: AppColors.chipBorder),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Your Net Payout (88%)',
                            style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                          ),
                          Text(
                            Formatters.currency(service.vendorPayout),
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.success,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Theme(
            data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 16),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              title: Text(
                'View ${service.packages.length} Package Tiers & Inclusions',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryAction,
                ),
              ),
              children: [
                for (final pkg in service.packages)
                  Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.divider),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pkg.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.5,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${pkg.durationMinutes} mins • ${pkg.description}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          Formatters.currency(pkg.price),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final inc in service.inclusions)
                        StatusPill(label: '✓ $inc', tone: PillTone.success, dense: true),
                      for (final exc in service.exclusions)
                        StatusPill(label: '✕ $exc', tone: PillTone.neutral, dense: true),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceBookingTile extends StatelessWidget {
  const _ServiceBookingTile({required this.job});
  final ServiceJob job;

  @override
  Widget build(BuildContext context) {
    final tone = switch (job.status) {
      JobLifecycleStatus.scheduled => PillTone.primary,
      JobLifecycleStatus.inProgress => PillTone.warning,
      JobLifecycleStatus.completed => PillTone.success,
    };

    return AppCard(
      onTap: () => context.read<NavigationProvider>().goTo(AppTab.schedule),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          AppNetworkImage(
            url: job.serviceImageUrl,
            width: 68,
            height: 68,
            borderRadius: BorderRadius.circular(14),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      job.bookingCode,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primaryAction,
                      ),
                    ),
                    const Spacer(),
                    StatusPill(label: job.status.label, tone: tone, dense: true),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  job.serviceTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
                const SizedBox(height: 3),
                Text(
                  '${job.customerName} • ${Formatters.dateTime(job.scheduledAt)} • ${Formatters.currency(job.amount)}',
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AddQuickServiceSheet extends StatefulWidget {
  const _AddQuickServiceSheet();

  @override
  State<_AddQuickServiceSheet> createState() => _AddQuickServiceSheetState();
}

class _AddQuickServiceSheetState extends State<_AddQuickServiceSheet> {
  final _titleCtrl = TextEditingController();
  final _basePriceCtrl = TextEditingController(text: '799');
  final _premiumPriceCtrl = TextEditingController(text: '1499');
  final _localityCtrl = TextEditingController(text: 'Morabadi, Ranchi');
  final _inclusionsCtrl = TextEditingController(
    text: 'Genuine tools & spares, 30-day warranty, Post-job cleanup',
  );

  String _category = 'AC Repair';
  DeliveryMode _deliveryMode = DeliveryMode.homeVisit;
  bool _monoPack = true;
  double _radiusKm = 12;
  String _selectedCoverUrl = MockData.imgAcService;

  static const _categories = [
    'AC Repair',
    'Salon & Beauty',
    'Electrician',
    'Plumber',
    'Cleaning',
    'Carpentry',
  ];

  @override
  void dispose() {
    _titleCtrl.dispose();
    _basePriceCtrl.dispose();
    _premiumPriceCtrl.dispose();
    _localityCtrl.dispose();
    _inclusionsCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickCustomCover() async {
    try {
      final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
      if (!mounted || picked == null) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Selected cover photo: ${picked.name}')),
      );
    } catch (_) {
      // Simulator / desktop fallback
    }
  }

  void _save() {
    final title = _titleCtrl.text.trim();
    final base = int.tryParse(_basePriceCtrl.text.trim()) ?? 799;
    final premium = int.tryParse(_premiumPriceCtrl.text.trim()) ?? (base * 2);
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a service title.')),
      );
      return;
    }

    final inclusions = _inclusionsCtrl.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    final created = QuickServiceItem(
      id: 'SV-${DateTime.now().millisecondsSinceEpoch}',
      title: title,
      category: _category,
      coverImageUrl: _selectedCoverUrl,
      basePrice: base,
      durationMinutes: 60,
      deliveryMode: _deliveryMode,
      isMonoPackSealed: _monoPack,
      locality: _localityCtrl.text.trim(),
      radiusKm: _radiusKm.round(),
      bookingsCount: 1,
      packages: [
        ServicePackageTier(
          name: 'Express Standard Pack',
          price: base,
          durationMinutes: 60,
          description: 'Complete standard service at doorstep.',
        ),
        ServicePackageTier(
          name: 'Royal Pro Care Pack',
          price: premium,
          durationMinutes: 110,
          description: 'Extended deep care with priority support.',
        ),
      ],
      inclusions: inclusions.isEmpty ? const ['Verified technician visit'] : inclusions,
      exclusions: const ['External spare parts billed at MRP'],
    );

    context.read<AppDataProvider>().addQuickService(created);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('"$title" published to your Quick Services catalog!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.of(context).viewInsets.bottom;
    final t = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 4, 20, inset + 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Add New Quick Service', style: t.titleLarge),
            const SizedBox(height: 12),
            Stack(
              children: [
                AppNetworkImage(
                  url: _selectedCoverUrl,
                  width: double.infinity,
                  height: 130,
                  borderRadius: BorderRadius.circular(16),
                ),
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(minimumSize: const Size(0, 36)),
                    onPressed: _pickCustomCover,
                    icon: const Icon(Icons.add_a_photo_rounded, size: 16),
                    label: const Text('Photo Picker'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: MockData.presetServiceCovers.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final (label, url) = MockData.presetServiceCovers[i];
                  return ChoiceChip(
                    label: Text(label),
                    selected: _selectedCoverUrl == url,
                    onSelected: (_) => setState(() => _selectedCoverUrl = url),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(
                labelText: 'Service Title',
                hintText: 'e.g. Window AC Deep Jet Wash',
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _category,
              decoration: const InputDecoration(labelText: 'Trade Category'),
              items: [
                for (final c in _categories) DropdownMenuItem(value: c, child: Text(c)),
              ],
              onChanged: (v) {
                if (v != null) setState(() => _category = v);
              },
            ),
            const SizedBox(height: 12),
            Text('Delivery Mode', style: t.labelLarge),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              children: [
                for (final mode in DeliveryMode.values)
                  ChoiceChip(
                    label: Text(mode.label),
                    selected: _deliveryMode == mode,
                    onSelected: (_) => setState(() => _deliveryMode = mode),
                  ),
              ],
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                '🔒 100% Sealed Mono-Pack Guarantee',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
              ),
              subtitle: const Text('Single-dose hygiene packs opened in front of client'),
              value: _monoPack,
              onChanged: (v) => setState(() => _monoPack = v),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _basePriceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Express Tier (₹)',
                      prefixText: '₹ ',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: _premiumPriceCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Royal Pro Tier (₹)',
                      prefixText: '₹ ',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _inclusionsCtrl,
              decoration: const InputDecoration(
                labelText: 'Inclusions (comma-separated)',
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Service Coverage Radius', style: t.labelLarge),
                Text(
                  '${_radiusKm.round()} km',
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.primaryAction,
                  ),
                ),
              ],
            ),
            Slider(
              value: _radiusKm,
              min: 3,
              max: 25,
              divisions: 22,
              onChanged: (v) => setState(() => _radiusKm = v),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.publish_rounded),
                label: const Text('Publish Quick Service'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
