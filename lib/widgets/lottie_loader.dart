import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieLoader extends StatelessWidget {
  final String message;
  final double size;
  final Color? color;

  const LottieLoader({
    super.key,
    this.message = 'Loading...',
    this.size = 100,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Lottie.network(
          'https://assets1.lottiefiles.com/packages/lf20_uounhcmn.json', // Free loading anim
          width: size,
          height: size,
          repeat: true,
        ),
        const SizedBox(height: 16),
        Text(
          message,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// Fallback shimmer loader if no lottie assets
class FallbackLoader extends StatelessWidget {
  const FallbackLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return CircularProgressIndicator(
      valueColor: AlwaysStoppedAnimation<Color>(
        Theme.of(context).colorScheme.primary,
      ),
    );
  }
}

