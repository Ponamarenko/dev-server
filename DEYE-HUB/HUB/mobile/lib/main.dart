import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:deye_hub/app/app.dart';
import 'package:deye_hub/utils/logger.dart';

void main() async {
  // Инициализация логирования
  setupLogger();
  
  // Сохранение контекста для splash screen
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  
  // Настройка ориентации
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  // Запуск приложения
  runApp(const DeyeHubApp());
  
  // Удаление splash screen после инициализации
  FlutterNativeSplash.remove();
}

class DeyeHubApp extends StatelessWidget {
  const DeyeHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deye Hub',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        primaryColor: const Color(0xFF007cba),
        scaffoldBackgroundColor: const Color(0xFFf5f5f5),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          systemOverlayStyle: SystemUiOverlayStyle.dark,
        ),
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
      home: const App(),
    );
  }
}