import 'package:ecommerce_app/core/providers/app_provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';
import 'package:ecommerce_app/firebase_options.dart';
import 'package:ecommerce_app/core/services/product_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:ecommerce_app/features/splash/splash_screen.dart';

void main() async {
  debugPrint("App main started...");
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint("WidgetsFlutterBinding initialized.");

  // Initialize Supabase
  await supabase.Supabase.initialize(
    url: 'https://gjxdmvpzaewqcguaiyko.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImdqeGRtdnB6YWV3cWNndWFpeWtvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzMxODc4NjUsImV4cCI6MjA4ODc2Mzg2NX0.zhfq3LPmg82ZMSVN6gb1mDwOK31c4_HCXRU5O6tZPmQ',
  );

  bool firebaseInitialized = false;
  String? initError;

  try {
    debugPrint("Initializing Firebase...");
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseInitialized = true;
    debugPrint("Firebase initialized successfully.");

    // Seed products if needed
    final productService = ProductService();
    await productService.seedProducts();
  } catch (e) {
    initError = e.toString();
    debugPrint("Firebase initialization error: $e");
  }

  debugPrint("Running app...");
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => MultiProvider(
        providers: [ChangeNotifierProvider(create: (_) => AppProvider())],
        child: MyApp(
            firebaseInitialized: firebaseInitialized, initError: initError),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool firebaseInitialized;
  final String? initError;

  const MyApp({
    super.key,
    required this.firebaseInitialized,
    this.initError,
  });

  @override
  Widget build(BuildContext context) {
    final appProvider = Provider.of<AppProvider>(context);

    return MaterialApp(
      title: 'E-Commerce App',
      debugShowCheckedModeBanner: false,
      locale: appProvider.locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) => DevicePreview.appBuilder(context, child),
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: const Color(0xFF6055D8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6055D8),
          primary: const Color(0xFF6055D8),
        ),
        useMaterial3: true,
      ),
      home: firebaseInitialized
          ? const SplashScreen()
          : Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          color: Colors.red, size: 60),
                      const SizedBox(height: 16),
                      const Text(
                        "Firebase Initialization Failed",
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        initError ?? "Unknown Error",
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () {
                          // In a real app, this might trigger a restart or retry
                        },
                        child: const Text("Retry"),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
