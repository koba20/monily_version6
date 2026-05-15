import 'package:flutter/foundation.dart' show compute;
import 'package:json_annotation/json_annotation.dart';

part 'base.dto.g.dart';

@JsonSerializable(
  explicitToJson: true,
  createToJson: true,
)
class BaseDto {
  BaseDto({
    this.message,
    this.data = const <String, dynamic>{},
    this.success = false,
    this.statusCode,
  });

  factory BaseDto.fromJson(Map<String, dynamic> json) => _$BaseDtoFromJson(json);

  String? message;
  dynamic data;
  bool success;
  int? statusCode;

  Map<String, dynamic> toJson() => _$BaseDtoToJson(this);
}

Future<BaseDto> baseDtoFromJson(Map<String, dynamic> jsonData) async {
  // If the JSON data is greater than 2mb, use `compute` for parsing in a separate thread.
  if (jsonData.toString().length > 4096) {
    return compute(
      BaseDto.fromJson,
      jsonData,
      debugLabel: 'New thread for Parsing',
    );
  }

  return BaseDto.fromJson(jsonData);
}
