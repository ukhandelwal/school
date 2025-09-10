import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import '../models/trip.dart';
import '../screens/trip_detail_screen.dart';
import '../screens/inspection_screen.dart';

class TripController extends GetxController {
  var userName = 'John Doe'.obs;
  var userRole = 'Driver'.obs;
  var isLoading = false.obs;

  var trips = <Trip>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadTrips();
  }

  void loadTrips() {
    isLoading.value = true;

    // Simulate API call delay
    Future.delayed(const Duration(seconds: 1), () {
      trips.assignAll([
        Trip(
          id: '1',
          title: 'Morning Route - Eagle',
          type: 'Primary',
          time: DateTime(
            DateTime.now().year,
            DateTime.now().month,
            DateTime.now().day,
            7,
            0,
          ),
          stops: 25,
          icon: '☀️',
          color: const Color(0xFFFF9F43),
        ),
        Trip(
          id: '2',
          title: 'Afternoon Route - Eagle',
          type: 'Primary',
          time: DateTime(
            DateTime.now().year,
            DateTime.now().month,
            DateTime.now().day,
            15,
            30,
          ),
          stops: 23,
          icon: '🌤️',
          color: const Color(0xFF4ECDC4),
        ),
      ]);
      isLoading.value = false;
    });
  }

  void startInspection() {
    Get.to(() => InspectionScreen());
  }

  void viewTripDetails(Trip trip) {
    Get.to(
      () => TripDetailScreen(
        tripName: trip.title,
        tripType: trip.type,
        totalRiders: trip.stops,
        status: 'Not Started',
      ),
    );
  }
}
