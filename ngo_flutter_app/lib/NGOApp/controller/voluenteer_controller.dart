import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ngo_flutter_app/NGOApp/data/models/voluenteer_model.dart';
import 'package:ngo_flutter_app/NGOApp/data/services/voluenteer_servives.dart';

class VolunteerController extends GetxController {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final cityController = TextEditingController();

  final formKey = GlobalKey<FormState>();
  final isLoading = false.obs;
  final volunteerList = <VolunteerModel>[].obs; // Observable list

  final volunteerService = VolunteerService();

  @override
  void onInit() {
    super.onInit();
    fetchVolunteers(); // Prefetch data
  }

  Future<void> fetchVolunteers() async {
    try {
      isLoading.value = true;
      final list = await volunteerService.fetchVolunteers();
      volunteerList.assignAll(list);
    } catch (e) {
      print("Error fetching volunteers: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> submitVolunteer() async {
    if (!formKey.currentState!.validate()) return false;

    try {
      final newVolunteer = VolunteerModel(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        phone: phoneController.text.trim(),
        city: cityController.text.trim(),
        createdAt: DateTime.now(),
      );
      await volunteerService.addVolunteer(newVolunteer);
      clearForm();
      fetchVolunteers(); // Refresh list after adding
      return true;
    } catch (e) {
      print("Error submitting form: $e");
      return false;
    }
  }

  void clearForm() {
    nameController.clear();
    emailController.clear();
    phoneController.clear();
    cityController.clear();
  }
}
