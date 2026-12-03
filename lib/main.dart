import 'package:flutter/material.dart';

void main() {
  runApp(const StudentHubApp());
}

// APP START

class StudentHubApp extends StatelessWidget {
  const StudentHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudentHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
      ),
      home: const MainScreen(),
    );
  }
}

// TASK MODEL

class StudentTask {
  String title;
  bool completed;

  StudentTask({
    required this.title,
    this.completed = false,
  });
}

// MAIN SCREEN

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  int totalClasses = 20;
  int attendedClasses = 17;

  final List<StudentTask> tasks = [
    StudentTask(title: 'Complete SwiftUI Project'),
    StudentTask(title: 'Prepare DBMS Assignment'),
    StudentTask(
      title: 'Submit Data Structures Lab',
      completed: true,
    ),
    StudentTask(title: 'Prepare for Internal Exam'),
  ];

  int get attendance {
    if (totalClasses == 0) return 0;

    return ((attendedClasses / totalClasses) * 100).round();
  }

  void markPresent() {
    setState(() {
      totalClasses++;
      attendedClasses++;
    });
  }

  void markAbsent() {
    setState(() {
      totalClasses++;
    });
  }

  void addTask(String title) {
    if (title.trim().isEmpty) return;

    setState(() {
      tasks.add(StudentTask(title: title.trim()));
    });
  }

  void toggleTask(int index, bool value) {
    setState(() {
      tasks[index].completed = value;
    });
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardPage(
        attendance: attendance,
        totalClasses: totalClasses,
        attendedClasses: attendedClasses,
        tasks: tasks,
      ),
      AttendancePage(
        attendance: attendance,
        totalClasses: totalClasses,
        attendedClasses: attendedClasses,
        onPresent: markPresent,
        onAbsent: markAbsent,
      ),
      TasksPage(
        tasks: tasks,
        onAdd: addTask,
        onToggle: toggleTask,
        onDelete: deleteTask,
      ),
      const ProfilePage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Attendance',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Tasks',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// DASHBOARD PAGE

class DashboardPage extends StatelessWidget {
  final int attendance;
  final int totalClasses;
  final int attendedClasses;
  final List<StudentTask> tasks;

  const DashboardPage({
    super.key,
    required this.attendance,
    required this.totalClasses,
    required this.attendedClasses,
    required this.tasks,
  });

  @override
  Widget build(BuildContext context) {
    final completed = tasks.where((t) => t.completed).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'StudentHub',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Hello, Uday! 👋',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Welcome to your student dashboard',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: InfoCard(
                    title: 'Attendance',
                    value: '$attendance%',
                    icon: Icons.calendar_month,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InfoCard(
                    title: 'Assignments',
                    value: '${tasks.length}',
                    icon: Icons.book,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: InfoCard(
                    title: 'Subjects',
                    value: '06',
                    icon: Icons.menu_book,
                    color: Colors.purple,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InfoCard(
                    title: 'Completed',
                    value: '$completed',
                    icon: Icons.check_circle,
                    color: Colors.green,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              "Today's Schedule",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 14),

            const ScheduleTile(
              time: '09:00 AM',
              subject: 'Data Structures',
              room: 'Room 201',
            ),

            const ScheduleTile(
              time: '11:00 AM',
              subject: 'Database Management',
              room: 'Room 105',
            ),

            const ScheduleTile(
              time: '02:00 PM',
              subject: 'Swift Programming',
              room: 'Lab 302',
            ),

            const SizedBox(height: 25),

            const Text(
              'Attendance Overview',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('$attendedClasses / $totalClasses classes attended'),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: totalClasses == 0
                          ? 0
                          : attendedClasses / totalClasses,
                      minHeight: 10,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// INFORMATION CARD

class InfoCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const InfoCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: color.withValues(alpha: 0.10),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

// SCHEDULE TILE

class ScheduleTile extends StatelessWidget {
  final String time;
  final String subject;
  final String room;

  const ScheduleTile({
    super.key,
    required this.time,
    required this.subject,
    required this.room,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(
          Icons.access_time,
          color: Colors.blue,
        ),
        title: Text(
          subject,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(room),
        trailing: Text(
          time,
          style: const TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ATTENDANCE PAGE

class AttendancePage extends StatelessWidget {
  final int attendance;
  final int totalClasses;
  final int attendedClasses;
  final VoidCallback onPresent;
  final VoidCallback onAbsent;

  const AttendancePage({
    super.key,
    required this.attendance,
    required this.totalClasses,
    required this.attendedClasses,
    required this.onPresent,
    required this.onAbsent,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Attendance'),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 15),

              SizedBox(
                height: 210,
                width: 210,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: totalClasses == 0
                          ? 0
                          : attendance / 100,
                      strokeWidth: 16,
                      backgroundColor: Colors.grey.shade300,
                      color: Colors.blue,
                      strokeCap: StrokeCap.round,
                    ),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$attendance%',
                            style: const TextStyle(
                              fontSize: 38,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            'Attendance',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  AttendanceStat(
                    value: '$attendedClasses',
                    label: 'Present',
                  ),
                  AttendanceStat(
                    value: '${totalClasses - attendedClasses}',
                    label: 'Absent',
                  ),
                  AttendanceStat(
                    value: '$totalClasses',
                    label: 'Total',
                  ),
                ],
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onPresent,
                  icon: const Icon(Icons.check_circle),
                  label: const Text('Mark Present'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onAbsent,
                  icon: const Icon(Icons.cancel),
                  label: const Text('Mark Absent'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AttendanceStat extends StatelessWidget {
  final String value;
  final String label;

  const AttendanceStat({
    super.key,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

// TASK PAGE

class TasksPage extends StatelessWidget {
  final List<StudentTask> tasks;
  final Function(String) onAdd;
  final Function(int, bool) onToggle;
  final Function(int) onDelete;

  const TasksPage({
    super.key,
    required this.tasks,
    required this.onAdd,
    required this.onToggle,
    required this.onDelete,
  });

  void showAddDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Assignment'),
          content: TextField(
            controller: controller,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Enter assignment name',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  onAdd(controller.text);
                  Navigator.pop(dialogContext);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final completed = tasks.where((t) => t.completed).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Assignments'),
        actions: [
          IconButton(
            onPressed: () => showAddDialog(context),
            icon: const Icon(Icons.add_circle),
            tooltip: 'Add Assignment',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: ListTile(
                leading: const Icon(
                  Icons.assignment_turned_in,
                  color: Colors.blue,
                ),
                title: Text('$completed of ${tasks.length} completed'),
                subtitle: const Text('Your task progress'),
              ),
            ),
          ),

          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Text('No assignments. Add a new task!'),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 5,
                        ),
                        child: ListTile(
                          leading: Checkbox(
                            value: task.completed,
                            onChanged: (value) {
                              onToggle(index, value ?? false);
                            },
                          ),
                          title: Text(
                            task.title,
                            style: TextStyle(
                              decoration: task.completed
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                          trailing: IconButton(
                            onPressed: () => onDelete(index),
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAddDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}

// PROFILE PAGE

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 55,
            backgroundColor: Color(0xFFE3F0FF),
            child: Icon(
              Icons.person,
              size: 65,
              color: Colors.blue,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Uday Pratap Singh',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'B.Tech CSE - iOS',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 30),

          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.school, color: Colors.blue),
                  title: Text('University'),
                  subtitle: Text('SGT University'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.computer, color: Colors.blue),
                  title: Text('Course'),
                  subtitle: Text('B.Tech'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.code, color: Colors.blue),
                  title: Text('Specialization'),
                  subtitle: Text('iOS Development'),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.calendar_today, color: Colors.blue),
                  title: Text('Academic Year'),
                  subtitle: Text('2026-2027'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'About StudentHub',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'StudentHub is a student productivity application '
                    'that helps manage attendance, assignments and '
                    'daily academic schedules in one place.',
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Version 1.0',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}