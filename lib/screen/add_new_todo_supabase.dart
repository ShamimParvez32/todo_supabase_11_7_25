import 'dart:math';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo_supabase_11_7_25/data/model/model.dart';


//

class AddNewTodoSupabase extends StatefulWidget {
  const AddNewTodoSupabase({super.key});

  @override
  State<AddNewTodoSupabase> createState() => _AddNewTodoSupabaseState();
}

class _AddNewTodoSupabaseState extends State<AddNewTodoSupabase> {
  final TextEditingController _titleTEController = TextEditingController();
  final TextEditingController _descriptionTEController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();


  Future<void> addSupabase() async {
    final Todo item = Todo(
      id: Random().nextInt(100).toInt(),
      title: _titleTEController.text.trim(),
      description: _descriptionTEController.text.trim(),
    );
    await Supabase.instance.client.from('todo').insert(item.toMap());
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text('Add todo')),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _titleTEController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                    labelText: 'Title',
                    hintText: 'Write title',
                  ),

                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'write your title here';
                    }
                    return null;
                  },

                ),
                SizedBox(height: 8),
                TextFormField(
                  controller: _descriptionTEController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    hintText: 'Write description',
                  ),
                  validator: (String? value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'write your description here';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () async {
                    // Add async here
                    if (_formKey.currentState!.validate()) {
                      await addSupabase();
                      Navigator.pop(context);// Add parentheses and await
                    }
                  },
                  child: Text('Add'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
