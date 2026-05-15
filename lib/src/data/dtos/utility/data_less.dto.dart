class DatalessDto {
  DatalessDto({
    this.message,
    this.statusCode,
    this.success,
  });

  factory DatalessDto.fromJson(Map<String, dynamic> json) => DatalessDto(
    message: json['message'] as String?,
    statusCode: json['statusCode'] as num?,
    success: json['success'] as bool?,
  );

  String? message;
  num? statusCode;
  bool? success;
}
