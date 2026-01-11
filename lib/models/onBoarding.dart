import 'package:islami/utiles/app_assets.dart';

class Onboarding {
  final String image;
  final String title;
  final String description;

  Onboarding({
    required this.image,
    required this.title,
    required this.description,
  });
}
final List<Onboarding> onboardingPages = [
  Onboarding(
    image: AppAssets.onBoard1,
    title: 'Welcome To Islami App',
    description: '',
  ),
  Onboarding(
    image: AppAssets.onBoard2,
    title: 'Welcome To Islami App',
    description: 'We Are Very Excited To Have You In Our Community',
  ),
  Onboarding(
    image: AppAssets.onBoard3,
    title: 'Reading the Quran',
    description: 'Read, and your Lord is the Most Generous',
  ),
  Onboarding(
    image: AppAssets.onBoard4,
    title: 'Bearish',
    description: 'Praise the name of your Lord, the Most High',
  ),
  Onboarding(
    image: AppAssets.onBoard5,
    title: 'Holy Quran Radio',
    description: 'You can listen to the Holy Quran Radio through the app easily',
  ),
];
