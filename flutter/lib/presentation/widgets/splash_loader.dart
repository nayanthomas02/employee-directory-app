import 'dart:ui';

import 'package:flutter/material.dart';

class SplashLoader extends StatefulWidget {
  const SplashLoader({super.key});

  @override
  State<SplashLoader> createState() => _SplashLoaderState();
}

class _SplashLoaderState extends State<SplashLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Animatable<double> _curvedTween(double begin, double end) {
    return Tween<double>(begin: begin, end: end)
        .chain(CurveTween(curve: Curves.ease));
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final textLetterSpacing = TweenSequence<double>([
          TweenSequenceItem(tween: _curvedTween(1.0, 2.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(2.0, 1.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(1.0, 2.0), weight: 10),
          TweenSequenceItem(tween: _curvedTween(2.0, 1.0), weight: 10),
        ]).evaluate(_controller);

        final textTranslateX = TweenSequence<double>([
          TweenSequenceItem(tween: _curvedTween(0.0, 26.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(26.0, 32.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(32.0, 0.0), weight: 10),
          TweenSequenceItem(tween: _curvedTween(0.0, 0.0), weight: 10),
        ]).evaluate(_controller);

        final loadWidth = TweenSequence<double>([
          TweenSequenceItem(tween: _curvedTween(16.0, 80.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(80.0, 16.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(16.0, 80.0), weight: 10),
          TweenSequenceItem(tween: _curvedTween(80.0, 16.0), weight: 10),
        ]).evaluate(_controller);

        final loadTranslateX = TweenSequence<double>([
          TweenSequenceItem(tween: _curvedTween(0.0, 0.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(0.0, 64.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(64.0, 0.0), weight: 10),
          TweenSequenceItem(tween: _curvedTween(0.0, 0.0), weight: 10),
        ]).evaluate(_controller);

        final load2Width = TweenSequence<double>([
          TweenSequenceItem(tween: _curvedTween(16.0, 64.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(64.0, 16.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(16.0, 64.0), weight: 10),
          TweenSequenceItem(tween: _curvedTween(64.0, 16.0), weight: 10),
        ]).evaluate(_controller);

        final load2TranslateX = TweenSequence<double>([
          TweenSequenceItem(tween: _curvedTween(0.0, 0.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(0.0, 0.0), weight: 40),
          TweenSequenceItem(tween: _curvedTween(0.0, 15.0), weight: 10),
          TweenSequenceItem(tween: _curvedTween(15.0, 0.0), weight: 10),
        ]).evaluate(_controller);

        return SizedBox(
          width: 80,
          height: 50,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                top: 0,
                left: textTranslateX,
                child: Text(
                  'loading',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 12.8,
                    letterSpacing: textLetterSpacing,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: loadTranslateX,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
                    child: Container(
                      width: loadWidth,
                      height: 16,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(50),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1.0,
                        ),
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            top: 0,
                            bottom: 0,
                            left: load2TranslateX,
                            child: Container(
                              width: load2Width,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.85),
                                borderRadius: BorderRadius.circular(50),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.white.withOpacity(0.4),
                                    blurRadius: 6,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
