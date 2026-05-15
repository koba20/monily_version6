// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'base.dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BaseDto _$BaseDtoFromJson(Map<String, dynamic> json) => BaseDto(
  message: json['message'] as String?,
  data: json['data'] ?? const <String, dynamic>{},
  success: json['success'] as bool? ?? false,
  statusCode: (json['statusCode'] as num?)?.toInt(),
);

Map<String, dynamic> _$BaseDtoToJson(BaseDto instance) => <String, dynamic>{
  'message': instance.message,
  'data': instance.data,
  'success': instance.success,
  'statusCode': instance.statusCode,
};
