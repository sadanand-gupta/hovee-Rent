import 'package:flutter/material.dart';

/// Approximates the yellow ghost/drop-shaped mascot used as the user's
/// profile picture in the design (no source asset was available, so the
/// shape is hand-built from a teardrop path + simple face).
class MascotAvatar extends StatelessWidget {
  const MascotAvatar({super.key, this.size = 52});

  final double size;

  static const _bg = Color(0xFFD7E0FA);
  static const _yellow = Color(0xFFFFCB3D);
  static const _navy = Color(0xFF182B6B);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: const BoxDecoration(color: _bg, shape: BoxShape.circle),
          ),
          SizedBox(
            width: size * 0.56,
            height: size * 0.74,
            child: ClipPath(
              clipper: _TeardropClipper(),
              child: Container(color: _yellow),
            ),
          ),
          Positioned(
            top: size * 0.30,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _eye(),
                SizedBox(width: size * 0.07),
                _eye(),
              ],
            ),
          ),
          Positioned(
            top: size * 0.40,
            child: Container(
              width: size * 0.14,
              height: size * 0.07,
              decoration: BoxDecoration(
                border: Border.all(color: _navy, width: 1.3),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(size * 0.07),
                  bottomRight: Radius.circular(size * 0.07),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _eye() {
    return Container(
      width: size * 0.07,
      height: size * 0.07,
      decoration: const BoxDecoration(color: _navy, shape: BoxShape.circle),
    );
  }
}

class _TeardropClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final w = size.width;
    final h = size.height;
    final r = w / 2;
    return Path()
      ..moveTo(0, r)
      ..arcToPoint(Offset(w, r), radius: Radius.circular(r), clockwise: true)
      ..quadraticBezierTo(w, h * 0.62, w / 2, h)
      ..quadraticBezierTo(0, h * 0.62, 0, r)
      ..close();
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
