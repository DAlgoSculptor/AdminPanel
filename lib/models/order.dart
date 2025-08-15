class Order {
  final String userMobile;
  final String orderDate;
  final String orderId;
  final String orderStatus;
  final String brokerId;
  bool isSelected;

  Order({
    required this.userMobile,
    required this.orderDate,
    required this.orderId,
    required this.orderStatus,
    required this.brokerId,
    this.isSelected = false,
  });
}