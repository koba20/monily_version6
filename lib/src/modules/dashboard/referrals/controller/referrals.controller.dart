import 'package:get/get.dart';
import 'package:rovvo/src/data/dtos/dto.dart';
import 'package:rovvo/src/data/dummy/referrals.dummy.dart';
import 'package:rovvo/src/data/enums/enums.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart';
import 'package:rovvo/src/domain/utilities/content_sharing.util.dart';

class ReferralsController extends GetxController with UserDataMixin, PaginationMixin<ReferralDto> {
  /// User's referral code - will come from backend
  // TODO(dev): Replace with actual referral code from user data
  String get referralCode => 'ABCDEF';

  /// Currently selected filter (null = All)
  final Rxn<ReferralStatusEnum> selectedFilter = Rxn<ReferralStatusEnum>();

  /// Whether there are any referrals
  bool get hasReferrals => items.isNotEmpty;

  /// Filtered referrals based on selected filter
  List<ReferralDto> get filteredItems {
    if (selectedFilter.value == null) {
      return items;
    }
    return items.where((r) => r.status == selectedFilter.value).toList();
  }

  /// Updates the selected filter
  void setFilter(ReferralStatusEnum? filter) {
    selectedFilter.value = filter;
    return;
  }

  /// Total earnings from completed referrals
  double get totalEarnings {
    return items.where((r) => r.rewardEarned != null).fold(0, (sum, r) => sum + (r.rewardEarned?.toDouble() ?? 0));
  }

  /// Count of completed referrals
  int get completedReferralsCount {
    return items.where((r) => r.status.isCompleted).length;
  }

  /// Count of pending referrals
  int get pendingReferralsCount {
    return items.where((r) => r.status.isPending).length;
  }

  @override
  void onInit() {
    super.onInit();
    _loadReferrals();
  }

  // ==================== PaginationMixin Overrides ====================

  @override
  Object? itemKeyFn(ReferralDto item) => item.id;

  @override
  Future<PaginatedDto<ReferralDto>> fetchFunction(int page) async {
    // TODO(dev): Replace with actual API call
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return PaginatedDto<ReferralDto>(
      items: dummyReferrals,
      currentPage: page,
      totalPages: 1,
    );
  }

  @override
  int sortItemsFn(ReferralDto a, ReferralDto b) {
    return b.dateReferred.compareTo(a.dateReferred); // Sort by date descending
  }

  // ==================== Private Methods ====================

  Future<void> _loadReferrals() async {
    await fetchPaginatedData();
  }

  // ==================== Public Methods ====================

  /// Opens share modal to invite a friend
  Future<void> inviteFriend() async {
    final shareText =
        '''
Hey! Join me on Rovvo - your partner for borderless payments! 

Use my referral code: $referralCode

When you sign up and complete \$100 worth of transactions, we both earn \$5! 

Download now and start your journey to financial freedom.
''';

    await ContentSharingUtil.shareText(
      shareText.trim(),
      subject: 'Join me on Rovvo!',
    );
  }
}
