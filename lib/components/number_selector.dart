import 'package:flutter/material.dart';
import 'package:flutter_basic/core/app_colors.dart';
import 'package:flutter_basic/core/text_styles.dart';

class NumberSelector extends StatefulWidget {
  final String title;
  final int value;
  final Function() onIncrement;
  final Function() onDecrement;

  const NumberSelector({super.key, required this.title, required this.value, required this.onIncrement, required this.onDecrement});

  @override
  State<NumberSelector> createState() => _NumberSelectorState ();
}

class _NumberSelectorState extends State<NumberSelector> {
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
            Text(  widget.title , style: TextStyles.title),
            Text( widget.value.toString() , style: TextStyles.title.merge(TextStyle(fontSize: 50, fontWeight: FontWeight.w900 ,color: Colors.white))),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FloatingActionButton(
                  heroTag: null,
                  onPressed: () {
                    widget.onDecrement();
                  },
                  child: Icon(Icons.remove , color: Colors.white,),
                  backgroundColor: AppColors.primary,
                ),
                SizedBox(width: 10),
                FloatingActionButton(
                  heroTag: null,
                  onPressed: () {
                    widget.onIncrement();
                  },
                  child: Icon(Icons.add , color: Colors.white,),
                  backgroundColor: AppColors.primary,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}