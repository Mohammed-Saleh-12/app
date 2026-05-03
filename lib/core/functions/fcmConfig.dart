import 'package:app/core/services/services.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ringtone_player/flutter_ringtone_player.dart';
import 'package:get/get.dart';

requestPermissionNotification() async {
  NotificationSettings settings = await FirebaseMessaging.instance
      .requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
  if (settings.authorizationStatus == AuthorizationStatus.authorized) {
    print('تم منح الإذن من قبل المستخدم');
  }
}

MyServices myServices = Get.find();
//NotificationControllerImp controller = Get.put(NotificationControllerImp());

fcmConfig() {
  FirebaseMessaging.onMessage.listen((message) {
    print(message.notification!.title);
    print(message.notification!.body);
    FlutterRingtonePlayer().playNotification();
    myServices.sharedPreferences.setString(
      "verifyCode",
      message.notification!.body!,
    );
    // controller.addNotifications(
    //   message.notification!.title!,
    //   message.notification!.body!,
    // );
    Get.snackbar(
      message.notification!.title!,
      message.notification!.body!,
      duration: Duration(seconds: 15),
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
    );
  });
}
