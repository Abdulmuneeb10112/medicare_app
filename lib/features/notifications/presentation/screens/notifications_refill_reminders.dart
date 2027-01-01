import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/core/widgets/common_widgets.dart';
import 'package:medicare/features/medicine/domain/services/medicine_alarm_scheduler.dart';
import 'package:medicare/features/medicine/presentation/providers/medicine_provider.dart';

class NotificationsRefillReminders extends StatelessWidget {
  const NotificationsRefillReminders({super.key});

  @override
  Widget build(BuildContext context) {
    final medicines = context.watch<MedicineProvider>().medicines;
    return ScreenShell(
      title: 'Notifications & Reminders',
      actions: [
        IconButton(
          tooltip: 'Test alarm notification',
          icon: const Icon(Icons.notifications_active_outlined),
          onPressed: () async {
            final messenger = ScaffoldMessenger.of(context);
            try {
              await context.read<MedicineProvider>().showTestAlarm();
              if (!context.mounted) return;
              messenger.showSnackBar(
                const SnackBar(content: Text('Test notification sent')),
              );
            } on MedicineAlarmException catch (error) {
              if (!context.mounted) return;
              messenger.showSnackBar(SnackBar(content: Text(error.message)));
            }
          },
        ),
      ],
      child: PageBody(
        children: [
          const Text(
            'Stay updated with your medicine routine.',
            style: TextStyle(fontSize: 16),
          ),
          const SectionTitle('Today'),
          if (medicines.isEmpty)
            const Text('No medicine reminders.')
          else
            ...medicines.map(
              (medicine) => InfoCard(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFEEF0FB),
                    child: Icon(Icons.alarm, color: Color(0xFF5368D8)),
                  ),
                  title: Text(medicine.name),
                  subtitle: Text(
                    medicine.alarmEnabled
                        ? 'Alarm scheduled for ${medicine.time}.'
                        : 'Scheduled for ${medicine.time}. Alarm off.',
                  ),
                  trailing: Switch(
                    value: medicine.alarmEnabled,
                    onChanged: (enabled) async {
                      final messenger = ScaffoldMessenger.of(context);
                      try {
                        await context.read<MedicineProvider>().setAlarm(
                          medicine,
                          enabled,
                        );
                      } on MedicineAlarmException catch (error) {
                        if (!context.mounted) return;
                        messenger.showSnackBar(
                          SnackBar(content: Text(error.message)),
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
