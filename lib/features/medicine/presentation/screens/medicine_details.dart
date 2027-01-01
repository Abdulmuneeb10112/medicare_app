import 'package:flutter/material.dart';

import 'package:medicare/core/widgets/common_widgets.dart';
import 'package:medicare/features/medicine/domain/entities/medicine_entity.dart';

class MedicineDetails extends StatelessWidget {
  const MedicineDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final medicine = ModalRoute.of(context)?.settings.arguments;

    if (medicine is! MedicineEntity) {
      return const ScreenShell(
        title: 'Medicine Details',
        child: PageBody(
          children: [
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Text('No medicine selected'),
              ),
            ),
          ],
        ),
      );
    }

    return ScreenShell(
      title: 'Medicine Details',
      child: PageBody(
        children: [
          InfoCard(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 38,
                  backgroundColor: Color(0xFFEEF0FB),
                  child: Icon(
                    Icons.medication,
                    size: 42,
                    color: Color(0xFF5368D8),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  medicine.name,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${medicine.type} - ${medicine.dose}'),
                const SizedBox(height: 18),
                const Divider(),
                ListTile(
                  title: const Text('Dosage'),
                  subtitle: Text(medicine.dose),
                  leading: const Icon(Icons.medication_liquid),
                ),
                ListTile(
                  title: const Text('Schedule'),
                  subtitle: Text(medicine.time),
                  leading: const Icon(Icons.schedule),
                ),
                ListTile(
                  title: const Text('Alarm'),
                  subtitle: Text(
                    medicine.alarmEnabled ? 'On - ${medicine.time}' : 'Off',
                  ),
                  leading: Icon(
                    medicine.alarmEnabled ? Icons.alarm : Icons.alarm_off,
                  ),
                ),
                ListTile(
                  title: const Text('Instructions'),
                  subtitle: Text(
                    medicine.instructions.isEmpty
                        ? 'No instructions provided'
                        : medicine.instructions,
                  ),
                  leading: const Icon(Icons.info_outline),
                ),
              ],
            ),
          ),
          primaryButton(
            'Mark as Taken',
            () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Medicine marked as taken')),
            ),
          ),
        ],
      ),
    );
  }
}
