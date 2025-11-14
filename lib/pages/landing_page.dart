import 'package:ehco_app/pages/auth/login_page.dart';
import 'package:ehco_app/utils/custom_page_route.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  
  // Variables to store random target positions
  double _currentX = 0.5;
  double _currentY = 0.5;
  double _targetX = 0.5;
  double _targetY = 0.5;
  final math.Random _random = math.Random();
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    );
    
    // Set initial random target
    _setNewRandomTarget();
    
    // Add listener to update position and set new target when needed
    _controller.addListener(_updatePosition);
    
    // Start the animation
    _controller.repeat();
  }
  
  void _setNewRandomTarget() {
    // Set a random position within 80% of the screen (avoid edges)
    _targetX = 0.1 + _random.nextDouble() * 0.8;
    _targetY = 0.1 + _random.nextDouble() * 0.8;
  }
  
  void _updatePosition() {
    // When animation completes a full cycle, set a new random target
    if (_controller.value == 0) {
      _setNewRandomTarget();
    }
    
    // Gradually move toward the target position
    // Use ease-in-out curve for more natural movement
    // double t = _controller.value;
    // double easedT = _controller.value < 0.5
    //     ? 4 * t * t * t
    //     : 1 - math.pow(-2 * t + 2, 3) / 2;
    
    // Update current position with interpolation
    _currentX = _currentX + ((_targetX - _currentX) * 0.005);
    _currentY = _currentY + ((_targetY - _currentY) * 0.005);
    
    // If we're very close to the target, set a new target
    if ((_currentX - _targetX).abs() < 0.02 && (_currentY - _targetY).abs() < 0.02) {
      _setNewRandomTarget();
    }
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // We'll use ClipPath with a custom clipper to reveal only parts of the image
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return ClipPath(
                clipper: FlashlightClipper(_currentX, _currentY, size),
                child: Image.asset(
                  'assets/images/dark_room.jpg',
                  fit: BoxFit.cover,
                  width: size.width,
                  height: size.height,
                ),
              );
            },
          ),
          
          // Add a very subtle glow effect around the revealed area
          AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                size: Size(size.width, size.height),
                painter: GlowPainter(_currentX, _currentY),
              );
            },
          ),
          
          // Text content
          Positioned(
            left: 20,
            bottom: 120,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'EHCO',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Where the story begins',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        SlidePageRoute(
                          page: const LoginPage(),
                          direction: SlideDirection.fromRight,
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Begin Your Journey',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom clipper that only reveals a circular area of the image
class FlashlightClipper extends CustomClipper<Path> {
  final double normalizedX;
  final double normalizedY;
  final Size screenSize;
  
  FlashlightClipper(this.normalizedX, this.normalizedY, this.screenSize);
  
  @override
  Path getClip(Size size) {
    // Convert normalized coordinates to actual screen position
    final centerX = screenSize.width * normalizedX;
    final centerY = screenSize.height * normalizedY;
    
    // Size of the circular reveal
    final radius = screenSize.width * 0.18; // Make this larger or smaller to adjust reveal size
    
    // Create a circular path at the flashlight position
    final path = Path()
      ..addOval(Rect.fromCircle(
        center: Offset(centerX, centerY),
        radius: radius,
      ));
    
    return path;
  }
  
  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) {
    return true;
  }
}

// Painter to add a subtle glow effect around the revealed area
class GlowPainter extends CustomPainter {
  final double normalizedX;
  final double normalizedY;
  
  GlowPainter(this.normalizedX, this.normalizedY);
  
  @override
  void paint(Canvas canvas, Size size) {
    // Convert normalized coordinates to actual screen position
    final centerX = size.width * normalizedX;
    final centerY = size.height * normalizedY;
    
    // Create a radial gradient for a subtle glow effect
    final Rect rect = Rect.fromCircle(
      center: Offset(centerX, centerY),
      radius: size.width * 0.22, // Slightly larger than the reveal radius
    );
    
    final Paint paint = Paint()
      ..shader = RadialGradient(
        colors: [
          Colors.white.withValues(alpha: 0.3),
          Colors.white.withValues(alpha: 0.1),
          Colors.transparent
        ],
        stops: const [0.7, 0.8, 1.0],
      ).createShader(rect)
      ..blendMode = BlendMode.lighten;
    
    // Draw the glow effect
    canvas.drawCircle(
      Offset(centerX, centerY),
      size.width * 0.22,
      paint,
    );
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}