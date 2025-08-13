// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
//
// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final SplashScreenController controller = Get.put(SplashScreenController());
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Container(
//         decoration: const BoxDecoration(
//             color: Colors.white24
//         ),
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//
//
//               ScaleTransition(
//                 scale: controller.scaleAnimation,
//                 child: const Column(
//                   children: [
//                     ClipOval(
//                       child: Padding(
//                         padding: EdgeInsets.all(25.0),
//                         child: Icon(
//                           Icons.assessment,
//                           size: 120,
//                           color: Colors.pink,
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: 20),
//
//                     Text(
//                       "Welcome to",
//                       style: TextStyle(
//                         fontSize: 22,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.pinkAccent,
//                         shadows: [
//                           Shadow(
//                             blurRadius: 10,
//                             color: Colors.black26,
//                             offset: Offset(2, 2),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Text(
//                       "ByteLogik  Assignment",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.deepPurple,
//                         letterSpacing: 1.2,
//                         shadows: [
//                           Shadow(
//                             blurRadius: 8,
//                             color: Colors.black12,
//                             offset: Offset(1, 1),
//                           ),
//                         ],
//                       ),
//                     ),
//
//                   ],
//                 ),
//               ),
//
//
//
//
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
//
// class SplashScreenController extends GetxController with GetSingleTickerProviderStateMixin {
//   late AnimationController animationController;
//   late Animation<double> scaleAnimation;
//   RxString loginStatus = ''.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     animationController = AnimationController(
//       duration: const Duration(seconds: 3),
//       vsync: this,
//     )..repeat(reverse: true);
//
//     scaleAnimation = CurvedAnimation(
//       parent: animationController,
//       curve: Curves.fastOutSlowIn,
//     );
//
//     Future.delayed(const Duration(seconds: 3), () {
//       //Get.offAll(() => HomeScreen());
//     });
//   }
//
//   @override
//   void onClose() {
//     animationController.dispose();
//     super.onClose();
//   }
//
//
// }
//
//
