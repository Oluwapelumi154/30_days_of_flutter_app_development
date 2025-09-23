import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Content extends StatelessWidget {
  const Content({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(
        children: [
          Positioned(
              right: -150,
              child: Container(
                height: 300,
                width: 300,
                decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    shape: BoxShape.circle),
              )),
          Positioned(
              left: -200,
              bottom: -470,
              child: Container(
                height: 600,
                width: 600,
                decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    shape: BoxShape.circle),
              )),
          Positioned(
              top: 30,
              left: 15,
              child: Container(
                height: 50,
                child: Image.asset('assets/images/visa_logo.png'),
              )),
          Positioned(
            top: 65,
            left: 25,
            child: Text('It\'s where you want',
                style: GoogleFonts.mada(
                    color: Colors.black,
                    fontSize: 15,
                    fontStyle: FontStyle.italic)),
          ),
          Positioned(
            bottom: 30,
            left: 15,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('5678 4356 0126 7800'.toUpperCase(),
                    style: GoogleFonts.sourceCodePro(
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: Colors.grey.shade800)),
                Text('Orebayo Oluwapelumi'.toUpperCase(),
                    style: GoogleFonts.sourceCodePro(
                        fontWeight: FontWeight.w600,
                        fontSize: 20,
                        color: Colors.grey.shade800)),
              ],
            ),
          ),
          Positioned(
              right: 10,
              child: Container(
                  height: 80,
                  child: Image.asset(
                    'assets/images/visa_chip.png',
                    color: Colors.transparent,
                    colorBlendMode: BlendMode.multiply,
                  )))
        ],
      ),
    );
  }
}
