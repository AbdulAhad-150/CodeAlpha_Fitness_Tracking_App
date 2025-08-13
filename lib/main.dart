// FILE: lib/main.dart
import 'package:appfitness/providers/activity_provider.dart';
import 'package:appfitness/screens/add_activity.dart';
import 'package:appfitness/screens/dashboard.dart';
import 'package:appfitness/screens/history.dart';
import 'package:appfitness/screens/splash_Screen.dart';
// import 'package:appfitness/screens/splash_Screen.dart';
import 'package:flutter/material.dart';
// import 'package:path/path.dart';
import 'package:provider/provider.dart';
// import 'package:flutter_fitness_tracker/providers/activity_provider.dart';
// import 'package:flutter_fitness_tracker/screens/dashboard.dart';
// import 'package:flutter_fitness_tracker/screens/add_activity.dart';
// import 'package:flutter_fitness_tracker/screens/history.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FitnessApp());
}

class FitnessApp extends StatelessWidget {
  const FitnessApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ActivityProvider()..loadActivities(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Fitness Tracker',
        theme: ThemeData(
          primarySwatch: Colors.indigo,
          scaffoldBackgroundColor: const Color(0xFFF6F7FB),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => SplashScreen(),
          // '/SplashScreen': (context) => SplashScreen(),
          '/dashboard': (_) => const DashboardScreen(),
          '/add': (_) => const AddActivityScreen(),
          '/history': (_) => const HistoryScreen(),
        },
      ),
    );
  }
}
