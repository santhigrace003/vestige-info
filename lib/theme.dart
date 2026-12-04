import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const navy = Color(0xFF163C73);
  static const gold = Color(0xFFC9962E);
  static const goldLight = Color(0xFFF2C766);
  static const bg = Color(0xFFF7F8FA);
  static const ink = Color(0xFF121826);
  static const muted = Color(0xFF6B7280);
  static const line = Color(0xFFEEF0F4);
  static const tint = Color(0xFFF1F4F9);
}

TextStyle heading(double size, {Color color = AppColors.ink, FontWeight weight = FontWeight.w700}) =>
    GoogleFonts.anekTelugu(fontSize: size, fontWeight: weight, color: color, height: 1.2);

TextStyle body(double size, {Color color = AppColors.ink, FontWeight weight = FontWeight.w500, double height = 1.35}) =>
    GoogleFonts.inter(fontSize: size, fontWeight: weight, color: color, height: height);

TextStyle telugu(double size, {Color color = AppColors.ink, FontWeight weight = FontWeight.w400, double height = 1.5}) =>
    GoogleFonts.notoSansTelugu(fontSize: size, fontWeight: weight, color: color, height: height);

List<BoxShadow> softShadow([double opacity = 0.08]) => [
      BoxShadow(color: AppColors.navy.withOpacity(opacity), blurRadius: 16, offset: const Offset(0, 6)),
    ];

/// Smooth premium page transition (fade + slight slide).
Route<T> smoothRoute<T>(Widget page) => PageRouteBuilder<T>(
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, anim, __, child) {
        final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween(begin: const Offset(0.06, 0), end: Offset.zero).animate(curved),
            child: child,
          ),
        );
      },
    );

/// A placeholder product bottle drawn in code (used where no photo exists yet).
class BottleArt extends StatelessWidget {
  final double height;
  const BottleArt({super.key, this.height = 80});
  @override
  Widget build(BuildContext context) {
    final w = height * 0.57;
    return SizedBox(
      width: w,
      height: height,
      child: Column(children: [
        Container(
          width: w * 0.42,
          height: height * 0.13,
          decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(4)),
        ),
        Expanded(
          child: Container(
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(height * 0.12)),
            alignment: Alignment.center,
            child: Container(
              width: w * 0.62,
              height: height * 0.05,
              decoration: BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.circular(3)),
            ),
          ),
        ),
      ]),
    );
  }
}

/// Thumbnail card with a dark fade at the bottom and a title.
class ThumbCard extends StatelessWidget {
  final String title;
  final Color bg;
  final bool photo;
  final IconData? icon;
  final Widget? topLeft;
  final bool play;
  final double titleSize;
  final VoidCallback? onTap;
  const ThumbCard({
    super.key,
    required this.title,
    required this.bg,
    this.photo = false,
    this.icon,
    this.topLeft,
    this.play = false,
    this.titleSize = 12,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: bg, boxShadow: softShadow(0.10)),
        clipBehavior: Clip.antiAlias,
        child: Stack(fit: StackFit.expand, children: [
          if (photo)
            Image.asset('assets/images/banner.png', fit: BoxFit.cover, alignment: const Alignment(-0.3, 0))
          else
            Align(
              alignment: const Alignment(0, -0.45),
              child: icon != null
                  ? Icon(icon, color: Colors.white.withOpacity(0.92), size: 40)
                  : const BottleArt(height: 70),
            ),
          if (topLeft != null) Positioned(top: 8, left: 8, child: topLeft!),
          if (play)
            Positioned(
              top: 7,
              right: 7,
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.38), shape: BoxShape.circle),
                child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 16),
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 26, 8, 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [const Color(0xFF080E1C).withOpacity(0.85), Colors.transparent],
                ),
              ),
              child: Text(title, style: body(titleSize, color: Colors.white, weight: FontWeight.w700, height: 1.25)),
            ),
          ),
        ]),
      ),
    );
  }
}

class BackTitleBar extends StatelessWidget {
  final String title;
  final Color color;
  const BackTitleBar({super.key, required this.title, this.color = AppColors.navy});
  @override
  Widget build(BuildContext context) {
    return Row(children: [
      IconButton(
        onPressed: () => Navigator.of(context).maybePop(),
        icon: Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: color == Colors.white ? Colors.white : AppColors.ink),
        tooltip: 'Back',
      ),
      Text(title, style: heading(21, color: color)),
    ]);
  }
}

class SearchField extends StatelessWidget {
  final String hint;
  const SearchField({super.key, required this.hint});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: const EdgeInsets.only(left: 14, right: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDCE4F0)),
        boxShadow: softShadow(0.14),
      ),
      child: Row(children: [
        const Icon(Icons.search_rounded, color: AppColors.muted, size: 22),
        const SizedBox(width: 10),
        Expanded(
          child: TextField(
            style: body(14),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: body(14, color: AppColors.muted, weight: FontWeight.w400),
              border: InputBorder.none,
              isDense: true,
            ),
          ),
        ),
        Container(width: 1, height: 22, color: const Color(0xFFE6EBF3)),
        IconButton(
          onPressed: () {},
          tooltip: 'Voice search',
          icon: const Icon(Icons.mic_none_rounded, color: AppColors.navy, size: 22),
        ),
      ]),
    );
  }
}
