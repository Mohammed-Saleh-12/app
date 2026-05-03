import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController {
  static ThemeController get to => Get.find();

  var isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadTheme();
  }

  void toggleTheme() async {
    isDarkMode.value = !isDarkMode.value;
    await saveTheme(isDarkMode.value);
  }

  Future<void> saveTheme(bool isDark) async {
    SharedPreferences mode = await SharedPreferences.getInstance();
    await mode.setBool('isDarkMode', isDark);
  }

  Future<void> loadTheme() async {
    SharedPreferences mode = await SharedPreferences.getInstance();
    isDarkMode.value = mode.getBool('isDarkMode') ?? false;
  }
}
