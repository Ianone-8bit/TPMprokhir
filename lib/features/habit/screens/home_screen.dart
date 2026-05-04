import 'package:flutter/material.dart';
import '../models/habit_model.dart';
import '../../../core/database/database_helper.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<HabitModel> _habits = [];
  String _searchQuery = "";
  String _selectedCategory = "All";

  @override
  void initState() {
    super.initState();
    _loadHabits();
  }

  Future<void> _loadHabits() async {
    final data = await DatabaseHelper.instance.getAllHabits();
    setState(() {
      _habits = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Logic Filter & Search
    final filteredHabits = _habits.where((habit) {
      bool matchesSearch = habit.title.toLowerCase().contains(_searchQuery.toLowerCase());
      bool matchesCategory = _selectedCategory == "All" || habit.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Habits", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_active), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Cari habit...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),
          
          // Category Filter (Horizontal Scroll)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: ["All", "Health", "Productivity", "Mindset"].map((cat) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: _selectedCategory == cat,
                    onSelected: (val) => setState(() => _selectedCategory = cat),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 10),

          // Habit List
          Expanded(
            child: filteredHabits.isEmpty 
              ? const Center(child: Text("Belum ada habit. Tambahkan yuk!"))
              : ListView.builder(
                  itemCount: filteredHabits.length,
                  itemBuilder: (context, index) {
                    final habit = filteredHabits[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.teal.withOpacity(0.1),
                          child: Icon(Icons.fitness_center, color: Colors.teal),
                        ),
                        title: Text(habit.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text("${habit.category} • ${habit.timeOfDay}"),
                        trailing: Checkbox(
                          value: habit.isCompletedToday == 1,
                          onChanged: (val) {
                            // Logic update status di sini nanti
                          },
                        ),
                      ),
                    );
                  },
                ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Logic tambah habit di sini nanti
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}