import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/app_state.dart';
import 'package:provider/provider.dart';

class FloatingWhatsAppButton extends StatefulWidget {
  const FloatingWhatsAppButton({super.key});

  static const String whatsappNumber = '+251 952 161 601';
  static const String whatsappUrl = 'https://wa.me/251952161601';

  static Future<void> openWhatsApp({String? customMessage}) async {
    final text = customMessage ??
        'Hello Ethio Premium Trading, I would like to inquire about construction materials.';
    final encodedText = Uri.encodeComponent(text);
    final uri = Uri.parse('https://wa.me/251952161601?text=$encodedText');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  State<FloatingWhatsAppButton> createState() => _FloatingWhatsAppButtonState();
}

class _FloatingWhatsAppButtonState extends State<FloatingWhatsAppButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final screenWidth = media.size.width;
    final viewInsetsBottom = media.viewInsets.bottom;
    final safeAreaBottom = media.padding.bottom;
    final isKeyboardOpen = viewInsetsBottom > 50;
    final isDesktop = screenWidth >= 1024;

    // Responsive dimensions
    final double buttonSize;
    final double iconSize;
    final double rightOffset;
    final double bottomOffset;

    if (screenWidth < 360) {
      // Smaller mobile screens (e.g., iPhone SE, compact Android)
      buttonSize = 44.0;
      iconSize = 22.0;
      rightOffset = 12.0;
      bottomOffset = 12.0 + safeAreaBottom;
    } else if (screenWidth < 768) {
      // Standard mobile devices
      buttonSize = 52.0;
      iconSize = 26.0;
      rightOffset = 18.0;
      bottomOffset = 18.0 + safeAreaBottom;
    } else {
      // Tablets, Desktop & Web
      buttonSize = 60.0;
      iconSize = 30.0;
      rightOffset = 26.0;
      bottomOffset = 26.0 + safeAreaBottom;
    }

    AppState? appState;
    try {
      appState = context.watch<AppState>();
    } catch (_) {}

    final isAm = appState?.isAmharic ?? false;
    final isApp = appState?.isMobileAppMode ?? false;
    if (isApp) {
      return const SizedBox.shrink();
    }

    final labelText = isAm
        ? 'በዋትስአፕ ያግኙን'
        : 'Chat on WhatsApp';

    return Positioned(
      right: rightOffset,
      bottom: bottomOffset,
      child: AnimatedOpacity(
        opacity: isKeyboardOpen ? 0.0 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: IgnorePointer(
          ignoring: isKeyboardOpen,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            onEnter: (_) => setState(() => _isHovered = true),
            onExit: (_) => setState(() => _isHovered = false),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Hover Label (Desktop & Web only)
                if (isDesktop)
                  AnimatedOpacity(
                    opacity: _isHovered ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 180),
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFF25D366), width: 1),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.35),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Color(0xFF25D366),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            labelText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.none,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Floating Action Button
                AnimatedScale(
                  scale: _isHovered ? 1.08 : 1.0,
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeOutCubic,
                  child: Material(
                    color: Colors.transparent,
                    elevation: _isHovered ? 10 : 6,
                    shadowColor: const Color(0xFF25D366).withValues(alpha: 0.45),
                    shape: const CircleBorder(),
                    child: Ink(
                      width: buttonSize,
                      height: buttonSize,
                      decoration: BoxDecoration(
                        color: const Color(0xFF25D366),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF25D366).withValues(alpha: 0.35),
                            blurRadius: _isHovered ? 14 : 8,
                            spreadRadius: _isHovered ? 2 : 1,
                            offset: const Offset(0, 4),
                          ),
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 6,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: InkWell(
                        onTap: () => FloatingWhatsAppButton.openWhatsApp(),
                        customBorder: const CircleBorder(),
                        splashColor: Colors.white.withValues(alpha: 0.3),
                        highlightColor: Colors.white.withValues(alpha: 0.15),
                        child: Center(
                          child: CustomPaint(
                            size: Size(iconSize, iconSize),
                            painter: const _WhatsAppPainter(),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WhatsAppPainter extends CustomPainter {
  const _WhatsAppPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final strokePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.09
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Speech bubble outline
    final bubble = Path();
    bubble.addArc(Rect.fromLTWH(w * 0.14, h * 0.12, w * 0.72, h * 0.72), -0.5, 5.5);
    bubble.lineTo(w * 0.18, h * 0.86);
    bubble.lineTo(w * 0.32, h * 0.78);
    canvas.drawPath(bubble, strokePaint);

    // Stylized phone handset
    final phone = Path();
    phone.moveTo(w * 0.36, h * 0.42);
    phone.cubicTo(w * 0.38, h * 0.50, w * 0.50, h * 0.62, w * 0.58, h * 0.64);
    phone.lineTo(w * 0.64, h * 0.58);
    phone.lineTo(w * 0.56, h * 0.50);
    phone.lineTo(w * 0.52, h * 0.54);
    phone.cubicTo(w * 0.47, h * 0.50, w * 0.50, h * 0.47, w * 0.46, h * 0.44);
    phone.lineTo(w * 0.50, h * 0.40);
    phone.lineTo(w * 0.42, h * 0.32);
    phone.close();

    canvas.drawPath(phone, fillPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
