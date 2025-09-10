import 'package:get/get.dart';

class AdminDirectoryController extends GetxController {
  final isLoading = true.obs;
  final buses = <Map<String, dynamic>>[].obs;   // {id:'Bus-101', route:'North AM', driver:'J. Doe'}
  final drivers = <Map<String, dynamic>>[].obs; // {name:'John Doe', bus:'Bus-101', phone:'...'}
  final query = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  Future<void> _load() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 350));
    buses.assignAll([
      {'id': 'Bus-101', 'route': 'North Secondary AM', 'driver': 'John Doe'},
      {'id': 'Bus-103', 'route': 'West Elementary AM', 'driver': 'Priya K'},
      {'id': 'Bus-105', 'route': 'South Primary AM', 'driver': 'Arjun M'},
    ]);
    drivers.assignAll([
      {'name': 'John Doe', 'bus': 'Bus-101', 'phone': '+91-90000 00000'},
      {'name': 'Priya K', 'bus': 'Bus-103', 'phone': '+91-90000 00001'},
      {'name': 'Arjun M', 'bus': 'Bus-105', 'phone': '+91-90000 00002'},
    ]);
    isLoading.value = false;
  }
}
