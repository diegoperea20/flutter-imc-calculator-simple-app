import 'package:flutter/material.dart';
import 'package:flutter_basic/components/gender_selector.dart';
import 'package:flutter_basic/components/height_selector.dart';
import 'package:flutter_basic/components/number_selector.dart';
import 'package:flutter_basic/core/app_colors.dart';
import 'package:flutter_basic/core/text_styles.dart';
import 'package:flutter_basic/screens/imc_result_screen.dart';

class ImcHomeScreen extends StatefulWidget {
  const ImcHomeScreen({super.key});

  @override
  State<ImcHomeScreen> createState() => _ImcHomeScreenState();
}

class _ImcHomeScreenState extends State<ImcHomeScreen> {
  int selectedAge = 20;
  int selectedWeight = 50;
  double selectedHeight = 170;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(),
        HeightSelector( selectedHeight: selectedHeight, onHeightChanged: (newHeight) {setState(() {selectedHeight = newHeight;});},),
        Row(
          children: [
            Expanded(
              child: NumberSelector(
                title: "WEIGHT (Kg)",
                value: selectedWeight,
                onIncrement: () {
                  setState(() {
                    selectedWeight++;
                  });
                },
                onDecrement: () {
                  setState(() {
                    selectedWeight--;
                  });
                },
              ),
            ),
            Expanded(
              child: NumberSelector(
                title: "AGE",
                value: selectedAge,
                onIncrement: () {
                  setState(() {
                    selectedAge++;
                  });
                },
                onDecrement: () {
                  setState(() {
                    selectedAge--;
                  });
                },
              ),
            ),
          ],
        ),
        Spacer(),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 60,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => ImcResultScreen(height: selectedHeight.toInt(), weight: selectedWeight) /* Your next screen widget here */));
              },
              style: ButtonStyle(
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                backgroundColor: WidgetStateProperty.all(AppColors.primary),
              ),
              child: Text("CALCULATE", style: TextStyles.title),
            ),
          ),
        ),
      ],
    );
  }
}
