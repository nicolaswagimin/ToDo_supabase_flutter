import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});

  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String category = "Education";

  DateTime? selectedDate;

  Future<void> saveTask() async {

    await Supabase.instance.client.from('tasks').insert({

      'title': titleController.text,
      'description': descriptionController.text,
      'category': category,
      'completed': false,
      'due_date': selectedDate?.toIso8601String()

    });

    Navigator.pop(context);
  }

  Future<void> pickDate() async {

    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Widget categoryButton(String text) {

    final selected = category == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          category = text;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected ? const Color(0xff2fbf9f) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff2fbf9f),

      body: SafeArea(
        child: Column(
          children: [

            const SizedBox(height: 20),

            const Text(
              "Adding Task",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 30),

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

                    const Text("Task Title"),

                    TextField(
                      controller: titleController,
                    ),

                    const SizedBox(height: 20),

                    const Text("Description"),

                    TextField(
                      controller: descriptionController,
                    ),

                    const SizedBox(height: 20),

                    const Text("Select Date"),

                    const SizedBox(height: 10),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff2fbf9f),
                      ),
                      onPressed: pickDate,
                      child: Text(
                        selectedDate == null
                            ? "Choose Date"
                            : selectedDate.toString().split(" ")[0],
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text("Category"),

                    const SizedBox(height: 10),

                    Wrap(
                      spacing: 10,
                      children: [

                        categoryButton("Healthy"),
                        categoryButton("Design"),
                        categoryButton("Job"),
                        categoryButton("Education"),
                        categoryButton("Sport"),

                      ],
                    ),

                    const Spacer(),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff2fbf9f),
                        ),

                        onPressed: saveTask,

                        child: const Text(
                          "Confirm Adding",
                          style: TextStyle(fontSize: 16),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}