import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class TodoPage extends StatelessWidget {
final todoController = TextEditingController();


final todos = FirebaseFirestore.instance.collection('todos');


void addTodo(String text) {
todos.add({
'text': text,
'userId': FirebaseAuth.instance.currentUser!.uid,
'createdAt': Timestamp.now(),
});
}


@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('My Exams')),
body: Column(
children: [
Padding(
padding: const EdgeInsets.all(8),
child: Row(
children: [
Expanded(
child: TextField(controller: todoController),
),
IconButton(
icon: const Icon(Icons.add),
onPressed: () {
addTodo(todoController.text);
todoController.clear();
},
)
],
),
),
Expanded(
child: StreamBuilder(
stream: todos
.where('userId', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
.snapshots(),
builder: (context, snapshot) {
if (!snapshot.hasData) return const CircularProgressIndicator();


return ListView(
children: snapshot.data!.docs.map<Widget>((doc) {
return ListTile(title: Text(doc['text']));
}).toList(),
);
},
),
)
],
),
);
}
}