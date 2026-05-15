import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletController extends GetxController {
  late ScrollController scrollController;

  @override
  void onInit() {
    scrollController = ScrollController();
    super.onInit();
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void resetScrollPosition() {
    if (!scrollController.hasClients || scrollController.positions.length > 1 || scrollController.offset <= 0) {
      return;
    }

    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
