import 'package:collection/collection.dart' show IterableExtension;
import 'package:jiffy/jiffy.dart' show Jiffy;
import 'package:rovvo/src/data/enums/transaction_status.enum.dart';
import 'package:rovvo/src/data/enums/transactions_intent.enum.dart';
import 'package:rovvo/src/data/enums/transactions_type.enum.dart';
import 'package:rovvo/src/domain/extensions/extensions.dart';
import 'package:rovvo/src/domain/mixins/mixins.dart' show KeyedItemMixin;

class WalletTransactionDto with KeyedItemMixin {
  WalletTransactionDto({
    this.id,
    this.sessionId,
    this.icon,
    this.category,
    this.type,
    this.amount,
    this.totalAmountPaid,
    this.conversionAmount,
    this.status,
    this.description,
    this.dateCreated,
    this.transactionReference,
    this.currency,
    this.conversionAmountCurrency,
    this.subCategory,
    this.purpose,
    this.transferMethod,
    this.expenseCategory,
    this.expenseCategoryLogo,
    this.newBalance,
    this.failureReason,
    this.reviewStatus,
    this.intent = 'fiat',
    this.progressPercentage,
    this.transactionRef,
    this.oldBalance,
    this.transferTiming,
    this.destinationCurrency,
    this.recipientTag,
    this.recipientName,
    this.message,
  });

  factory WalletTransactionDto.fromJson(Map<String, dynamic> json) => WalletTransactionDto(
    id: json['_id'] as String?,
    icon: json['icon'] as String?,
    sessionId: json['sessionId'] as String?,
    category: json['category'] as String?,
    subCategory: json['subCategory'] as String?,
    type: json['type'] as String?,
    intent: json['intent'] as String? ?? 'fiat',
    amount: num.tryParse(json['amount'].toString()),
    totalAmountPaid: num.tryParse(json['totalAmountPaid']?.toString() ?? ''),
    conversionAmount: num.tryParse(json['conversionAmount']?.toString() ?? ''),
    newBalance: num.tryParse(json['newBalance']?.toString() ?? ''),
    oldBalance: num.tryParse(json['oldBalance']?.toString() ?? ''),
    status: json['status'] as String?,
    description: (json['description'] as String?)?.trimExtraSpace,
    currency: json['currency'] as String? ?? json['walletCurrency'] as String?,
    conversionAmountCurrency: json['conversionAmountCurrency'] as String?,
    destinationCurrency: json['destination_currency'] as String?,
    expenseCategory: json['expenseCategory'] as String?,
    expenseCategoryLogo: json['expenseCategoryLogo'] as String?,
    transactionReference: json['transactionReference'] as String?,
    transactionRef: json['transactionRef'] as String?,
    purpose: (json['purpose'] as String?)?.trimExtraSpace,
    transferMethod: json['transferMethod'] as String?,
    transferTiming: json['transferTiming'] as String? ?? json['transfer_timing'] as String?,
    failureReason: json['failureReason'] as String?,
    reviewStatus: json['reviewStatus'] as String?,
    recipientTag: json['recipient_tag'] as String?,
    recipientName: json['recipient_name'] as String?,
    message: json['message'] as String?,
    dateCreated: json['dateCreated'] == null ? null : DateTime.parse(json['dateCreated'] as String),
    progressPercentage: num.tryParse(json['progressPercentage']?.toString() ?? ''),
  );

  @override
  String get key => id ?? transactionReference ?? '';

  String? id;
  String? icon;
  String? sessionId;
  String? category;
  String? subCategory;
  String? type;
  num? amount;
  num? totalAmountPaid;
  num? conversionAmount;
  num? newBalance;
  String? status;
  String? transferMethod;
  String? description;
  String? expenseCategory;
  String? expenseCategoryLogo;
  DateTime? dateCreated;
  String? transactionReference;
  String? currency;
  String? conversionAmountCurrency;
  String? purpose;
  String? reviewStatus;
  String? failureReason;
  String intent;
  String? transactionRef;
  num? oldBalance;
  String? transferTiming;
  String? destinationCurrency;
  String? recipientTag;
  String? recipientName;
  String? message;
  num? progressPercentage;

  bool get isCredit => type == 'credit';

  String get transactionLogo => icon ?? '';

  TransactionTypeEnum? get transactionType {
    return TransactionTypeEnum.values.singleWhereOrNull(
      (element) => category?.toLowerCase() == element.name.toLowerCase(),
    );
  }

  TransactionsIntentEnum get transactionIntent =>
      TransactionsIntentEnum.values.singleWhereOrNull(
        (e) => e.name.toLowerCase() == intent.toLowerCase(),
      ) ??
      TransactionsIntentEnum.fiat;

  TransactionStatusEnum get transactionStatus => TransactionStatusEnum.values.singleWhere(
    (element) => status?.toLowerCase() == element.name.toLowerCase(),
    orElse: () => TransactionStatusEnum.pending,
  );

  bool get isSuccessful => transactionStatus.isSuccessful;

  String get localeAmount => amount?.toAmount ?? '0';
  String get localeTotalAmountPaid => totalAmountPaid?.toAmount ?? localeAmount;
  String get localeConversionAmount => conversionAmount?.toAmount ?? '0';

  String get transactionTime => dateCreated == null
      ? ''
      : Jiffy.parseFromDateTime(dateCreated!.toLocal()).format(
          pattern: 'h:mm a',
        );

  String get transactionDate => dateCreated == null
      ? ''
      : Jiffy.parseFromDateTime(dateCreated!.toLocal()).format(
          pattern: 'MMMM dd, yyyy',
        );

  String get transactionDateDashboard => dateCreated == null
      ? ''
      : dateCreated!.isToday
      ? 'Today, $transactionTime'
      : dateCreated!.isYesterday
      ? 'Yesterday, $transactionTime'
      : Jiffy.parseFromDateTime(dateCreated!.toLocal()).format(
          pattern: 'MMM dd, h:mm a',
        );
}
