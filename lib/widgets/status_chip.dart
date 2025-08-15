import 'package:flutter/material.dart';

class StatusChip extends StatelessWidget {
  final String status;

  const StatusChip({Key? key, required this.status}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    
    switch (status) {
      case 'Pending':
        backgroundColor = Color(0xFFFFF3CD);
        textColor = Color(0xFF856404);
        break;
      case 'Disputed':
        backgroundColor = Color(0xFFF8D7DA);
        textColor = Color(0xFF721C24);
        break;
      case 'Under Review':
        backgroundColor = Color(0xFFD1ECF1);
        textColor = Color(0xFF0C5460);
        break;
      case 'Active':
        backgroundColor = Color(0xFFD4EDDA);
        textColor = Color(0xFF155724);
        break;
      case 'Settled':
        backgroundColor = Color(0xFFD4EDDA);
        textColor = Color(0xFF155724);
        break;
      case 'Completed':
        backgroundColor = Color(0xFFD4EDDA);
        textColor = Color(0xFF155724);
        break;
      default:
        backgroundColor = Colors.grey[200]!;
        textColor = Colors.grey[800]!;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}