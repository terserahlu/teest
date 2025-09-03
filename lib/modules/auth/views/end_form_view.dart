import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
// import 'package:pendaftaran_app/modules/auth/controller/auth_controller.dart';

class EndFormView extends StatelessWidget {
  const EndFormView({super.key});

  @override
  Widget build(BuildContext context) {
    // final AuthController authController = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("pendaftaran"),
        actions: [
          TextButton(
            onPressed: () async {
              // await authController.logout();
            },
            child: const Text(
              "logout",
              style: TextStyle(color: Colors.deepPurpleAccent),
            ),
          ),
        ],
      ),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(15),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black12, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "selamat data anda sudah terekam dan disimpan!",
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () {
                  Get.toNamed('/students');
                },
                child: const Text(
                  "jika ada perubahan data klik disini",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.blueAccent,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

