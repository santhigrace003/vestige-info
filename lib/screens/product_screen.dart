import 'package:flutter/material.dart';
import '../theme.dart';
import 'shops_screen.dart';

class ProductScreen extends StatefulWidget {
  final String category;
  const ProductScreen({super.key, required this.category});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  int tab = 0;
  bool playing = false;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        physics: const BouncingScrollPhysics(),
        children: [
          SizedBox(
            height: 300,
            child: Stack(fit: StackFit.expand, children: [
              Image.asset('assets/images/banner.png', fit: BoxFit.cover),
              Positioned(
                top: top + 6,
                left: 4,
                child: IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20, color: AppColors.ink),
                  tooltip: 'Back',
                ),
              ),
            ]),
          ),
          Transform.translate(
            offset: const Offset(0, -24),
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
              decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(color: const Color(0xFFFDF3E1), borderRadius: BorderRadius.circular(20)),
                        child: Text(widget.category, style: body(12, color: const Color(0xFF7A5A12), weight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 8),
                      Text('[Product name]', style: heading(24)),
                    ]),
                  ),
                  Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                    Text('MRP', style: body(12, color: AppColors.muted)),
                    Text('[₹ price]', style: heading(20, color: AppColors.navy)),
                  ]),
                ]),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: const Color(0xFFF5F6F7), borderRadius: BorderRadius.circular(14)),
                  child: Row(
                    children: List.generate(3, (i) {
                      final on = tab == i;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => setState(() => tab = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            height: 40,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: on ? Colors.white : Colors.transparent,
                              borderRadius: BorderRadius.circular(11),
                              boxShadow: on ? softShadow(0.10) : null,
                            ),
                            child: Text(['Details', 'Audio', 'Video'][i],
                                style: body(13, color: on ? AppColors.navy : AppColors.muted, weight: FontWeight.w700)),
                          ),
                        ),
                      );
                    }),
                  ),
                ),
                const SizedBox(height: 16),
                Text('ముఖ్య ఉపయోగాలు', style: heading(18, color: AppColors.navy)),
                const SizedBox(height: 8),
                ...List.generate(3, (i) => Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Container(
                          margin: const EdgeInsets.only(top: 10, right: 10),
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(color: AppColors.gold, shape: BoxShape.circle),
                        ),
                        Expanded(
                          child: Text.rich(TextSpan(style: telugu(15, height: 1.6), children: [
                            TextSpan(text: '[ఉపయోగం ${i + 1}]: ', style: const TextStyle(fontWeight: FontWeight.w700)),
                            const TextSpan(text: 'ఒక లైన్‌లో సింపుల్ వివరణ'),
                          ])),
                        ),
                      ]),
                    )),
                const SizedBox(height: 12),
                Text('వాడే విధానం', style: heading(18, color: AppColors.navy)),
                const SizedBox(height: 8),
                Row(children: [
                  _usage('మోతాదు', '[రోజుకు]'),
                  const SizedBox(width: 10),
                  _usage('ఎప్పుడు', '[సమయం]'),
                  const SizedBox(width: 10),
                  _usage('ఎవరికి', '[వయసు]'),
                ]),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.line),
                    boxShadow: softShadow(0.06),
                  ),
                  child: Row(children: [
                    GestureDetector(
                      onTap: () => setState(() => playing = !playing),
                      child: Container(
                        width: 48,
                        height: 48,
                        decoration: const BoxDecoration(color: AppColors.gold, shape: BoxShape.circle),
                        child: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('ఆడియోలో వినండి', style: telugu(15, weight: FontWeight.w700, height: 1.3)),
                        Text('ఈ ప్రొడక్ట్ వివరాలు తెలుగు వాయిస్‌లో', style: telugu(12, color: AppColors.muted, height: 1.3)),
                      ]),
                    ),
                  ]),
                ),
                const SizedBox(height: 20),
                Row(children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        side: const BorderSide(color: AppColors.navy),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      onPressed: () => Navigator.of(context).push(smoothRoute(const ShopsScreen())),
                      child: Text('Find a shop', style: body(15, color: AppColors.navy, weight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.navy,
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                      ),
                      onPressed: () {},
                      child: Text('Add to cart', style: body(15, color: Colors.white, weight: FontWeight.w700)),
                    ),
                  ),
                ]),
                const SizedBox(height: 30),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _usage(String k, String v) => Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.line)),
          child: Column(children: [
            Text(k, style: telugu(12, color: AppColors.muted, height: 1.3)),
            const SizedBox(height: 4),
            Text(v, style: telugu(14, weight: FontWeight.w700, height: 1.3)),
          ]),
        ),
      );
}
