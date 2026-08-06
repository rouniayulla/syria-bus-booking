import 'package:busapp/core/utils/app_colors.dart';
import 'package:busapp/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:flutter/material.dart';
import '../../../../injection_container.dart';
import '../bloc/splash_bloc.dart';
import '../bloc/splash_event.dart';
import '../bloc/splash_state.dart';
import '../widgets/splash_logo.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final splashBloc = sl<SplashBloc>()..add(StartSplash());

    return Scaffold(
      backgroundColor: AppColors.secondary,
      body: StreamBuilder<SplashState>(
        stream: splashBloc.stream,
        initialData: splashBloc.state,
        builder: (context, snapshot) {
          final state = snapshot.data;

          if (state is SplashLoaded) {
            Future.microtask(() {
              if (!context.mounted) return;
              Navigator.pushAndRemoveUntil(
                context,
                PageRouteBuilder(
                  opaque: true,
                  pageBuilder:
                      (context, animation, secondaryAnimation) =>
                          const OnboardingPage(),
                  transitionsBuilder: (
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ) {
                    // Slide from right animation
                    const begin = Offset(1.0, 0.0); // start from right
                    const end = Offset.zero;
                    final tween = Tween(
                      begin: begin,
                      end: end,
                    ).chain(CurveTween(curve: Curves.easeInOut));
                    final offsetAnimation = animation.drive(tween);

                    return SlideTransition(
                      position: offsetAnimation,
                      child: child,
                    );
                  },
                ),
                (Route<dynamic> route) => false, // remove all previous routes
              );

              splashBloc.close(); // dispose after navigation
            });
          }

          return const Center(child: SplashLogo());
        },
      ),
    );
  }
}
