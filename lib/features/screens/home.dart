import 'package:alham_project/config/colors.dart';
import 'package:alham_project/features/home/widgets/BootcampsWidget.dart';
import 'package:alham_project/features/home/widgets/ProjectCard.dart';
import 'package:alham_project/features/home/widgets/all.dart';
import 'package:alham_project/features/appbar.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const AppBarCustom(title: 'الرئيسية'),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFFFF7043)),
              child: Text(
                'القائمة',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ],
        ),
      ),
     body: SingleChildScrollView(
  child: Padding(
    padding: const EdgeInsets.only(bottom: 16.0), // مسافة للتمرير
    child:Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // خانة البحث
         Padding(
  padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 8.0),
  child: Directionality(
    textDirection: TextDirection.rtl, // يخلي النص والأيقونة من اليمين
    child: TextField(
      decoration: InputDecoration(
        hintText: 'ابحث...',
        hintStyle: TextStyle(color: AppColor.orangePrimary),
        prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  ),
),


          // عنوان القسم
          SectionHeader(
            title: 'أحدث التحديثات',
            onSeeAllPressed: () {

            },
          ),

          // الودجتات بالسكرول الأفقي
          SizedBox(
            height: 280,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [


                  MediaCampWidget(
                    organizationName: "مركز التقنية والابتكار",
                    organizationNameEn: "TECH & INNOVATION CENTER",
                    campTitle: "هاكاثون البرمجة",
                    bgColor: AppColor.tealPrimary,
                    buttonColor: AppColor.yellowAccent,
                    logoUrl: 'https://example.com/logo.png',
                    onJoinPressed: () {
                      print('انضم للهاكاثون');
                    },
                  ),

                  const SizedBox(width: 16),

                  MediaCampWidget(
                    organizationName: "المنتدى الإعلامي السعودي",
                    organizationNameEn: "SAUDI MEDIA FORUM",
                    campTitle: "معسكر الابتكار الإعلامي",
               bgColor: AppColor.tealPrimary,
                    buttonColor: AppColor.yellowAccent,
                    onJoinPressed: () {
                      print('انضم للمعسكر الإعلامي');
                    },
                  ),
                ],
              ),
            ),
          ),
           SectionHeader(
            title: 'مشاريع مميزه ',
            onSeeAllPressed: () {

            },
          ),
          // في الصفحة الرئيسية

    // الكاردات
    SizedBox(
      height: 230,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        reverse: true,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            // كارد 1 - بدون نجمة
            ProjectCard(
              projectName: "الهم",
  imageUrl: 'assets/images/لوقو_ألهم-05--.png',
              isFeatured: false,
            ),

            const SizedBox(width: 16),

            // كارد 2 - بدون نجمة
            ProjectCard(
              projectName: 'اسم المشروع',
              imageUrl: null, // بدون صورة
              isFeatured: false,
            ),

            const SizedBox(width: 16),

            // كارد 3 - مع نجمة "أهم"
            ProjectCard(
              projectName: 'اسم المشروع',
              imageUrl: 'https://example.com/image3.jpg',
              isFeatured: true, // يظهر "أهم" مع النجمة
            ),


          ],
        ),
      ),
    ),
  ],
),
      ), ),);
  }}
