class OnboardingContent {
  final String image;
  final String title;
  final String description;

  const OnboardingContent({
    required this.description,
    required this.image,
    required this.title,
  });
}

const List<OnboardingContent> contents = [
  OnboardingContent(
    description: "Detect drowsiness before\nit's too late.",
    image: "assets/images/desc.png",
    title: "Stay Awake",
  ),
  OnboardingContent(
    description: "Drive smart, drive safe\nYour journey matters.",
    image: "assets/images/desc2.png",
    title: "Smart Driving",
  ),
];