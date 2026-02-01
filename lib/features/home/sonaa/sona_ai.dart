import 'package:alham_project/config/colors.dart';
import 'package:alham_project/config/text_styles.dart';
import 'package:alham_project/features/home/sonaa/widget/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AiPage extends StatefulWidget {
  const AiPage({super.key});

  @override
  State<AiPage> createState() => _AiPage();
}

class _AiPage extends State<AiPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColor.orangePrimary),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: Column(
            children: [
              const Gap(70),
              Image.asset('assets/images/ai.png'),
              const Gap(150),
              Text(
                "ابتكر رؤيتك المستقبلية \nمع تحليل ذكي يعيد تعريف نجاح مشروعك!",


                textAlign: TextAlign.center,
                style: AppTextStyles.bold(20, Colors.black),
              ),
              const Gap(60),
              CustomButton(text: "أبدأ الآن ",onPressed: (){

              },)
            ],
          ),
        ),
      ),
    );
  }
}