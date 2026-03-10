// import 'package:flutter/material.dart';
// import 'package:firebase_database/firebase_database.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {

//   final DatabaseReference db =
//       FirebaseDatabase.instance.ref("tasks");

//   final TextEditingController taskController =
//       TextEditingController();

//   // ADD TASK
//   void addTask() {

//     if (taskController.text.trim().isEmpty) return;

//     db.push().set({
//       "task": taskController.text,
//       "completed": false
//     });

//     taskController.clear();
//   }

//   // DELETE TASK
//   void deleteTask(String key) {
//     db.child(key).remove();
//   }

//   // TOGGLE COMPLETE
//   void toggleComplete(String key, bool status) {
//     db.child(key).update({
//       "completed": !status
//     });
//   }

//   // UPDATE TASK
//   void updateTask(String key, String task) {
//     db.child(key).update({
//       "task": task
//     });
//   }

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(

//       appBar: AppBar(
//         title: const Text("Todo App"),
//         centerTitle: true,
//       ),

//       body: Column(
//         children: [

//           // INPUT FIELD
//           Padding(
//             padding: const EdgeInsets.all(12),

//             child: Row(
//               children: [

//                 Expanded(
//                   child: TextField(
//                     controller: taskController,

//                     decoration: InputDecoration(
//                       hintText: "Enter new task",
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                   ),
//                 ),

//                 const SizedBox(width: 10),

//                 ElevatedButton(
//                   onPressed: addTask,
//                   child: const Icon(Icons.add),
//                 )

//               ],
//             ),
//           ),

//           const Divider(),

//           // TASK LIST
//           Expanded(
//             child: StreamBuilder(
//               stream: db.onValue,
//               builder: (context, snapshot) {

//                 if (!snapshot.hasData ||
//                     snapshot.data!.snapshot.value == null) {

//                   return const Center(
//                     child: Text(
//                       "No Tasks Yet",
//                       style: TextStyle(fontSize: 18),
//                     ),
//                   );
//                 }

//                 Map data = snapshot.data!.snapshot.value as Map;

//                 List tasks = data.entries.toList();

//                 return ListView.builder(
//                   itemCount: tasks.length,

//                   itemBuilder: (context, index) {

//                     var task = tasks[index];

//                     String key = task.key;

//                     String text = task.value["task"];

//                     bool completed = task.value["completed"];

//                     return Card(
//                       margin: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 6),

//                       elevation: 3,

//                       child: ListTile(

//                         leading: Checkbox(
//                           value: completed,

//                           onChanged: (value) {
//                             toggleComplete(key, completed);
//                           },
//                         ),

//                         title: Text(
//                           text,

//                           style: TextStyle(
//                             fontSize: 16,

//                             decoration: completed
//                                 ? TextDecoration.lineThrough
//                                 : null,
//                           ),
//                         ),

//                         trailing: Row(
//                           mainAxisSize: MainAxisSize.min,

//                           children: [

//                             IconButton(
//                               icon: const Icon(Icons.edit,
//                                   color: Colors.blue),

//                               onPressed: () {

//                                 TextEditingController
//                                 editController =
//                                 TextEditingController(
//                                     text: text);

//                                 showDialog(
//                                   context: context,

//                                   builder: (context) {

//                                     return AlertDialog(

//                                       title:
//                                       const Text("Edit Task"),

//                                       content: TextField(
//                                         controller: editController,
//                                       ),

//                                       actions: [

//                                         TextButton(
//                                           onPressed: () {

//                                             updateTask(
//                                                 key,
//                                                 editController.text);

//                                             Navigator.pop(context);
//                                           },

//                                           child:
//                                           const Text("Update"),
//                                         )

//                                       ],
//                                     );
//                                   },
//                                 );
//                               },
//                             ),

//                             IconButton(
//                               icon: const Icon(Icons.delete,
//                                   color: Colors.red),

//                               onPressed: () {
//                                 deleteTask(key);
//                               },
//                             )

//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 );
//               },
//             ),
//           )

//         ],
//       ),
//     );
//   }
// }








