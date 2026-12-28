import 'package:material_ui/material_ui.dart';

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
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFFEDE5DC)),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Color(0xFF9C8E84), size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Search destination or hazard...',
                    style: TextStyle(fontSize: 14, color: Color(0xFF9C8E84)),
                  ),
                ),
                Icon(Icons.mic_none, color: Color(0xFF9C8E84), size: 20),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Live Route Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFEDE5DC)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(Icons.alt_route, size: 18, color: Color(0xFF4A2511)),
                    const SizedBox(width: 8),
                    const Text(
                      'Live Route',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2B1B10),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7F5EC),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'Monitored Safe',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1E7E48),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _routeStopTile(Icons.my_location, 'ORIGIN', 'Lazimpat'),
                const SizedBox(height: 8),
                _routeStopTile(
                  Icons.location_on_outlined,
                  'DESTINATION',
                  'Pokhara Lakeside',
                ),
                const SizedBox(height: 12),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: modes.map((mode) {
                      final bool active = selectedMode == mode;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () => setState(() => selectedMode = mode),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: active
                                  ? const Color(0xFF3E2616)
                                  : const Color(0xFFF6F2EE),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              mode,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: active
                                    ? Colors.white
                                    : const Color(0xFF4A3B32),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 14),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Demo route ($selectedMode): Lazimpat -> Pokhara Lakeside',
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3E2616),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Plan Safe Route'),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters.map((filter) {
                final bool active = selectedFilter == filter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => setState(() => selectedFilter = filter),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: active ? const Color(0xFF3E2616) : Colors.white,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: const Color(0xFFE7DFD5)),
                      ),
                      child: Text(
                        filter,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: active
                              ? Colors.white
                              : const Color(0xFF4A3B32),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 12),

          // Demo Map Card
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF1EA),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xFFDDE5DC)),
            ),
            child: const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.map_outlined, size: 36, color: Color(0xFF3E2616)),
                  SizedBox(height: 6),
                  Text(
                    'Kathmandu Corridor (Demo Map)',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2B1B10),
                    ),
                  ),
                  Text(
                    'Balkhu Flood • Kalanki Blockage',
                    style: TextStyle(fontSize: 12, color: Color(0xFF6F5E53)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _routeStopTile(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F5F2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF8C5A3C)),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF8C7A6E),
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2B1B10),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}