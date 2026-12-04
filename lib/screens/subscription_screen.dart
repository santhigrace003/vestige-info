import 'package:flutter/material.dart';
import '../theme.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});
  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _Plan {
  final String name, note, price, old, off;
  final bool best;
  const _Plan(this.name, this.note, this.price, {this.old = '', this.off = '', this.best = false});
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int sel = 2;
  static const plans = [
    _Plan('Monthly', 'Billed every month', '[₹ price]'),
    _Plan('6 Months', 'Billed every 6 months', '[₹ price]', old: '[₹ MRP]', off: '[x]% OFF'),
    _Plan('Yearly', 'Billed once a year', '[₹ price]', old: '[₹ MRP]', off: '[x]% OFF', best: true),
  ];

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(
      body: Column(children: [
        Container(
          width: double.infinity,
          padding: EdgeInsets.fromLTRB(4, top + 8, 16, 24),
          decoration: const BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.vertical(bottom: Radius.circular(22))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const BackTitleBar(title: 'Go Premium', color: Colors.white),
            const SizedBox(height: 6),
            for (final p in const ['All product videos & reels', 'Full product info + audio in Telugu', 'New launch updates first'])
              Padding(
                padding: const EdgeInsets.only(left: 18, top: 6),
                child: Row(children: [
                  Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.goldLight, shape: BoxShape.circle)),
                  const SizedBox(width: 10),
                  Text(p, style: body(14, color: const Color(0xFFE5ECF7))),
                ]),
              ),
          ]),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
            physics: const BouncingScrollPhysics(),
            children: [
              Text('Choose your plan', style: body(16, weight: FontWeight.w700)),
              const SizedBox(height: 14),
              for (var i = 0; i < plans.length; i++) _planCard(i),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 24, offset: const Offset(0, -8))],
          ),
          child: SafeArea(
            top: false,
            child: Column(children: [
              Row(children: [
                Text('Selected: ', style: body(14, color: AppColors.muted)),
                Text(plans[sel].name, style: body(14, weight: FontWeight.w700)),
                const Spacer(),
                Text(plans[sel].price, style: body(14, color: AppColors.navy, weight: FontWeight.w700)),
              ]),
              const SizedBox(height: 10),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.navy,
                  minimumSize: const Size.fromHeight(52),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () {},
                child: Text('Subscribe now', style: body(16, color: Colors.white, weight: FontWeight.w700)),
              ),
              const SizedBox(height: 8),
              Text('Cancel anytime • Secure payment', style: body(11, color: const Color(0xFF8A93A3))),
            ]),
          ),
        ),
      ]),
    );
  }

  Widget _planCard(int i) {
    final p = plans[i];
    final on = sel == i;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: GestureDetector(
        onTap: () => setState(() => sel = i),
        child: Stack(clipBehavior: Clip.none, children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: on ? AppColors.navy : const Color(0xFFE6E9EF), width: on ? 2 : 1),
              boxShadow: softShadow(on ? 0.16 : 0.04),
            ),
            child: Row(children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: on ? AppColors.navy : const Color(0xFFC5CCD8), width: 2)),
                alignment: Alignment.center,
                child: on ? Container(width: 10, height: 10, decoration: const BoxDecoration(color: AppColors.navy, shape: BoxShape.circle)) : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(p.name, style: body(16, weight: FontWeight.w700)),
                    if (p.off.isNotEmpty) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFFEAF4EC), borderRadius: BorderRadius.circular(8)),
                        child: Text(p.off, style: body(11, color: const Color(0xFF1E7A46), weight: FontWeight.w700)),
                      ),
                    ],
                  ]),
                  const SizedBox(height: 3),
                  Text(p.note, style: body(12, color: AppColors.muted)),
                ]),
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                if (p.old.isNotEmpty)
                  Text(p.old, style: body(12, color: const Color(0xFF9AA3B2)).copyWith(decoration: TextDecoration.lineThrough)),
                Text(p.price, style: heading(18, color: AppColors.navy)),
              ]),
            ]),
          ),
          if (p.best)
            Positioned(
              top: -10,
              right: 14,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(color: AppColors.gold, borderRadius: BorderRadius.circular(8)),
                child: Text('BEST VALUE', style: body(10, color: Colors.white, weight: FontWeight.w700).copyWith(letterSpacing: 0.5)),
              ),
            ),
        ]),
      ),
    );
  }
}
