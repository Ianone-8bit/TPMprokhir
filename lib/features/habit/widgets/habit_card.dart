import 'package:flutter/material.dart';
import '../models/habit_model.dart';

class HabitCard extends StatelessWidget {
  final HabitModel habit;
  final VoidCallback onToggle;
  final VoidCallback onLongPress;

  const HabitCard({
    super.key,
    required this.habit,
    required this.onToggle,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    bool isCompleted = habit.isCompletedToday == 1;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isCompleted ? Colors.green.shade100 : Colors.teal.shade100,
          child: Icon(
            isCompleted ? Icons.check : Icons.fitness_center,
            color: isCompleted ? Colors.green : Colors.teal,
          ),
        ),
        title: Text(
          habit.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            decoration: isCompleted ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text("${habit.category} • ${habit.timeOfDay}"),
        trailing: Checkbox(
          value: isCompleted,
          activeColor: Colors.green,
          onChanged: (val) => onToggle(),
        ),
        onLongPress: onLongPress,
      ),
    );
  }
}
