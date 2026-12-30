
import 'package:material_ui/material_ui.dart';

import '../../../widgets/demo_map_box.dart';
import '../../../widgets/hazard_info_card.dart';
import '../../../widgets/route_stop_box.dart';

class HomePages extends StatefulWidget {
  const HomePages({super.key});

  @override
  State<HomePages> createState() => _HomePagesState();
}

class _HomePagesState extends State<HomePages> {
  String selectedMode = 'Driving';
  String selectedFilter = 'All Hazards (14)';

  final List<String> modes = ['Driving', 'Motorbike', 'Bus', 'Walking'];
  final List<String> filters = [
    'All Hazards (14)',
    'Flood (4)',
    'Landslide (3)',
    'Blockage (4)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF9F6),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top bar
            Row(
              children: [
                Image.asset('assets/images/logo.png', width: 32, height: 32),
                const SizedBox(width: 8),
                const Text(
                  'TRAVIO',
                  style: TextStyle(
                    fontFamily: 'PlusJakartaSans Bold',
                    fontSize: 18,
                    color: Color(0xFF2B1B10),
                  ),
                ),
                const Spacer(),
                const Icon(Icons.notifications_none, color: Color(0xFF4A2511)),
                const SizedBox(width: 10),
                const CircleAvatar(
                  radius: 16,
                  backgroundColor: Color(0xFF4A2511),
                  child: Icon(Icons.person_outline, size: 18, color: Colors.white),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Search bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: const Color(0xFFEDE5DC)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search, size: 20, color: Color(0xFF9C8E84)),
                  SizedBox(width: 8),
                  Expanded(child: Text('Search destination or hazard...')),
                  Icon(Icons.mic_none, size: 20, color: Color(0xFF9C8E84)),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Live Route card
            Container(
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
                      Icon(Icons.alt_route, size: 18, color: Color(0xFF4A2511)),
                      SizedBox(width: 6),
                      Text(
                        'Live Route',
                        style: TextStyle(fontFamily: 'PlusJakartaSans SemiBold', fontSize: 15),
                      ),
                      Spacer(),
                      Chip(
                        label: Text('Monitored Safe', style: TextStyle(fontSize: 11)),
                        backgroundColor: Color(0xFFE7F5EC),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const RouteStopBox(label: 'ORIGIN', value: 'Lazimpat', icon: Icons.my_location),
                  const SizedBox(height: 8),
                  const RouteStopBox(
                    label: 'DESTINATION',
                    value: 'Pokhara Lakeside',
                    icon: Icons.location_on_outlined,
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    children: modes.map((m) {
                      final active = selectedMode == m;
                      return ChoiceChip(
                        label: Text(m),
                        selected: active,
                        selectedColor: const Color(0xFF4A2511),
                        labelStyle: TextStyle(
                          color: active ? Colors.white : const Color(0xFF2B1B10),
                          fontSize: 12,
                        ),
                        onSelected: (_) => setState(() => selectedMode = m),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4A2511),
                      foregroundColor: Colors.white,
                      minimumSize: const Size.fromHeight(46),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
                    ),
                    child: const Text('Plan Safe Route  ->'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Filter chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: filters.map((f) {
                  final active = selectedFilter == f;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(f),
                      selected: active,
                      selectedColor: const Color(0xFF4A2511),
                      labelStyle: TextStyle(
                        color: active ? Colors.white : const Color(0xFF2B1B10),
                        fontSize: 12,
                      ),
                      onSelected: (_) => setState(() => selectedFilter = f),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 12),

            DemoMapBox(onReport: () {}),

            const SizedBox(height: 12),

            HazardInfoCard(onBypass: () {}),
          ],
        ),
      ),
    );
  }
}