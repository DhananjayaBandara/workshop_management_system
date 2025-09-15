import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:user_app/providers/auth_provider.dart';
import 'package:user_app/config/theme.dart';
import 'package:user_app/screens/user_landing_page.dart';
import 'package:user_app/screens/user_signin_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        // Add other providers here
      ],
      child: MaterialApp(
        title: 'Workshop App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: Consumer<AuthProvider>(
          builder: (context, auth, _) {
            return auth.isAuthenticated
                ? const UserSigninScreen()
                : const UserLandingPage();
          },
        ),
      ),
    );
  }
}
