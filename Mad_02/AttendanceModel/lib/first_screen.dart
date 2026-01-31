// import 'package:flutter/material.dart';

// class FirstScreen extends StatelessWidget {
//   const FirstScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Flutter Widgets Demo Updated"),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // TEXT WIDGET
//               const Text(
//                 "Welcome to Flutter Updated Demo",
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//               ),

//               const SizedBox(height: 20),

//               // IMAGE WIDGET (local asset)
            

//               const SizedBox(height: 20),

//               // IMAGE instead of ICON
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceAround,
//                 children: [
//                   Image.asset("assets/images/Ali1.jpg", width: 50, height: 50),
//                   Image.asset("assets/images/Ali2.jpg", width: 50, height: 50),
//                   Image.asset("assets/images/Ali3.jpg", width: 50, height: 50),
//                   Image.asset("assets/images/Ali4.jpg", width: 50, height: 50),

//                 ],
//               ),

//               const SizedBox(height: 20),

//               // BUTTON WIDGET
//               ElevatedButton.icon(
//                 onPressed: () {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("Button Clicked!")),
//                   );
//                 },
//                 icon: const Icon(Icons.touch_app),
//                 label: const Text("Press Here"),
//               ),

//               const SizedBox(height: 20),

//               // CONTAINER WIDGET with child
//               Container(
//                 height: 100,
//                 width: double.infinity,
//                 decoration: BoxDecoration(
//                   color: Colors.lightBlueAccent.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(12),
//                   border: Border.all(color: Colors.blue, width: 2),
//                 ),
//                 child: const Center(
//                   child: Text(
//                     "This Container now has border & rounded corners",
//                     style: TextStyle(fontSize: 16),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // STACK WIDGET
//               Stack(
//                 alignment: Alignment.center,
//                 children: [
//                   Container(height: 120, width: 120, color: Colors.green),
//                   Container(height: 80, width: 80, color: Colors.yellow),
//                   const Text("Stacked Text",
//                       style: TextStyle(color: Colors.black, fontSize: 16)),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               // CHANGED: Instead of Padding -> Card Widget
//               Card(
//                 elevation: 5,
//                 color: Colors.purple.shade100,
//                 child: const Padding(
//                   padding: EdgeInsets.all(16.0),
//                   child: Text("This text is inside a Card widget"),
//                 ),
//               ),

//               const SizedBox(height: 20),

//               // MARGIN (via Container with EdgeInsets) with new widget inside
//               Container(
//                 margin: const EdgeInsets.all(20.0),
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: Colors.tealAccent.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Column(
//                   children: const [
//                     Text("This container has margin & padding"),
//                     SizedBox(height: 10),
//                     LinearProgressIndicator(value: 0.6),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
