import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../core/theme/app_theme.dart';

class AnimatedMaterialCube extends StatefulWidget {
  final bool isAmharic;

  const AnimatedMaterialCube({
    super.key,
    required this.isAmharic,
  });

  @override
  State<AnimatedMaterialCube> createState() => _AnimatedMaterialCubeState();
}

class _AnimatedMaterialCubeState extends State<AnimatedMaterialCube>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _manualAngleX = 0.0;
  double _manualAngleY = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: (details) {
        setState(() {
          _manualAngleY += details.delta.dx * 0.01;
          _manualAngleX -= details.delta.dy * 0.01;
        });
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final autoAngle = _controller.value * 2 * math.pi;
          final rotY = autoAngle + _manualAngleY;
          final rotX = math.sin(autoAngle * 0.5) * 0.15 + _manualAngleX;

          return SizedBox(
            width: 380,
            height: 380,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Glowing background pulse
                Container(
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.redPrimary.withValues(alpha: 0.28),
                        AppColors.redPrimary.withValues(alpha: 0.05),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),

                // Outer Architectural Wireframe Ring
                Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.001)
                    ..rotateZ(autoAngle * 0.3)
                    ..rotateX(0.6),
                  child: Container(
                    width: 330,
                    height: 330,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: AppColors.redPrimary.withValues(alpha: 0.35),
                        width: 1.5,
                      ),
                    ),
                  ),
                ),

                // Central 3D Transforming Showcase Element
                Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0015)
                    ..rotateY(rotY)
                    ..rotateX(rotX),
                  child: Container(
                    width: 240,
                    height: 240,
                    decoration: BoxDecoration(
                      color: AppColors.darkSurface,
                      border: Border.all(
                        color: AppColors.redPrimary,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.redPrimary.withValues(alpha: 0.3),
                          blurRadius: 30,
                          offset: const Offset(0, 10),
                        ),
                        BoxShadow(
                          color: AppColors.pureBlack.withValues(alpha: 0.8),
                          blurRadius: 40,
                          offset: const Offset(0, 20),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Red Architectural Badge
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          color: AppColors.redPrimary,
                          child: Text(
                            'GRADE 60 · OPC 42.5R',
                            style: AppTheme.headingFont(
                              context,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: AppColors.pureWhite,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Icon(
                          Icons.architecture,
                          size: 54,
                          color: AppColors.pureWhite,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          widget.isAmharic ? 'የኢትዮጵያ ደረጃ የተረጋገጠ' : 'ECAE / ASTM CERTIFIED',
                          textAlign: TextAlign.center,
                          style: AppTheme.headingFont(
                            context,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.pureWhite,
                            isAmharic: widget.isAmharic,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'STRUCTURAL HEAVY SUPPLY',
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.5,
                            color: AppColors.textMutedDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Floating Corner Badges
                Positioned(
                  top: 25,
                  right: 15,
                  child: _floatingMetricBadge(
                    context,
                    title: '100%',
                    subtitle: widget.isAmharic ? 'የላብራቶሪ ፍተሻ' : 'Lab Tested',
                    color: AppColors.redPrimary,
                  ),
                ),
                Positioned(
                  bottom: 25,
                  left: 15,
                  child: _floatingMetricBadge(
                    context,
                    title: '24/7',
                    subtitle: widget.isAmharic ? 'ሳይት አቅርቦት' : 'Site Dispatch',
                    color: AppColors.pureWhite,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _floatingMetricBadge(
    BuildContext context, {
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.darkCard.withValues(alpha: 0.92),
        border: Border.all(color: color.withValues(alpha: 0.6), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.pureBlack.withValues(alpha: 0.5),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: AppTheme.headingFont(
              context,
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }
}
