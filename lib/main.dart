import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:question2/splash/splash1.dart';
import 'firebase_options.dart';

ValueNotifier<double> fontScale = ValueNotifier(0.85);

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
    // Only font scaling is kept
    return ValueListenableBuilder<double>(
      valueListenable: fontScale,
      builder: (context, scale, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            primarySwatch: Colors.deepOrange,
            scaffoldBackgroundColor: const Color(0xffFFF3E0),
            cardColor: Colors.white,
            listTileTheme: const ListTileThemeData(
              tileColor: Colors.white,
            ),
          ),
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaleFactor: scale),
              child: child!,
            );
          },
          home: const Splash1(),
        );
      },
    );
  }
}
