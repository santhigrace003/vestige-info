import 'package:flutter/material.dart';
import '../theme.dart';
import 'product_screen.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});
  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  int playing = -1;
  int speed = 0;
  static const speeds = ['1x', '1.25x', '1.5x'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: 5,
        onPageChanged: (_) => setState(() => playing = -1),
        itemBuilder: (_, i) => _card(i),
      ),
    );
  }

  Widget _card(int i) {
    final h = MediaQuery.of(context).size.height;
    final top = MediaQuery.of(context).padding.top;
    final isPlaying = playing == i;
    return Column(children: [
      SizedBox(
        height: h * 0.46,
        width: double.infinity,
        child: Stack(fit: StackFit.expand, children: [
          Image.asset('assets/images/banner.png', fit: BoxFit.cover),
          Positioned(
            top: top + 6,
            left: 4,
            child: IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: Colors.white),
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: AppColors.ink),
              tooltip: 'Back',
            ),
          ),
          Positioned(
            top: top + 14,
            right: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.circular(20)),
              child: Text('Health Care', style: body(12, color: Colors.white, weight: FontWeight.w700)),
            ),
          ),
        ]),
      ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('[Product ${i + 1}] – ఎవరు వాడాలి, ఎలా వాడాలి?', style: heading(22)),
            const SizedBox(height: 10),
            Text.rich(
              TextSpan(style: telugu(15, color: const Color(0xFF2B3631), height: 1.7), children: const [
                TextSpan(text: 'ఏమిటి: ', style: TextStyle(fontWeight: FontWeight.w700)),
                TextSpan(text: 'ఈ ప్రొడక్ట్ గురించి 60 పదాల్లో సింపుల్‌గా. '),
                TextSpan(text: 'ఉపయోగాలు: ', style: TextStyle(fontWeight: FontWeight.w700)),
                TextSpan(text: 'ముఖ్యమైన 2–3 ఉపయోగాలు. '),
                TextSpan(text: 'వాడే విధానం: ', style: TextStyle(fontWeight: FontWeight.w700)),
                TextSpan(text: 'రోజుకు ఎంత, ఎప్పుడు. '),
                TextSpan(text: 'ధర: ', style: TextStyle(fontWeight: FontWeight.w700)),
                TextSpan(text: '[MRP].'),
              ]),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.line),
                boxShadow: softShadow(0.08),
              ),
              child: Row(children: [
                GestureDetector(
                  onTap: () => setState(() => playing = isPlaying ? -1 : i),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(color: AppColors.navy, shape: BoxShape.circle),
                    child: Icon(isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 26),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(isPlaying ? 'వింటున్నారు…' : 'ఈ న్యూస్ వినండి', style: telugu(13, weight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(3),
                      child: LinearProgressIndicator(
                        value: isPlaying ? 0.4 : 0,
                        minHeight: 4,
                        backgroundColor: const Color(0xFFC9D3E3),
                        color: AppColors.navy,
                      ),
                    ),
                  ]),
                ),
                const SizedBox(width: 10),
                OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(48, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    side: const BorderSide(color: Color(0xFFC9D3E3)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  ),
                  onPressed: () => setState(() => speed = (speed + 1) % speeds.length),
                  child: Text(speeds[speed], style: body(13, color: AppColors.navy, weight: FontWeight.w700)),
                ),
              ]),
            ),
            const SizedBox(height: 10),
            Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
              _act(Icons.share_outlined, 'Share', () {}),
              _act(Icons.bookmark_border_rounded, 'Save', () {}),
              _act(Icons.description_outlined, 'Info',
                  () => Navigator.of(context).push(smoothRoute(const ProductScreen(category: 'Health Care')))),
            ]),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 6),
                child: Center(child: Text('తదుపరి న్యూస్ కోసం పైకి స్వైప్ చేయండి', style: telugu(12, color: AppColors.muted))),
              ),
            ),
          ]),
        ),
      ),
    ]);
  }

  Widget _act(IconData icon, String label, VoidCallback onTap) => InkResponse(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Column(children: [
            Icon(icon, color: const Color(0xFF4F5D56)),
            Text(label, style: body(11, color: const Color(0xFF4F5D56), weight: FontWeight.w600)),
          ]),
        ),
      );
}
