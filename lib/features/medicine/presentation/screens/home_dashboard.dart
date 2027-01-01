import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/core/constants/app_colors.dart';
import 'package:medicare/core/widgets/common_widgets.dart';
import 'package:medicare/features/medicine/presentation/providers/medicine_provider.dart';

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  Widget item(
    BuildContext context,
    IconData icon,
    String title,
    String route,
  ) => ListTile(
    leading: Icon(icon),
    title: Text(title),
    onTap: () {
      Navigator.pop(context);
      Navigator.pushReplacementNamed(context, route);
    },
  );

  @override
  Widget build(BuildContext context) {
    final medicines = context.watch<MedicineProvider>().medicines;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MediCare',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
            icon: const Icon(Icons.notifications_none),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/profile'),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text(
                'MediCare',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            item(context, Icons.home, 'Home', '/home'),
            item(context, Icons.medication, 'Medicines', '/medicines'),
            item(context, Icons.calendar_month, 'Calendar', '/calendar'),
            item(context, Icons.history, 'History', '/history'),
            item(context, Icons.person, 'Profile', '/profile'),
          ],
        ),
      ),
      body: PageBody(
        children: [
          const Text(
            'Good morning!',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppColors.navy,
            ),
          ),
          const Text('Stay on track with your health today.'),
          const SizedBox(height: 18),
          InfoCard(
            color: AppColors.navy,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Today's Progress",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                const SizedBox(height: 12),
                Text(
                  '${medicines.length} medicines added',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  child: LinearProgressIndicator(
                    value: medicines.isEmpty ? 0.0 : 1.0,
                    minHeight: 9,
                    color: AppColors.mint,
                    backgroundColor: Colors.white24,
                  ),
                ),
              ],
            ),
          ),
          const SectionTitle('Quick Actions'),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/medicines'),
                  icon: const Icon(Icons.medication),
                  label: const Text('Medicines'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pushNamed(context, '/calendar'),
                  icon: const Icon(Icons.calendar_month),
                  label: const Text('Calendar'),
                ),
              ),
            ],
          ),
          const SectionTitle('Upcoming Medicines'),
          if (medicines.isEmpty)
            const Text(
              'No upcoming medicines.',
              style: TextStyle(color: Colors.black54),
            )
          else
            ...medicines.map(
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
            ),
          primaryButton(
            'View Daily Schedule',
            () => Navigator.pushNamed(context, '/schedule'),
          ),
        ],
      ),
    );
  }
}
