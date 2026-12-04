import 'package:flutter/material.dart';
import '../theme.dart';
import 'product_screen.dart';

Future<void> showLaunchDialog(BuildContext context) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    barrierColor: const Color(0xFF0C1424).withOpacity(0.62),
    transitionDuration: const Duration(milliseconds: 260),
    pageBuilder: (ctx, _, __) => const _LaunchCard(),
    transitionBuilder: (_, anim, __, child) {
      final c = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
      return FadeTransition(opacity: c, child: ScaleTransition(scale: Tween(begin: 0.94, end: 1.0).animate(c), child: child));
    },
  );
}

class _LaunchCard extends StatelessWidget {
  const _LaunchCard();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          clipBehavior: Clip.antiAlias,
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Stack(children: [
              Image.asset('assets/images/banner.png', height: 200, width: double.infinity, fit: BoxFit.cover),
              Positioned(
                top: 8,
                right: 8,
                child: IconButton.filled(
                  style: IconButton.styleFrom(backgroundColor: Colors.white),
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close_rounded, color: AppColors.ink),
                  tooltip: 'Close',
                ),
              ),
            ]),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(color: const Color(0xFFFDF3E1), borderRadius: BorderRadius.circular(20)),
                  child: Text('New Launch', style: body(12, color: const Color(0xFF8A5A08), weight: FontWeight.w700)),
                ),
                const SizedBox(height: 10),
                Text('[New product name]', style: heading(23)),
                const SizedBox(height: 6),
                Text('ఒక లైన్‌లో ప్రొడక్ట్ పరిచయం. ధర: [MRP]', style: telugu(14, color: const Color(0xFF4B5565))),
                const SizedBox(height: 16),
                Row(children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        side: const BorderSide(color: Color(0xFFE3E7EE)),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text('Later', style: body(15, color: const Color(0xFF4B5565), weight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.navy,
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: () {
                        final nav = Navigator.of(context);
                        nav.pop();
                        nav.push(smoothRoute(const ProductScreen(category: 'New Launch')));
                      },
                      child: Text('View details', style: body(15, color: Colors.white, weight: FontWeight.w700)),
                    ),
                  ),
                ]),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}
