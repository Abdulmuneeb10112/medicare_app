import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/core/widgets/common_widgets.dart';
import 'package:medicare/features/medicine/presentation/providers/medicine_provider.dart';

class MedicineHistory extends StatelessWidget {
  const MedicineHistory({super.key});

  @override
  Widget build(BuildContext context) {
    final medicines = context.watch<MedicineProvider>().medicines;
    return ScreenShell(
      title: 'Medicine History',
      child: PageBody(
        children: [
          const Text(
            'Your recent medicine activity',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          if (medicines.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Text('No medicine history yet.'),
              ),
            )
          else
            ...medicines.map(
              (medicine) => MedicineTile(
                name: medicine.name,
                dose: medicine.dose,
                time: medicine.time,
                status: 'Added',
              ),
            ),
        ],
      ),
    );
  }
}
