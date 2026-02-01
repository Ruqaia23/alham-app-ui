import 'package:alham_project/config/colors.dart';
import 'package:alham_project/config/text_styles.dart';
import 'package:flutter/material.dart';

class MediaCampWidget extends StatelessWidget {
  final String organizationName;
  final String organizationNameEn;
  final String campTitle;
  final String? logoUrl;
  final Color bgColor;
  final Color buttonColor;
  final VoidCallback? onJoinPressed;
  final VoidCallback? onViewPressed;

  const MediaCampWidget({
    Key? key,
    required this.organizationName,
    required this.organizationNameEn,
    required this.campTitle,
    this.logoUrl,
    this.bgColor = AppColor.tealPrimary,      // ديفولت للون الخلفية
    this.buttonColor = AppColor.yellowAccent, // ديفولت للزر
    this.onJoinPressed,
    this.onViewPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header with organization name and logo
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      organizationName,
                                          style: AppTextStyles.bold(20, Colors.white),

                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      organizationNameEn,
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.black.withOpacity(0.6),
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // _buildLogo(), // لو تحبين تضيف شعار
            ],
          ),

          const SizedBox(height: 32),

          // Main title
          Text(
            campTitle,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 32),

          // Action buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Join button
              ElevatedButton(
                onPressed: onJoinPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'انضم',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // View button
              _buildIconButton(
                icon: Icons.visibility_outlined,
                onPressed: onViewPressed,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    VoidCallback? onPressed,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(icon, color: Colors.black87),
        iconSize: 24,
      ),
    );
  }
}
