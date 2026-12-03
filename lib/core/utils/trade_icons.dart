import 'package:flutter/material.dart';

/// Maps a trade name to a representative icon for badges and chips.
IconData tradeIcon(String trade) {
  final t = trade.toLowerCase();
  if (t.contains('ac') || t.contains('appliance')) return Icons.ac_unit_rounded;
  if (t.contains('salon') || t.contains('beauty') || t.contains('makeup')) return Icons.face_retouching_natural_rounded;
  if (t.contains('electric')) return Icons.electrical_services_rounded;
  if (t.contains('plumb')) return Icons.plumbing_rounded;
  if (t.contains('clean')) return Icons.cleaning_services_rounded;
  if (t.contains('carpent')) return Icons.carpenter_rounded;
  return Icons.handyman_rounded;
}
