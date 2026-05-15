import 'package:rovvo/src/data/enums/referral_status.enum.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart' show KeyedItemMixin;

class ReferralDto with KeyedItemMixin {
  ReferralDto({
    required this.id,
    required this.referredUserName,
    required this.referredUserEmail,
    required this.status,
    required this.dateReferred,
    this.amountTransacted,
    this.rewardEarned,
  });

  factory ReferralDto.fromJson(Map<String, dynamic> json) => ReferralDto(
    id: json['id'] as String,
    referredUserName: json['referredUserName'] as String,
    referredUserEmail: json['referredUserEmail'] as String,
    status: ReferralStatusEnum.values.firstWhere(
      (e) => e.name == json['status'],
      orElse: () => ReferralStatusEnum.pending,
    ),
    dateReferred: DateTime.parse(json['dateReferred'] as String),
    amountTransacted: num.tryParse(json['amountTransacted']?.toString() ?? ''),
    rewardEarned: num.tryParse(json['rewardEarned']?.toString() ?? ''),
  );

  @override
  String get key => id;

  final String id;
  final String referredUserName;
  final String referredUserEmail;
  final ReferralStatusEnum status;
  final DateTime dateReferred;
  final num? amountTransacted;
  final num? rewardEarned;

  String get initials {
    final names = referredUserName.trim().split(' ');
    if (names.length >= 2) {
      return '${names.first[0]}${names.last[0]}'.toUpperCase();
    }
    return referredUserName.isNotEmpty ? referredUserName[0].toUpperCase() : '?';
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'referredUserName': referredUserName,
    'referredUserEmail': referredUserEmail,
    'status': status.name,
    'dateReferred': dateReferred.toIso8601String(),
    'amountTransacted': amountTransacted,
    'rewardEarned': rewardEarned,
  };
}
