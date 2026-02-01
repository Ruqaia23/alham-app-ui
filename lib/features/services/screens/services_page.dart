
import 'package:alham_project/config/colors.dart';
import 'package:alham_project/features/appbar.dart';
import 'package:alham_project/features/home/sonaa/project_details.dart';
import 'package:flutter/material.dart';
import '../widgets/service_card.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const AppBarCustom(title: 'الخدمات'),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
            child: Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
            children: [


Padding(
  padding: const EdgeInsets.only(right: 16), // عدلي الرقم حسب الذوق
  child: Align(
    alignment: Alignment.centerRight,
    child: Text(
      'خدمات مبتكرة لدعم إبداعك، اكتشفها!',
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      textAlign: TextAlign.right,
    ),
  ),
),


              const SizedBox(height: 24),


              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.8,
                children: [
                  // كارد 1 - أصفر
                  ServiceCard(
                    title: 'صناع',
                    description: 'معاً نصنع الإبداع!',
                    imagePath: 'assets/images/صناع.png',
                    backgroundColor: AppColor.yellowAccent,
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => ProjectDetails(service: '',)));
                    },
                  ),

                  // كارد 2 - أخضر
                  ServiceCard(
                    title: 'خبراء',
                    description: 'رؤى احترافية؟',
                    imagePath: 'assets/images/خبراء.png',
                    backgroundColor: AppColor.greenSuccess,
                    onTap: () {
                      print('ضغط على خبراء');
                    },
                  ),

                  // كارد 3 - برتقالي
                  ServiceCard(
                    title: 'ميدان',
                    description: 'أطلق العنان لإبداعك!',
                    imagePath: 'assets/images/ميدان.png',
                    backgroundColor: AppColor.orangePrimary,
                    onTap: () {
                      print('ضغط على ميدان');
                    },
                  ),

                  // كارد 4 - سماوي
                  ServiceCard(
                    title: 'سيرة',
                    description: 'قدم نفسك للعالم!',
                    imagePath: 'assets/images/cv.png',
                    backgroundColor: AppColor.tealPrimary,
                    onTap: () {
                      print('ضغط على سيرة');
                    },
                  ),

                  // كارد 5 - أبيض مع بوردر برتقالي
                  ServiceCard(
                    title: 'إشعار',
                    description: 'كن أول من يعلم!',
                    imagePath: 'assets/images/اشعار.png',
                    backgroundColor: Colors.grey,
                    onTap: () {

                    },
                  ),

                  // كارد 6 - برتقالي فاتح
                  ServiceCard(
                    title: 'معرفة',
                    description: 'طور مهاراتك باستمرار!',
                    imagePath: 'assets/images/معرفه.png',
                    backgroundColor: AppColor.orangeLight,
                    onTap: () {

                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ),);
  }
}

