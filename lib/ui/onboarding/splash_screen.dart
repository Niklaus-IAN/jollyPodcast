import 'package:flutter/material.dart';
import 'package:jollyapp/data/repositories/auth_repository.dart';
import 'package:jollyapp/theme/color.dart';
import 'package:jollyapp/views/login/login_screen.dart';
import 'package:jollyapp/views/newest_episodes/newest_episodes_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    await Future.delayed(const Duration(seconds: 2));
    
    if (!mounted) return;
    
    final authRepository = AuthRepository();
    final isLoggedIn = await authRepository.isLoggedIn();
    
    if (!mounted) return;
    
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => isLoggedIn 
            ? const NewestEpisodesScreen() 
            : const LoginScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: subprimaryColor,
      body: Image.asset(
        'assets/images/splashbg.png',
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}
