import 'package:flutter/foundation.dart' show immutable;
import 'package:rovvo/src/domain/extensions/string.extensions.dart';
import 'package:rovvo/src/domain/utilities/typedefs.dart' show JSON;

@immutable
class AcceptableValue {
  const AcceptableValue({
    this.value,
    this.displayName,
    this.extra,
    this.logo,
  });

  const AcceptableValue.empty({
    this.value = '',
    this.displayName = '',
    this.extra = '',
    this.logo = '',
  });

  factory AcceptableValue.fromJson(JSON json) => AcceptableValue(
    value: json['value']?.toString(),
    displayName: (json['displayName'] as String?)?.trimExtraSpace,
    extra: json['extra'] as String?,
    logo: json['logo'] as String? ?? json['icon'] as String?,
  );

  factory AcceptableValue.fromValue({
    required String value,
    dynamic extra,
    String? logo,
  }) => AcceptableValue(
    value: value,
    displayName: value.trimExtraSpace,
    extra: extra,
    logo: logo,
  );

  JSON toJson() => {
    'value': value,
    'displayName': displayName,
    'extra': extra,
    'logo': logo,
  };

  final String? value;
  final String? displayName;
  final dynamic extra;
  final String? logo;

  bool get isEmpty => (value?.isEmpty ?? true) && (displayName?.isEmpty ?? true);

  bool get isNotEmpty => !isEmpty;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is AcceptableValue &&
            value?.toLowerCase() == other.value?.toLowerCase() &&
            displayName?.toLowerCase() == other.displayName?.toLowerCase());
  }

  @override
  int get hashCode => Object.hash(
    value?.toLowerCase() ?? '',
    displayName?.toLowerCase() ?? '',
  );

  @override
  String toString() {
    return 'AcceptableValue{value: $value, displayName: $displayName, extra: $extra, logo: $logo}';
  }
}

AcceptableValue getDataFromListOfAcceptableValue({
  required List<AcceptableValue> list,
  required String key,
  bool isValue = false,
}) {
  return list.firstWhere(
    (element) => key.toLowerCase() == (isValue ? element.value!.toLowerCase() : element.displayName!.toLowerCase()),
    orElse: AcceptableValue.empty,
  );
}

String getValueFromListOfAcceptableValue(
  List<AcceptableValue> list,
  String displayName,
) {
  return getDataFromListOfAcceptableValue(
    list: list,
    key: displayName,
  ).value!;
}

String getDisplayValueFromListOfAcceptableValue(
  List<AcceptableValue> list,
  String value,
) {
  return getDataFromListOfAcceptableValue(
    list: list,
    key: value,
    isValue: true,
  ).displayName!;
}

List<AcceptableValue> parseAcceptableValuesListJson(List<dynamic> jsonStr) {
  return List<AcceptableValue>.from(
    jsonStr.map(
      (x) => AcceptableValue.fromJson(x as JSON),
    ),
  );
}

class MultiAcceptableValuesList {
  MultiAcceptableValuesList({
    required this.acceptableValueList,
    this.title = '',
    this.value = '',
  });

  String title;
  String value;
  List<AcceptableValue> acceptableValueList;
}
