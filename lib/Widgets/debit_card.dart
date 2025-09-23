import 'package:_30_days_of_flutter_app_development/pages/content.dart';
import 'package:_30_days_of_flutter_app_development/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DebitCardWidget extends StatelessWidget {
  const DebitCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgColors,
      appBar: AppBar(
        title: Text(
          'Debit Card',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w400, fontSize: 18),
        ),
        backgroundColor: AppColors.bgColors,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            child: Container(
              margin: EdgeInsets.only(top: 10),
              // padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              width: MediaQuery.of(context).size.width,
              height: 235,
              decoration: BoxDecoration(
                // color: Colors.deepOrange,
                boxShadow: AppColors.shadows,
                shape: BoxShape.rectangle,
                // borderRadius: BorderRadius.circular(15)
              ),
              child: Content(),
            ),
          ),
        ),
      ),
    );
  }
}
