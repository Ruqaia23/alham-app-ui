import 'package:alham_project/config/colors.dart';
import 'package:alham_project/config/text_styles.dart';
import 'package:alham_project/features/home/sonaa/sona_ai.dart';
import 'package:alham_project/features/home/sonaa/widget/custom_button.dart';
import 'package:alham_project/features/appbar.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProjectDetails extends StatefulWidget {
  const ProjectDetails({super.key, required String service});

  @override
  State<ProjectDetails> createState() => _ProjectDetails();
}

class _ProjectDetails extends State<ProjectDetails> {
  bool hasRequiredSkills = false;

  @override
  Widget build(BuildContext context) {
    return Directionality(
    textDirection: TextDirection.rtl,
child:
    Scaffold(

appBar:AppBar (
        backgroundColor: AppColor.orangePrimary,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(

          "ادخل تفاصيل مشروعك ",
          style: AppTextStyles.bold(20, AppColor.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all( 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
             "اسم المشروع",
                style: AppTextStyles.bold(20, Colors.black),
              ),
              const Gap(20),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const Gap(20),
              Text(
                "ملخص الفكره",
                style: AppTextStyles.bold(20, Colors.black),
              ),
              const Gap(20),
              TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 50,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const Gap(20),
              Text(
"تفاصيل المشروع" ,
               style: AppTextStyles.bold(20, Colors.black),
              ),
              const Gap(20),
              TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 50,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const Gap(20),
              Row(
                children: [
                  Text(
                    "المهارات المطلوبه",
                    style: AppTextStyles.bold(20, Colors.black),
                  ),
                  const Gap(190),
                  Checkbox(
                    activeColor: AppColor.orangePrimary,
                    value: hasRequiredSkills,
                    onChanged: (bool? value) {
                      setState(() {
                        hasRequiredSkills = value ?? false;
                      });
                    },
                  ),
                ],
              ),
                              const SizedBox(width: 20),

              TextField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: 50,
                    horizontal: 16,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              const Gap(20),
              Row(
                children: [
                  Text(
              "الادوار المطلوبة",
                    style: AppTextStyles.bold(20, Colors.black),
                  ),
                  const Gap(190),
                  Checkbox(
                    activeColor: AppColor.orangePrimary,
                    value: hasRequiredSkills,
                    onChanged: (bool? value) {
                      setState(() {
                        hasRequiredSkills = value ?? false;
                      });
                    },
                  ),
                ],
              ),
              const Gap(20),
              TextField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              Gap(50),
              CustomButton(
                text: "تحليل المشروع بالذكاء الاصطناعي",
                onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => AiPage()));
                },
              ),
              Gap(30),
              CustomButton(
                text: "إنشاء مشروع",
                onPressed: () {},
              ),
              Gap(40)
            ],
          ),
        ),
      ),
      )  );
  }
}