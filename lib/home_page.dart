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
    return await Supabase.instance.client
        .from('tasks')
        .select()
        .order('created_at');
  }

  Future<void> toggleTask(String id, bool value) async {

    await Supabase.instance.client
        .from('tasks')
        .update({'completed': value})
        .eq('id', id);

    setState(() {});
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

            int completed =
                tasks.where((t) => t['completed'] == true).length;

            int pending =
                tasks.where((t) => t['completed'] == false).length;

            double percent =
                tasks.isEmpty ? 0 : completed / tasks.length;

            return Column(
              children: [

                const SizedBox(height: 20),

                const Text(
                  "ToDo",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                /// CARD
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                  ),

                  child: Row(
                    children: [

                      CircularPercentIndicator(
                        radius: 45,
                        lineWidth: 10,
                        percent: percent,
                        progressColor: const Color(0xff2fbf9f),
                        backgroundColor: Colors.grey.shade200,
                        center: Text("${(percent * 100).toInt()}%"),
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

                          Row(
                            children: [

                              /// COMPLETED
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),

                                decoration: BoxDecoration(
                                  color: Colors.green.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),

                                child: Text("$completed"),
                              ),

                              const SizedBox(width: 10),

                              /// PENDING
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 6),

                                decoration: BoxDecoration(
                                  color: Colors.red.shade100,
                                  borderRadius: BorderRadius.circular(8),
                                ),

                                child: Text("$pending"),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// WHITE PANEL
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),

                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(40),
                      ),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          "Today Tasks  $completed of ${tasks.length}",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        LinearPercentIndicator(
                          percent: percent,
                          lineHeight: 8,
                          progressColor: const Color(0xff2fbf9f),
                          backgroundColor: Colors.grey.shade200,
                        ),

                        const SizedBox(height: 20),

                        Expanded(
                          child: ListView.builder(
                            itemCount: tasks.length,
                            itemBuilder: (context, index) {

                              final task = tasks[index];

                              return Container(
                                margin: const EdgeInsets.only(bottom: 10),
                                padding: const EdgeInsets.all(15),

                                decoration: BoxDecoration(
                                  color: Colors.grey.shade100,
                                  borderRadius: BorderRadius.circular(15),
                                ),

                                child: Row(
                                  children: [

                                    Checkbox(
                                      value: task['completed'] ?? false,
                                      activeColor:
                                          const Color(0xff2fbf9f),
                                      onChanged: (value) {
                                        toggleTask(
                                            task['id'], value!);
                                      },
                                    ),

                                    Expanded(
                                      child: Text(task['title']),
                                    ),

                                    Container(
                                      padding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 6),

                                      decoration: BoxDecoration(
                                        color: Colors.green.shade100,
                                        borderRadius:
                                            BorderRadius.circular(10),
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

      /// BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xff2fbf9f),
        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.pie_chart),
            label: "",
          ),
        ],
      ),
    );
  }
}