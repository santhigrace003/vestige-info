import 'package:flutter/material.dart';
import '../theme.dart';
import 'product_screen.dart';

class ReelsScreen extends StatefulWidget {
  final bool active;
  final bool standalone;
  const ReelsScreen({super.key, this.active = true, this.standalone = false});
  @override
  State<ReelsScreen> createState() => _ReelsScreenState();
}

class _ReelsScreenState extends State<ReelsScreen> {
  bool muted = false;
  final liked = <int>{};
  final saved = <int>{};
  bool following = false;

  static const titles = [
    '[Product 1] – ఎలా వాడాలి? 30 సెకన్లలో పూర్తి వివరాలు',
    '[Product 2] – ఉపయోగాలు, ఎవరు వాడాలి',
    '[Product 3] – కొత్త లాంచ్ ఫస్ట్ లుక్',
    '[Product 4] – కస్టమర్ ప్రశ్నలు',
  ];

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    final page = PageView.builder(
      scrollDirection: Axis.vertical,
      itemCount: titles.length,
      itemBuilder: (_, i) => _reel(i),
    );
    final content = Stack(children: [
      page,
      Positioned(
        top: top + 4,
        left: widget.standalone ? 0 : 16,
        right: 4,
        child: Row(children: [
          if (widget.standalone)
            IconButton(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
              tooltip: 'Back',
            ),
          Text('Reels', style: body(22, color: Colors.white, weight: FontWeight.w700)),
          const Spacer(),
          IconButton(
            onPressed: () => setState(() => muted = !muted),
            tooltip: muted ? 'Sound on' : 'Sound off',
            icon: Icon(muted ? Icons.volume_off_outlined : Icons.volume_up_outlined, color: Colors.white),
          ),
          IconButton(onPressed: () {}, tooltip: 'Search reels', icon: const Icon(Icons.search_rounded, color: Colors.white)),
        ]),
      ),
    ]);
    if (widget.standalone) return Scaffold(backgroundColor: Colors.black, body: content);
    return ColoredBox(color: Colors.black, child: content);
  }

  Widget _reel(int i) {
    final isLiked = liked.contains(i);
    final isSaved = saved.contains(i);
    return Stack(fit: StackFit.expand, children: [
      Image.asset('assets/images/banner.png', fit: BoxFit.cover, alignment: Alignment(-0.4 + i * 0.25, 0)),
      const DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0, 0.18, 0.6, 1],
            colors: [Color(0x80000000), Colors.transparent, Colors.transparent, Color(0xC0000000)],
          ),
        ),
      ),
      Positioned(
        left: 14,
        right: 8,
        bottom: 14,
        child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Container(
                  width: 34,
                  height: 34,
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(color: AppColors.goldLight, shape: BoxShape.circle),
                  child: Container(
                    decoration: BoxDecoration(color: AppColors.navy, shape: BoxShape.circle, border: Border.all(color: Colors.black, width: 2)),
                    alignment: Alignment.center,
                    child: Text('V', style: body(11, color: Colors.white, weight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: 10),
                Text('vestige.info', style: body(14, color: Colors.white, weight: FontWeight.w700)),
                const SizedBox(width: 10),
                GestureDetector(
                  onTap: () => setState(() => following = !following),
                  child: Container(
                    height: 30,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: following ? Colors.white.withOpacity(0.18) : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.white.withOpacity(0.7)),
                    ),
                    child: Text(following ? 'Following' : 'Follow', style: body(13, color: Colors.white, weight: FontWeight.w700)),
                  ),
                ),
              ]),
              const SizedBox(height: 10),
              Text(titles[i], style: telugu(14, color: Colors.white, weight: FontWeight.w500, height: 1.45)),
              const SizedBox(height: 10),
              Wrap(spacing: 8, runSpacing: 6, children: [
                _chip(Icons.music_note_rounded, 'Original audio · vestige.info'),
                GestureDetector(
                  onTap: () => Navigator.of(context).push(smoothRoute(const ProductScreen(category: 'Health Care'))),
                  child: _chip(Icons.description_outlined, 'Product info'),
                ),
              ]),
            ]),
          ),
          Column(mainAxisSize: MainAxisSize.min, children: [
            _action(isLiked ? Icons.favorite_rounded : Icons.favorite_border_rounded, isLiked ? 'Liked' : 'Like',
                color: isLiked ? const Color(0xFFFF3040) : Colors.white,
                onTap: () => setState(() => isLiked ? liked.remove(i) : liked.add(i))),
            _action(Icons.mode_comment_outlined, 'Comment'),
            _action(Icons.send_outlined, 'Share'),
            _action(isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded, '',
                onTap: () => setState(() => isSaved ? saved.remove(i) : saved.add(i))),
            _action(Icons.more_horiz_rounded, ''),
            Container(
              width: 30,
              height: 30,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white, width: 2),
                image: const DecorationImage(image: AssetImage('assets/images/banner.png'), fit: BoxFit.cover),
              ),
            ),
          ]),
        ]),
      ),
    ]);
  }

  Widget _chip(IconData icon, String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.16), borderRadius: BorderRadius.circular(14)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 13, color: Colors.white),
          const SizedBox(width: 5),
          Text(text, style: body(12, color: Colors.white)),
        ]),
      );

  Widget _action(IconData icon, String label, {Color color = Colors.white, VoidCallback? onTap}) => InkResponse(
        onTap: onTap,
        radius: 28,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 6),
          child: Column(children: [
            Icon(icon, color: color, size: 28),
            if (label.isNotEmpty) ...[
              const SizedBox(height: 3),
              Text(label, style: body(12, color: Colors.white, weight: FontWeight.w600)),
            ],
          ]),
        ),
      );
}
