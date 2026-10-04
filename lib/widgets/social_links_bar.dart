import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialLinkItem {
  final String name;
  final String handle;
  final String url;
  final Color brandColor;
  final Gradient? gradient;
  final Widget iconWidget;

  const SocialLinkItem({
    required this.name,
    required this.handle,
    required this.url,
    required this.brandColor,
    this.gradient,
    required this.iconWidget,
  });
}

class SocialLinksBar extends StatelessWidget {
  final bool showLabels;
  final double iconSize;
  final double buttonSize;
  final bool isDark;

  const SocialLinksBar({
    super.key,
    this.showLabels = false,
    this.iconSize = 18,
    this.buttonSize = 38,
    this.isDark = true,
  });

  static const String facebookUrl =
      'https://www.facebook.com/share/1GhUAE8Y4j/?mibextid=wwXIfr';
  static const String instagramUrl =
      'https://www.instagram.com/ethioconstruction2024';
  static const String tiktokUrl =
      'https://www.tiktok.com/@ethio_construction?_r=1&_t=ZS-9AH0zUly362';
  static const String whatsappUrl = 'https://wa.me/251952161601';
  static const String telegramUrl = 'https://t.me/+251952161601';

  static List<SocialLinkItem> get items => [
        SocialLinkItem(
          name: 'Facebook',
          handle: 'Ethio Construction',
          url: facebookUrl,
          brandColor: const Color(0xFF1877F2),
          iconWidget: const Icon(Icons.facebook, color: Colors.white, size: 20),
        ),
        SocialLinkItem(
          name: 'Instagram',
          handle: '@ethioconstruction2024',
          url: instagramUrl,
          brandColor: const Color(0xFFE1306C),
          gradient: const LinearGradient(
            colors: [Color(0xFF833AB4), Color(0xFFFD1D1D), Color(0xFFF77737)],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
          iconWidget: const CustomPaint(
            size: Size(18, 18),
            painter: _InstagramPainter(),
          ),
        ),
        SocialLinkItem(
          name: 'TikTok',
          handle: '@ethio_construction',
          url: tiktokUrl,
          brandColor: const Color(0xFF000000),
          iconWidget: const CustomPaint(
            size: Size(18, 18),
            painter: _TikTokPainter(),
          ),
        ),
        SocialLinkItem(
          name: 'WhatsApp',
          handle: '+251 952 161 601',
          url: whatsappUrl,
          brandColor: const Color(0xFF25D366),
          iconWidget: const CustomPaint(
            size: Size(18, 18),
            painter: _WhatsAppPainter(),
          ),
        ),
        SocialLinkItem(
          name: 'Telegram',
          handle: '+251 952 161 601',
          url: telegramUrl,
          brandColor: const Color(0xFF229ED9),
          iconWidget: const CustomPaint(
            size: Size(18, 18),
            painter: _TelegramPainter(),
          ),
        ),
      ];

  static Future<void> launchSocialUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: items.map((item) {
        return _SocialIconButton(
          item: item,
          showLabel: showLabels,
          buttonSize: buttonSize,
          isDark: isDark,
        );
      }).toList(),
    );
  }
}

class _SocialIconButton extends StatefulWidget {
  final SocialLinkItem item;
  final bool showLabel;
  final double buttonSize;
  final bool isDark;

  const _SocialIconButton({
    required this.item,
    required this.showLabel,
    required this.buttonSize,
    required this.isDark,
  });

  @override
  State<_SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<_SocialIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return Tooltip(
      message: '${item.name}: ${item.handle}',
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: InkWell(
          onTap: () => SocialLinksBar.launchSocialUrl(item.url),
          borderRadius: BorderRadius.circular(widget.showLabel ? 6 : 20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: EdgeInsets.symmetric(
              horizontal: widget.showLabel ? 12 : 0,
              vertical: widget.showLabel ? 8 : 0,
            ),
            width: widget.showLabel ? null : widget.buttonSize,
            height: widget.buttonSize,
            decoration: BoxDecoration(
              color: _isHovered
                  ? item.brandColor
                  : (item.gradient != null
                      ? null
                      : item.brandColor.withValues(alpha: widget.isDark ? 0.9 : 0.85)),
              gradient: item.gradient != null && (_isHovered || widget.showLabel)
                  ? item.gradient
                  : null,
              borderRadius: BorderRadius.circular(widget.showLabel ? 6 : 8),
              boxShadow: _isHovered
                  ? [
                      BoxShadow(
                        color: item.brandColor.withValues(alpha: 0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                item.iconWidget,
                if (widget.showLabel) ...[
                  const SizedBox(width: 8),
                  Text(
                    item.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// Custom Painters for Authentic Brand Icons
// ==========================================

class _InstagramPainter extends CustomPainter {
  const _InstagramPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.1
      ..strokeCap = StrokeCap.round;

    final dotPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    // Outer rounded rectangle
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.12, h * 0.12, w * 0.76, h * 0.76),
      Radius.circular(w * 0.22),
    );
    canvas.drawRRect(rrect, strokePaint);

    // Inner camera lens circle
    canvas.drawCircle(Offset(w * 0.5, h * 0.5), w * 0.2, strokePaint);

    // Flash dot at top right
    canvas.drawCircle(Offset(w * 0.71, h * 0.29), w * 0.05, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TikTokPainter extends CustomPainter {
  const _TikTokPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(w * 0.54, h * 0.12);
    path.lineTo(w * 0.66, h * 0.12);
    path.cubicTo(w * 0.67, h * 0.25, w * 0.76, h * 0.35, w * 0.88, h * 0.36);
    path.lineTo(w * 0.88, h * 0.48);
    path.cubicTo(w * 0.79, h * 0.48, w * 0.71, h * 0.43, w * 0.66, h * 0.38);
    path.lineTo(w * 0.66, h * 0.66);
    path.cubicTo(w * 0.66, h * 0.80, w * 0.54, h * 0.88, w * 0.40, h * 0.87);
    path.cubicTo(w * 0.26, h * 0.86, w * 0.17, h * 0.74, w * 0.19, h * 0.60);
    path.cubicTo(w * 0.21, h * 0.47, w * 0.32, h * 0.40, w * 0.46, h * 0.41);
    path.lineTo(w * 0.46, h * 0.53);
    path.cubicTo(w * 0.38, h * 0.52, w * 0.32, h * 0.56, w * 0.31, h * 0.62);
    path.cubicTo(w * 0.30, h * 0.69, w * 0.35, h * 0.75, w * 0.43, h * 0.75);
    path.cubicTo(w * 0.50, h * 0.75, w * 0.54, h * 0.70, w * 0.54, h * 0.63);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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

class _TelegramPainter extends CustomPainter {
  const _TelegramPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    // Paper airplane
    final plane = Path();
    plane.moveTo(w * 0.84, h * 0.18);
    plane.lineTo(w * 0.16, h * 0.46);
    plane.lineTo(w * 0.38, h * 0.56);
    plane.lineTo(w * 0.44, h * 0.80);
    plane.lineTo(w * 0.54, h * 0.67);
    plane.lineTo(w * 0.70, h * 0.78);
    plane.lineTo(w * 0.84, h * 0.18);
    plane.close();

    canvas.drawPath(plane, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
