
import 'package:flutter/material.dart';

class DataDisplayTile extends StatelessWidget {
  final String label;
  final dynamic value;
  final IconData? icon;
  final bool highlight;

  const DataDisplayTile({
    Key? key,
    required this.label,
    required this.value,
    this.icon,
    this.highlight = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: highlight
            ? Colors.blue.withOpacity(0.12)
            : Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          if (icon != null)
            Icon(icon, size: 22, color: highlight ? Colors.blue : Colors.grey),
          if (icon != null) const SizedBox(width: 10),

          // Label
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                color: Colors.black87,
                fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),

          // Value
          Text(
            "$value",
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: highlight ? Colors.blueAccent : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
