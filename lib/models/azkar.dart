import 'package:islami/utiles/app_assets.dart';

class Azkar {
  final String title;
  final String image;

  Azkar({
    required this.title,
    required this.image,
  });
}

final List<Azkar> azkars = [
  Azkar(
    title: "Evening Azkar",
    image: AppAssets.evening,
  ),
  Azkar(
    title: "Morning Azkar",
    image: AppAssets.morning,
  ),
  Azkar(
    title: "WakingUp Azkar",
    image: AppAssets.wakingUp,
  ),
  Azkar(
    title: "Sleeping Azkar",
    image: AppAssets.sleeping,
  ),
];