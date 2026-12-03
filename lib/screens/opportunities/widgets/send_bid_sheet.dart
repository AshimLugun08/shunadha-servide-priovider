import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../../../models/app_models.dart';
import '../../../providers/app_data_provider.dart';
import '../../../widgets/app_network_image.dart';
import '../../../widgets/status_pill.dart';

/// Opens the Smart Quotation bottom sheet for [lead].
Future<void> showSendBidSheet(BuildContext context, LeadOpportunity lead) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (_) => SendBidSheet(lead: lead),
  );
}

class SendBidSheet extends StatefulWidget {
  const SendBidSheet({super.key, required this.lead});
  final LeadOpportunity lead;

  @override
  State<SendBidSheet> createState() => _SendBidSheetState();
}

class _SendBidSheetState extends State<SendBidSheet> {
  late final TextEditingController _amountCtrl;
  late final TextEditingController _pitchCtrl;
  String _selectedSlot = 'Today, within 60 mins';

  static const _slots = [
    'Today, within 60 mins',
    'Today, 4:00 PM – 6:00 PM',
    'Tomorrow, 10:00 AM – 12:00 PM',
    'Flexible per customer slot',
  ];

  @override
  void initState() {
    super.initState();
    final suggested = ((widget.lead.minBudget + widget.lead.maxBudget) / 2).round();
    _amountCtrl = TextEditingController(
      text: (widget.lead.myBidAmount ?? suggested).toString(),
    );
    _pitchCtrl = TextEditingController(
      text: widget.lead.myBidPitch ??
          'Certified specialist with genuine tools & 30-day warranty. Ready to visit on time.',
    );
  }

  @override
  void dispose() {
    _amountCtrl.dispose();
    _pitchCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final amount = int.tryParse(_amountCtrl.text.trim());
    if (amount == null || amount < 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid quotation amount (min ₹100).')),
      );
      return;
    }

    final ok = context.read<AppDataProvider>().submitBid(
          leadId: widget.lead.id,
          amount: amount,
          slot: _selectedSlot,
          pitch: _pitchCtrl.text.trim(),
        );
    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: ok ? AppColors.navy : AppColors.error,
        content: Text(
          ok
              ? 'Bid of ${Formatters.currency(amount)} sent to ${widget.lead.customerName}!'
              : 'Insufficient Bid Credits. Please top up credits first.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final credits = context.watch<AppDataProvider>().bidCredits;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final t = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 4, 20, bottomInset + 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                AppNetworkImage(
                  url: widget.lead.coverImageUrl,
                  width: 56,
                  height: 56,
                  borderRadius: BorderRadius.circular(14),
                  fallbackIcon: Icons.handyman_rounded,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.lead.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: t.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Customer Budget: ${Formatters.budgetRange(widget.lead.minBudget, widget.lead.maxBudget)}',
                        style: t.bodySmall?.copyWith(
                          color: AppColors.primaryAction,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Your Quotation Amount (₹)', style: t.labelLarge),
            const SizedBox(height: 6),
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                prefixText: '₹ ',
                hintText: 'e.g. 2800',
              ),
            ),
            const SizedBox(height: 14),
            Text('Estimated Availability & Arrival Slot', style: t.labelLarge),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final slot in _slots)
                  ChoiceChip(
                    label: Text(slot),
                    selected: _selectedSlot == slot,
                    onSelected: (_) => setState(() => _selectedSlot = slot),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Text('Cover Pitch to Customer', style: t.labelLarge),
            const SizedBox(height: 6),
            TextField(
              controller: _pitchCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Highlight your experience, warranty, or sealed kit hygiene...',
              ),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.chipBackground,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.chipBorder),
              ),
              child: Row(
                children: [
                  const Icon(Icons.bolt_rounded, color: AppColors.primaryAction, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      widget.lead.hasPlacedBid
                          ? 'Updating existing bid • Free (0 Credits)'
                          : 'Uses 1 Bid Credit • $credits Credits available',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const StatusPill(label: 'Instant Notify', tone: PillTone.primary, dense: true),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.send_rounded, size: 18),
                label: Text(widget.lead.hasPlacedBid ? 'Update Quotation' : 'Submit Bid (1 Credit)'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
