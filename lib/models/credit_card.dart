class CreditCardModel {
  int? id;
  final String cardHolder;
  final String cardNumber;
  final String expiryDate;
  final String cvv;

  CreditCardModel({
    this.id,
    required this.cardHolder,
    required this.cardNumber,
    required this.expiryDate,
    required this.cvv,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'card_holder': cardHolder,
      'card_number': cardNumber,
      'expiry_date': expiryDate,
      'cvv': cvv,
    };
  }
}