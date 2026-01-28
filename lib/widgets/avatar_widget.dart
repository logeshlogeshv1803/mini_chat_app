import 'package:flutter/material.dart';

class AvatarWidget extends StatelessWidget {
  final String initial;
  final Color? color;
  final double size;
  final bool showOnlineIndicator;
  final bool useVioletColors;

  const AvatarWidget({
    super.key,
    required this.initial,
    this.color,
    this.size = 50,
    this.showOnlineIndicator = false,
    this.useVioletColors = false,
  });

  @override
  Widget build(BuildContext context) {
    final avatarColor = color ?? (useVioletColors 
        ? Color(0xFF9C27B0)
        : _getColorForInitial(initial));
    
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: avatarColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              initial,
              style: TextStyle(
                color: Colors.white,
                fontSize: size * 0.4,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        if (showOnlineIndicator)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.25,
              height: size * 0.25,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
              ),
            ),
          ),
      ],
    );
  }


  Color _getColorForInitial(String initial) {
    final colors = [
      Color(0xFF9C27B0),
      Color(0xFF673AB7),
      Color(0xFF3F51B5),
      Color(0xFF2196F3),
      Color(0xFF00BCD4),
      Color(0xFF4CAF50),
      Color(0xFF8BC34A),
      Color(0xFFFFC107),
    ];
    final index = initial.codeUnitAt(0) % colors.length;
    return colors[index];
  }
}
