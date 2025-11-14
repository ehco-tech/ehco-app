import 'package:ehco_app/pages/landing_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ehco_app/utils/route_observer.dart'; // Import the route observer
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:ehco_app/pages/main_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Set system UI overlay style for status bar
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  await Firebase.initializeApp();

  runApp(const MyApp());
}

// Create a global key to access the navigator state
// Using a static global key to maintain it between hot reloads
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EHCO App',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorKey,
      // Add the route observer to detect navigation events
      navigatorObservers: [
        AppRouteObserver(() {
          // This function will be called when popping from a route
          // We need to find the current page and dismiss the keyboard if it's the home page
          final currentContext = navigatorKey.currentContext;
          if (currentContext != null) {
            // Find any FocusNode in the current widget tree and unfocus it
            FocusScope.of(currentContext).unfocus();
          }
        }),
      ],
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.black,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      home: const AuthWrapper(),
    );
  }
}

// Widget that handles authentication state changes
class AuthWrapper extends StatefulWidget {
  const AuthWrapper({super.key});

  @override
  State<AuthWrapper> createState() => _AuthWrapperState();
}

class _AuthWrapperState extends State<AuthWrapper> with WidgetsBindingObserver {
  bool _checkingRememberMe = true;
  bool _shouldRememberUser = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadRememberMePreference();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Handle app lifecycle changes (for session-based auth)
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _handleAppBackground();
    }
  }

  // Check if we need to sign out when app goes to background
  Future<void> _handleAppBackground() async {
    // If "Remember Me" is false, sign out when app is backgrounded
    if (!_shouldRememberUser && FirebaseAuth.instance.currentUser != null) {
      await FirebaseAuth.instance.signOut();
    }
  }

  // Load the saved "Remember Me" preference
  Future<void> _loadRememberMePreference() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _shouldRememberUser = prefs.getBool('remember_me') ?? true;
      _checkingRememberMe = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Still loading preferences
    if (_checkingRememberMe) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(child: CircularProgressIndicator(color: Colors.red)),
      );
    }

    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // Show loading indicator while checking auth state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.black,
            body: Center(child: CircularProgressIndicator(color: Colors.red)),
          );
        }

        // Check if user is logged in
        if (snapshot.hasData) {
          // User is logged in
          return const MainScreen();
        }

        // User is not logged in, show landing page
        return const LandingPage();
      },
    );
  }
}
