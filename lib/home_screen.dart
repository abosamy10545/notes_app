import 'package:flutter/material.dart';
import 'package:task_sqflite_noteapp/core/utils/app_color.dart';
import 'package:task_sqflite_noteapp/db/db.dart';
import 'package:task_sqflite_noteapp/model/model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My notes',
          style: TextStyle(
            color: AppColors.appBarText,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.appBarBackground,
      ),
      body: FutureBuilder(
        future: DatabaseHelper.instance.getTask(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('NO Notes Yet'));
          } else {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                return Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.all(15),
                  padding: EdgeInsets.all(15),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 255, 255, 255),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.secondaryText,
                        offset: Offset(2, 2),
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Title:${snapshot.data![index].title}',
                            style: TextStyle(color: AppColors.primaryText),
                          ),
                          IconButton(
                            onPressed: () async {
                              await DatabaseHelper.instance.deleteTask(
                                snapshot.data![index].id!,
                              );
                              setState(() {});
                            },
                            icon: Icon(
                              Icons.delete,
                              color: AppColors.iconPrimary,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'Description:${snapshot.data![index].description}',
                        style: TextStyle(color: AppColors.primaryText),
                      ),
                    ],
                  ),
                );
              },
            );
          }
        },
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.fabBackground,
        onPressed: () {},
        child: IconButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (ctx) {
                return Container(
                  padding: EdgeInsets.all(20),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    spacing: 10,
                    children: [
                      TextField(
                        controller: titleController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text(
                            'Title:',
                            style: TextStyle(color: AppColors.primaryText),
                          ),
                        ),
                      ),
                      TextField(
                        controller: descriptionController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          label: Text(
                            'Description:',
                            style: TextStyle(color: AppColors.primaryText),
                          ),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          DatabaseHelper.instance.insertTask(
                            Model(
                              title: titleController.text,
                              description: descriptionController.text,
                            ),
                          );
                          setState(() {});
                          Navigator.pop(context);
                        },

                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            AppColors.appBarBackground,
                          ),
                          fixedSize: WidgetStateProperty.all(
                            Size(double.infinity, 50),
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            AppColors.appBarText,
                          ),
                        ),
                        child: Text('save'),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          titleController.clear();
                          descriptionController.clear();
                          Navigator.pop(context);
                        },
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            AppColors.appBarBackground,
                          ),
                          fixedSize: WidgetStateProperty.all(
                            Size(double.infinity, 50),
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            AppColors.appBarText,
                          ),
                        ),
                        child: Text('Delete'),
                      ),
                    ],
                  ),
                );
              },
            );
          },
          icon: Icon(Icons.add, color: AppColors.fabIcon),
        ),
      ),
    );
  }
}
