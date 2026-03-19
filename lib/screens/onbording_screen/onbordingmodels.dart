import 'package:flutter/material.dart';

class Onbordingmodels {
  String image;
  String title;
  String description;
  Onbordingmodels({
    required this.image,
    required this.title,
    required this.description,
  });
}

List<Onbordingmodels> onbording = [
  Onbordingmodels(
    image: "assets/image/Frame1.png",
    title: "Now reading books will be easier",
    description:
        " Discover new worlds, join a vibrant reading community. Start your reading adventure effortlessly with us.",
  ),
  Onbordingmodels(
    image: "assets/image/Frame2.png",
    title: "Your Bookish Soulmate Awaits",
    description:
        "Let us be your guide to the perfect read. Discover books tailored to your tastes for a truly rewarding experience.",
  ),
  Onbordingmodels(
    image: "assets/image/Frame3.png",
    title: "Start Your Adventure",
    description:
        "Ready to embark on a quest for inspiration and knowledge? Your adventure begins now. Let's go!",
  ),
];
