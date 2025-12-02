import 'package:flutter/material.dart';
import 'package:flutter_basic/core/app_colors.dart';
import 'package:flutter_basic/core/text_styles.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String? selectedGender;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //man
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedGender = "man";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 16, top: 16, bottom: 16, right: 8),
              child: Container(
                decoration: BoxDecoration(
                    color: selectedGender == "man"
                        ? AppColors.backgroundComponentSelected
                        : AppColors.backgroundComponent,
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Image.asset("assets/images/man.png", height: 100),
                      SizedBox(height: 8),
                      Text("man".toUpperCase(), style: TextStyles.title)
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        //women
        Expanded(
          child: GestureDetector(
            onTap: () {
              setState(() {
                selectedGender = "women";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 16, bottom: 16, right: 16, left: 8),
              child: Container(
                decoration: BoxDecoration(
                    color: selectedGender == "women"
                        ? AppColors.backgroundComponentSelected
                        : AppColors.backgroundComponent,
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      Image.asset("assets/images/women.png", height: 100),
                      SizedBox(height: 8),
                      Text("women".toUpperCase(), style: TextStyles.title)
                    ],
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}