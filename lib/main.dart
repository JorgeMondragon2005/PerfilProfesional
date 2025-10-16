import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart'; // 1. Import añadido
import 'src/features/profile/presentation/screens/profile_screen.dart';

// 2. La función main ahora es 'async'
void main() async {
  // 3. Estas dos líneas preservan el splash screen mientras la app se inicializa
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 4. Se remueve el splash screen cuando la app está lista para mostrarse
    FlutterNativeSplash.remove();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
        )
      ),
      home: const ProfileScreen(),
    );
  }
}