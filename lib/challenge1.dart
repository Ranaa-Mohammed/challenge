import 'package:flutter/material.dart';

class Challenge1 extends StatefulWidget {
   Challenge1({super.key});

  @override
  State<Challenge1> createState() => _Challenge1State();
}

class _Challenge1State extends State<Challenge1> {
  List<Map<String, dynamic>> items = [
   { "title" : "Complete Flutter Assignment" , "check" : false } ,
    { "title" : "Review Clean Architecture" , "check" : true } ,
    { "title" : "Practice Widget Catalog" , "check" : false } ,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
              'Task Manager'
          ),
        ),
      ),
      body: ReorderableListView.builder(
           itemBuilder: (context, index) {
             final item = items[index];
              return Dismissible(
                 key: ValueKey(item["title"]),
               confirmDismiss: (direction) {
               return  showDialog(
                   context: context,
                   builder: (context) {
                     return AlertDialog(
                       title: Text("Confirm Delete"),
                       content: Text("Delete \"${item["title"]}\""),
                       actions: [
                         TextButton(
                             onPressed: () {
                               Navigator.of(context).pop(false);
                             },
                             child: Text("Cancel"),
                         ),
                         TextButton(
                           onPressed: () {
                             Navigator.of(context).pop(true);
                           },
                           child: Text("Delete"),
                         ),
                       ],
                     );
                   },
               );
               },
               onDismissed: (direction) {
                   setState(() {
                     items.removeAt(index);
                   });
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                       content: Row(
                         children: [
                           Text("Task Delete"),
                           Spacer(),
                           TextButton(
                             onPressed: () {
                               setState(() {
                                 items.insert(index, item);
                               });
                               ScaffoldMessenger.of(context).hideCurrentSnackBar();
                             },
                             child: Text("Undo"),
                           ),
                         ],
                       ),
                   ),
                   );
               },

                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 20),
                  child: Icon(Icons.delete, color: Colors.white,),
                ),
                 child: Card(
                    child: ListTile(
                      leading: Icon(Icons.drag_handle),
                      title: Text(
                          item["title"],
                        style: TextStyle(
                          decoration: item["check"] ? TextDecoration.lineThrough : TextDecoration.none,
                        ),
                      ),
                     trailing: Checkbox(
                         value: item["check"],
                         onChanged: (value) {
                           setState(() {
                             item["check"] = value;
                           });
                         },
                     ),
                    ),

                 ),
               );
           },
          itemCount: items.length,
          onReorder: (oldIndex, newIndex) {
               setState(() {
                 if(newIndex > oldIndex) newIndex--;
                 final item = items.removeAt(oldIndex);
                 items.insert(newIndex, item);
               });
          },
      ),
    );
  }
}
