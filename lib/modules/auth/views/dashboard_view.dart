import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:pendaftaran_app/layout/authenticated_layout.dart';
import 'package:pendaftaran_app/modules/auth/controller/Students_Controller.dart';
// import 'package:pendaftaran_app/modules/auth/controller/auth_controller.dart';
import 'package:pendaftaran_app/modules/auth/views/end_form_view.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    // final AuthController authController = Get.find<AuthController>();
    final StudentController studentController = Get.put(StudentController());

    final TextEditingController 
        namaC = TextEditingController(),
        nikC = TextEditingController(),
        kkC = TextEditingController(),
        tempatLahirC = TextEditingController(),
        tglLahirC = TextEditingController(),
        pendidikanC = TextEditingController(),
        sekolahC = TextEditingController(),
        kejuruanC = TextEditingController(),
        noHpC = TextEditingController(),
        emailC = TextEditingController(),
        aktivitasC = TextEditingController();
    String? jurusan;
    String? gender;
    String? status;
    return AuthenticatedLayout(
      appbar: AppBar(title: const Text("Form Pendaftaran"), actions: [
         
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField(
              decoration: const InputDecoration(labelText: "Pilih Jurusan"),
              items: [
                DropdownMenuItem(value: "1", child: Text("Operator Komputer")),
                DropdownMenuItem(value: "2", child: Text("Web Programming")),
                DropdownMenuItem(value: "3", child: Text("Bahasa China")),
                DropdownMenuItem(value: "4", child: Text("Jaringan Komputer")),
              ],
              onChanged: (val) => jurusan = val,
            ),
            TextFormField(
              controller: namaC,
              decoration: const InputDecoration(labelText: "Nama Lengkap"),
            ),
            TextFormField(
              controller: nikC,
              decoration: const InputDecoration(labelText: "Nik"),
            ),
            TextFormField(
              controller: kkC,
              decoration: const InputDecoration(labelText: "Kartu Keluarga (KK)"),
            ),
            DropdownButtonFormField(
              decoration: const InputDecoration(labelText: "Jenis Kelamin"),
              items: [
                DropdownMenuItem(value: "Laki-laki", child: Text("Laki-laki")),
                DropdownMenuItem(value: "Perempuan", child: Text("Perempuan")),
              ],
              onChanged: (val) => gender = val,
            ),
            TextFormField(
              controller: tempatLahirC,
              decoration: const InputDecoration(labelText: "Tempat lahir"),
            ),
            TextFormField(
              controller: tglLahirC,
              decoration: const InputDecoration(labelText: "Tanggal lahir"),
              keyboardType: TextInputType.datetime,
            ),
            TextFormField(
              controller: pendidikanC,
              decoration: const InputDecoration(
                labelText: "Pendidikan Terakhir",
              ),
            ),
            TextFormField(
              controller: sekolahC,
              decoration: const InputDecoration(labelText: "Nama Sekolah"),
            ),
            TextFormField(
              controller: kejuruanC,
              decoration: const InputDecoration(labelText: "Kejuruan"),
            ),
            TextFormField(
              controller: noHpC,
              decoration: const InputDecoration(labelText: "No Hp"),
              keyboardType: TextInputType.phone,
            ),
            TextFormField(
              controller: emailC,
              decoration: const InputDecoration(labelText: "Email"),
              keyboardType: TextInputType.emailAddress,
            ),
            TextFormField(
              controller: aktivitasC,
              decoration: const InputDecoration(
                labelText: "Aktivitas saat ini",
              ),
            ),
            DropdownButtonFormField(
              decoration: const InputDecoration(labelText: "Status"),
              items: [
                DropdownMenuItem(value: "daftar", child: Text("Daftar")),
                DropdownMenuItem(value: "lolos", child: Text("Lolos")),
                DropdownMenuItem(
                  value: "tidak lolos",
                  child: Text("Tidak lolos"),
                ),
              ],
              onChanged: (val) => status = val,
            ),
            const SizedBox(height: 20),
            Obx( ()=>
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: studentController.isLoading.value
                      ? null
                      : () async {
                          final data = {
                            'id_majore': jurusan,
                            'nama_lengkap': namaC.text,
                            'nik': nikC.text,
                            'kartu_keluarga': kkC.text,
                            'jenis_kelamin': gender,
                            'tempat_lahir': tempatLahirC.text,
                            'tanggal_lahir': tglLahirC.text,
                            'pendidikan_terakhir': pendidikanC.text,
                            'nama_sekolah': sekolahC.text,
                            'kejuruan': kejuruanC.text,
                            'nomor_hp': noHpC.text,
                            'email': emailC.text,
                            'aktivitas_saat_ini': aktivitasC.text,
                            'status': status,
                          };
                          final ok = await studentController.StoreStudent(data);
                          if (ok){
                            Get.offAll(() => const EndFormView());
                          }
                        },
                        child: studentController.isLoading.value? const CircularProgressIndicator(color: Colors.deepPurpleAccent,) : const Text("kirim")
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
