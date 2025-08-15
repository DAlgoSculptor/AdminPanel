class WalletEntry {
  final String mobile;
  final double credit;
  final double deductionFromWallet;
  final String narration;
  final String transactionType;
  final String ifDeductionToDistribute;
  final String distributionStatus;
  bool isSelected;

  WalletEntry({
    required this.mobile,
    required this.credit,
    required this.deductionFromWallet,
    required this.narration,
    required this.transactionType,
    required this.ifDeductionToDistribute,
    required this.distributionStatus,
    this.isSelected = false,
  });
}