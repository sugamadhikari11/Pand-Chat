import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart'; // Add this import
import 'signup_page.dart';
import '../main_page.dart';
import '../../utils/colors.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _isGoogleLoading = false;
  bool _isFirebaseInitialized = false;

  // Initialize GoogleSignIn instance
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);

  @override
  void initState() {
    super.initState();
    // Wait for Firebase to be initialized before checking current user
    _initializeAndCheckUser();
  }

  Future<void> _initializeAndCheckUser() async {
    try {
      // Ensure Firebase is initialized
      await Firebase.initializeApp();

      setState(() {
        _isFirebaseInitialized = true;
      });

      // Now check if user is already signed in
      _checkCurrentUser();
    } catch (e) {
      print('Firebase initialization error: $e');
      setState(() {
        _isFirebaseInitialized = true; // Set to true even if error to show UI
      });
    }
  }

  void _checkCurrentUser() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null && mounted) {
        // User is already signed in, navigate to main page
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => MainPage()),
          );
        });
      }
    } catch (e) {
      print('Error checking current user: $e');
    }
  }

  Future<UserCredential?> signInWithGoogle() async {
    try {
      setState(() {
        _isGoogleLoading = true;
      });

      // Ensure Firebase is initialized before proceeding
      if (!_isFirebaseInitialized) {
        await Firebase.initializeApp();
        setState(() {
          _isFirebaseInitialized = true;
        });
      }

      // Debug: Print Firebase Auth state
      print('Firebase Auth current user: ${FirebaseAuth.instance.currentUser}');

      // Sign out from Google first to ensure clean state
      await _googleSignIn.signOut();

      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // User canceled the sign-in
        print('Google Sign-In canceled by user');
        setState(() {
          _isGoogleLoading = false;
        });
        return null;
      }

      print('Google Sign-In successful: ${googleUser.email}');

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      print(
        'Access Token: ${googleAuth.accessToken != null ? "Present" : "Missing"}',
      );
      print('ID Token: ${googleAuth.idToken != null ? "Present" : "Missing"}');

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Once signed in, return the UserCredential
      final UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      print('Firebase Auth successful: ${userCredential.user?.email}');

      setState(() {
        _isGoogleLoading = false;
      });

      return userCredential;
    } catch (e) {
      setState(() {
        _isGoogleLoading = false;
      });

      print('Google Sign-In Error: $e');

      // Show more specific error messages
      String errorMessage = 'Google Sign-In failed';
      if (e.toString().contains('network_error')) {
        errorMessage = 'Network error. Please check your internet connection.';
      } else if (e.toString().contains('sign_in_canceled')) {
        errorMessage = 'Sign-in was canceled.';
      } else if (e.toString().contains('sign_in_failed')) {
        errorMessage = 'Google Sign-In failed. Please try again.';
      } else if (e.toString().contains('core/no-app')) {
        errorMessage = 'Firebase initialization error. Please restart the app.';
      } else {
        errorMessage = 'Google Sign-In failed: ${e.toString()}';
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 4),
          ),
        );
      }
      return null;
    }
  }

  void _handleGoogleSignIn() async {
    final UserCredential? result = await signInWithGoogle();

    if (result != null && mounted) {
      // Successfully signed in, navigate to main page
      print('Signed in as: ${result.user?.displayName}');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => MainPage()),
      );
    }
  }

  void _handleEmailSignIn() async {
    if (_emailController.text.trim().isEmpty ||
        _passwordController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter both email and password'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Ensure Firebase is initialized
      if (!_isFirebaseInitialized) {
        await Firebase.initializeApp();
        setState(() {
          _isFirebaseInitialized = true;
        });
      }

      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => MainPage()),
        );
      }
    } on FirebaseAuthException catch (e) {
      String errorMessage = 'Login failed';
      if (e.code == 'user-not-found') {
        errorMessage = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        errorMessage = 'Wrong password provided.';
      } else if (e.code == 'invalid-email') {
        errorMessage = 'Invalid email address.';
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Login failed: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Show loading indicator while Firebase is initializing
    if (!_isFirebaseInitialized) {
      return Scaffold(
        backgroundColor: PandaColors.creamWhite,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  PandaColors.bambooGreen,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Initializing...',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: PandaColors.pandaGray,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: PandaColors.creamWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const PandaIconHeader(),
              const SizedBox(height: 48),
              PandaTextField(
                controller: _emailController,
                labelText: 'Email',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              PandaTextField(
                controller: _passwordController,
                labelText: 'Password',
                icon: Icons.lock_outline,
                obscureText: true,
              ),
              const SizedBox(height: 24),
              PandaButton(
                text: _isLoading ? 'Logging in...' : 'Login',
                onPressed: _isLoading ? null : _handleEmailSignIn,
                isLoading: _isLoading,
              ),
              const SizedBox(height: 16),
              GoogleSignInButton(
                onPressed: _handleGoogleSignIn,
                isLoading: _isGoogleLoading,
              ),
              const SizedBox(height: 16),
              SignupLink(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SignupPage()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Keep all your existing widget classes unchanged
class PandaButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;

  const PandaButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: PandaColors.pandaBlack,
        foregroundColor: PandaColors.pandaWhite,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.baloo2(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      child: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            )
          : Text(text),
    );
  }
}

class PandaIconHeader extends StatelessWidget {
  const PandaIconHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(Icons.pets, size: 80, color: PandaColors.bambooGreen),
        const SizedBox(height: 24),
        Text(
          'BroChat',
          textAlign: TextAlign.center,
          style: GoogleFonts.baloo2(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: PandaColors.pandaBlack,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Connect with your friends',
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 16,
            color: PandaColors.pandaGray,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

class PandaTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final IconData icon;
  final bool obscureText;
  final TextInputType keyboardType;

  const PandaTextField({
    super.key,
    required this.controller,
    required this.labelText,
    required this.icon,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon, color: PandaColors.bambooGreen),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: PandaColors.bambooGreen),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: PandaColors.bambooGreen, width: 2),
        ),
      ),
    );
  }
}

class GoogleSignInButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isLoading;

  const GoogleSignInButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: isLoading ? null : onPressed,
      icon: isLoading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(
                  PandaColors.pandaBlack,
                ),
              ),
            )
          : Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://developers.google.com/identity/images/g-logo.png',
                  ),
                  fit: BoxFit.contain,
                ),
              ),
            ),
      label: Text(
        isLoading ? 'Signing in...' : 'Continue with Google',
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: isLoading ? PandaColors.pandaGray : PandaColors.pandaBlack,
        ),
      ),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: PandaColors.pandaGray.withOpacity(0.3)),
        backgroundColor: PandaColors.pandaWhite,
      ),
    );
  }
}

class SignupLink extends StatelessWidget {
  final VoidCallback onTap;

  const SignupLink({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        "Don't have an account? Sign up",
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: PandaColors.bambooGreen,
          decoration: TextDecoration.underline,
        ),
      ),
    );
  }
}
