import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ContactController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  final isLoading = false.obs;

  Future<void> sendMessage() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;
    try {
      final response = await http.post(
        Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
        headers: {
          'origin': 'http://localhost',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "service_id": "service_ggv4ahp",
          "template_id": "template_kgn6ca3",
          "user_id": "BvQHBXKKRX-UGNAH5",
          "template_params": {
            "from_name": nameController.text,
            "from_email": emailController.text,
            "message": messageController.text,
          },
        }),
      );
      if (response.statusCode == 200) {
        _onSuccess();
      } else {
        throw Exception('Failed');
      }
    } catch (e) {
      _onError();
    } finally {
      isLoading.value = false;
    }
  }

  void _onSuccess() {
    nameController.clear();
    emailController.clear();
    messageController.clear();
    Get.snackbar(
      'Success 🎉',
      'Message sent successfully!',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      margin: EdgeInsets.all(16),
      duration: Duration(seconds: 3),
    );
  }

  void _onError() {
    Get.snackbar(
      'Error ❌',
      'Something went wrong. Please try again.',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.shade600,
      colorText: Colors.white,
      margin: EdgeInsets.all(16),
      duration: Duration(seconds: 3),
    );
  }
}
