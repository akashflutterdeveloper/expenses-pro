import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class TrackIncome_onborad extends StatelessWidget {
  final String heading;
  final String subheading;
  final String lottie_url;

  final Color colorname;

  const TrackIncome_onborad({
    super.key,
    required this.heading,
    required this.subheading,
    required this.lottie_url,
    required this.colorname,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colorname, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Lottie.asset(
              lottie_url,
              height: 150,
              width: 150,
              alignment: Alignment.centerRight,
              fit: BoxFit.cover,
            ),
            SizedBox(width: double.infinity, height: 0),
            Text(
              heading,
              maxLines: 2,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w400,
                fontFamily: "Poppins",
                color: Colors.white,
              ),
            ),
            SizedBox(height: 5),
            Text(
              subheading,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Colors.white,
                fontWeight: FontWeight.w300,
                fontFamily: "Poppins",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
