import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_colors.dart';
import 'features/packing_list/data/local_storage.dart';
import 'features/packing_list/presentation/views/splash_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await PackingLocalStorage.init();
  runApp(const TravelPackingApp());
}

class TravelPackingApp extends StatelessWidget {
  const TravelPackingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel Packing Checklist',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.primaryDark,
        useMaterial3: true,
      ),
      home: const SplashView(),
    );
  }
}
