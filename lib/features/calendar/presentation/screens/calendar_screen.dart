import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/core/widgets/common_widgets.dart';
import 'package:medicare/features/medicine/presentation/providers/medicine_provider.dart';

const _monthNames = <String>[
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

const _weekdayNames = <String>['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
const _fullWeekdayNames = <String>[
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key, this.initialDate});

  final DateTime? initialDate;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _selectedDate;
  late DateTime _visibleMonth;

  @override
  void initState() {
    super.initState();
    _selectedDate = _dateOnly(widget.initialDate ?? DateTime.now());
    _visibleMonth = DateTime(_selectedDate.year, _selectedDate.month);
  }

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  void _changeMonth(int offset) {
    final month = DateTime(_visibleMonth.year, _visibleMonth.month + offset);
    final lastDay = DateTime(month.year, month.month + 1, 0).day;
    setState(() {
      _visibleMonth = month;
      _selectedDate = DateTime(
        month.year,
        month.month,
        _selectedDate.day.clamp(1, lastDay),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final medicines = context.watch<MedicineProvider>().medicines;
    final firstWeekdayOffset = _visibleMonth.weekday - 1;
    final daysInMonth = DateTime(
      _visibleMonth.year,
      _visibleMonth.month + 1,
      0,
    ).day;
    final today = _dateOnly(DateTime.now());

    return ScreenShell(
      title: 'Medicine Calendar',
      child: PageBody(
        children: [
          InfoCard(
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      tooltip: 'Previous month',
                      onPressed: () => _changeMonth(-1),
                      icon: const Icon(Icons.chevron_left),
                    ),
                    Expanded(
                      child: Text(
                        '${_monthNames[_visibleMonth.month - 1]} ${_visibleMonth.year}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Next month',
                      onPressed: () => _changeMonth(1),
                      icon: const Icon(Icons.chevron_right),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: _weekdayNames
                      .map(
                        (weekday) => Expanded(
                          child: Center(
                            child: Text(
                              weekday,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 8),
                GridView.builder(
                  itemCount: firstWeekdayOffset + daysInMonth,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    childAspectRatio: 1.25,
                  ),
                  itemBuilder: (context, index) {
                    if (index < firstWeekdayOffset) {
                      return const SizedBox.shrink();
                    }

                    final day = index - firstWeekdayOffset + 1;
                    final date = DateTime(
                      _visibleMonth.year,
                      _visibleMonth.month,
                      day,
                    );
                    final isSelected = date == _selectedDate;
                    final isToday = date == today;

                    return Padding(
                      padding: const EdgeInsets.all(2),
                      child: Material(
                        color: isSelected
                            ? Theme.of(context).colorScheme.primary
                            : Colors.transparent,
                        shape: CircleBorder(
                          side: isToday && !isSelected
                              ? BorderSide(
                                  color: Theme.of(context).colorScheme.primary,
                                )
                              : BorderSide.none,
                        ),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => setState(() => _selectedDate = date),
                          child: Center(
                            child: Text(
                              '$day',
                              style: TextStyle(
                                color: isSelected
                                    ? Theme.of(context).colorScheme.onPrimary
                                    : null,
                                fontWeight: isSelected || isToday
                                    ? FontWeight.bold
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Text(
            '${_fullWeekdayNames[_selectedDate.weekday - 1]}, '
            '${_monthNames[_selectedDate.month - 1]} ${_selectedDate.day}, '
            '${_selectedDate.year}',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SectionTitle('Scheduled medicines'),
          if (medicines.isEmpty)
            const Text('No medicines scheduled.')
          else
            ...medicines.map(
              (medicine) => MedicineTile(
                name: medicine.name,
                dose: medicine.dose,
                time: medicine.time,
              ),
            ),
        ],
      ),
    );
  }
}
