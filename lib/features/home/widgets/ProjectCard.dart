import 'package:alham_project/config/colors.dart';
import 'package:flutter/material.dart';

class ProjectCard extends StatelessWidget {
  final String projectName;
  final String? imageUrl;
  final bool isFeatured; // إذا كان مميز (يظهر النجمة)

  const ProjectCard({
    Key? key,
    required this.projectName,
    this.imageUrl,
    this.isFeatured = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        color: AppColor.greenlight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          // الصورة في الأعلى
        Container(
  height: 77,
  margin: const EdgeInsets.all(12),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    image: imageUrl != null
        ? DecorationImage(
            image: AssetImage(imageUrl!), // هنا استخدام الصور المحلية
            fit: BoxFit.cover,
          )
        : null,
  ),
  child: imageUrl == null
      ? Center(
          child: Icon(
            Icons.image_outlined,
            size: 40,
            color: Colors.grey[300],
          ),
        )
      : null,
),


          // اسم المشروع مع النجمة
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    projectName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColor.orangePrimary,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ),
                if (isFeatured)
                  const Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: Color(0xFFFF7043),
                        size: 18,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'آلهم',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColor.orangePrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // الأيقونات في الأسفل
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // زر الإضافة
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.orangePrimary, width: 2),
                  ),
                  child: const Icon(
                    Icons.add,
                    color: AppColor.orangePrimary,
                    size: 20,
                  ),
                ),

                // الصور المتداخلة (صور المشاركين)
                Stack(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                    Positioned(
                      right: 20,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 40,
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: Colors.purple,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),


                Row(
                  children: [
                    const Text(
                      '2',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColor.orangePrimary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: AppColor.orangePrimary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.favorite,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),



        ],
      ),
    );
  }
}