import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart'; // ← added

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin {
  final DatabaseReference db = FirebaseDatabase.instance.ref("tasks");
  final TextEditingController _taskController = TextEditingController();

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _taskController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _signOut() async {
    try {
      await FirebaseAuth.instance.signOut();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Signed out successfully')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error signing out: $e')),
        );
      }
    }
  }

  void _addTask() {
    final text = _taskController.text.trim();
    if (text.isEmpty) return;

    db.push().set({
      "task": text,
      "completed": false,
      "createdAt": ServerValue.timestamp,
    });

    _taskController.clear();
  }

  void _toggleComplete(String key, bool current) {
    db.child(key).update({"completed": !current});
  }

  void _deleteTask(String key) {
    db.child(key).remove();
  }

  void _updateTask(String key, String newText) {
    final trimmed = newText.trim();
    if (trimmed.isEmpty) return;
    db.child(key).update({"task": trimmed});
  }

  List<MapEntry> _filterTasks(Map? data, String filter) {
    if (data == null) return [];
    final list = data.entries.toList();

    if (filter == 'pending') {
      return list.where((e) => !(e.value['completed'] ?? false)).toList();
    }
    if (filter == 'completed') {
      return list.where((e) => e.value['completed'] ?? false).toList();
    }
    return list;
  }

  double _getFontScaleFactor(double width) {
    if (width > 1200) return 1.25;
    if (width > 800) return 1.15;
    if (width > 600) return 1.08;
    return 1.0;
  }

  double _getHorizontalPadding(double width) {
    if (width > 1200) return 120;
    if (width > 800) return 80;
    if (width > 600) return 32;
    return 16;
  }

  Widget _buildTaskList(String filter, Map? rawData) {
    final filtered = _filterTasks(rawData, filter);

    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final scale = _getFontScaleFactor(screenWidth);
        final hPadding = _getHorizontalPadding(screenWidth);

        if (filtered.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.playlist_add_check_rounded,
                  size: 90 * scale,
                  color: Colors.blueGrey.shade200,
                ),
                SizedBox(height: 12 * scale),
                Text(
                  filter == 'all'
                      ? "No tasks yet"
                      : filter == 'pending'
                          ? "Nothing pending 🎉"
                          : "No completed tasks",
                  style: TextStyle(
                    fontSize: 17 * scale,
                    color: Colors.blueGrey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 11 * scale),
                Text(
                  "Add your first task above!",
                  style: TextStyle(
                    fontSize: 16 * scale,
                    color: Colors.blueGrey.shade500,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.fromLTRB(hPadding, 12, hPadding, 17),
          itemCount: filtered.length,
          itemBuilder: (context, i) {
            final entry = filtered[i];
            final key = entry.key as String;
            final val = entry.value as Map;

            final task = val['task'] as String? ?? 'Untitled';
            final done = val['completed'] as bool? ?? false;

            return Card(
              elevation: 2,
              shadowColor: Colors.blueGrey.withOpacity(0.15),
              margin: EdgeInsets.only(bottom: 12 * scale),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20 * scale,
                  vertical: 8 * scale,
                ),
                leading: Checkbox(
                  value: done,
                  activeColor: Colors.blue.shade700,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  onChanged: (_) => _toggleComplete(key, done),
                ),
                title: Text(
                  task,
                  style: TextStyle(
                    fontSize: 17 * scale,
                    color: done ? const Color.fromARGB(255, 73, 93, 112) : Colors.black87,
                    fontWeight: done ? FontWeight.w500 : FontWeight.w600,
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.edit_outlined,
                          color: Colors.blue.shade700, size: 28 * scale),
                      tooltip: 'Edit',
                      onPressed: () {
                        final editCtrl = TextEditingController(text: task);
                        showDialog(
                          context: context,
                          builder: (_) => AlertDialog(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            title: Text("Edit Task", style: TextStyle(fontSize: 20 * scale)),
                            content: TextField(
                              controller: editCtrl,
                              autofocus: true,
                              style: TextStyle(fontSize: 16 * scale),
                              decoration: InputDecoration(
                                hintText: "Update your task...",
                                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("Cancel", style: TextStyle(fontSize: 16 * scale)),
                              ),
                              TextButton(
                                onPressed: () {
                                  _updateTask(key, editCtrl.text);
                                  Navigator.pop(context);
                                },
                                child: Text("Save",
                                    style: TextStyle(color: Colors.blue.shade700, fontSize: 16 * scale)),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete_outline,
                          color: Colors.red.shade700, size: 28 * scale),
                      tooltip: 'Delete',
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Delete Task?", style: TextStyle(fontSize: 20 * scale)),
                            content: Text("This action cannot be undone.",
                                style: TextStyle(fontSize: 16 * scale)),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("Cancel", style: TextStyle(fontSize: 16 * scale)),
                              ),
                              TextButton(
                                onPressed: () {
                                  _deleteTask(key);
                                  Navigator.pop(context);
                                },
                                child: Text("Delete",
                                    style: TextStyle(color: Colors.red, fontSize: 16 * scale)),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tasks"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white.withOpacity(0.94),
        foregroundColor: Colors.black87,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.redAccent),
            tooltip: 'Sign Out',
            onPressed: _signOut,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blue.shade700,
          unselectedLabelColor: Colors.grey.shade700,
          indicatorColor: Colors.blue.shade700,
          indicatorWeight: 3,
          tabs: const [
            Tab(text: "All"),
            Tab(text: "Pending"),
            Tab(text: "Completed"),
          ],
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFBBDEFB),
              Color(0xFFFFFFFF),
            ],
            stops: [0.0, 0.4, 1.0],
          ),
        ),
        child: Column(
          children: [
            // Input area - responsive padding & sizes
            LayoutBuilder(
              builder: (context, constraints) {
                final w = constraints.maxWidth;
                final hPadding = _getHorizontalPadding(w);
                final fontScale = _getFontScaleFactor(w);

                return Container(
                  padding: EdgeInsets.fromLTRB(hPadding, 8, hPadding, 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.96),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blueGrey.withOpacity(0.12),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _taskController,
                          textCapitalization: TextCapitalization.sentences,
                          style: TextStyle(fontSize: 16 * fontScale),
                          decoration: InputDecoration(
                            hintText: "Add a new task...",
                            hintStyle: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 15 * fontScale,
                            ),
                            filled: true,
                            fillColor: Colors.blueGrey.shade50,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 8 * fontScale.clamp(0.9, 1.3),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          onSubmitted: (_) => _addTask(),
                        ),
                      ),
                      SizedBox(width: 16),
                      ElevatedButton(
                        onPressed: _addTask,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(
                            horizontal: 28,
                            vertical: 8 * fontScale.clamp(0.9, 1.3),
                          ),
                          backgroundColor: Colors.blue.shade700,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          elevation: 2,
                        ),
                        child: Text(
                          "ADD",
                          style: TextStyle(fontSize: 13 * fontScale),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const Divider(height: 1, thickness: 1, color: Colors.blueGrey),

            Expanded(
              child: StreamBuilder<DatabaseEvent>(
                stream: db.onValue,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final data = snapshot.data?.snapshot.value as Map<dynamic, dynamic>?;

                  return TabBarView(
                    controller: _tabController,
                    children: [
                      _buildTaskList('all', data),
                      _buildTaskList('pending', data),
                      _buildTaskList('completed', data),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}