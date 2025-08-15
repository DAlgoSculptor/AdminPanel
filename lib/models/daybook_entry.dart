class DayBookEntry {
  final String userMobile;
  final int parentNos;
  final double capitalUsed;
  final double totalGain;
  final double maxGainToDistribute;
  final String tradeDT;
  final String status;
  final double distributedAmt;
  final double forfeitedAmt;
  bool isSelected;

  DayBookEntry({
    required this.userMobile,
    required this.parentNos,
    required this.capitalUsed,
    required this.totalGain,
    required this.maxGainToDistribute,
    required this.tradeDT,
    required this.status,
    required this.distributedAmt,
    required this.forfeitedAmt,
    this.isSelected = false,
  });
}