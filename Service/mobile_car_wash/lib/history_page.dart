import 'package:flutter/material.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String selectedStatus = 'All';

  // Sample data
  final List<Map<String, String>> historyData = [
    {
      'technician': 'John Doe',
      'date': '2025-08-01',
      'price': '\$30',
      'status': 'Completed',
      'vehicle': 'MH12AB1234',
    },
    {
      'technician': 'Amit Sharma',
      'date': '2025-07-28',
      'price': '\$25',
      'status': 'Pending',
      'vehicle': 'DL01CD5678',
    },
    {
      'technician': 'Sara Khan',
      'date': '2025-07-20',
      'price': '\$40',
      'status': 'Completed',
      'vehicle': 'KA05EF9012',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Filter based on selected status
    List<Map<String, String>> filteredData = selectedStatus == 'All'
        ? historyData
        : historyData
            .where((item) => item['status'] == selectedStatus)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // 🔽 Filter dropdown
          Padding(
            padding: const EdgeInsets.all(12),
            child: DropdownButtonFormField<String>(
              value: selectedStatus,
              decoration: const InputDecoration(
                labelText: 'Filter by Status',
                border: OutlineInputBorder(),
              ),
              items: ['All', 'Completed', 'Pending']
                  .map((status) => DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedStatus = value;
                  });
                }
              },
            ),
          ),

          // 📋 List of filtered items
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredData.length,
              itemBuilder: (context, index) {
                final item = filteredData[index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Technician: ${item['technician']}',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text('Date: ${item['date']}'),
                        Text('Vehicle No: ${item['vehicle']}'),
                        Text('Price: ${item['price']}'),
                        Text(
                          'Status: ${item['status']}',
                          style: TextStyle(
                            color: item['status'] == 'Completed'
                                ? Colors.green
                                : Colors.orange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
