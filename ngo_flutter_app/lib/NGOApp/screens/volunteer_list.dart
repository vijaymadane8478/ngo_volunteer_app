import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ngo_flutter_app/NGOApp/controller/voluenteer_controller.dart';
import 'package:ngo_flutter_app/NGOApp/data/models/voluenteer_model.dart';

class VolunteerListScreen extends StatelessWidget {
  VolunteerListScreen({super.key});

  final controller = Get.find<VolunteerController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Volunteer List")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.volunteerList.isEmpty) {
          return const Center(child: Text("No volunteers found."));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: controller.volunteerList.length,
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final VolunteerModel volunteer = controller.volunteerList[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: Colors.blueAccent.withOpacity(
                    0.8,
                  ), // Light blue border
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    volunteer.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildInfoRow("Email", volunteer.email),
                  _buildInfoRow("Phone", volunteer.phone),
                  _buildInfoRow("City", volunteer.city),
                ],
              ),
            );
          },
        );
      }),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Text(
            "$label: ",
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.black87),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
