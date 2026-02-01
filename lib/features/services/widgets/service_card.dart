import 'package:alham_project/config/text_styles.dart';
import 'package:flutter/material.dart';

class ServiceCard extends StatelessWidget {
  final String title;
  final String description;
  final String imagePath;
  final Color backgroundColor;
  final VoidCallback? onTap;

  const ServiceCard({
    Key? key,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.backgroundColor,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 185,
        height: 187,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(37),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // العنوان والوصف
            Column(
              children: [
                Text(
                  title,
                    style: AppTextStyles.bold(20, Colors.white),
                                          textAlign: TextAlign.right,



                  //  const TextStyle(
                  //   fontSize: 18,
                  //   fontWeight: FontWeight.bold,
                  //   color: Colors.white,
                  // ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                                      style: AppTextStyles.medium(20, Colors.white),
                ),
              ],
            ),


            Expanded(
              child: Center(
                child: Image.asset(
                  imagePath,
                  width: 182,
                  height: 127,
                  fit: BoxFit.contain,

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}