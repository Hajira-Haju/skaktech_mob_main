import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'controller/splash_controller.dart';

class SplashScreen extends StatelessWidget {
   SplashScreen({super.key});
  final controller = Get.put(SplashController());
  @override
  Widget build(BuildContext context) {

    return   Scaffold(
      body: Center(
        child: Hero(
          tag: 'logo',
          child: Image.asset('assets/logo.png', width: 200.w),
        ),
      ),
    );
    
  }
}
