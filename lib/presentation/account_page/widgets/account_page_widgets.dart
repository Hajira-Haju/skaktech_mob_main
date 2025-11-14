import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../model/account_model.dart';
class AccountPageWidgets{
  static Widget buildSupportItem(SupportOption option) {
    return ListTile(
      leading: Icon(option.icon, color: const Color(0xFF005a96)),
      title: Text(
        option.title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          color: Color(0xFF333333),
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: Color(0xFF005a96)),
      onTap: () {
        Get.snackbar(
          option.title,
          '${option.title} support coming soon!',
          backgroundColor: const Color(0xFF92B9DA),
          colorText: Colors.white,
        );
      },
    );
  }
  static Widget buildProfileImage(String? imageUrl, bool isLoggedIn) {
    if (!isLoggedIn || imageUrl == null || imageUrl.isEmpty) {
      return const CircleAvatar(
        radius: 50,
        backgroundColor: Color(0xFF005a96),
        child: Icon(Icons.person, size: 50, color: Colors.white),
      );
    }

    return CircleAvatar(
      radius: 50,
      backgroundColor: Colors.grey.shade200,
      backgroundImage: NetworkImage(imageUrl),
      onBackgroundImageError: (_, __) {},
    );
  }
}