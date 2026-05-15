import 'package:flutter/material.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

enum UiStatusEnum {
  info, //blue
  neutral, //grey
  warning, //orange
  success, //green
  brand, //brand color
  error, //red
  gold, //yellow
}

extension UiStatusEnumX on UiStatusEnum {
  Color textColor(BuildContext context) => switch (this) {
    UiStatusEnum.brand => context.contentBrand,
    UiStatusEnum.error => context.contentNegativeBold,
    UiStatusEnum.info => context.utilityBlue700,
    UiStatusEnum.neutral => context.contentPrimary,
    UiStatusEnum.success => context.contentPositiveBold,
    UiStatusEnum.warning => context.utilityOrange800,
    UiStatusEnum.gold => context.utilityYellow700,
  };

  Color bgColor(BuildContext context) => switch (this) {
    UiStatusEnum.brand => context.utilityBrand50,
    UiStatusEnum.error => context.utilityRed50,
    UiStatusEnum.info => context.utilityBlue50,
    UiStatusEnum.neutral => context.utilityGray50,
    UiStatusEnum.success => context.utilityGreen50,
    UiStatusEnum.warning => context.utilityOrange50,
    UiStatusEnum.gold => context.utilityYellow100,
  };

  Color iconColor(BuildContext context) => switch (this) {
    UiStatusEnum.brand => context.utilityBrand500,
    UiStatusEnum.error => context.utilityRed500,
    UiStatusEnum.info => context.utilityBlue500,
    UiStatusEnum.neutral => context.utilityGray700,
    UiStatusEnum.success => context.utilityGreen500,
    UiStatusEnum.warning => context.utilityOrange500,
    UiStatusEnum.gold => context.utilityYellow500,
  };

  Color borderColor(BuildContext context) => switch (this) {
    UiStatusEnum.brand => context.utilityBrand200,
    UiStatusEnum.error => context.utilityRed200,
    UiStatusEnum.info => context.utilityBlue200,
    UiStatusEnum.neutral => context.utilityGray300,
    UiStatusEnum.success => context.utilityGreen200,
    UiStatusEnum.warning => context.utilityOrange200,
    UiStatusEnum.gold => context.utilityYellow200,
  };
}
