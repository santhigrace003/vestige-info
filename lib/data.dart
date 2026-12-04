import 'package:flutter/material.dart';

const apDistricts = [
  'శ్రీకాకుళం', 'విజయనగరం', 'పార్వతీపురం మన్యం', 'అల్లూరి సీతారామరాజు', 'విశాఖపట్నం', 'అనకాపల్లి',
  'కాకినాడ', 'డా. బి.ఆర్. అంబేద్కర్ కోనసీమ', 'తూర్పు గోదావరి', 'పశ్చిమ గోదావరి', 'ఏలూరు', 'కృష్ణా',
  'ఎన్టీఆర్', 'గుంటూరు', 'బాపట్ల', 'పల్నాడు', 'ప్రకాశం', 'శ్రీ పొట్టి శ్రీరాములు నెల్లూరు', 'కర్నూలు',
  'నంద్యాల', 'అనంతపురం', 'శ్రీ సత్యసాయి', 'వైఎస్ఆర్ కడప', 'అన్నమయ్య', 'చిత్తూరు', 'తిరుపతి',
];

const tgDistricts = [
  'ఆదిలాబాద్', 'కొమురం భీమ్ ఆసిఫాబాద్', 'మంచిర్యాల', 'నిర్మల్', 'నిజామాబాద్', 'జగిత్యాల', 'పెద్దపల్లి',
  'జయశంకర్ భూపాలపల్లి', 'కరీంనగర్', 'రాజన్న సిరిసిల్ల', 'కామారెడ్డి', 'సంగారెడ్డి', 'మెదక్', 'సిద్దిపేట',
  'జనగామ', 'హనుమకొండ', 'వరంగల్', 'ములుగు', 'భద్రాద్రి కొత్తగూడెం', 'ఖమ్మం', 'మహబూబాబాద్', 'సూర్యాపేట',
  'నల్గొండ', 'యాదాద్రి భువనగిరి', 'మేడ్చల్ మల్కాజిగిరి', 'హైదరాబాద్', 'రంగారెడ్డి', 'వికారాబాద్',
  'మహబూబ్‌నగర్', 'నారాయణపేట', 'జోగులాంబ గద్వాల', 'వనపర్తి', 'నాగర్‌కర్నూల్',
];

class Category {
  final String en, te;
  const Category(this.en, this.te);
}

const categories = [
  Category('Home Care', 'హోమ్ కేర్'),
  Category('Personal Care', 'పర్సనల్ కేర్'),
  Category('Health Care', 'హెల్త్ కేర్'),
  Category('Skin Care', 'స్కిన్ కేర్'),
];

class GuideCat {
  final String name;
  final Color bg;
  final bool photo;
  final IconData? icon;
  const GuideCat(this.name, this.bg, {this.photo = false, this.icon});
}

const guideCats = [
  GuideCat('Health Care', Color(0xFFE9D9C3), photo: true),
  GuideCat('Home Care', Color(0xFF1F3F6E), icon: Icons.home_outlined),
  GuideCat('Beauty Care', Color(0xFF7A4752), icon: Icons.water_drop_outlined),
  GuideCat('Agri Care', Color(0xFF3E6B35), icon: Icons.eco_outlined),
];

const thumbColors = [
  Color(0xFFE9D9C3), Color(0xFF1F3F6E), Color(0xFF2E5A4A), Color(0xFF8C6A3B), Color(0xFF7A4752), Color(0xFF3B4253),
];
