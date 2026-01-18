import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:medicine_ui/ui/screens/product_screen_y.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.topLeft,
            radius: 1.5,
            colors: [
              Color(0xffA21637), // Start Color
              Color(0xffDC3C60),
            ],
          ),
          image: DecorationImage(
            image: AssetImage("assets/images/bg.png"),
            fit: BoxFit.none,
            opacity: 0.2,
            scale: 3.5,
            alignment: Alignment.center,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton.filledTonal(
                          onPressed: () {},
                          icon: const Icon(Icons.arrow_back_ios_new_rounded),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black12,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Image.asset("assets/images/logof.png", height: 50),
                        const Spacer(),
                        IconButton.filledTonal(
                          onPressed: () {},
                          icon: const Icon(Icons.person_outline_outlined),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black12,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        IconButton.filledTonal(
                          onPressed: () {},
                          icon: const Icon(Icons.delete_outline_rounded),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    SizedBox(
                      height: 500,
                      width: double.infinity,
                      child: Stack(
                        children: [
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              spacing: 12,
                              children: [
                                TextButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.add),
                                  label: const Text('Relax'),
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    textStyle: GoogleFonts.poppins(
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: () {},
                                  icon: const Icon(Icons.add),
                                  label: const Text('Sleep'),
                                  style: TextButton.styleFrom(
                                    foregroundColor: Colors.white,
                                    textStyle: GoogleFonts.poppins(
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                const Column(
                                  spacing: 10,
                                  children: [
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Colors.white,
                                      child: Text("30"),
                                    ),
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Colors.black12,
                                      foregroundColor: Colors.white,
                                      child: Text("60"),
                                    ),
                                    CircleAvatar(
                                      radius: 20,
                                      backgroundColor: Colors.black12,
                                      foregroundColor: Colors.white,
                                      child: Text("90"),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: 60,
                            left: 0,
                            right: 0,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // 1. The Shadow Layer
                                Transform.translate(
                                  offset: const Offset(
                                    0,
                                    20,
                                  ), // Move shadow down
                                  child: ImageFiltered(
                                    imageFilter: ImageFilter.blur(
                                      sigmaX: 15,
                                      sigmaY: 15,
                                    ), // Softness
                                    child: Opacity(
                                      opacity: 0.3, // Shadow darkness
                                      child: Image.asset(
                                        "assets/images/pr.png",
                                        height: 400,
                                        color: Colors
                                            .black, // Makes the image a solid silhouette
                                      ),
                                    ),
                                  ),
                                ),
                                // 2. The Actual Image
                                Image.asset(
                                  "assets/images/pr.png",
                                  height: 400,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    Text(
                      "Sleep 30\nDissolvalbe Wafers",
                      style: GoogleFonts.montserrat(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text("250 mg"),
                    Row(
                      children: [
                        Text(
                          "\$25.50",
                          style: GoogleFonts.montserrat(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        IconButton.filled(
                          onPressed: () {},
                          icon: const Icon(Icons.remove),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          "1",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(width: 10),
                        IconButton.filled(
                          onPressed: () {},
                          icon: const Icon(Icons.add),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ProductScreenY(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.card_giftcard_rounded, size: 20),
                        label: const Text(
                          "Buy Now",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.yellow,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(50),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
