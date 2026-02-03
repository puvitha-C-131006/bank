class Account {
  final String accountNumber;
  final String accountType;
  final double balance;
  final String customerName;

  Account({
    required this.accountNumber,
    required this.accountType,
    required this.balance,
    required this.customerName,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      accountNumber: json['account_number'],
      accountType: json['account_type'],
      balance: (json['balance'] as num).toDouble(),
      customerName: json['customer_name'],
    );
  }
}