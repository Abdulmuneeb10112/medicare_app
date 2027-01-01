import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/core/widgets/common_widgets.dart';
import 'package:medicare/features/medicine/presentation/providers/medicine_provider.dart';

class MedicineList extends StatelessWidget {
  const MedicineList({super.key});

  @override
  Widget build(BuildContext context) {
    final medicines = context.watch<MedicineProvider>().medicines;
    return ScreenShell(
      title: 'My Medicines',
      actions: [
        IconButton(
          onPressed: () =>
              showSearch(context: context, delegate: _MedicineSearch()),
          icon: const Icon(Icons.search),
        ),
      ],
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF5368D8),
        foregroundColor: Colors.white,
        onPressed: () => Navigator.pushNamed(context, '/add-medicine'),
        child: const Icon(Icons.add),
      ),
      child: PageBody(
        children: [
          const Text(
            'Keep track of all your medicines.',
            style: TextStyle(color: Colors.black54),
          ),
          const SizedBox(height: 18),
          if (medicines.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Text(
                  'No medicines added yet.',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
              ),
            )
          else
            ...medicines.map(
              (medicine) => MedicineTile(
                name: medicine.name,
                dose: '${medicine.dose} - ${medicine.type}',
                time: medicine.time,
                onTap: () => Navigator.pushNamed(
                  context,
                  '/details',
                  arguments: medicine,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MedicineSearch extends SearchDelegate<void> {
  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear)),
  ];
  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    onPressed: () => close(context, null),
    icon: const Icon(Icons.arrow_back),
  );
  @override
  Widget buildResults(BuildContext context) =>
      Center(child: Text('Search: $query'));
  @override
  Widget buildSuggestions(BuildContext context) =>
      const Center(child: Text('Search your medicines'));
}
