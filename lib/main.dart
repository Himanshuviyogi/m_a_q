import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:m_a_q/controllers/login_controller.dart';
import 'package:m_a_q/screen/activation_screen.dart';
import 'package:m_a_q/screen/dashboard/test_screen.dart';
import 'package:m_a_q/screen/incentive_screen.dart';
import 'package:m_a_q/screen/login_screen.dart';
import 'package:m_a_q/screen/product_information.dart';
import 'package:m_a_q/screen/profile_screen.dart';
import 'package:m_a_q/screen/referral_page.dart';
import 'package:m_a_q/screen/security_screen.dart';
import 'package:m_a_q/screen/signup_screen.dart';
import 'package:m_a_q/screen/splash_page.dart';
import 'package:m_a_q/screen/team_screen.dart';
import 'package:m_a_q/screen/withdraw_history_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'MAQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // This is the theme of your application.
        //
        // Try running your application with "flutter run". You'll see the
        // application has a blue toolbar. Then, without quitting the app, try
        // changing the primarySwatch below to Colors.green and then invoke
        // "hot reload" (press "r" in the console where you ran "flutter run",
        // or simply save your changes to "hot reload" in a Flutter IDE).
        // Notice that the counter didn't reset back to zero; the application
        // is not restarted.
        primarySwatch: Colors.blue,
      ),
      home: const LoginScreen(),

    );
  }
}

