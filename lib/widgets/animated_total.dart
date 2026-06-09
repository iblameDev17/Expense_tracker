import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class AnimatedTotal extends StatefulWidget {
  final double value;
  final String currency;
  final TextStyle? style;
  final Color? color;

  const AnimatedTotal({
    super.key,
    required this.value,
    this.currency = '₹',
    this.style,
    this.color,
  });

  @override
  State<AnimatedTotal> createState() => _AnimatedTotalState();
}

class _AnimatedTotalState extends State<AnimatedTotal>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _animation = Tween<double>(
      begin: 0,
      end: widget.value,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(AnimatedTotal oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.value != oldWidget.value) {
      // 🔥 FIX: Update tween with new value
      _animation = Tween<double>(
        begin: oldWidget.value, // smoother animation
        end: widget.value,
      ).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOut),
      );

      _controller.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final formattedValue = _animation.value.toStringAsFixed(0);

        return Text(
          '${widget.currency}$formattedValue',
          style: widget.style ??
              Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color:
                        widget.color ?? Theme.of(context).colorScheme.primary,
                  ),
        )
            .animate(onPlay: (controller) => controller.forward())
            .scaleY(duration: 500.ms, curve: Curves.elasticOut);
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}