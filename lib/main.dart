import 'package:flutter/material.dart';
import 'models/reminder.dart';
import 'services/api_service.dart';
import 'services/notificationS_service.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationsService.init();
  runApp(const ReminderApp());
}
class ReminderApp extends StatelessWidget {
  const ReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reminder Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ReminderListScreen(),
    );
  }
}

class ReminderListScreen extends StatefulWidget {
  const ReminderListScreen({super.key});

  @override
  State<ReminderListScreen> createState() => _ReminderListScreenState();
}
class _ReminderListScreenState extends State<ReminderListScreen> {
final ApiService api=ApiService();
  late List<Reminder> _reminders;
  @override
  void initState() {
    super.initState();
    fetchReminders();
  }
@override
void fetchReminders() async{
 
      _reminders = await api.getReminders();
      setState(() {
        {}
      });
  
  }
  @override
void addReminder(Reminder reminder) async {
  final newReminder = Reminder(
    id: reminder.id,
    title: reminder.title,
    description: reminder.description,
    dateTime: reminder.dateTime,
  );
  await api.addReminder(newReminder);
  fetchReminders();
  await NotificationsService.showNotification(
    title: 'New Reminder Added',
    body: reminder.title,
  );
}

@override
void updateReminder(int id, Reminder reminder) async {
  final updatedReminder = Reminder(
    id: reminder.id,
    title: reminder.title,
    description: reminder.description,
    dateTime: reminder.dateTime,
  );
  await api.updateReminder(id, updatedReminder);
  fetchReminders();
  await NotificationsService.showNotification(
    title: 'Reminder Updated',
    body: reminder.title,
  );
}
void deleteReminder(int id) async {
  await api.deleteReminder(id);
  fetchReminders();
  await NotificationsService.showNotification(
    title: 'Reminder Deleted',
    body: 'A reminder has been deleted',
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders'),
      ),
      body: ListView.builder(
        itemCount: _reminders.length,
        itemBuilder: (context, index) {
          final r=_reminders[index];
          return Dismissible(key: key(r.id), direction: DismissDirection.horizontal,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerLeft,padding: EdgeInsets.symmetric(horizontal: 20),
            child: Icon(Icons.delete,color: Colors.white,),
          ),
            secondaryBackground: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,padding: EdgeInsets.symmetric(horizontal: 20),
              child: Icon(Icons.delete,color: Colors.white,),
            ),
          
          onDismissed: (direction) => {
            deleteReminder(r.id!),
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('deleted')));
          },
          
child: ListTile(
            title: Text(r.title),
            subtitle: Text(r.description),
            trailing: Text(r.dateTime.toString())
          )
          );
        }
      ),
       
    );
  }
}