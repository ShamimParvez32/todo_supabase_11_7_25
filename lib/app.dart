import 'package:flutter/material.dart';

import 'screen/todo_list_screen_supabase.dart';

class app extends StatelessWidget {
  const app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TodoListScreen());
  }
}