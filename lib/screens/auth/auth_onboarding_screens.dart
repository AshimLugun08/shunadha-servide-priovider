import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../models/partner.dart';
import '../../providers/partner_provider.dart';
import '../../services/mock_data.dart';
import '../../widgets/app_card.dart';
import '../../widgets/app_network_image.dart';

/// Section 3A: Mobile OTP Login (manual OTP entry — Play Store SMS-policy compliant).
class OtpLoginScreen extends StatefulWidget {
  const OtpLoginScreen({super.key});

  @override
  State<OtpLoginScreen> createState() => _OtpLoginScreenState();
}

class _OtpLoginScreenState extends State<OtpLoginScreen> {
  final _phoneCtrl = TextEditingController(text: '9876543210');
  final _otpCtrl = TextEditingController(text: '123456');
  bool _otpSent = false;
  int _secondsLeft = AppConstants.otpResendSeconds;
  Timer? _timer;

  void _sendOtp() {
    if (_phoneCtrl.text.trim().length != AppConstants.mobileLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid 10-digit mobile number.')),
      );
      return;
    }
    setState(() {
      _otpSent = true;
      _secondsLeft = AppConstants.otpResendSeconds;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        t.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _phoneCtrl.dispose();
    _otpCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Partner OTP Sign-In')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                const AppNetworkImage(
                  url: MockData.imgAcService,
                  width: double.infinity,
                  height: 170,
                ),
                Container(
                  height: 170,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        AppColors.navy.withValues(alpha: 0.88),
                        AppColors.primary.withValues(alpha: 0.35),
                      ],
                    ),
                  ),
                  alignment: Alignment.bottomLeft,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Grow Your Service Business',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Zero-commission direct leads • Instant bank payouts',
                        style: TextStyle(color: Color(0xFFDBEAFE), fontSize: 13),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text('Mobile Number', style: t.labelLarge),
          const SizedBox(height: 8),
          TextField(
            controller: _phoneCtrl,
            maxLength: 10,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              prefixText: '${AppConstants.countryCode}  ',
              counterText: '',
              hintText: '10-digit mobile number',
            ),
          ),
          const SizedBox(height: 16),
          if (!_otpSent)
            FilledButton(
              onPressed: _sendOtp,
              child: const Text('Send 6-Digit OTP'),
            )
          else ...[
            Text('Enter 6-Digit Verification OTP', style: t.labelLarge),
            const SizedBox(height: 4),
            Text(
              'Enter the code manually (Play Store privacy compliant — no SMS read access). Demo OTP: 123456',
              style: t.bodySmall,
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _otpCtrl,
              maxLength: 6,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: const TextStyle(
                letterSpacing: 10,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
              decoration: const InputDecoration(counterText: ''),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _secondsLeft > 0
                      ? 'Resend OTP in ${_secondsLeft}s'
                      : "Didn't receive the code?",
                  style: t.bodySmall,
                ),
                TextButton(
                  onPressed: _secondsLeft == 0 ? _sendOtp : null,
                  child: const Text('Resend OTP'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () {
                if (_otpCtrl.text.trim().length != 6) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Enter all 6 digits of the OTP.')),
                  );
                  return;
                }
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('OTP verified! Signed in as Rahul Verma.')),
                );
              },
              icon: const Icon(Icons.verified_rounded, size: 18),
              label: const Text('Verify & Continue'),
            ),
          ],
        ],
      ),
    );
  }
}

/// Partner Registration / Edit Trade Profile screen.
class PartnerRegistrationScreen extends StatefulWidget {
  const PartnerRegistrationScreen({super.key});

  @override
  State<PartnerRegistrationScreen> createState() => _PartnerRegistrationScreenState();
}

class _PartnerRegistrationScreenState extends State<PartnerRegistrationScreen> {
  static const _trades = [
    'AC, Electrical & Home Care',
    'Salon & Beauty',
    'Electrician',
    'Plumber',
    'Deep Cleaning',
    'Carpentry',
  ];

  static const _subcategories = [
    'Split AC Jet Service',
    'Gas Charging',
    'MCB & Wiring',
    'Inverter Setup',
    'Bridal Makeup',
    'Hydra Facial',
    'Kitchen Deep Clean',
  ];

  late TextEditingController _nameCtrl;
  late TextEditingController _bizCtrl;
  late TextEditingController _localityCtrl;
  late String _selectedTrade;
  final Set<String> _selectedSubs = {'Split AC Jet Service', 'Gas Charging', 'MCB & Wiring'};
  double _radiusKm = 12;

