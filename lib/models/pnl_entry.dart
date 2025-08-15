class PnLEntry {
  final String userMobile;
  final double totalGiven;
  final double totalReceived;
  final double netPnL;
  final String remark;
  bool isSelected;

  PnLEntry({
    required this.userMobile,
    required this.totalGiven,
    required this.totalReceived,
    required this.netPnL,
    required this.remark,
    this.isSelected = false,
  });
}