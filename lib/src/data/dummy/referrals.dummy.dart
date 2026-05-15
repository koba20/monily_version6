import 'package:rovvo/src/data/dtos/referrals/referral.dto.dart';

final List<ReferralDto> dummyReferrals = _rawReferrals.map(ReferralDto.fromJson).toList();

final List<Map<String, dynamic>> _rawReferrals = [
  {
    'id': 'ref_001',
    'referredUserName': 'Adebayo Johnson',
    'referredUserEmail': 'adebayo.j@gmail.com',
    'status': 'completed',
    'dateReferred': '2026-03-15T10:30:00Z',
    'amountTransacted': 150.00,
    'rewardEarned': 5.00,
  },
  {
    'id': 'ref_002',
    'referredUserName': 'Chioma Nwosu',
    'referredUserEmail': 'chioma.n@yahoo.com',
    'status': 'pending',
    'dateReferred': '2026-03-28T14:15:00Z',
    'amountTransacted': 45.00,
    'rewardEarned': null,
  },
  {
    'id': 'ref_003',
    'referredUserName': 'Emeka Okafor',
    'referredUserEmail': 'emeka.okafor@outlook.com',
    'status': 'completed',
    'dateReferred': '2026-02-20T09:00:00Z',
    'amountTransacted': 200.00,
    'rewardEarned': 5.00,
  },
  {
    'id': 'ref_004',
    'referredUserName': 'Fatima Bello',
    'referredUserEmail': 'fatima.b@gmail.com',
    'status': 'expired',
    'dateReferred': '2026-01-10T16:45:00Z',
    'amountTransacted': 25.00,
    'rewardEarned': null,
  },
];
