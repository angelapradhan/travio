
import 'package:material_ui/material_ui.dart';

class HazardInfoCard extends StatelessWidget {
  const HazardInfoCard({super.key, required this.onBypass});

  final VoidCallback onBypass;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFEDE5DC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            children: [
              Chip(
                label: Text('HIGH RISK', style: TextStyle(fontSize: 11, color: Color(0xFFB3261E))),
                backgroundColor: Color(0xFFFDECEC),
                visualDensity: VisualDensity.compact,
              ),
              SizedBox(width: 8),
              Text('Updated 3m ago', style: TextStyle(fontSize: 12, color: Color(0xFF7E6A5E))),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Balkhu Bridge Crossing — Flood Hazard',
            style: TextStyle(fontFamily: 'PlusJakartaSans Bold', fontSize: 16),
          ),
          const Text(
            'Ring Road South • 1.4 km from your route',
            style: TextStyle(fontSize: 12, color: Color(0xFF7E6A5E)),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: _stat('WATER LEVEL', '5.82m')),
              const SizedBox(width: 8),
              Expanded(child: _stat('CLEARANCE', '4–5 hrs')),
              const SizedBox(width: 8),
              Expanded(child: _stat('COMMUNITY', '32')),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onBypass,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A2511),
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(46),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                  icon: const Icon(Icons.alt_route, size: 18),
                  label: const Text('Calculate Safe Bypass'),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFF6F2EE),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.share_outlined, color: Color(0xFF4A2511)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _stat(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFAF7F4),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 10, color: Color(0xFF8C7A6E))),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontFamily: 'PlusJakartaSans Bold', fontSize: 14)),
        ],
      ),
    );
  }
}