import 'package:allen/pallete.dart';
import 'package:flutter/material.dart';

class FeaturesBox extends StatelessWidget {
  final Color color;
  final String headerText;
  final String descriptionText;
  const FeaturesBox({super.key, required this.color, required this.headerText, required this.descriptionText});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 35,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius:const BorderRadius.all(Radius.circular(15),), // corners ko curve krne ke liye !
      ),




      child: Padding(    // hmne eder phele container thaa usse wrap kiya hai padding se kyuke spacing ache nhi aa rhe thee so
        padding: const EdgeInsets.only(top: 20, left: 15, bottom: 20),  // yeh ke left top bottom se kitne space chorne hai
        child: Column(
          children: [
            Align(    // yaha phele text widget thaa usse hmne wrap kiya hai align se kyuke chapgpt wala center mai aa jata thaa usse hmne left mai lane ke liye yeh use kiya hai alignment
              alignment: Alignment.centerLeft ,
              child: Text(headerText,
                style: const TextStyle(
                  fontFamily: 'Cera Pro',
                  color: Pallete.blackColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),),
            ),



            const SizedBox(height: 0,),   //spacing dene ke liye use kiya hai !!


            Padding(
              padding: const EdgeInsets.only(right:10),
              child: Text(descriptionText,
                style: const TextStyle(
                  fontFamily: 'Cera Pro',
                  color: Pallete.blackColor,
                ),),
            ),
          ],
        ),
      ),
    );
  }
}

