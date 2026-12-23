import 'package:flutter/material.dart';
import 'package:taxzilla_app/modules/auth/presentation/pages/boarding/widgets/carousel_card.dart';

class BoardingCarousel extends StatelessWidget {
  final bool isGetStartedVisible;
  const BoardingCarousel({
    super.key,
    required this.isGetStartedVisible,
  });

  @override
  Widget build(BuildContext context) {
    return CarouselCard(isGetStartedVisible: isGetStartedVisible);
  }
}
