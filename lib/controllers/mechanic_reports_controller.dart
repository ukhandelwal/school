import 'package:get/get.dart';

class MechanicReportsController extends GetxController {
  final isLoading = true.obs;
  final completedThisWeek = 8.obs;
  final avgResolutionHrs = 5.4.obs;
  final highPriorityOpen = 2.obs;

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
