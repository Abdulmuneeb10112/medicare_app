class MedicineEntity {
  final String id;
  final String name;
  final String dose;
  final String type;
  final String time;
  final String instructions;
  final bool alarmEnabled;
  final int? alarmHour;
  final int? alarmMinute;

  MedicineEntity({
    String? id,
    required this.name,
    required this.dose,
    required this.type,
    required this.time,
    this.instructions = '',
    this.alarmEnabled = true,
    this.alarmHour,
    this.alarmMinute,
  }) : id = id ?? DateTime.now().microsecondsSinceEpoch.toString();

  MedicineEntity copyWith({bool? alarmEnabled}) => MedicineEntity(
    id: id,
    name: name,
    dose: dose,
    type: type,
    time: time,
    instructions: instructions,
    alarmEnabled: alarmEnabled ?? this.alarmEnabled,
    alarmHour: alarmHour,
    alarmMinute: alarmMinute,
  );
}
