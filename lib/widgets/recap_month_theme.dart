import 'package:flutter/material.dart';
import 'package:saxatsavita_flutter/l10n/app_localizations.dart';

class RecapMonthTheme {
  const RecapMonthTheme({
    required this.month,
    required this.page,
    required this.ink,
    required this.accent,
    required this.deep,
    required this.gold,
    required this.chip,
    required this.overlay,
    required this.icon,
    required this.imageAsset,
    required this.imageAlignment,
  });

  final int month;
  final Color page;
  final Color ink;
  final Color accent;
  final Color deep;
  final Color gold;
  final Color chip;
  final List<Color> overlay;
  final IconData icon;
  final String imageAsset;
  final Alignment imageAlignment;

  static RecapMonthTheme of(int month) {
    return _themes[(month - 1).clamp(0, 11)];
  }

  String mood(AppLocalizations l10n) {
    return switch (month) {
      1 => l10n.recap_mood_january,
      2 => l10n.recap_mood_february,
      3 => l10n.recap_mood_march,
      4 => l10n.recap_mood_april,
      5 => l10n.recap_mood_may,
      6 => l10n.recap_mood_june,
      7 => l10n.recap_mood_july,
      8 => l10n.recap_mood_august,
      9 => l10n.recap_mood_september,
      10 => l10n.recap_mood_october,
      11 => l10n.recap_mood_november,
      _ => l10n.recap_mood_december,
    };
  }
}

