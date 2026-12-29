

import 'package:material_ui/material_ui.dart';

class RouteStopBox extends StatelessWidget {
  const RouteStopBox({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF7F4),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF8C5A3C)),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF8C7A6E))),
              Text(
                value,
                style: const TextStyle(fontFamily: 'PlusJakartaSans SemiBold', fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }
}