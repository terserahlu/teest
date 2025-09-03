import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StudentController extends GetxController {
  final Dio _dio = Dio(BaseOptions(baseUrl: "http://127.0.0.1:8000/api"));
  var isLoading = false.obs;
  var students = <Map<String, dynamic>>[].obs;

  Future<bool> StoreStudent(Map<String, dynamic> data) async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final response = await _dio.post(
        "/student",
        data: data,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );
      if (response.statusCode == 201) {
        return true;
      }
    } on DioException catch (e) {
      String msg = "Terjadi Kesalahan";
      final ed = e.response?.data;
      if (ed is String && ed.contains("<!DOCTYPE html>")) {
        msg = "Server mengembalikan HTML, Periksa Endpoint/Token";
      } else if (ed is Map && ed['message'] != null) {
        msg = ed['message'].toString();
      } else if (ed != null) {
        msg = ed.toString();
      } else {
        msg = e.message ?? msg;
      }
      if (msg.length > 200) msg = msg.substring(0, 200) + "...";
      return false;
    } finally {
      isLoading.value = false;
    }
    return false;
  }

  Future<void> fetchMyStudent() async {
    isLoading.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      final email = prefs.getString("email");

      if (email == null) {
        Get.snackbar("Error", "Email Not Found in Session");
        return;
      }
      final response = await _dio.get(
        "/students/email/$email",
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );

      if (response.statusCode == 200 && response.data["status"] == true) {
        final data = response.data["data"];
        students.value = [data];
      } else {
        students.value = [];
      }
    } on DioException catch (e) {
      Get.snackbar("Error", e.message ?? "Gagal mengambil data");
    } finally {
      isLoading.value = false;
    }
  }
}
