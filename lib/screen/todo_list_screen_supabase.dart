import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:todo_supabase_11_7_25/screen/add_new_todo_supabase.dart';
import 'package:todo_supabase_11_7_25/data/model/model.dart';




class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  late List<Map<String, dynamic>> _todolist = [];



  int _currentPage = 0;
  int _limit = 5;



// In the fetchData method:
  Future<void> fetchData() async {
    final response = await Supabase.instance.client
        .from('todo')
        .select()
        .order('id', ascending: true)
        .range(_currentPage * _limit, (_currentPage + 1) * _limit - 1);

    for (var i in response as List) {
      final data = Todo.fromMap(i);
      _todolist.add({
        'id': data.id,
        'title': data.title,
        'description': data.description,
        'status': data.status, // Now storing the enum value directly
      });
    }
    setState(() {});
  }


//


  // In the _updateStatus method:
  Future<void> _updateStatus(int index, TodoStatus changeStatus) async {

      final itemId = _todolist[index]['id'];
      final statusString = changeStatus.toString().split('.').last;

      // Update in Supabase
      await Supabase.instance.client
          .from('todo')
          .update({'status': statusString})
          .eq('id', itemId);

      // Update local state
      setState(() {
        _todolist[index]['status'] = changeStatus;
      });

      Navigator.pop(context);
    }


Future <void> _deleteTodo(dynamic id) async {
await Supabase.instance.client.from('todo').delete().eq('id', id);
setState(() {
  _todolist.removeWhere((item) => item['id'] == id);
});
}


void loadMore() {
  setState(() {
    _currentPage++;
  });
  fetchData();
}


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Todo List')),
      body: Visibility(
        visible: _todolist.isNotEmpty,
        replacement: Center(child: Text('Empty list')),
        child: ListView.builder(
          itemCount: _todolist.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(_todolist[index]['title']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_todolist[index]['description']),
                  Text('Status: ${_todolist[index]['status'].toString().split('.').last}'),
                ],
              ),
              trailing: Wrap(
                children: [
                  IconButton(
                  onPressed: () { _buildShowDialog(index); },
                  icon: Icon(Icons.edit),color: Colors.black54,
                   ),
                  IconButton(onPressed: (){_deleteTodo(_todolist[index]['id']);

                  }, icon: Icon(Icons.delete))
                ],
              )
            );
          },
        ),
      ),


       floatingActionButton: Stack(
         children: [
           Positioned(
             bottom: 20,
             right: 200,
             child: FloatingActionButton(
               heroTag: 'fab1', // Important when using multiple FABs
               onPressed: () {
                 loadMore();
                 },
                child: Icon(Icons.download_for_offline))
             ),

           Positioned(
             bottom: 20, // Position above the first FAB
             right: 100,
             child: FloatingActionButton(
               heroTag: 'fab2', // Unique heroTag required
               onPressed: () {Navigator.push(context,
                   MaterialPageRoute(builder: (context)=> AddNewTodoSupabase()));
                 },
               child: Icon(Icons.add),
             ),
           ),
         ],
       ),

      /*floatingActionButton: SpeedDial(
        icon: Icons.menu,
        activeIcon: Icons.close,
        children: [
          SpeedDialChild(
            child: Icon(Icons.share),
            label: 'Share',
            onTap: () {},
          ),
          SpeedDialChild(
            child: Icon(Icons.favorite),
            label: 'Favorite',
            onTap: () {},
          ),
        ],
      ),*/

     );

  }

  void _buildShowDialog(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Change Status'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text('Idle'),
                onTap: () {
                  _updateStatus(index, TodoStatus.idle);
                },
              ),
              Divider(),
              ListTile(
                title: Text('In Progress'),
                onTap: () {
                  _updateStatus(index, TodoStatus.inProgress);
                },
              ),
              Divider(),
              ListTile(
                title: Text('Done'),
                onTap: () {
                  _updateStatus(index, TodoStatus.done);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}