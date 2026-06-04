import 'dart:async';
import 'package:flutter/material.dart';

class AnimatedBrowseCard extends StatefulWidget {
  final String title;
  final int colorFamily;

  const AnimatedBrowseCard({
    super.key,
    required this.title,
    required this.colorFamily,
  });

  @override
  State<AnimatedBrowseCard> createState() => _AnimatedBrowseCardState();
}

class _AnimatedBrowseCardState extends State<AnimatedBrowseCard> {
  Alignment _startAlignment = Alignment.topLeft;
  Alignment _endAlignment = Alignment.bottomRight;
  int _step = 0; // Solid integer state step tracker (0, 1, or 2)
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (mounted) {
        setState(() {
          // Robust sequential integer steps that will NEVER produce NaN
          _step = (_step + 1) % 3;

          if (_step == 0) {
            _startAlignment = Alignment.topLeft;
            _endAlignment = Alignment.bottomRight;
          } else if (_step == 1) {
            _startAlignment = Alignment.topRight;
            _endAlignment = Alignment.bottomLeft;
          } else {
            _startAlignment = Alignment.bottomLeft;
            _endAlignment = Alignment.topRight;
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // Pure data lookup mapping—no dynamic list wrapping math to eliminate errors
  List<Color> _getGradientPalette(int familyCode, int currentStep) {
    final int choice = familyCode % 12;
    
    // 12 Definitive Color Palettes
    final List<Color> palette;
    if (choice == 0) palette = const [Color(0xFFE29578), Color(0xFFDDA15E), Color(0xFFBC6C25)];
    else if (choice == 1) palette = const [Color(0xFF0077B6), Color(0xFF00B4D8), Color(0xFF90E0EF)];
    else if (choice == 2) palette = const [Color(0xFF7209B7), Color(0xFF3F37C9), Color(0xFF4CC9F0)];
    else if (choice == 3) palette = const [Color(0xFF132A13), Color(0xFF31572C), Color(0xFF4F772D)];
    else if (choice == 4) palette = const [Color(0xFFF72585), Color(0xFFB5179E), Color(0xFF7209B7)];
    else if (choice == 5) palette = const [Color(0xFF03045E), Color(0xFF023E8A), Color(0xFF0096C7)];
    else if (choice == 6) palette = const [Color(0xFFD00000), Color(0xFFDC2F02), Color(0xFFE85D04)];
    else if (choice == 7) palette = const [Color(0xFFE63946), Color(0xFFF1FAEE), Color(0xFFA8DADC)];
    else if (choice == 8) palette = const [Color(0xFF006D77), Color(0xFF83C5BE), Color(0xFFEDF6F9)];
    else if (choice == 9) palette = const [Color(0xFF6B705C), Color(0xFFA5A58D), Color(0xFFB7B7A4)];
    else if (choice == 10) palette = const [Color(0xFF3D5A80), Color(0xFF98C1D9), Color(0xFFE0FBFC)];
    else if (choice == 11) palette = const [Color(0xFF1A4301), Color(0xFF245501), Color(0xFF538D22)];
    else palette = const [Color(0xFF131313), Color(0xFF2C2C2C), Color(0xFF3A3A3A)];

    // Shift colors manually using basic safe conditionals instead of list mod index logic
    if (currentStep == 1) {
      return [palette[1], palette[2], palette[0]];
    } else if (currentStep == 2) {
      return [palette[2], palette[0], palette[1]];
    }
    return palette;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.3 * 255).toInt()),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            AnimatedContainer(
              duration: const Duration(seconds: 4),
              curve: Curves.linear,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: _startAlignment,
                  end: _endAlignment,
                  colors: _getGradientPalette(widget.colorFamily, _step),
                ),
              ),
            ),
            Container(
              color: Colors.black.withAlpha((0.12 * 255).toInt()),
            ),
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Stack(
                children: [
                  ClipRect(
                    clipper: TopHalfClipper(),
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -0.5,
                      ),
                    ),
                  ),
                  ClipRect(
                    clipper: BottomHalfClipper(),
                    child: Transform.translate(
                      offset: const Offset(1, 0),
                      child: Text(
                        widget.title,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: Colors.white.withAlpha((0.65 * 255).toInt()),
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TopHalfClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) => Rect.fromLTRB(0, 0, size.width, size.height * 0.52);
  @override
  bool shouldReclip(CustomClipper<Rect> oldClipper) => false;
}

class BottomHalfClipper extends CustomClipper<Rect> {
  @override
  Rect getClip(Size size) => Rect.fromLTRB(0, size.height * 0.52, size.width, size.height);
  @override
  bool shouldReclip(CustomClipper<Rect> oldClipper) => false;
}