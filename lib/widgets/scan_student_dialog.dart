import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScanStudentDialog extends StatelessWidget {
  final String eta;

  const ScanStudentDialog({super.key, required this.eta});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              const SizedBox(height: 20),

              // Camera View
              _buildCameraView(),
              const SizedBox(height: 20),

              // Instructions
              _buildInstructions(),
              const SizedBox(height: 20),

              // Manual Entry Option
              _buildManualEntry(),
              const SizedBox(height: 24),

              // Action Buttons
              _buildActionButtons(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return const Row(
      children: [
        Icon(Icons.qr_code_scanner, color: Color(0xFF4299E1), size: 24),
        SizedBox(width: 12),
        Text(
          'Scan Student ID',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2D3748),
          ),
        ),
      ],
    );
  }

  Widget _buildCameraView() {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Color(0xFFFAF8F8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: Icon(
              Icons.camera_alt,
              size: 50,
              color: Colors.grey[400],
            ),
          ),
          Text('Camera View',style: TextStyle(color: Colors.grey[400]),)
        ],
      ),
    );
  }

  Widget _buildInstructions() {
    return Center(
      child: const Text(
        'Align QR code within the frame',
        style: TextStyle(
          fontSize: 14,
          color: Color(0xFF718096),
          fontWeight: FontWeight.w500,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildManualEntry() {
    final TextEditingController studentIdController = TextEditingController();
    final FocusNode studentIdFocusNode = FocusNode();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        const Text(
          'Or enter Student ID manually',
          style: TextStyle(
            fontSize: 14,
            color: Color(0xFF718096),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: studentIdController,
          focusNode: studentIdFocusNode,
          decoration: InputDecoration(
            hintText: 'Enter Student ID...',
            hintStyle: const TextStyle(color: Color(0xFFA0AEC0)),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF4299E1)),
            ),
            filled: true,
            fillColor: const Color(0xFFF7FAFC),
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            suffixIcon: studentIdController.text.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.clear, size: 20, color: Color(0xFF718096)),
              onPressed: () {
                studentIdController.clear();
              },
            )
                : null,
          ),
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xFF2D3748),
          ),
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (value) {
            _validateAndSubmitStudentId(value);
          },
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter Student ID';
            }
            if (value.length < 6) {
              return 'Student ID must be at least 6 digits';
            }
            if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
              return 'Student ID must contain only numbers';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              if (studentIdController.text.isNotEmpty) {
                _validateAndSubmitStudentId(studentIdController.text);
              } else {
                studentIdFocusNode.requestFocus();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4299E1),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text(
              'Verify Student ID',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _validateAndSubmitStudentId(String studentId) {
    // Validate student ID format
    if (studentId.length < 6) {
      Get.snackbar(
        'Invalid ID',
        'Student ID must be at least 6 digits',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange[100],
        colorText: Colors.black,
      );
      return;
    }

    if (!RegExp(r'^[0-9]+$').hasMatch(studentId)) {
      Get.snackbar(
        'Invalid ID',
        'Student ID must contain only numbers',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange[100],
        colorText: Colors.black,
      );
      return;
    }

    // Simulate verification process
    Get.back();
    Get.snackbar(
      'Boarding Confirmed',
      'Student ID: $studentId verified successfully',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green[100],
      colorText: Colors.black,
      duration: const Duration(seconds: 3),
    );
  }

  Widget _buildActionButtons() {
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
            onPressed: () {
              // Simulate successful scan
              Get.back();
              Get.snackbar(
                'Boarding Confirmed',
                'Student boarding has been confirmed',
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: Colors.green[100],
                colorText: Colors.black,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4299E1),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Confirm Boarding',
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

  Widget _buildETAInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.access_time, size: 16, color: Color(0xFF718096)),
          const SizedBox(width: 8),
          Text(
            'ETA: $eta',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF4A5568),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}