const _themes = [
  RecapMonthTheme(
    month: 1,
    page: Color(0xFFEAF3F8),
    ink: Color(0xFF16324A),
    accent: Color(0xFF2F6F9F),
    deep: Color(0xFF12324A),
    gold: Color(0xFFE8C36A),
    chip: Color(0xFFD7E8F4),
    overlay: [Color(0xCC12324A), Color(0xB32F6F9F), Color(0xE612324A)],
    icon: Icons.ac_unit,
    imageAsset: 'assets/res/z_jogi_swami_tallest.jpg',
    imageAlignment: Alignment(0, -0.4),
  ),
  RecapMonthTheme(
    month: 2,
    page: Color(0xFFF6EEF8),
    ink: Color(0xFF3D2150),
    accent: Color(0xFF8A4EAE),
    deep: Color(0xFF3A184C),
    gold: Color(0xFFF0C36A),
    chip: Color(0xFFEBD8F3),
    overlay: [Color(0xCC3A184C), Color(0xB38A4EAE), Color(0xE63A184C)],
    icon: Icons.spa,
    imageAsset: 'assets/res/z_jogi_swami_tallest_2.jpg',
    imageAlignment: Alignment(0, -0.28),
  ),
  RecapMonthTheme(
    month: 3,
    page: Color(0xFFFFF0F4),
    ink: Color(0xFF5A2038),
    accent: Color(0xFFD4537A),
    deep: Color(0xFF6A2040),
    gold: Color(0xFFFFD27A),
    chip: Color(0xFFFFD9E4),
    overlay: [Color(0xCC6A2040), Color(0xB3D4537A), Color(0xE66A2040)],
    icon: Icons.local_florist,
    imageAsset: 'assets/res/z_jogi_swami_tallest.jpg',
    imageAlignment: Alignment(0, -0.32),
  ),
  RecapMonthTheme(
    month: 4,
    page: Color(0xFFEFF8EE),
    ink: Color(0xFF1E3F28),
    accent: Color(0xFF3E8E5A),
    deep: Color(0xFF1B3D28),
    gold: Color(0xFFE6C15A),
    chip: Color(0xFFD7EEDC),
    overlay: [Color(0xCC1B3D28), Color(0xB33E8E5A), Color(0xE61B3D28)],
    icon: Icons.filter_vintage,
    imageAsset: 'assets/res/z_jogi_swami_tallest_2.jpg',
    imageAlignment: Alignment(0, -0.36),
  ),
  RecapMonthTheme(
    month: 5,
    page: Color(0xFFFFF6E4),
    ink: Color(0xFF5A3208),
    accent: Color(0xFFE08A1E),
    deep: Color(0xFF6A3A08),
    gold: Color(0xFFFFD56A),
    chip: Color(0xFFFFE4B8),
    overlay: [Color(0xCC6A3A08), Color(0xB3E08A1E), Color(0xE66A3A08)],
    icon: Icons.wb_sunny,
    imageAsset: 'assets/res/z_jogi_swami_tallest.jpg',
    imageAlignment: Alignment(0, -0.22),
  ),
  RecapMonthTheme(
    month: 6,
    page: Color(0xFFEAF6F4),
    ink: Color(0xFF143C3A),
    accent: Color(0xFF2A8F86),
    deep: Color(0xFF123836),
    gold: Color(0xFFE4C56A),
    chip: Color(0xFFD0EBE7),
    overlay: [Color(0xCC123836), Color(0xB32A8F86), Color(0xE6123836)],
    icon: Icons.water_drop,
    imageAsset: 'assets/res/z_jogi_swami_tallest_2.jpg',
    imageAlignment: Alignment(0, -0.3),
  ),
  RecapMonthTheme(
    month: 7,
    page: Color(0xFFE8F0FA),
    ink: Color(0xFF173056),
    accent: Color(0xFF3A6FBF),
    deep: Color(0xFF14284C),
    gold: Color(0xFFE8C878),
    chip: Color(0xFFD5E3F6),
    overlay: [Color(0xCC14284C), Color(0xB33A6FBF), Color(0xE614284C)],
    icon: Icons.thunderstorm,
    imageAsset: 'assets/res/z_jogi_swami_tallest.jpg',
    imageAlignment: Alignment(0, -0.38),
  ),
  RecapMonthTheme(
    month: 8,
    page: Color(0xFFF3EEFF),
    ink: Color(0xFF2A2158),
    accent: Color(0xFF5B4BC4),
    deep: Color(0xFF241C52),
    gold: Color(0xFFF0C86A),
    chip: Color(0xFFE2DBFA),
    overlay: [Color(0xCC241C52), Color(0xB35B4BC4), Color(0xE6241C52)],
    icon: Icons.auto_awesome,
    imageAsset: 'assets/res/z_jogi_swami_tallest.jpg',
    imageAlignment: Alignment(0, -0.42),
  ),
  RecapMonthTheme(
    month: 9,
    page: Color(0xFFFFF3EA),
    ink: Color(0xFF4E2A16),
    accent: Color(0xFFC56A32),
    deep: Color(0xFF4A2412),
    gold: Color(0xFFF0C36A),
    chip: Color(0xFFFFE0CC),
    overlay: [Color(0xCC4A2412), Color(0xB3C56A32), Color(0xE64A2412)],
    icon: Icons.park,
    imageAsset: 'assets/res/z_jogi_swami_tallest_2.jpg',
    imageAlignment: Alignment(0, -0.34),
  ),
  RecapMonthTheme(
    month: 10,
    page: Color(0xFFFFF0EA),
    ink: Color(0xFF5A1C18),
    accent: Color(0xFFD6453A),
    deep: Color(0xFF5A1814),
    gold: Color(0xFFFFD06A),
    chip: Color(0xFFFFD8D0),
    overlay: [Color(0xCC5A1814), Color(0xB3D6453A), Color(0xE65A1814)],
    icon: Icons.celebration,
    imageAsset: 'assets/res/z_jogi_swami_tallest_2.jpg',
    imageAlignment: Alignment(0, -0.24),
  ),
  RecapMonthTheme(
    month: 11,
    page: Color(0xFFFFF6E8),
    ink: Color(0xFF4A1C12),
    accent: Color(0xFFE07A3D),
    deep: Color(0xFF6A2410),
    gold: Color(0xFFF2C14E),
    chip: Color(0xFFFFE4C4),
    overlay: [Color(0xCC6A2410), Color(0xB3E07A3D), Color(0xE66A2410)],
    icon: Icons.light_mode,
    imageAsset: 'assets/res/z_jogi_swami_tallest.jpg',
    imageAlignment: Alignment(0, -0.35),
  ),
  RecapMonthTheme(
    month: 12,
    page: Color(0xFFF4EEE8),
    ink: Color(0xFF3A1C18),
    accent: Color(0xFF8C3A2F),
    deep: Color(0xFF3A1614),
    gold: Color(0xFFE8C36A),
    chip: Color(0xFFEADDD4),
    overlay: [Color(0xCC3A1614), Color(0xB38C3A2F), Color(0xE63A1614)],
    icon: Icons.nightlight_round,
    imageAsset: 'assets/res/z_jogi_swami_tallest_2.jpg',
    imageAlignment: Alignment(0, -0.26),
  ),
];
