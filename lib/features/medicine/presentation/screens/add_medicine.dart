import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/core/widgets/common_widgets.dart';
import 'package:medicare/features/medicine/domain/entities/medicine_entity.dart';
import 'package:medicare/features/medicine/domain/services/medicine_alarm_scheduler.dart';
import 'package:medicare/features/medicine/presentation/providers/medicine_provider.dart';

class AddMedicine extends StatefulWidget {
  const AddMedicine({super.key});
  @override
  State<AddMedicine> createState() => _AddMedicineState();
}

class _AddMedicineState extends State<AddMedicine> {
  final name = TextEditingController();
  final dose = TextEditingController();
  final notes = TextEditingController();
  String medicineType = 'Tablet';
  TimeOfDay time = const TimeOfDay(hour: 8, minute: 0);
  bool alarmEnabled = true;

  @override
  void dispose() {
    name.dispose();
    dose.dispose();
    notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScreenShell(
    title: 'Add Medicine',
    child: PageBody(
      children: [
        const Text(
          'Medicine information',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: name,
          decoration: const InputDecoration(
            labelText: 'Medicine Name',
            prefixIcon: Icon(Icons.medication),
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: dose,
          decoration: const InputDecoration(
            labelText: 'Dosage',
            hintText: 'e.g. 1 tablet',
          ),
        ),
        const SizedBox(height: 14),
        DropdownButtonFormField<String>(
          initialValue: medicineType,
          decoration: const InputDecoration(labelText: 'Medicine Type'),
          items: ['Tablet', 'Capsule', 'Syrup', 'Drops', 'Other']
              .map(
                (value) => DropdownMenuItem(value: value, child: Text(value)),
              )
              .toList(),
          onChanged: (value) {
            if (value != null) setState(() => medicineType = value);
          },
        ),
        const SizedBox(height: 14),
        InfoCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Reminder time'),
                subtitle: Text(time.format(context)),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final selected = await showTimePicker(
                    context: context,
                    initialTime: time,
                  );
                  if (selected != null) setState(() => time = selected);
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.alarm),
                title: const Text('Alarm'),
                subtitle: Text(
                  alarmEnabled ? 'On - ${time.format(context)}' : 'Off',
                ),
                value: alarmEnabled,
                onChanged: (value) => setState(() => alarmEnabled = value),
              ),
            ],
          ),
        ),
        TextField(
          controller: notes,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Instructions',
            hintText: 'Before or after food',
          ),
        ),
        const SizedBox(height: 20),
        primaryButton('Save Medicine', () async {
          if (name.text.trim().isEmpty || dose.text.trim().isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Enter medicine name and dosage')),
            );
            return;
          }
          final messenger = ScaffoldMessenger.of(context);
          try {
            await context.read<MedicineProvider>().addMedicine(
              MedicineEntity(
                name: name.text.trim(),
                dose: dose.text.trim(),
                type: medicineType,
                time: time.format(context),
                instructions: notes.text.trim(),
                alarmEnabled: alarmEnabled,
                alarmHour: time.hour,
                alarmMinute: time.minute,
              ),
            );
            if (!context.mounted) return;
            Navigator.pop(context);
            messenger.showSnackBar(
              const SnackBar(content: Text('Medicine and alarm saved')),
            );
          } on MedicineAlarmException catch (error) {
            if (!context.mounted) return;
            messenger.showSnackBar(SnackBar(content: Text(error.message)));
          }
        }),
      ],
    ),
  );
}
