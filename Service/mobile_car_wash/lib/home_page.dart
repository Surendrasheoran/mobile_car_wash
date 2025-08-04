import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _onOptionSelected(BuildContext context, String option) {
    print('Selected: $option');
    
    // final mainTabPageState = MainTabPage.getState(context)  ;

    // // Correctly accessing the _MainTabPageState using context
    // if (mainTabPageState == null) {
    //   print('MainTabPageState not found');
    // } else {
    //     mainTabPageState?._selectTab(2);  // Switch to Profile tab (index 2)
    // }
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> options = [
      {'icon': Icons.directions_car, 'label': 'Book Wash'},
      {'icon': Icons.history, 'label': 'History'},
      {'icon': Icons.location_on, 'label': 'Track'},
      {'icon': Icons.person, 'label': 'Profile'},
      {'icon': Icons.notifications, 'label': 'Notifications'},
      {'icon': Icons.settings, 'label': 'Settings'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          itemCount: options.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 items per row
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final option = options[index];
            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.blue.shade100,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => _onOptionSelected(context, option['label']),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(option['icon'], size: 40, color: Colors.blueAccent),
                  const SizedBox(height: 10),
                  Text(
                    option['label'],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
