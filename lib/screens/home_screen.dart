import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/habit_provider.dart';
import '../models/habits.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text(
            style: TextStyle(
                color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
            'My habits'),
      ),
      body: Consumer<HabitProvider>(
        builder: (context, habitProvider, child) {
          if (habitProvider.habits.isEmpty) {
            //return _buildEmptyState();
          }
          //return _buildHabitList(HabitProvider());
          return Text('data');
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddHabitDialog(context),
        backgroundColor: Colors.indigo,
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}

void _showAddHabitDialog(BuildContext context) {
  final nameController = TextEditingController();
  final descriptionContreoller = TextEditingController();
  String selectedEmoji = '';
  String selectedCategory = '';

  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text('New habit'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: nameController,
            decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Habit name',
                hintText: 'eg. Health'),
          ),
          SizedBox(
            height: 10,
          ),
          TextField(
            controller: descriptionContreoller,
            decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Description',
                hintText: 'Short description'),
          )
        ],
      ),
    ),
  );
}

class _buildHabitList {}

class _buildEmptyState {}
