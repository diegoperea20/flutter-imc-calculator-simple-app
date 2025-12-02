import 'package:flutter/material.dart';
import 'package:flutter_basic/core/app_colors.dart';
import 'package:flutter_basic/core/text_styles.dart';

class ImcResultScreen extends StatelessWidget {
  final int height;
  final int weight;
  const ImcResultScreen({
    super.key,
    required this.height,
    required this.weight,
  });

  @override
  Widget build(BuildContext context) {
    final double heightMeters = height / 100;
    final double imcResult = weight / (heightMeters * heightMeters);

    // Function to get description based on IMC value example
    String getDescriptionByImc(double imcResult) {
      return switch (imcResult) {
        < 18.5 =>
          " your weight is below the normal range.\n Tu peso está por debajo de lo recomendado.",
        < 24.99 =>
          " Your weight is in the healthy range.\n Tu peso está en el rango saludable.",
        < 29.99 =>
          "You are overweight, take care of your diet.\n Tienes sobrepeso, cuida tu alimentación.",
        _ =>
          "You have obesity, consult a specialist.\n Tienes obesidad, consulta con un especialista.",
      };
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: Text('IMC Result', style: TextStyles.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              'IMC Result',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.w900,
                color: Colors.white,
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.backgroundComponent,
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Height: $height cm', style: TextStyles.title),
                      Text('Weight: $weight kg', style: TextStyles.title),
                      SizedBox(height: 20),
                      Text(
                        'Your IMC is:',
                        style: TextStyles.title.merge(
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                        ),
                      ),
                      Text(
                        imcResult.toStringAsFixed(2),
                        style: TextStyles.title.merge(
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 80),
                        ),
                      ),
                      Column(
                        children: [
                          if (imcResult < 18.50) ...[
                            Text(
                              'Underweight',
                              style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              getDescriptionByImc(imcResult),
                              style: TextStyles.title.merge(
                                TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ] else if (imcResult >= 18.50 &&
                              imcResult <= 24.99) ...[
                            Text(
                              'Normal weight',
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              getDescriptionByImc(imcResult),
                              style: TextStyles.title.merge(
                                TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ] else if (imcResult >= 25 && imcResult <= 29.99) ...[
                            Text(
                              'Overweight',
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              getDescriptionByImc(imcResult),
                              style: TextStyles.title.merge(
                                TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ] else if (imcResult >= 30) ...[
                            Text(
                              'Obesity',
                              style: TextStyle(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                                fontSize: 30,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              getDescriptionByImc(imcResult),
                              style: TextStyles.title.merge(
                                TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          margin: EdgeInsets.only(bottom: 10),
          height: 60,
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            style: ButtonStyle(
              shape: WidgetStateProperty.all(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              backgroundColor: WidgetStateProperty.all(AppColors.primary),
            ),
            child: Text("Finish", style: TextStyles.title),
          ),
        ),
      ),
    );
  }
}
