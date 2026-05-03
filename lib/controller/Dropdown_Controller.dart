import 'package:get/get.dart';

class DropdownController extends GetxController {
  var selectedOption1 = ''.obs;
  var selectedOption2 = ''.obs;

  // الخيارات الثابتة لـ Dropdown الأول
  final List<String> options1 = [
    'No City',
    'Damascus',
    'Damascus Countryside',
    'Aleppo',
    'Homs',
    'Hamah',
    'Latakia',
    'Tartous',
    'Daraa',
    'Der alzoor',
    'Idlib',
  ];

  // خيارات Dropdown الثاني بناءً على الخيار المحدد في Dropdown الأول
  List<String> get options2 {
    switch (selectedOption1.value) {
      case 'Damascus':
        return [
          "Mazzeh",
          "Rukn al-Din",
          "Abu Rummaneh",
          "Al-Qassa'a",
          "Al-Midan",
        ];
      case 'Damascus Countryside':
        return [
          "Douma",
          "Harasta",
          "An-Nabk",
          "Al-Qutayfah",
          "Sayyidah Zaynab",
          'Daria',
        ];
      case 'Aleppo':
        return [
          "Al-Sulaymaniyah",
          "Al-Aziziyah",
          "Al-Midan",
          "Al-Sheikh Maqsoud",
          "Al-Sakhour",
        ];
      case 'Homs':
        return [
          "Al-Waer",
          "Al-Khaldiyah",
          "Bab Hood",
          "Bab al-Dreib",
          "Al-Hamra",
        ];
      case 'Hamah':
        return [
          "Masyaf",
          "As-Salamiyah",
          "Al-Mahattah",
          "Mahardah",
          "Al-Suqaylabiyah",
        ];
      case 'Latakia':
        return ["Al-Salibah", "Slunfeh", "Al-Shananah", "Al-Haffah", "Jableh"];
      case 'Tartous':
        return [
          "Al-Mina",
          "Al-Dahiyah",
          "Al-Qadimah",
          "Al-Rashid",
          "Al-Hurriyah",
        ];
      case 'Daraa':
        return [
          "Al-Mahattah",
          "Al-Karam",
          "Al-Tareeq",
          "Al-Midan",
          "Al-Sina'ah",
        ];
      case 'Der alzoor':
        return [
          "Al-Jamiliah",
          "Al-Huwaika",
          "Al-Urubah",
          "Al-Salihiyah",
          "Al-Thawrah",
        ];
      case 'Idlib':
        return ["Al-Madinah", "Ariha", "Saraqib", "Maarat al-Numan", "Harim"];
      default:
        return [];
    }
  }
}
