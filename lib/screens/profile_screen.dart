import 'package:flutter/material.dart';
import '../theme.dart';
import 'subscription_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const totalDays = 30;
    const daysLeft = 18;
    const pct = daysLeft / totalDays;
    final top = MediaQuery.of(context).padding.top;
    void openPlans() => Navigator.of(context).push(smoothRoute(const SubscriptionScreen()));

    return ListView(
      padding: EdgeInsets.zero,
      physics: const BouncingScrollPhysics(),
      children: [
        Container(
          padding: EdgeInsets.fromLTRB(20, top + 16, 12, 26),
          decoration: const BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.vertical(bottom: Radius.circular(22))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Expanded(child: Text('Profile', style: heading(20, color: Colors.white))),
              IconButton(onPressed: () {}, tooltip: 'Settings', icon: const Icon(Icons.settings_outlined, color: Colors.white)),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Container(
                width: 72,
                height: 72,
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(color: AppColors.goldLight, shape: BoxShape.circle),
                child: Container(
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF0FA),
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.navy, width: 2),
                  ),
                  child: const Icon(Icons.person_outline_rounded, color: AppColors.navy, size: 32),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('[Your Name]', style: heading(20, color: Colors.white)),
                  Text('[Phone number]', style: body(13, color: const Color(0xFFC9D6EA))),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(color: AppColors.goldLight.withOpacity(0.18), borderRadius: BorderRadius.circular(10)),
                    child: Text('Premium Member', style: body(11, color: AppColors.goldLight, weight: FontWeight.w700)),
                  ),
                ]),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white.withOpacity(0.4)),
                  shape: const StadiumBorder(),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                ),
                onPressed: () {},
                child: Text('Edit', style: body(12, color: Colors.white, weight: FontWeight.w700)),
              ),
            ]),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFF0E2BF)),
              boxShadow: [BoxShadow(color: AppColors.gold.withOpacity(0.14), blurRadius: 16, offset: const Offset(0, 6))],
            ),
            child: Column(children: [
              Row(children: [
                Expanded(child: Text('My Plan', style: body(16, weight: FontWeight.w700))),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                  decoration: BoxDecoration(color: const Color(0xFFFDF3E1), borderRadius: BorderRadius.circular(10)),
                  child: Text('Active', style: body(11, color: const Color(0xFF8A5A08), weight: FontWeight.w700)),
                ),
              ]),
              const SizedBox(height: 14),
              Row(children: [
                SizedBox(
                  width: 96,
                  height: 96,
                  child: Stack(fit: StackFit.expand, children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: pct),
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, __) => CircularProgressIndicator(
                        value: v,
                        strokeWidth: 9,
                        strokeCap: StrokeCap.round,
                        backgroundColor: const Color(0xFFEEF1F6),
                        color: pct <= 0.2 ? const Color(0xFFC2410C) : AppColors.gold,
                      ),
                    ),
                    Center(
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        Text('${(pct * 100).round()}%', style: heading(22, color: AppColors.navy)),
                        Text('remaining', style: body(10, color: AppColors.muted)),
                      ]),
                    ),
                  ]),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Monthly Plan', style: heading(18)),
                    const SizedBox(height: 4),
                    Text.rich(TextSpan(children: [
                      TextSpan(text: '$daysLeft', style: body(18, color: AppColors.gold, weight: FontWeight.w700)),
                      TextSpan(text: ' days left', style: body(14)),
                    ])),
                    const SizedBox(height: 4),
                    Text('Expires on [date]', style: body(12, color: AppColors.muted)),
                  ]),
                ),
              ]),
              const SizedBox(height: 14),
              Row(children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(44),
                      side: const BorderSide(color: AppColors.navy),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: openPlans,
                    child: Text('Change plan', style: body(14, color: AppColors.navy, weight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.navy,
                      minimumSize: const Size.fromHeight(44),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: openPlans,
                    child: Text('Renew', style: body(14, color: Colors.white, weight: FontWeight.w700)),
                  ),
                ),
              ]),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 16, 8),
          child: Text('ACCOUNT', style: body(12, color: const Color(0xFF8A93A3), weight: FontWeight.w700).copyWith(letterSpacing: 0.8)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.line),
              boxShadow: softShadow(0.04),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(children: [
              _item(Icons.workspace_premium_outlined, 'My Subscription', onTap: openPlans, first: true),
              _item(Icons.translate_rounded, 'Language', value: 'Telugu'),
              _item(Icons.notifications_none_rounded, 'Notifications', value: 'On'),
              _item(Icons.send_outlined, 'Share App'),
              _item(Icons.info_outline_rounded, 'About'),
            ]),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              side: const BorderSide(color: Color(0xFFF1D2D2)),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: () {},
            icon: const Icon(Icons.logout_rounded, color: Color(0xFFB42318), size: 20),
            label: Text('Logout', style: body(15, color: const Color(0xFFB42318), weight: FontWeight.w700)),
          ),
        ),
      ],
    );
  }

  Widget _item(IconData icon, String label, {String value = '', VoidCallback? onTap, bool first = false}) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Container(
        height: 54,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(border: first ? null : const Border(top: BorderSide(color: Color(0xFFF0F2F5)))),
        child: Row(children: [
          Icon(icon, color: AppColors.navy, size: 21),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: body(15, weight: FontWeight.w600))),
          if (value.isNotEmpty) Text(value, style: body(12, color: const Color(0xFF8A93A3))),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFB4BCC9)),
        ]),
      ),
    );
  }
}
