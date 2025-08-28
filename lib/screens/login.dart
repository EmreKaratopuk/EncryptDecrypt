import 'package:encryptdecrypt/providers/auth.dart';
import 'package:encryptdecrypt/widgets/app_icon_title.dart';
import 'package:encryptdecrypt/widgets/email_box.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../providers/router_generator.dart';
import '../widgets/password_box.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  EmailBox emailBox = EmailBox();
  PasswordBox passwordBox = PasswordBox();

  String state = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        alignment: Alignment.center,
        color: Theme.of(context).colorScheme.background,
        child: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width / 4,
              vertical: 50,
            ),
            child: Form(
              key: _formKey,
              child: AutofillGroup(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const IconTitle(),
                    const SizedBox(height: 40),
                    emailBox,
                    const SizedBox(height: 20),
                    passwordBox,
                    const SizedBox(height: 45),
                    Center(
                      child: SizedBox(
                        width: double.infinity,
                        height: 45,
                        child: ElevatedButton(
                          onPressed: () async {
                            if (_formKey.currentState!.validate()) {
                              state = await Auth.signInWithEmail(
                                  emailBox.emailController.text,
                                  passwordBox.passwordController.text);
                              setState(() {});
                            }
                          },
                          child: Text(
                            'Login',
                            style: Theme.of(context).textTheme.labelMedium,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: InkWell(
                        child: Text(
                          "Don't have an account? Sign up",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.surface,
                            fontSize: 15,
                          ),
                        ),
                        onTap: () {
                          context.goNamed(Routes.signup.name);
                        },
                      ),
                    ),
                    const SizedBox(height: 50),
                    Center(
                      child: state == 'success'
                          ? const CircularProgressIndicator()
                          : Text(
                              state,
                              style: const TextStyle(
                                fontSize: 20,
                                color: Colors.red,
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
