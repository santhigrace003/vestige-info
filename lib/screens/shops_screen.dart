import 'package:flutter/material.dart';
import '../theme.dart';
import '../data.dart';

class ShopsScreen extends StatefulWidget {
  const ShopsScreen({super.key});
  @override
  State<ShopsScreen> createState() => _ShopsScreenState();
}

class _ShopsScreenState extends State<ShopsScreen> {
  int state = 0;
  String? district;

  @override
  Widget build(BuildContext context) {
    final list = state == 0 ? apDistricts : tgDistricts;
    final dist = (district != null && list.contains(district)) ? district! : list.first;
    final top = MediaQuery.of(context).padding.top;
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        physics: const BouncingScrollPhysics(),
        children: [
          Container(
            padding: EdgeInsets.fromLTRB(4, top + 8, 16, 22),
            decoration: const BoxDecoration(color: AppColors.navy, borderRadius: BorderRadius.vertical(bottom: Radius.circular(22))),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const BackTitleBar(title: 'Vestige Shops', color: Colors.white),
              Padding(
                padding: const EdgeInsets.only(left: 48),
                child: Text('జిల్లా వారీగా దగ్గరలోని షాప్స్', style: telugu(12, color: const Color(0xFFC9D6EA))),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(16)),
                  child: Row(children: [
                    _stateBtn(0, 'ఆంధ్రప్రదేశ్'),
                    const SizedBox(width: 6),
                    _stateBtn(1, 'తెలంగాణ'),
                  ]),
                ),
              ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('జిల్లా ఎంచుకోండి (${list.length} జిల్లాలు)', style: telugu(13, color: const Color(0xFF4B5565), weight: FontWeight.w600)),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE3E7EE)),
                  boxShadow: softShadow(0.05),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: dist,
                    isExpanded: true,
                    borderRadius: BorderRadius.circular(14),
                    menuMaxHeight: 420,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.navy),
                    items: list.map((d) => DropdownMenuItem(value: d, child: Text(d, style: telugu(15, weight: FontWeight.w600)))).toList(),
                    onChanged: (v) => setState(() => district = v),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('$dist లో షాప్స్', style: telugu(17, weight: FontWeight.w700)),
              const SizedBox(height: 10),
              ...List.generate(4, (i) => _shopCard('[Shop name ${i + 1}]', dist)),
              const SizedBox(height: 20),
            ]),
          ),
        ],
      ),
    );
  }

  Widget _stateBtn(int i, String label) {
    final on = state == i;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() {
          state = i;
          district = null;
        }),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: on ? Colors.white : Colors.transparent, borderRadius: BorderRadius.circular(12)),
          child: Text(label, style: telugu(15, color: on ? AppColors.navy : Colors.white, weight: FontWeight.w700, height: 1.2)),
        ),
      ),
    );
  }

  Widget _shopCard(String name, String dist) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.line),
        boxShadow: softShadow(0.06),
      ),
      child: Column(children: [
        Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(color: const Color(0xFFFDF3E1), borderRadius: BorderRadius.circular(14)),
            child: const Icon(Icons.storefront_outlined, color: Color(0xFFA16A0B)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: body(15, weight: FontWeight.w700)),
              Text('[Address], $dist', style: telugu(13, color: AppColors.muted)),
            ]),
          ),
        ]),
        const SizedBox(height: 10),
        Row(children: [
          Expanded(
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(44),
                side: const BorderSide(color: AppColors.navy),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {},
              icon: const Icon(Icons.call_outlined, size: 18, color: AppColors.navy),
              label: Text('Call', style: body(14, color: AppColors.navy, weight: FontWeight.w700)),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.navy,
                minimumSize: const Size.fromHeight(44),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {},
              icon: const Icon(Icons.location_on_outlined, size: 18, color: Colors.white),
              label: Text('Map', style: body(14, color: Colors.white, weight: FontWeight.w700)),
            ),
          ),
        ]),
      ]),
    );
  }
}
