import 'package:bytelogik_assignment/providers/counter_provider.dart';
import 'package:bytelogik_assignment/screens/home_screen.dart';
import 'package:bytelogik_assignment/screens/login_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Web Firebase config
  const firebaseOptions = FirebaseOptions(
    apiKey: "AIzaSyDCBwFv0VlKDGjr7KDKlwsiUfvFqCmNAjQ",
    appId: "1:849850077022:android:af672f1865f599c5c449cf",
    messagingSenderId: "849850077022",
    projectId: "byte-logik-assignment",
    authDomain: "byte-logik-assignment.firebaseapp.com",
    storageBucket: "byte-logik-assignment.appspot.com",
  );

  await Firebase.initializeApp(
    options: firebaseOptions,
  );

  //await Firebase.initializeApp();

  await GetStorage.init(); // GetStorage init
  runApp(const  ProviderScope(child: MyApp()));
}


class MyApp extends ConsumerWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoggedIn = ref.watch(loginStateProvider);
    return GetMaterialApp(
      title: 'ByteLogik Interview',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: isLoggedIn ? const HomeScreen() : const LoginScreen(),
    );
  }
}
