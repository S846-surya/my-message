import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:wave_chat/controllers/auth_controller.dart';
import 'package:wave_chat/router/app_routes.dart';
import 'package:wave_chat/theme/app_theme.dart';


class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );
    _animationController.forward();

     _checkAuthAndNavigate();
    // will impllement loged in auth logic later
  }

   void _checkAuthAndNavigate() async {
   await Future.delayed(Duration(seconds: 2));

    final authController = Get.put(AuthController(), permanent: true);

    await Future.delayed(Duration(seconds: 2));

    if (authController.isAuthenticated) {
     // Get.offAllNamed(AppRoutes.main);
     //Get.offAllNamed(AppRoutes.profile);
    } else {
      Get.offAllNamed(AppRoutes.login);
    }
    }


   @override
   void dispose() {
      _animationController.dispose();
     super.dispose();
   }



    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body:Center(
          child: AnimatedBuilder(animation: _animationController,
          builder: (context, child){
            return FadeTransition(opacity: _fadeAnimation,
            child: ScaleTransition(scale:   _scaleAnimation,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                   borderRadius: BorderRadius.circular(30),
                
                 
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: Icon( 
                   Icons.chat_bubble_outline_sharp,
                size: 60,
                color: AppTheme.primaryColor,
                ),

              ),
              SizedBox(height: 32),
              Text('Wave Chat',
              style:Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              ),
              SizedBox(height: 32),
              Text('Connecting People like Waves',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w400,
              ),
              ),
              SizedBox(height: 64),
              CircularProgressIndicator(
               color:  Colors.white,
               strokeWidth: 2,
              ),
              ],
            )
            ),
            );
          })
        )
      );
    }
  }

