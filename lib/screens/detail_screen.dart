import 'package:flutter/material.dart';
import '../models/planet.dart';

class DetailScreen extends StatelessWidget {
  final Planet planet;
  const DetailScreen({super.key, required this.planet});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E), // الأزرق اللي برا الكارت
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Container(
                color: Colors.black,
                child: Column(
                  children: [
                    // ===== Header (space image) =====
                    SizedBox(
                      height: 185,
                      width: double.infinity,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            'assets/space.png',
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withOpacity(0.10),
                                  Colors.black.withOpacity(0.85),
                                ],
                              ),
                            ),
                          ),

                          // Back button (red circle)
                          Positioned(
                            left: 14,
                            top: 14,
                            child: InkWell(
                              onTap: () => Navigator.pop(context),
                              borderRadius: BorderRadius.circular(99),
                              child: Container(
                                width: 42,
                                height: 42,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFEE403D),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_back,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),

                          // Center title (Earth)
                          Align(
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 22),
                              child: Text(
                                planet.name,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),

                          // Subtitle inside header (left)
                          Positioned(
                            left: 18,
                            right: 18,
                            bottom: 18,
                            child: Text(
                              planet.subtitle, // "Earth: Our Blue Marble"
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                height: 1.1,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    // ===== Planet Image (same as Explore) =====
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        child: Center(
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: ClipOval(
                              child: Image.asset(
                                planet.image,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // ===== Bottom rounded card (About + details) =====
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F0F10),
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'About',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            planet.description,
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.75),
                              height: 1.45,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // الخصائص (زي اللي تحت في الصورة)
                          _StatLine(
                            label: 'Distance from Sun (km)',
                            value: planet.distanceFromSunKm.toString(),
                          ),
                          _StatLine(
                            label: 'Length of Day (hours)',
                            value: planet.lengthOfDayHours.toString(),
                          ),
                          _StatLine(
                            label: 'Orbital Period (Earth years)',
                            value: planet.orbitalPeriodYears.toString(),
                          ),
                          _StatLine(
                            label: 'Radius (km)',
                            value: planet.radiusKm.toString(),
                          ),
                          _StatLine(
                            label: 'Mass (kg)',
                            value: planet.massKg,
                          ),
                          _StatLine(
                            label: 'Gravity (m/s²)',
                            value: planet.gravity.toString(),
                          ),
                          _StatLine(
                            label: 'Surface Area (km²)',
                            value: planet.surfaceAreaKm2,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatLine extends StatelessWidget {
  final String label;
  final String value;

  const _StatLine({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label : ',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.underline,
                decorationThickness: 2,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
