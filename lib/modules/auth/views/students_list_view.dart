import 'package:flutter/material.dart';
import 'package:pendaftaran_app/modules/auth/controller/Students_Controller.dart';
import 'package:get/get.dart';

class StudentsListView extends StatelessWidget {
  const StudentsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final StudentController studentController = Get.put(StudentController());
    return Scaffold(
      appBar: AppBar(title: const Text("Data Pendaftaran Saya")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed('/profile');
        },
        child: const Icon(Icons.add),
      ),
      body: Obx(() {
        if (studentController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (studentController.students.isEmpty) {
          return const Center(child: Text("Belum ada data pendaftaran"));
        }
        return ListView.builder(
          itemCount: studentController.students.length,
          itemBuilder: (BuildContext context, int index) {
            final s = studentController.students[index];
            return ListTile(
              title: Text(s["nama_lengkap"] ?? ""),
              subtitle: Text("jurusan"),
            );
          },
        );
      }),
    );
  }
}
