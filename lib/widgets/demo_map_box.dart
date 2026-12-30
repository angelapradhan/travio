

import 'package:material_ui/material_ui.dart';

class DemoMapBox extends StatelessWidget {
  const DemoMapBox({super.key, required this.onReport});

  final VoidCallback onReport;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      decoration: BoxDecoration(
        color: const Color(0xFFEAF1EA),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Stack(
        children: [
          const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.map_outlined, size: 32, color: Color(0xFF4A2511)),
                SizedBox(height: 4),
                Text(
                  'Kathmandu Corridor (Demo Map)',
                  style: TextStyle(fontFamily: 'PlusJakartaSans Bold', fontSize: 14),
                ),
                Text(
                  'Balkhu Flood • Kalanki Blockage',
                  style: TextStyle(fontSize: 12, color: Color(0xFF6F5E53)),
                ),
              ],
            ),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: ElevatedButton.icon(
              onPressed: onReport,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A2511),
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.add, size: 16),
              label: const Text('Report'),
            ),
          ),
        ],
      ),
    );
  }
}