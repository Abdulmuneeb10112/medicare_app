import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class ScreenShell extends StatelessWidget {
  final String title;
  final Widget child;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  const ScreenShell({
    super.key,
    required this.title,
    required this.child,
    this.actions,
    this.floatingActionButton,
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      actions: actions,
    ),
    body: SafeArea(child: child),
    floatingActionButton: floatingActionButton,
  );
}

class PageBody extends StatelessWidget {
  final List<Widget> children;
  const PageBody({super.key, required this.children});

  @override
  Widget build(BuildContext context) =>
      ListView(padding: const EdgeInsets.all(20), children: children);
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 10),
    child: Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.navy,
      ),
    ),
  );
}

class InfoCard extends StatelessWidget {
  final Widget child;
  final Color color;
  const InfoCard({super.key, required this.child, this.color = Colors.white});

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(18),
      boxShadow: const [
        BoxShadow(
          color: Color(0x10233152),
          blurRadius: 15,
          offset: Offset(0, 5),
        ),
      ],
    ),
    child: Material(type: MaterialType.transparency, child: child),
  );
}

class MedicineTile extends StatelessWidget {
  final String name, dose, time, status;
  final VoidCallback? onTap;

  const MedicineTile({
    super.key,
    required this.name,
    required this.dose,
    required this.time,
    this.status = 'Upcoming',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) => InfoCard(
    child: ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFFEEF0FB),
          borderRadius: BorderRadius.circular(13),
        ),
        child: const Icon(Icons.medication, color: AppColors.primary),
      ),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(dose),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(time, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(
            status,
            style: TextStyle(
              fontSize: 11,
              color: status == 'Taken' ? Colors.green : AppColors.primary,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget primaryButton(String text, VoidCallback onPressed) => SizedBox(
  width: double.infinity,
  height: 50,
  child: ElevatedButton(
    onPressed: onPressed,
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
    ),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
  ),
);
