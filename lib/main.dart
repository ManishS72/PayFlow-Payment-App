import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:payflow/firebase_options.dart';
import 'package:payflow/providers/transaction_provider.dart';
import 'package:payflow/screens/forgot_screen.dart';
import 'package:payflow/screens/home_screen.dart';
import 'package:payflow/screens/login_screen.dart';
import 'package:payflow/screens/onboarding_screen.dart';
import 'package:payflow/screens/onboarding_second_screen.dart';
import 'package:payflow/screens/onboarding_third_screen.dart';
import 'package:payflow/screens/signup_screen.dart';
import 'package:payflow/screens/welcome_screen.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PayFlow Payments App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
        home: ChangeNotifierProvider(
        create: (context) => TransactionProvider(),
        child: HomeScreen(),
      ),
    );
  }
}
