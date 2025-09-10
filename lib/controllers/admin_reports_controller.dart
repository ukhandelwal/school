import 'package:get/get.dart';

class AdminReportsController extends GetxController {
  final isLoading = true.obs;
  final monthTrips = 24.obs;
  final hoursDriven = 38.5.obs;
  final incidents = 4.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 320));
    isLoading.value = false;
  }
}
