import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'login_screen.dart';
import 'main_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final Stream<User?> authStream;

  @override
  void initState() {
    super.initState();
    authStream = FirebaseAuth.instance.authStateChanges();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: authStream,
      builder: (context, snapshot) {
        // 👇 THIS PRINTS TO YOUR VS CODE TERMINAL 👇
        print('--- AUTH GATE UPDATE ---');
        print('Connection State: ${snapshot.connectionState}');
        print('Email: ${snapshot.data?.email}');
        print('Is Anonymous: ${snapshot.data?.isAnonymous}');
        print('User UID: ${snapshot.data?.uid}');
        print('------------------------');
        // 👆 THIS PRINTS TO YOUR VS CODE TERMINAL 👆

        if (snapshot.hasError) {
          print('AuthGate Error: ${snapshot.error}');
          return const Scaffold(
            body: Center(
              child: Text('Unable to check your login session.'),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        final user = snapshot.data;

        // Previous anonymous sessions must not open MainScreen.
        if (user == null || user.isAnonymous) {
          return const LoginScreen();
        }

        return MainScreen(
          key: ValueKey(user.uid),
          user: user,
        );
      },
    );
  }
}