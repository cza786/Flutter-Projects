// import 'package:flutter/material.dart';
// import 'third_screen.dart';

// class SecondOuterScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Second Screen - Mixed")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text("Outer is Stateless"),
//             const SizedBox(height: 20),
//             InnerStatefulPart(),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               child: const Text("Go to Third Screen"),
//               onPressed: () {
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (context) => ThirdScreen()),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class InnerStatefulPart extends StatefulWidget {
//   @override
//   _InnerStatefulPartState createState() => _InnerStatefulPartState();
// }

// class _InnerStatefulPartState extends State<InnerStatefulPart> {
//   int counter = 0;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text("Inner is Stateful, Count: $counter"),
//         ElevatedButton(
//           onPressed: () {
//             setState(() {
//               counter++;
//             });
//           },
//           child: const Text("Increase"),
//         ),
//       ],
//     );
//   }
// }
