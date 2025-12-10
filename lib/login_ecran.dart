import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:firebase_ui_auth/firebase_ui_auth.dart' as ui_auth;

class LoginEcran extends StatelessWidget {
  const LoginEcran({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<auth.User?>(
      stream: auth.FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasData && snapshot.data != null) {
          final user = snapshot.data!;
          return Scaffold(
            appBar: AppBar(
              title: const Text('Accueil'),
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Email : ${user.email}',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      auth.FirebaseAuth.instance.signOut();
                    },
                    child: const Text('Se déconnecter'),
                  ),
                ],
              ),
            ),
          );
        }

        return ui_auth.SignInScreen(
          providers: [
            ui_auth.EmailAuthProvider(),
          ],
        );
      },
    );
  }
}
