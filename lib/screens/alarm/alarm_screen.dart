import 'package:flutter/material.dart';
import '../../ core/models/alarm_model.dart';

class AlarmScreen extends StatefulWidget {
  const AlarmScreen({super.key});

  @override
  State<AlarmScreen> createState() => _AlarmScreenState();
}

class _AlarmScreenState extends State<AlarmScreen> {
  List<AlarmModel> alarms = [
    AlarmModel(hour: 7, minute: 0),
    AlarmModel(hour: 9, minute: 50, isActive: false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المنبّه')),
      body: ListView.builder(
        itemCount: alarms.length,
        itemBuilder: (context, index) {
          final alarm = alarms[index];
          return Card(
            margin: const EdgeInsets.all(12),
            child: ListTile(
              title: Text(
                '${alarm.hour.toString().padLeft(2, '0')}:${alarm.minute.toString().padLeft(2, '0')}',
                style: const TextStyle(fontSize: 28),
              ),
              trailing: Switch(
                value: alarm.isActive,
                onChanged: (value) {
                  setState(() {
                    alarm.isActive = value;
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
