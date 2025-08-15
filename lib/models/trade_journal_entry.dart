class TradeJournalEntry {
  final String userMobile;
  final String receivedByMobile;
  final String paidByMobile;
  final double amount;
  final String transactionDT;
  final String? settledDT;
  final String status;
  bool isSelected;

  TradeJournalEntry({
    required this.userMobile,
    required this.receivedByMobile,
    required this.paidByMobile,
    required this.amount,
    required this.transactionDT,
    this.settledDT,
    required this.status,
    this.isSelected = false,
  });
}