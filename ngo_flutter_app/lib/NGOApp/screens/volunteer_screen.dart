import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ngo_flutter_app/NGOApp/controller/voluenteer_controller.dart';
import 'package:ngo_flutter_app/NGOApp/screens/volunteer_list.dart';

import 'package:ngo_flutter_app/NGOApp/widgets/custom_texf_field.dart';

class VolunteerScreen extends StatelessWidget {
  final VolunteerController controller = Get.put(VolunteerController());

  VolunteerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Become a Volunteer"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: controller.formKey, // moved to controller
          child: Column(
            children: [
              CustomTextField(
                controller: controller.nameController,
                label: "Name",
                hintText: "Enter your full name",
                validator:
                    (value) => value!.isEmpty ? "Name is required" : null,
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.emailController,
                label: "Email",
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  }
                  // Simple regex to check basic email structure
                  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w]{2,4}$');
                  if (!emailRegex.hasMatch(value)) {
                    return "Enter a valid email";
                  }
                  return null;
                },

                hintText: "Enter your email",
              ),
              const SizedBox(height: 16),
              CustomTextField(
                controller: controller.phoneController,
                label: "Phone Number",
                hintText: "Enter your phone number",
                keyboardType: TextInputType.phone,
                validator:
                    (value) =>
                        value!.isEmpty ? "Phone number is required" : null,
              ),
              const SizedBox(height: 24),

              CustomTextField(
                controller: controller.cityController,
                label: "City",
                hintText: "Enter your city",
                keyboardType: TextInputType.text,
                validator:
                    (value) => value!.isEmpty ? "City is required" : null,
              ),
              const SizedBox(height: 24),

              //SUBMIT
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  //GET LIST BUTTON
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Get.to(() => VolunteerListScreen());
                        ; // Your Get List function
                      },
                      icon: const Icon(Icons.list_alt),
                      label: const Text("View List"),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.deepPurple,
                        side: const BorderSide(
                          color: Colors.deepPurple,
                          width: 2,
                        ),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16), // space between buttons
                  //SUBMIT BUTTON
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final success = await controller.submitVolunteer();
                        if (success) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Thank you for volunteering!"),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.send),
                      label: const Text("Submit"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        elevation: 6,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
