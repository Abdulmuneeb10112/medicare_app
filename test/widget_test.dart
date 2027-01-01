import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:medicare/app/injection_container.dart';
import 'package:medicare/app/medicare_app.dart';
import 'package:medicare/core/providers/theme_provider.dart';
import 'package:medicare/features/calendar/presentation/screens/calendar_screen.dart';
import 'package:medicare/features/medicine/data/datasources/medicine_local_data_source.dart';
import 'package:medicare/features/medicine/domain/entities/medicine_entity.dart';
import 'package:medicare/features/medicine/domain/services/medicine_alarm_scheduler.dart';
import 'package:medicare/features/medicine/presentation/providers/medicine_provider.dart';
import 'package:medicare/features/medicine/presentation/screens/add_medicine.dart';

void main() {
  late _TestMedicineAlarmScheduler alarmScheduler;

  setUp(() async {
    await di.reset();
    initializeDependencies();
    alarmScheduler = _TestMedicineAlarmScheduler();
    di.unregister<MedicineAlarmScheduler>();
    di.registerSingleton<MedicineAlarmScheduler>(alarmScheduler);
  });

  testWidgets('MediCare app launches successfully', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MediCareApp());

    expect(find.text('MediCare'), findsOneWidget);
    expect(find.text('Your daily medicine companion'), findsOneWidget);
    expect(find.byType(MediCareApp), findsOneWidget);
  });

  testWidgets('User-added medicine is stored at runtime', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<MedicineProvider>(
        create: (_) => di<MedicineProvider>(),
        child: const MaterialApp(home: AddMedicine()),
      ),
    );

    await tester.enterText(find.byType(TextField).at(0), 'Aspirin');
    await tester.enterText(find.byType(TextField).at(1), '1 tablet');
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pump();
    await tester.tap(find.text('Save Medicine'));
    await tester.pump();

    final medicines = di<MedicineLocalDataSource>().getAll();
    expect(medicines, hasLength(1));
    expect(medicines.single.name, 'Aspirin');
    expect(alarmScheduler.scheduled, hasLength(1));
  });

  test('Enabling and disabling an alarm schedules and cancels it', () async {
    final provider = di<MedicineProvider>();
    final medicine = MedicineEntity(
      id: 'medicine-1',
      name: 'Aspirin',
      dose: '1 tablet',
      type: 'Tablet',
      time: '8:00 AM',
      alarmEnabled: false,
      alarmHour: 8,
      alarmMinute: 0,
    );

    await provider.addMedicine(medicine);
    await provider.setAlarm(medicine, true);
    expect(alarmScheduler.scheduled, hasLength(1));
    expect(provider.medicines.single.alarmEnabled, isTrue);

    await provider.setAlarm(provider.medicines.single, false);
    expect(alarmScheduler.cancelled, hasLength(1));
    expect(provider.medicines.single.alarmEnabled, isFalse);
  });

  testWidgets('Dark mode switch changes the app theme mode', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MediCareApp());
    await tester.pump(const Duration(seconds: 2));

    di<ThemeProvider>().setDarkMode(true);
    await tester.pump();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.dark);
  });

  testWidgets('Calendar shows correct weekdays and leap-year dates', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider<MedicineProvider>(
        create: (_) => di<MedicineProvider>(),
        child: MaterialApp(
          home: CalendarScreen(initialDate: DateTime(2024, 2, 1)),
        ),
      ),
    );

    expect(find.text('February 2024'), findsOneWidget);
    expect(find.text('Mon'), findsOneWidget);
    expect(find.text('Sun'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.text('Thursday, February 1, 2024'), findsOneWidget);
    expect(find.text('29'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, 400));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Next month'));
    await tester.pumpAndSettle();

    expect(find.text('March 2024'), findsOneWidget);
    expect(find.text('31'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.text('Friday, March 1, 2024'), findsOneWidget);
  });
}

class _TestMedicineAlarmScheduler implements MedicineAlarmScheduler {
  final List<MedicineEntity> scheduled = [];
  final List<MedicineEntity> cancelled = [];

  @override
  Future<void> initialize() async {}

  @override
  Future<void> schedule(MedicineEntity medicine) async {
    scheduled.add(medicine);
  }

  @override
  Future<void> cancel(MedicineEntity medicine) async {
    cancelled.add(medicine);
  }

  @override
  Future<void> showTestNotification() async {}
}
