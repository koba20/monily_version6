import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart' show EdgeInsetsExtension;
import 'package:get/get.dart';
import 'package:rovvo/src/modules/dashboard/profile/manage_devices/controller/manage_devices.controller.dart';
import 'package:rovvo/src/presentation/resources/res.dart';
import 'package:rovvo/src/presentation/widgets.dart';

class ManageDevicesUi extends StatefulWidget {
  const ManageDevicesUi({super.key});

  @override
  State<ManageDevicesUi> createState() => _ManageDevicesUiState();
}

class _ManageDevicesUiState extends State<ManageDevicesUi> {
  late ManageDevicesController controller;

  @override
  void initState() {
    controller = Get.put(ManageDevicesController());
    super.initState();
  }

  @override
  void dispose() {
    Get.delete<ManageDevicesController>(force: true);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWithBackwardsCompatibility(),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics(),
          ),
          padding: AppStyles.pagePadding.r,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Gap(24),
              PageHeaderUi(
                title: 'Devices & Sessions',
              ),
              Gap(32),
              // TODO(dev): Add device list and session management UI
            ],
          ),
        ),
      ),
    );
  }
}
