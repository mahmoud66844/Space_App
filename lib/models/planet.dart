class Planet {
  final String name;
  final String subtitle;
  final String image;
  final String description;
  final String model3d;

  // new stats
  final int distanceFromSunKm;
  final double lengthOfDayHours;
  final int orbitalPeriodYears;
  final int radiusKm;
  final String massKg;
  final double gravity;
  final String surfaceAreaKm2;

  const Planet({
    required this.name,
    required this.subtitle,
    required this.image,
    required this.description,
    required this.model3d,
    required this.distanceFromSunKm,
    required this.lengthOfDayHours,
    required this.orbitalPeriodYears,
    required this.radiusKm,
    required this.massKg,
    required this.gravity,
    required this.surfaceAreaKm2,
  });
}
