import 'package:flutter/material.dart';
import 'package:lockated_task/views/task_form_view.dart';
import '../controllers/task_controller.dart';
import '../models/database.dart';
import 'package:intl/intl.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime selectedDate = DateTime.now();
  final TaskController controller = TaskController();
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  void _loadTasks() async {
    tasks = await controller.getTasks(selectedDate);
    setState(() {});
  }

  void _onDateTap(DateTime date) {
    setState(() {
      selectedDate = date;
    });
    _loadTasks();
  }

  Widget _buildCalendar() {
    DateTime firstDay = DateTime(selectedDate.year, selectedDate.month, 1);
    int daysInMonth = DateUtils.getDaysInMonth(firstDay.year, firstDay.month);

    return GridView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: daysInMonth,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
      ),
      itemBuilder: (_, index) {
        final day = index + 1;
        final date = DateTime(firstDay.year, firstDay.month, day);
        final isSelected =
            date.day == selectedDate.day &&
            date.month == selectedDate.month &&
            date.year == selectedDate.year;
        return GestureDetector(
          onTap: () => _onDateTap(date),
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue : Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            alignment: Alignment.center,
            child: Text(
              '$day',
              style: TextStyle(color: isSelected ? Colors.white : Colors.black),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dateStr = DateFormat.yMMMMd().format(selectedDate);

    return Scaffold(
      appBar: AppBar(title: const Text('Task Calendar')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            _buildCalendar(),
            const SizedBox(height: 10),
            Text(
              "Tasks for $dateStr",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (_, i) {
                  final task = tasks[i];
                  return ListTile(
                    title: Text(task.title),
                    subtitle: Text(task.description ?? ''),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TaskForm(
                              task: task,
                              selectedDate: selectedDate,
                            ),
                          ),
                        );
                        _loadTasks();
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => TaskForm(selectedDate: selectedDate),
            ),
          );
          _loadTasks();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
