import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

class InspectionScreen extends StatefulWidget {
  const InspectionScreen({super.key});

  @override
  State<InspectionScreen> createState() => _InspectionScreenState();
}

class _InspectionScreenState extends State<InspectionScreen> {
  final Map<String, dynamic> _exteriorChecks = {
    'Tires': {'status': null, 'image': null},
    'Lights': {'status': null, 'image': null},
    'Mirrors': {'status': null, 'image': null},
    'Windshield': {'status': null, 'image': null},
    'Body Damage': {'status': null, 'image': null},
  };

  final Map<String, dynamic> _interiorChecks = {
    'Seats & Belts': {'status': null, 'image': null},
    'First Aid Kit': {'status': null, 'image': null},
    'Emergency Exit': {'status': null, 'image': null},
    'Cleanliness': {'status': null, 'image': null},
  };

  final ImagePicker _picker = ImagePicker();

  bool _isAllChecksComplete() {
    return _exteriorChecks.values.every((value) => value['status'] != null) &&
        _interiorChecks.values.every((value) => value['status'] != null);
  }

  String _getCompletionText() {
    final total = _exteriorChecks.length + _interiorChecks.length;
    final completed =
        _exteriorChecks.values.where((v) => v['status'] != null).length +
            _interiorChecks.values.where((v) => v['status'] != null).length;

    return '$completed/$total Completed';
  }

