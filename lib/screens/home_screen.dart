import 'package:flutter/material.dart';
import '../theme.dart';
import '../data.dart';
import 'shops_screen.dart';
import 'guide_screen.dart';
import 'news_screen.dart';
import 'launch_dialog.dart';
import 'product_screen.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onOpenReels;
  const HomeScreen({super.key, required this.onOpenReels});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _banner = PageController();
  int _page = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) showLaunchDialog(context);
    });
  }

  @override
  void dispose() {
    _banner.dispose();
    super.dispose();
  }

  void _push(Widget page) => Navigator.of(context).push(smoothRoute(page));

  Widget _sectionTitle(String t, {VoidCallback? viewAll}) => Padding(
        padding: const EdgeInsets.only(right: 16, bottom: 8),
        child: Row(children: [
          Expanded(child: Text(t, style: heading(19))),
          if (viewAll != null)
            GestureDetector(onTap: viewAll, child: Text('View all', style: body(13, color: AppColors.navy, weight: FontWeight.w600))),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return ListView(
      padding: EdgeInsets.zero,
      physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
      children: [
        // Header
        Container(
          color: AppColors.navy,
          padding: EdgeInsets.fromLTRB(16, top + 14, 4, 18),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Welcome', style: body(12, color: const Color(0xFFC9D6EA))),
                Text('Vestige Info', style: heading(21, color: Colors.white)),
              ]),
            ),
            Stack(children: [
              IconButton(onPressed: () {}, tooltip: 'Notifications', icon: const Icon(Icons.notifications_none_rounded, color: Colors.white, size: 26)),
              Positioned(
                top: 11,
                right: 12,
                child: Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.goldLight, shape: BoxShape.circle)),
              ),
            ]),
            Stack(children: [
              IconButton(onPressed: () {}, tooltip: 'Cart', icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white, size: 25)),
              Positioned(
                top: 6,
                right: 4,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(color: AppColors.goldLight, borderRadius: BorderRadius.circular(8)),
                  child: Text('0', style: body(10, color: AppColors.navy, weight: FontWeight.w700)),
                ),
              ),
            ]),
          ]),
        ),
        // Half-colour search
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: [0.5, 0.5],
              colors: [AppColors.navy, AppColors.bg],
            ),
          ),
          child: const SearchField(hint: 'Search products or shops'),
        ),
        // Banner
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: SizedBox(
            height: 190,
            child: PageView.builder(
              controller: _banner,
              itemCount: 3,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (_, i) => GestureDetector(
                onTap: () => showLaunchDialog(context),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE6ECF5)),
                    boxShadow: softShadow(0.14),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.asset('assets/images/banner.png', fit: BoxFit.cover),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (i) {
              final on = i == _page;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: on ? 18 : 6,
                height: 6,
                decoration: BoxDecoration(color: on ? AppColors.navy : const Color(0xFFCBD2DD), borderRadius: BorderRadius.circular(3)),
              );
            }),
          ),
        ),
        // Categories
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 10),
          child: _sectionTitle('Categories', viewAll: () => _push(const GuideScreen(category: 'All Categories'))),
        ),
        SizedBox(
          height: 188,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 6),
            itemBuilder: (_, i) => _categoryCard(categories[i]),
          ),
        ),
        // Shops card
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 4),
          child: GestureDetector(
            onTap: () => _push(const ShopsScreen()),
            child: Container(
              height: 78,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.navy,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: AppColors.navy.withOpacity(0.14), blurRadius: 8, offset: const Offset(0, 3))],
              ),
              child: Row(children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.14), shape: BoxShape.circle),
                  child: const Icon(Icons.storefront_outlined, color: Colors.white),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Vestige Shops', style: body(17, color: Colors.white, weight: FontWeight.w700)),
                    Text('Andhra Pradesh & Telangana', style: body(12, color: const Color(0xFFC9D6EA))),
                  ]),
                ),
                const Icon(Icons.chevron_right_rounded, color: AppColors.goldLight, size: 28),
              ]),
            ),
          ),
        ),
        // Business tools
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 12),
          child: Text('Business Tools', style: heading(19)),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 222,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            children: [
              _tool('Short News', photo: true, icon: Icons.article_outlined, onTap: () => _push(const NewsScreen())),
              _tool('Reels', bg: const Color(0xFF1F3F6E), icon: Icons.smart_display_outlined, onTap: widget.onOpenReels),
              _tool('Vestige Guide', bg: const Color(0xFF2E5A4A), icon: Icons.menu_book_outlined,
                  onTap: () => _push(const GuideScreen(category: 'Vestige Guide'))),
            ],
          ),
        ),
        // Product guide
        Padding(
          padding: const EdgeInsets.only(left: 16, top: 12),
          child: _sectionTitle('Product Guide'),
        ),
        SizedBox(
          height: 157,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            itemCount: guideCats.length,
            separatorBuilder: (_, __) => const SizedBox(width: 6),
            itemBuilder: (_, i) {
              final g = guideCats[i];
              return SizedBox(
                width: 104,
                child: ThumbCard(
                  title: g.name,
                  bg: g.bg,
                  photo: g.photo,
                  icon: g.icon,
                  play: true,
                  onTap: () => _push(GuideScreen(category: g.name)),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _tool(String name, {bool photo = false, Color bg = const Color(0xFFE9D9C3), required IconData icon, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: SizedBox(
        width: 150,
        child: ThumbCard(
          title: name,
          bg: bg,
          photo: photo,
          icon: photo ? null : icon,
          titleSize: 13,
          onTap: onTap,
          topLeft: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.94), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 16, color: AppColors.navy),
          ),
        ),
      ),
    );
  }

  Widget _categoryCard(Category c) {
    return GestureDetector(
      onTap: () => _push(ProductScreen(category: c.en)),
      child: Container(
        width: 104,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.line),
          boxShadow: softShadow(0.06),
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(
            child: Container(
              width: 76,
              height: 76,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  const BoxShadow(color: Color(0xFFE6E9EF), spreadRadius: 1),
                  BoxShadow(color: Colors.black.withOpacity(0.10), blurRadius: 10, offset: const Offset(0, 4)),
                ],
                image: const DecorationImage(image: AssetImage('assets/images/category.png'), fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.only(left: 2),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(c.en, maxLines: 1, style: body(12.5, weight: FontWeight.w700, height: 1.2)),
            ),
          ),
          const SizedBox(height: 3),
          Padding(
            padding: const EdgeInsets.only(left: 2),
            child: Text(c.te, maxLines: 1, softWrap: false, style: telugu(11, color: AppColors.muted, height: 1.3)),
          ),
        ]),
      ),
    );
  }
}
