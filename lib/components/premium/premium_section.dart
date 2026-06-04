import 'package:flutter/material.dart';

class PremiumPageSection extends StatelessWidget {
  const PremiumPageSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HERO GRAPHICS HEADER
            Stack(
              children: [
                // Glowing Background Mesh Gradient
                Container(
                  height: 320,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF1D0E43), // Deep Royal Velvet
                        Color(0xFF43115A), // Rich Plum Purple
                        Colors.black,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                
                // Content over the gradient
                Padding(
                  padding: const EdgeInsets.fromLTRB(20.0, 60.0, 20.0, 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.all_inclusive_rounded, color: Color(0xFFBC87FF), size: 28),
                          const SizedBox(width: 8),
                          Text(
                            "PREMIUM",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                              color: Colors.white.withAlpha((0.9 * 255).toInt()),
                              letterSpacing: 2.0,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        "Experience music\nwithout limits.",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1.0,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "Ad-free listening, offline playback, and high-fidelity sound. Cancel anytime.",
                        style: TextStyle(
                          color: Colors.white.withAlpha((0.7 * 255).toInt()),
                          fontSize: 15,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // 2. THE SUBSCRIPTION CARDS SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Pick your Premium",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // CARD 1: Individual Premium (Most Popular Highlighted)
                  _buildPlanCard(
                    context: context,
                    planName: "Individual",
                    price: "₹119",
                    period: "month",
                    badgeText: "MOST POPULAR",
                    gradientColors: [const Color(0xFFBC87FF), const Color(0xFF450EFA)],
                    features: [
                      "1 Premium account",
                      "Ad-free music listening",
                      "Download to listen offline",
                      "High quality audio streams"
                    ],
                  ),
                  
                  const SizedBox(height: 20),

                  // CARD 2: Student Plan
                  _buildPlanCard(
                    context: context,
                    planName: "Student",
                    price: "₹59",
                    period: "month",
                    badgeText: "ELIGIBLE STUDENTS ONLY",
                    gradientColors: [const Color(0xFF00B4D8), const Color(0xFF0077B6)],
                    features: [
                      "1 Verified student account",
                      "Special discounted price",
                      "Ad-free audio playback",
                      "Cancel explicitly anytime"
                    ],
                  ),
                  
                  const SizedBox(height: 40), // Bottom padding buffer
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Master Modular UI Builder for Premium subscription cards
  Widget _buildPlanCard({
    required BuildContext context,
    required String planName,
    required String price,
    required String period,
    required String badgeText,
    required List<Color> gradientColors,
    required List<String> features,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF121212), // Sleek pitch surface element
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF2A2A2A),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Accent Color Ribbon Block
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                topRight: Radius.circular(14),
              ),
            ),
            child: Text(
              badgeText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.0,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Price Tag Layout Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      planName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          price,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          "/$period",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
                
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Divider(color: Color(0xFF2C2C2C), thickness: 1),
                ),

                // Features Listing Map Loop
                Column(
                  children: features.map((feature) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.check_circle_outline_rounded, color: Colors.greenAccent, size: 18),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              feature,
                              style: const TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 16),

                // Premium Pill Action Call Out Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide.none,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {},
                    child: Text(
                      "GET PREMIUM $planName".toUpperCase(),
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}