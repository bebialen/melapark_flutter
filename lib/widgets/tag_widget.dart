import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

enum EmployeeTagVariant { ribbon, banner, minimal, pill, minimalRibbon }
class EmployeeTag extends StatelessWidget {
  final EmployeeTagVariant variant;
  final String text;

  const EmployeeTag({
    Key? key,
    required this.variant,
    required this.text
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Get screen size using MediaQuery
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    // Scaling factors (for example, you can change these values based on your needs)
    double widthFactor = screenWidth / 650;  // Base scale factor (example: iPhone 8 width)
    double heightFactor = screenHeight / 900; // Base scale factor
    return Stack(
      children: [
        //ribbon stack
        if (variant == EmployeeTagVariant.minimalRibbon)

          Material(
            elevation: 4,
            // shadowColor: Colors.black,
            child: Container(
              width: 170*widthFactor,
              height: 20*heightFactor,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.white, Colors.deepOrange],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      const PulsingDot(),
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: const Color(0xFF10B981),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 6),
                  Text(
                   text,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF34D399)
                          : const Color(0xFF059669),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (variant == EmployeeTagVariant.banner)
          ClipPath(
            clipper: BannerClipper(),
            child: Container(
              width: 170*widthFactor,
              // height: 20,
              decoration: BoxDecoration(
                color: Colors.deepOrange
              ),
              padding: EdgeInsets.symmetric(vertical: 3*heightFactor, horizontal: 3*widthFactor),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Icon(
                    Icons.star,
                    size: 16*widthFactor,
                    color: Colors.white,
                  ),
                  SizedBox(width: 8*widthFactor),
                  Text(
                    text,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14*widthFactor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
        // Pill Style
        if (variant == EmployeeTagVariant.pill)
          PositionedDirectional(
            end: 16,
            top: 16,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9), Color(0xFF4F46E5)],
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 3,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              child: Row(
                children: [
                  const Icon(
                    Icons.shield,
                    size: 12,
                    color: Colors.white,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Staff Only',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),


      ],
    );
  }
}
class BannerClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path()
      ..moveTo(0, 0) // Top-left corner
      ..lineTo(size.width, 0) // Top-right corner
      ..lineTo(size.width * 0.95, size.height * 0.5) // Right slant
      ..lineTo(size.width, size.height) // Bottom-right corner
      ..lineTo(0, size.height) // Bottom-left corner
      ..close(); // Close the path

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}







class PulsingDot extends StatefulWidget {
  const PulsingDot({Key? key}) : super(key: key);

  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat();
    _animation = Tween<double>(begin: 0.5, end: 1.0).animate(_controller);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Opacity(
          opacity: _animation.value,
          child: Container(
            width: 7 * _animation.value,
            height: 7 * _animation.value,
            decoration: BoxDecoration(
              color: const Color(0xFF34D399).withOpacity(0.75),
              borderRadius: BorderRadius.circular(2 * _animation.value),
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class BannerWithSnakeTailPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
      ).createShader(Rect.fromLTRB(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0) // Start at top-left corner
      ..lineTo(size.width - 30, 0) // Draw top edge
      ..quadraticBezierTo(size.width, 0, size.width, 30) // Curved tail top
      ..lineTo(size.width, size.height) // Draw right edge
      ..lineTo(0, size.height) // Draw bottom edge
      ..lineTo(0, 30) // Bottom curve of the tail
      ..quadraticBezierTo(0, 0, size.width - 30, 0) // Complete the tail

      ..close(); // Close the path

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}