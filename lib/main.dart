import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:house_sales/models/house_model.dart';
import 'package:house_sales/pages/home_page.dart';
import 'package:house_sales/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Cerrar cajas existentes (si las hay)
  await Hive.close();

  // 2. Inicializar Hive
  await Hive.initFlutter();

  // 3. Registrar adaptador
  Hive.registerAdapter(HouseAdapter());

  // 4. Abrir cajas con tipos explícitos (AMBAS con tipo House)
  await Hive.openBox<House>('houses');
  await Hive.openBox<House>('favorites'); // Cambiado a House también

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'House Sales',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const HomePage(),
    );
  }
}
