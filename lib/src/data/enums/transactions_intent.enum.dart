enum TransactionsIntentEnum { fiat, cards }

extension TransactionsIntentEnumX on TransactionsIntentEnum {
  bool get isFiat => this == TransactionsIntentEnum.fiat;
  bool get isCards => this == TransactionsIntentEnum.cards;
}
