// import 'package:flutter/material.dart';
// import 'first_screen.dart';

// class ThirdScreen extends StatefulWidget {
//   @override
//   _ThirdScreenState createState() => _ThirdScreenState();
// }

// class _ThirdScreenState extends State<ThirdScreen> {
//   int counter = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Third Screen - Stateful")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text("This whole screen is Stateful"),
//             const SizedBox(height: 20),
//             Text("Counter: $counter"),
//             ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   counter++;
//                 });
//               },
//               child: const Text("Increase"),
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               child: const Text("Back to Main Page"),
//               onPressed: () {
//                 Navigator.pushAndRemoveUntil(
//                   context,
//                   MaterialPageRoute(builder: (context) => FirstScreen()),
//                   (route) => false, // remove all previous screens
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
