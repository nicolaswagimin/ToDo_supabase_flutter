import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'add_task_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  Future<List<dynamic>> getTasks() async {
    final data = await Supabase.instance.client
        .from('tasks')
        .select()
        .order('created_at');

    return data;
  }

  Future<void> toggleTask(String id, bool value) async {

    await Supabase.instance.client
        .from('tasks')
        .update({'completed': value})
        .eq('id', id);

    setState(() {});
  }

  double calculateProgress(List tasks) {

    if (tasks.isEmpty) return 0;

    int completed =
        tasks.where((task) => task['completed'] == true).length;

    return completed / tasks.length;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff2fbf9f),

      body: SafeArea(
        child: FutureBuilder(
          future: getTasks(),
          builder: (context, snapshot) {

            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final tasks = snapshot.data!;
            final progress = calculateProgress(tasks);

            return Column(
              children: [

                const SizedBox(height: 20),

                const Text(
                  "ToDo",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                /// PROGRESS CARD
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 25),
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: Row(
                    children: [

                      CircularPercentIndicator(
                        radius: 50,
                        lineWidth: 10,
                        percent: progress,
                        progressColor: const Color(0xff2fbf9f),
                        backgroundColor: Colors.grey.shade200,
                        center: Text(
                          "${(progress * 100).toInt()}%",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 20),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          const Text(
                            "Weekly Tasks",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "${tasks.length} Tasks",
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// MAIN WHITE PANEL
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(25),

                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(40),
                      ),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [

                            const Text(
                              "Today Tasks",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "${tasks.where((t) => t['completed']).length} of ${tasks.length}",
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        LinearPercentIndicator(
                          lineHeight: 8,
                          percent: progress,
                          progressColor: const Color(0xff2fbf9f),
                          backgroundColor: Colors.grey.shade200,
                          barRadius: const Radius.circular(10),
                        ),

                        const SizedBox(height: 25),

                        /// TASK LIST
                        Expanded(
                          child: ListView.builder(
                            itemCount: tasks.length,
                            itemBuilder: (context, index) {

                              final task = tasks[index];

                              return Container(
                                margin:
                                    const EdgeInsets.only(bottom: 15),

                                padding: const EdgeInsets.all(15),

                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius:
                                      BorderRadius.circular(15),
                                ),

                                child: Row(
                                  children: [

                                    Checkbox(
                                      value:
                                          task['completed'] ?? false,
                                      activeColor:
                                          const Color(0xff2fbf9f),
                                      onChanged: (value) {
                                        toggleTask(
                                            task['id'], value!);
                                      },
                                    ),

                                    Expanded(
                                      child: Text(
                                        task['title'],
                                        style: const TextStyle(
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),

                                    Container(
                                      padding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),

                                      decoration: BoxDecoration(
                                        color: const Color(
                                                0xff2fbf9f)
                                            .withOpacity(.2),
                                        borderRadius:
                                            BorderRadius.circular(
                                                10),
                                      ),

                                      child: const Text("10 AM"),
                                    )
                                  ],
                                ),
                              );
                            },
                          ),
                        )
                      ],
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),

      /// ADD TASK BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xff2fbf9f),
        child: const Icon(Icons.add),

        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddTaskPage(),
            ),
          ).then((_) {

            setState(() {});

          });

        },
      ),
    );
  }
}