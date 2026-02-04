import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';

// Screens & Providers
import 'package:agrawal_jewellers/features/splash/splash_screen.dart';
import 'providers/home_screen/home_provider.dart';
import 'providers/cart_screen/cart_provider.dart';
import 'providers/product_card_screen/product_card_details_provider.dart';
import 'providers/profile_provider/profile_provider.dart';

void main() {
  // [UI_LOGIC_MARKER]: Initializing Flutter engine bindings
  WidgetsFlutterBinding.ensureInitialized();

  // [UI_LOGIC_MARKER]: Global UI Overlay configuration for premium branding
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(
    MultiProvider(
      providers: [
        // [BACKEND_REQUIRED_HERE #1]
        // [Logic: Triggering Home Data Fetch (API call) immediately on App Launch]
        ChangeNotifierProvider(create: (_) {
          debugPrint("BACKEND_POINT_#1: MultiProvider Initialized - Starting loadHomeData()");
          return HomeProvider()..loadHomeData();
        }),

        // [BACKEND_REQUIRED_HERE #2]
        // [Logic: Initializing Cart, Product, and Profile states]
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => ProductDetailProvider()),
        ChangeNotifierProvider(create: (_) => ProfileProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF323B8B);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agrawal Jewellers',

      // [UI_LOGIC_MARKER]: Centralized Theme Engine for the entire app
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
          surface: Colors.white,
        ),

        textTheme: const TextTheme(
          displayLarge: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
          bodyMedium: TextStyle(color: Colors.black87, letterSpacing: 0.2),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: primaryColor),
        ),
      ),

      // [UI_LOGIC_MARKER]: Defining the entry point of the application
      home: const SplashScreen(),
    );
  }
}