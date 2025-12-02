import 'package:flutter/material.dart';
import 'package:flutter_basic/core/app_colors.dart';
import 'package:flutter_basic/core/text_styles.dart';

class HeightSelector extends StatefulWidget {
  final double selectedHeight;
  final Function(double) onHeightChanged;
  const HeightSelector({super.key, required this.selectedHeight, required this.onHeightChanged});

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {

  double height = 170; // default height

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.backgroundComponent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
          Text("HEIGHT", style: TextStyles.title),
          Text("${widget.selectedHeight.toInt()} cm",
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.w900 ,color: Colors.white)),
          Slider(
            value: widget.selectedHeight,  // default value  
            min: 100,
            max: 220,
            onChanged: (newHeight) {
              widget.onHeightChanged(newHeight);
            },
          )
        ]),
      ),
    );
  }
}