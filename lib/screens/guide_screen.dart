import 'package:flutter/material.dart';
import '../theme.dart';
import '../data.dart';
import 'reels_screen.dart';

class GuideScreen extends StatelessWidget {
  final String category;
  const GuideScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    const total = 12;
    final kinds = ['Benefits', 'How to use', 'Full details'];
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(4, top + 8, 16, 0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                BackTitleBar(title: category),
                const SizedBox(height: 6),
                const Padding(padding: EdgeInsets.only(left: 12), child: SearchField(hint: 'Search videos')),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.only(left: 14, right: 8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFDCE4F0)),
                      boxShadow: softShadow(0.06),
                    ),
                    child: Row(children: [
                      const Icon(Icons.smart_display_outlined, color: AppColors.navy, size: 20),
                      const SizedBox(width: 8),
                      Expanded(child: Text('Total Videos', style: body(14, weight: FontWeight.w700))),
                      Container(
                        constraints: const BoxConstraints(minWidth: 36),
                        height: 32,
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.circular(9)),
                        child: Text('$total', style: body(14, color: Colors.white, weight: FontWeight.w700)),
                      ),
                    ]),
                  ),
                ),
                const SizedBox(height: 10),
              ]),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
                childAspectRatio: 0.7,
              ),
              delegate: SliverChildBuilderDelegate(
                (ctx, i) => ThumbCard(
                  title: '[Product ${i + 1}] – ${kinds[i % 3]}',
                  bg: thumbColors[i % thumbColors.length],
                  photo: i == 0,
                  play: true,
                  titleSize: 11,
                  onTap: () => Navigator.of(ctx).push(smoothRoute(const ReelsScreen(active: true, standalone: true))),
                ),
                childCount: total,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
