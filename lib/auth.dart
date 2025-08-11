import 'package:blogclub/gen/assets.gen.dart';
import 'package:blogclub/main.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  static const int loginTab = 0;
  static const int signupTab = 1;
  int selectedTabIndex = loginTab;
  @override
  Widget build(BuildContext context) {
    final ThemeData themeData = Theme.of(context);
    final TextStyle tabTextStyle = TextStyle(
      color: themeData.colorScheme.onPrimary,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    );
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Assets.images.icons.logo.svg(width: 130),
            ),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: themeData.colorScheme.primary,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(32),
                    topRight: Radius.circular(32),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 60,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              setState(() {
                                selectedTabIndex = loginTab;
                              });
                            },
                            child: Text(
                              'Login'.toUpperCase(),
                              style: tabTextStyle.apply(
                                color: selectedTabIndex == loginTab
                                    ? Colors.white
                                    : Colors.white54,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              setState(() {
                                selectedTabIndex = signupTab;
                              });
                            },
                            child: Text(
                              'Sign Up'.toUpperCase(),
                              style: tabTextStyle.apply(
                                color: selectedTabIndex == signupTab
                                    ? Colors.white
                                    : Colors.white54,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: themeData.colorScheme.surface,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(32),
                            topRight: Radius.circular(32),
                          ),
                        ),
                        child: SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: selectedTabIndex == loginTab
                                ? _Login(themeData: themeData)
                                : _SignUp(themeData: themeData),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Login extends StatelessWidget {
  const _Login({super.key, required this.themeData});

  final ThemeData themeData;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome back', style: themeData.textTheme.headlineMedium),
        SizedBox(height: 4),
        Text(
          'Sign in with your account',
          style: themeData.textTheme.bodyMedium!.apply(fontSizeFactor: 1.1),
        ),
        SizedBox(height: 16),
        TextField(decoration: InputDecoration(label: Text('Username'))),
        PasswordTextField(),
        SizedBox(height: 24),
        ElevatedButton(
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(themeData.textTheme.bodyLarge),
            foregroundColor: WidgetStatePropertyAll(
              themeData.colorScheme.onPrimary,
            ),
            backgroundColor: WidgetStatePropertyAll(
              themeData.colorScheme.primary,
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            fixedSize: WidgetStatePropertyAll(
              Size(MediaQuery.of(context).size.width, 60),
            ),
          ),
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => MainScreen()),
            );
          },

          child: Text('Login'.toUpperCase()),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Forgot your password?'),
            SizedBox(width: 6),
            TextButton(onPressed: () {}, child: Text('Reset here')),
          ],
        ),
        SizedBox(height: 24),
        Center(
          child: Text(
            'or sign in with'.toUpperCase(),
            style: TextStyle(letterSpacing: 2),
          ),
        ),
        SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.images.icons.google.image(width: 36, height: 36),
            SizedBox(width: 16),
            Assets.images.icons.facebook.image(width: 36, height: 36),
            SizedBox(width: 16),
            Assets.images.icons.twitter.image(width: 36, height: 36),
          ],
        ),
      ],
    );
  }
}

class _SignUp extends StatelessWidget {
  const _SignUp({super.key, required this.themeData});

  final ThemeData themeData;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome to Blog Club', style: themeData.textTheme.headlineMedium),
        SizedBox(height: 4),
        Text(
          'Please enter your information to sign up',
          style: themeData.textTheme.bodyMedium!.apply(fontSizeFactor: 1.1),
        ),
        SizedBox(height: 16),
        TextField(decoration: InputDecoration(label: Text('Full Name'))),
        TextField(decoration: InputDecoration(label: Text('Username'))),
        PasswordTextField(),
        SizedBox(height: 24),
        ElevatedButton(
          style: ButtonStyle(
            textStyle: WidgetStatePropertyAll(themeData.textTheme.bodyLarge),
            foregroundColor: WidgetStatePropertyAll(
              themeData.colorScheme.onPrimary,
            ),
            backgroundColor: WidgetStatePropertyAll(
              themeData.colorScheme.primary,
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            fixedSize: WidgetStatePropertyAll(
              Size(MediaQuery.of(context).size.width, 60),
            ),
          ),
          onPressed: () {},

          child: Text('Sign Up'.toUpperCase()),
        ),

        SizedBox(height: 24),
        Center(
          child: Text(
            'or sign up with'.toUpperCase(),
            style: TextStyle(letterSpacing: 2),
          ),
        ),
        SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Assets.images.icons.google.image(width: 36, height: 36),
            SizedBox(width: 16),
            Assets.images.icons.facebook.image(width: 36, height: 36),
            SizedBox(width: 16),
            Assets.images.icons.twitter.image(width: 36, height: 36),
          ],
        ),
      ],
    );
  }
}

class PasswordTextField extends StatefulWidget {
  const PasswordTextField({super.key});

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool isObscure = true;
  @override
  Widget build(BuildContext context) {
    return TextField(
      enableSuggestions: false,
      autocorrect: false,
      obscureText: isObscure,

      decoration: InputDecoration(
        suffix: InkWell(
          onTap: () {
            setState(() {
              isObscure = !isObscure;
            });
          },

          child: Text(
            isObscure ? 'Show' : 'Hide',
            style: TextStyle(
              fontSize: 14,
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        label: Text('Password'),
      ),
    );
  }
}
