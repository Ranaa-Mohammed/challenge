import 'package:flutter/material.dart';

class Challenge2 extends StatefulWidget {
   Challenge2({super.key});

  @override
  State<Challenge2> createState() => _Challenge2State();
}

class _Challenge2State extends State<Challenge2> {
  bool? redSuccess;

   bool? greenSuccess;

   bool? blueSuccess;

   @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(
              'Physics Playground'
          ),
        ),
      ),
      body: Column(
        // mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
                     children: [
                       Draggable<Color>(
                 childWhenDragging: Container(
                   height: 40,
                   width: 40,
                   decoration: BoxDecoration(
                     shape: BoxShape.circle,
                     color: Colors.red.withOpacity(0.3),
                   ),
                 ),
                 feedback: Container(
                   height: 40,
                   width: 40,
                   decoration: BoxDecoration(
                     shape: BoxShape.circle,
                     color: Colors.red,
                   ),
                 ),
                 child: Container(
                   height: 40,
                   width: 40,
                   decoration: BoxDecoration(
                     shape: BoxShape.circle,
                     color: Colors.red,
                   ),
                 ),
                         data: Colors.red,
             ),
                       SizedBox(width: 60,),
                       Draggable<Color>(
                         data: Colors.blue.shade200,
                         childWhenDragging: Container(
                           height: 40,
                           width: 40,
                           decoration: BoxDecoration(
                             shape: BoxShape.circle,
                             color: Colors.blue.shade200.withOpacity(0.4),
                           ),
                         ),
                         feedback: Container(
                           height: 40,
                           width: 40,
                           decoration: BoxDecoration(
                             shape: BoxShape.circle,
                             color: Colors.blue.shade200,
                           ),
                         ),
                         child: Container(
                           height: 40,
                           width: 40,
                           decoration: BoxDecoration(
                             shape: BoxShape.circle,
                             color: Colors.blue.shade200,
                           ),
                         ),
                       ),
                       SizedBox(width: 60,),
                       Draggable<Color>(
                         data: Colors.green,
                         childWhenDragging: Container(
                           height: 40,
                           width: 40,
                           decoration: BoxDecoration(
                             shape: BoxShape.circle,
                             color: Colors.green.withOpacity(0.3),
                           ),
                         ),
                         feedback: Container(
                           height: 40,
                           width: 40,
                           decoration: BoxDecoration(
                             shape: BoxShape.circle,
                             color: Colors.green,
                           ),
                         ),
                         child: Container(
                           height: 40,
                           width: 40,
                           decoration: BoxDecoration(
                             shape: BoxShape.circle,
                             color: Colors.green,
                           ),
                         ),
                       ),
                     ],
            ),
          ),
          SizedBox(height: 300,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Row(
              children: [
                DragTarget(
                  onAccept: (data) {
                    setState(() {
                      redSuccess = (data == Colors.red);
                    });
                  },
                    builder: (context, _, _) {
                      return AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.red, width: 3),
                          color: redSuccess == true ? Colors.red.withOpacity(0.7) :
                          redSuccess == false ? Colors.black26 : Colors.red.shade100,
                        ),
                        child: Center(
                          child: redSuccess == true ? Icon(Icons.check, color: Colors.white, size: 20,) : Text(
                              redSuccess == false ? "x" : "",
                            style: TextStyle(
                              fontSize: 20,
                            ),
                          ),
                        ),
                      );
                    },
                ),
                Spacer(),
                DragTarget(
                  onAccept: (data) {
                    setState(() {
                      blueSuccess = (data == Colors.blue.shade200);
                    });
                  },
                  builder: (context, _, _) {
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue.shade200, width: 3),
                        color: blueSuccess == true ? Colors.blue.shade200.withOpacity(0.7) :
                        blueSuccess == false ? Colors.black26 : Colors.blue.shade50,
                      ),
                      child: Center(
                        child: blueSuccess == true ? Icon(Icons.check, color: Colors.white, size: 20,) : Text(
                          blueSuccess == false ? "x" : "",
                          style: TextStyle(
                            fontSize: 20,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                Spacer(),
                DragTarget(
                  onAccept: (data) {
                    setState(() {
                      greenSuccess = (data == Colors.green);
                    });
                  },
                  builder: (context, _, _) {
                    return AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.green, width: 3),
                        color: greenSuccess == true ? Colors.green.withOpacity(0.7) :
                        greenSuccess == false ? Colors.black26 : Colors.green.shade50,
                      ),
                      child: Center(
                        child: greenSuccess == true ? Icon(Icons.check, color: Colors.white, size: 20,) : Text(
                          greenSuccess == false ? "x" : "",
                          style: TextStyle(
                            fontSize: 20,
                          ),
                        ),
                      ),
                    );
                  },
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}