  @override
  void initState() {
    super.initState();
    final p = context.read<PartnerProvider>().partner ?? MockData.demoPartner;
    _nameCtrl = TextEditingController(text: p.name);
    _bizCtrl = TextEditingController(text: p.businessName ?? 'CoolFix Studio');
    _localityCtrl = TextEditingController(text: p.locality);
    _selectedTrade = _trades.contains(p.trade) ? p.trade : _trades.first;
    _radiusKm = p.serviceRadiusKm.toDouble();
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _bizCtrl.dispose();
    _localityCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final current = context.read<PartnerProvider>().partner ?? MockData.demoPartner;
    final updated = Partner(
      id: current.id,
      name: _nameCtrl.text.trim(),
      phone: current.phone,
      trade: _selectedTrade,
      locality: _localityCtrl.text.trim(),
      city: current.city,
      businessName: _bizCtrl.text.trim(),
      avatarUrl: current.avatarUrl,
      isOnline: current.isOnline,
      kycStatus: current.kycStatus,
      serviceRadiusKm: _radiusKm.round(),
      rating: current.rating,
    );
    context.read<PartnerProvider>().updatePartnerLocal(updated);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Partner profile & trade radius updated!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Partner Profile & Trade Setup')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: UserPhotoAvatar(
              name: _nameCtrl.text,
              imageUrl: MockData.partnerAvatar,
              radius: 42,
            ),
          ),
          const SizedBox(height: 16),
          Text('Full Name', style: t.labelLarge),
          const SizedBox(height: 6),
          TextField(controller: _nameCtrl),
          const SizedBox(height: 14),
          Text('Business / Salon / Workshop Name', style: t.labelLarge),
          const SizedBox(height: 6),
          TextField(controller: _bizCtrl),
          const SizedBox(height: 14),
          Text('Primary Trade Category', style: t.labelLarge),
          const SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _selectedTrade,
            items: [
              for (final tr in _trades) DropdownMenuItem(value: tr, child: Text(tr)),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _selectedTrade = v);
            },
          ),
          const SizedBox(height: 14),
          Text('Subcategories Offered', style: t.labelLarge),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final sub in _subcategories)
                FilterChip(
                  label: Text(sub),
                  selected: _selectedSubs.contains(sub),
                  onSelected: (on) => setState(() {
                    if (on) {
                      _selectedSubs.add(sub);
                    } else {
                      _selectedSubs.remove(sub);
                    }
                  }),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Text('Operating Locality', style: t.labelLarge),
          const SizedBox(height: 6),
          TextField(controller: _localityCtrl),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Service Coverage Radius', style: t.labelLarge),
              Text(
                '${_radiusKm.round()} km',
                style: const TextStyle(
                  color: AppColors.primaryAction,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          Slider(
            value: _radiusKm,
            min: 3,
            max: 30,
            divisions: 27,
            onChanged: (v) => setState(() => _radiusKm = v),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.check_rounded),
            label: const Text('Save Partner Profile'),
          ),
        ],
      ),
    );
  }
}

/// Multi-section Terms & Privacy viewer with live keyword search, TOC & checkbox.
class TermsPrivacyScreen extends StatefulWidget {
  const TermsPrivacyScreen({super.key});

  @override
  State<TermsPrivacyScreen> createState() => _TermsPrivacyScreenState();
}

class _TermsPrivacyScreenState extends State<TermsPrivacyScreen> {
  String _query = '';
  bool _accepted = true;
  int _selectedSection = 0;

  static const _sections = [
    (
      '1. Partner Code & Hygiene Standards',
      'Partners offering Salon, Facial, and Cleaning services must carry 100% sealed single-dose Mono-Packs and open them in front of the customer. Arrive within 15 minutes of the confirmed time slot.'
    ),
    (
      '2. Bidding Credits & Lead Fairness',
      'Each live lead quotation uses 1 Bid Credit. If a customer cancels an unviewed request within 2 hours, the Bid Credit is automatically refunded to your ProPartner Credits Wallet.'
    ),
    (
      '3. Secure OTP Job Lifecycle',
      'Always verify the 4-digit Start OTP before beginning work and the Completion OTP after uploading Before/After photos. Never ask customers for OTPs over phone prior to arrival.'
    ),
    (
      '4. Payouts, Taxes & Bank Settlements',
      'Net earnings are credited to your ProPartner Wallet immediately upon Completion OTP verification. Instant IMPS/UPI withdrawals to verified bank accounts carry zero transfer fees.'
    ),
    (
      '5. Privacy & Google Play Compliance',
      'ProPartner never reads your personal SMS messages, call logs, or private photo gallery. Calls open in your native phone dialer, and document uploads use the secure Android Photo Picker.'
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final filtered = [
      for (var i = 0; i < _sections.length; i++)
        if (q.isEmpty ||
            _sections[i].$1.toLowerCase().contains(q) ||
            _sections[i].$2.toLowerCase().contains(q))
          (i, _sections[i].$1, _sections[i].$2),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Terms & Privacy Policy')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              onChanged: (v) => setState(() => _query = v),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search_rounded),
                hintText: 'Search policy keywords (e.g. OTP, payout, mono-pack)...',
              ),
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _sections.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) => ChoiceChip(
                label: Text('Section ${i + 1}'),
                selected: _selectedSection == i,
                onSelected: (_) => setState(() => _selectedSection = i),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, idx) {
                final (secIdx, title, body) = filtered[idx];
                final highlighted = secIdx == _selectedSection;
                return AppCard(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: highlighted ? AppColors.primaryAction : AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(body, style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              border: Border(top: BorderSide(color: AppColors.divider)),
            ),
            child: Column(
              children: [
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _accepted,
                  onChanged: (v) => setState(() => _accepted = v ?? false),
                  title: const Text(
                    'I agree to the ProPartner Service Partner Terms & Privacy Policy.',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _accepted ? () => Navigator.of(context).pop() : null,
                    child: const Text('Accept & Continue'),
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
