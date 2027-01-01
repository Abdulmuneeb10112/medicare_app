import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/core/widgets/common_widgets.dart';
import 'package:medicare/features/medicine/presentation/providers/medicine_provider.dart';

class DailySchedule extends StatelessWidget {
  const DailySchedule({super.key});

  @override
  Widget build(BuildContext context) {
    final medicines = context.watch<MedicineProvider>().medicines;
    return ScreenShell(
      title: 'Daily Schedule',
      child: PageBody(
        children: medicines.isEmpty
            ? const [
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Text('No medicines scheduled.'),
                  ),
                ),
              ]
            : medicines
                  .map(
                    (medicine) => MedicineTile(
                      name: medicine.name,
                      dose: medicine.dose,
                      time: medicine.time,
                      onTap: () => Navigator.pushNamed(
                        context,
                        '/details',
                        arguments: medicine,
                      ),
                    ),
                  )
                  .toList(),
      ),
    );
  }
}
