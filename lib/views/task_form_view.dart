import 'package:flutter/material.dart';
import '../models/database.dart';
import '../controllers/task_controller.dart';

class TaskForm extends StatefulWidget {
  final DateTime selectedDate;
  final Task? task;

  const TaskForm({super.key, required this.selectedDate, this.task});

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final controller = TaskController();
  TimeOfDay? selectedTime;

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      titleCtrl.text = widget.task!.title;
      descCtrl.text = widget.task!.description ?? '';
      selectedTime = TimeOfDay(
        hour: int.parse(widget.task!.time!.split(':')[0]),
        minute: int.parse(widget.task!.time!.split(':')[1]),
      );
    }
  }

  void _save() async {
    final title = titleCtrl.text;
    final desc = descCtrl.text;
    final timeStr = selectedTime != null
        ? "${selectedTime!.hour}:${selectedTime!.minute}"
        : null;

    final dateTime = selectedTime != null
        ? DateTime(
            widget.selectedDate.year,
            widget.selectedDate.month,
            widget.selectedDate.day,
            selectedTime!.hour,
            selectedTime!.minute,
          )
        : widget.selectedDate;

    if (widget.task == null) {
      await controller.addTask(
        Task(
          id: 0,
          title: title,
          description: desc,
          date: widget.selectedDate,
          time: timeStr,
        ),
      );
    } else {
      await controller.updateTask(
        Task(
          id: widget.task!.id,
          title: title,
          description: desc,
          date: widget.selectedDate,
          time: timeStr,
        ),
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task != null ? 'Edit Task' : 'Add Task'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  selectedTime == null
                      ? 'No Time Selected'
                      : 'Time: ${selectedTime!.format(context)}',
                ),
                const Spacer(),
                TextButton(
                  onPressed: () async {
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: selectedTime ?? TimeOfDay.now(),
                    );
                    if (picked != null) setState(() => selectedTime = picked);
                  },
                  child: const Text('Pick Time'),
                ),
              ],
            ),
            const Spacer(),
            ElevatedButton(onPressed: _save, child: const Text('Save Task')),
          ],
        ),
      ),
    );
  }
}
