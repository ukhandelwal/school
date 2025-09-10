import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:school/screens/maps_screen.dart';

class TripDetailScreen extends StatelessWidget {
  final String tripName;
  final String tripType;
  final int totalRiders;
  final String status;

  const TripDetailScreen({
    super.key,
    required this.tripName,
    required this.tripType,
    required this.totalRiders,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final colorPrimary = const Color(0xFF1565C0);
    final colorSecondary = const Color(0xFF00BFA6);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: Text(
          tripName,
          style: const TextStyle(
            color: Color(0xFF2D3748),
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF718096)),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          // Header Card
          _buildHeaderCard(),

          // Stops List
          Expanded(
            child: _buildStopsList(),
          ),

          // Start Trip Button
          _buildStartTripButton(),
        ],
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome and User Info
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue[50],
                ),
                child: const Icon(
                  Icons.person_outline,
                  size: 24,
                  color: Color(0xFF4299E1),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Welcome,',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF718096),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'John Doe',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2D3748),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Driver',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFF3182CE),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(height: 1, color: Color(0xFFE2E8F0)),
          const SizedBox(height: 16),

          // Trip Info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'All Trips',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D3748),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBF8FF),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  tripType,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: Color(0xFF3182CE),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Trip Details
          Row(
            children: [
              const Icon(Icons.people_outline, size: 16, color: Color(0xFF718096)),
              const SizedBox(width: 6),
              Text(
                'Total Riders: $totalRiders',
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF4A5568),
                ),
              ),
              const SizedBox(width: 16),
              const Icon(Icons.circle, size: 10, color: Colors.orange),
              const SizedBox(width: 6),
              Text(
                status,
                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF4A5568),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStopsList() {
    final List<Map<String, dynamic>> stops = [
      {
        'address': '123 Oak St',
        'time': '07:05 AM',
        'completed': 2,
        'total': 2,
        'isCompleted': true,
      },
      {
        'address': '456 Maple Ave',
        'time': '07:12 AM',
        'completed': 1,
        'total': 3,
        'isCompleted': false,
      },
      {
        'address': '789 Pine Ln',
        'time': '07:20 AM',
        'completed': 0,
        'total': 4,
        'isCompleted': false,
      },
      {
        'address': '321 Elm St',
        'time': '07:30 AM',
        'completed': 0,
        'total': 2,
        'isCompleted': false,
      },
      {
        'address': '654 Birch Rd',
        'time': '07:40 AM',
        'completed': 0,
        'total': 3,
        'isCompleted': false,
      },
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Stops Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 20, color: Color(0xFF4299E1)),
                const SizedBox(width: 8),
                const Text(
                  'Stops',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF2D3748),
                  ),
                ),
                const Spacer(),
                Text(
                  '${stops.where((stop) => stop['isCompleted'] == true).length}/${stops.length}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF718096),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1, color: Color(0xFFE2E8F0)),

          // Stops List
          Expanded(
            child: ListView.separated(
              itemCount: stops.length,
              separatorBuilder: (context, index) => const Divider(height: 1, color: Color(0xFFE2E8F0)),
              itemBuilder: (context, index) {
                final stop = stops[index];
                return _buildStopItem(stop, index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStopItem(Map<String, dynamic> stop, int index) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: stop['isCompleted']
              ? const Color(0xFF48BB78).withOpacity(0.1)
              : const Color(0xFFE2E8F0),
        ),
        child: stop['isCompleted']
            ? const Icon(Icons.check, color: Color(0xFF48BB78), size: 20)
            : Text(
          '${index + 1}',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF718096),
          ),
          textAlign: TextAlign.center,
        ),
      ),
      title: Text(
        stop['address'],
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: stop['isCompleted']
              ? const Color(0xFF48BB78)
              : const Color(0xFF2D3748),
          decoration: stop['isCompleted']
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),
      subtitle: Text(
        stop['time'],
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF718096),
        ),
      ),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: stop['isCompleted']
              ? const Color(0xFF48BB78).withOpacity(0.1)
              : const Color(0xFFEBF8FF),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          '${stop['completed']}/${stop['total']}',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: stop['isCompleted']
                ? const Color(0xFF48BB78)
                : const Color(0xFF3182CE),
          ),
        ),
      ),
      onTap: () {
        // if (!stop['isCompleted']) {
        //   Get.snackbar(
        //     'Stop Details',
        //     'Details for ${stop['address']}',
        //     snackPosition: SnackPosition.BOTTOM,
        //   );
        // }
      },
    );
  }

  Widget _buildStartTripButton() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            if(Get.isRegistered<MapController>()){
              Get.delete<MapController>();
            }
            Get.to(MapsScreen());
           },
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF4299E1),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            'Start Trip',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}