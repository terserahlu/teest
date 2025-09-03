import 'package:flutter/material.dart';
import 'package:pendaftaran_app/layout/app_main_layout.dart';
import 'package:get/get.dart';
import 'package:pendaftaran_app/modules/auth/controller/auth_controller.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
    final TextEditingController emailC = TextEditingController();
    final TextEditingController passC = TextEditingController();
    return AppMainLayout(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.blueAccent.shade100,
                child: const Icon(
                  Icons.show_chart,
                  size: 50,
                  color: Colors.deepPurpleAccent,
                ),
              ),
              const Text(
                'Welcome Back',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              TextField(
                controller: emailC,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.email_outlined),
                  hintText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: passC,
                obscureText: true,
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.lock_outline),
                  hintText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                    onPressed:authController.isLoading.value
                      ? null
                      : () {
                          authController.login(emailC.text.trim(), passC.text.trim());
                        },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child:authController.isLoading.value ? const CircularProgressIndicator(color: Colors.deepPurpleAccent,): const Text('Login', style: TextStyle(fontSize: 20),),
                ),
              ),
              // const SizedBox(height: 25),
              // Obx(
              //   () => ElevatedButton(
              //     onPressed: authController.isLoading.value
              //         ? null
              //         : () {
              //             authController.login(emailC.text.trim(), passC.text.trim());
              //           },
              //     child: authController.isLoading.value ? const CircularProgressIndicator(color: Colors.deepPurpleAccent,): const Text('Login'),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
