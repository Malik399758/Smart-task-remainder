import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../controllers/task_controller.dart';
import 'add_task_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Provider.of<TaskController>(context);

    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Smart Task Manager",style: GoogleFonts.poppins(
            color: Colors.white
          ),)),

      body: controller.tasks.isEmpty
          ? Center(child: Text("No Tasks Available",style:GoogleFonts.poppins(),))
          : ListView.builder(
        itemCount: controller.tasks.length,
        itemBuilder: (context, index) {
          final task = controller.tasks[index];

          return Card(
            color: Colors.white,
            margin: const EdgeInsets.all(10),
            child: ListTile(
              title: Text(
                task.title,
                style: TextStyle(
                  decoration: task.isCompleted
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),
              subtitle: Text(task.dateTime.toString()),
              leading: Checkbox(
                checkColor: Colors.green,
                activeColor: Colors.black,
                value: task.isCompleted,
                onChanged: (_) => controller.toggleTask(index),
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline_rounded,color: Colors.red,),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                    ),
                    builder: (context) {
                      return Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            const Icon(
                              Icons.warning_amber_rounded,
                              color: Colors.red,
                              size: 50,
                            ),

                            const SizedBox(height: 10),

                             Text(
                              "Delete Task?",
                              style:GoogleFonts.arima(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            Text(
                              "Are you sure you want to delete this task? This action cannot be undone.",
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(color: Colors.grey),
                            ),

                            const SizedBox(height: 20),

                            Row(
                              children: [

                                // CANCEL BUTTON
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: Text("Cancel",style: GoogleFonts.poppins(
                                      color: Colors.black
                                    ),),
                                  ),
                                ),

                                const SizedBox(width: 10),

                                // DELETE BUTTON
                                Expanded(
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                    ),
                                    onPressed: () {
                                      controller.deleteTask(index);
                                      Navigator.pop(context);
                                    },
                                    child:  Text("Delete",style: GoogleFonts.poppins(
                                      color: Colors.white
                                    ),),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add,color: Colors.white,),
        onPressed: () {
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const AddTaskView()));
        },
      ),
    );
  }
}