import 'package:flutter/material.dart';
import '../utils/app_styles.dart';

// shows a cafe photo from assets.
// if the file doesn't exist yet, it shows a placeholder icon instead of crashing
class CafeImage extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;

  const CafeImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: fit,
      // runs only when the image file can't be found
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width,
          height: height,
          color: AppStyles.cardColor,
          alignment: Alignment.center,
          child: Icon(Icons.local_cafe, color: Colors.brown.shade300),
        );
      },
    );
  }
}