  Future<void> _captureImage(String section, String item) async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 70,
      );

      if (image != null) {
        setState(() {
          if (section == 'exterior') {
            _exteriorChecks[item] = {
              'status': false,
              'image': File(image.path)
            };
          } else {
            _interiorChecks[item] = {
              'status': false,
              'image': File(image.path)
            };
          }
        });
      }
    } catch (e) {
      print(e);
      Get.snackbar(
        'Error',
        'Failed to capture image: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red[100],
        colorText: Colors.black,
      );
    }
  }

  void _submitInspection() {
    if (!_isAllChecksComplete()) {
      Get.snackbar(
        'Incomplete Inspection',
        'Please complete all checks before submitting',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange[100],
        colorText: Colors.black,
      );
      return;
    }

    // // Check if any item failed
    // final hasFailures =
    //     _exteriorChecks.values.any((value) => value['status'] == false) ||
    //         _interiorChecks.values.any((value) => value['status'] == false);

    // if (hasFailures) {
    //   Get.dialog(
    //     AlertDialog(
    //       title: const Text('Inspection Issues Found'),
    //       content: const Text(
    //         'Some items failed inspection. Please address the issues before starting your trip.',
    //       ),
    //       actions: [
    //         TextButton(onPressed: () => Get.back(), child: const Text('OK')),
    //       ],
    //     ),
    //   );
    // } else {
      Get.back();
      Get.snackbar(
        '✅ Inspection Submitted',
        'Vehicle inspection completed successfully!',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF48BB78),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
      );
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'Inspection',
          style: TextStyle(
            color: Color(0xFF2D3748),
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 24),
              // Header with progress
              _buildHeader(),
              const SizedBox(height: 24),

              // Progress indicator
              _buildProgressBar(),
              const SizedBox(height: 8),

              // Completion text
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  _getCompletionText(),
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF718096),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Exterior Section
              _buildSectionHeader('🚗 Exterior', Icons.car_repair),
              const SizedBox(height: 16),
              ..._exteriorChecks.keys
                  .map(
                    (item) => _buildInspectionItem(
                  item,
                  _exteriorChecks,
                      (value) {
                    if (value == true) {
                      setState(() {
                        _exteriorChecks[item] = {'status': true, 'image': null};
                      });
                    } else {
                      // For failed items, we'll handle the image capture in the button
                      // The status will be set after image capture
                    }
                  },
                  'exterior',
                ),
              )
                  .toList(),

              const SizedBox(height: 24),

              // Interior Section
              _buildSectionHeader(
                '🚌 Interior',
                Icons.airline_seat_recline_normal,
              ),
              const SizedBox(height: 16),
              ..._interiorChecks.keys
                  .map(
                    (item) => _buildInspectionItem(
                  item,
                  _interiorChecks,
                      (value) {
                    if (value == true) {
                      setState(() {
                        _interiorChecks[item] = {'status': true, 'image': null};
                      });
                    }
                    // For failed items, we'll handle the image capture in the button
                  },
                  'interior',
                ),
              )
                  .toList(),

              const SizedBox(height: 32),

              // Action Buttons
              _buildActionButtons(),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Row(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Color(0xFFEBF8FF),
          child: Icon(Icons.checklist_rtl, color: Color(0xFF3182CE), size: 30),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Vehicle Inspection',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2D3748),
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Bus-101 • Eagle Route',
                style: TextStyle(fontSize: 14, color: Color(0xFF718096)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar() {
    final total = _exteriorChecks.length + _interiorChecks.length;
    final completed =
        _exteriorChecks.values.where((v) => v['status'] != null).length +
            _interiorChecks.values.where((v) => v['status'] != null).length;
    final progress = completed / total;

    return LinearProgressIndicator(
      value: progress,
      backgroundColor: const Color(0xFFE2E8F0),
      valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4299E1)),
      minHeight: 8,
      borderRadius: BorderRadius.circular(4),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF4299E1), size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2D3748),
          ),
        ),
      ],
    );
  }

  Widget _buildInspectionItem(
      String title,
      Map<String, dynamic> checks,
      Function(bool?) onChanged,
      String section,
      ) {
    final currentStatus = checks[title]['status'];
    final hasImage = checks[title]['image'] != null;
    final icon = _getIconForCheckItem(title);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: currentStatus == null
            ? const Color(0xFFF7FAFC)
            : currentStatus == true
            ? const Color(0xFFF0FFF4).withOpacity(0.6)
            : const Color(0xFFFFF5F5).withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: currentStatus == null
              ? const Color(0xFFE2E8F0)
              : currentStatus == true
              ? const Color(0xFF48BB78).withOpacity(0.3)
              : const Color(0xFFF56565).withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF718096), size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color(0xFF4A5568),
                      fontWeight: FontWeight.w500,
                      decoration: currentStatus == false
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Pass Button
                GestureDetector(
                  onTap: () => onChanged(true),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: currentStatus == true
                          ? const Color(0xFF48BB78)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: currentStatus == true
                            ? const Color(0xFF48BB78)
                            : const Color(0xFFE2E8F0),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      'Pass',
                      style: TextStyle(
                        color: currentStatus == true
                            ? Colors.white
                            : const Color(0xFF48BB78),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // Fail Button
                GestureDetector(
                  onTap: () => _captureImage(section, title),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: currentStatus == false
                          ? const Color(0xFFF56565)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: currentStatus == false
                            ? const Color(0xFFF56565)
                            : const Color(0xFFE2E8F0),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      'Fail',
                      style: TextStyle(
                        color: currentStatus == false
                            ? Colors.white
                            : const Color(0xFFF56565),
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Show image preview if available
            if (hasImage)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: DecorationImage(
                          image: FileImage(checks[title]['image']),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Photo captured',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.cancel, color: Colors.red),
                      onPressed: () {
                        setState(() {
                          checks[title] = {'status': null, 'image': null};
                        });
                      },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForCheckItem(String title) {
    switch (title) {
      case 'Tires':
        return Icons.settings;
      case 'Lights':
        return Icons.lightbulb_outline;
      case 'Mirrors':
      case 'Windshield':
        return Icons.visibility;
      case 'Body Damage':
        return Icons.handyman;
      case 'Seats & Belts':
        return Icons.airline_seat_recline_normal;
      case 'First Aid Kit':
        return Icons.medical_services;
      case 'Emergency Exit':
        return Icons.emergency;
      case 'Cleanliness':
        return Icons.clean_hands;
      default:
        return Icons.check_circle_outline;
    }
  }

  Widget _buildActionButtons() {
    final isComplete = _isAllChecksComplete();

    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Get.back(),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              side: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            child: const Text(
              'Cancel',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Color(0xFF718096),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: isComplete ? _submitInspection : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: isComplete
                  ? const Color(0xFF4299E1)
                  : const Color(0xFF4299E1).withOpacity(0.5),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Submit Inspection',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}