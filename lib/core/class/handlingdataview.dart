import 'package:app/core/class/StatusRequest.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class HandlingDataView extends StatelessWidget {
   Rx<StatusRequest> statusRequest=StatusRequest.loading.obs;
  final Widget widget;
   HandlingDataView({
    super.key,
    required this.statusRequest,
    required this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return statusRequest.value == StatusRequest.loading
        ? Center(child: Text("98".tr))
        // ? Center(child: Lottie.asset('assets/lottie/loading.json' , width: 250 , height: 250))
        : statusRequest.value == StatusRequest.offlinefailure
        ? Center(child: Text("Offline"))
        : statusRequest.value == StatusRequest.serverfailure
        ? Center(child: Text("Server Failure"))
        : statusRequest.value == StatusRequest.failure
        ? Center(child: Text("No Data"))
        : widget;
  }
}
