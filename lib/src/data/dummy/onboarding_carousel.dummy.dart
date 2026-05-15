import 'package:flutter/material.dart';
import 'package:rovvo/src/data/dtos/dummy/onboarding_dummy.dto.dart';
import 'package:rovvo/src/presentation/resources/res.dart';

// Pages 1–2 use a solid light background (both gradient stops identical).
// Page 3 uses the brand blue gradient top → bottom.
List<OnboardingContentDummyDto> onboardingPageContent(BuildContext context) => [
  const OnboardingContentDummyDto(
    image: AppImages.onboardingPage1,
    bgGradient: LinearGradient(
      colors: [Color(0xFFF0F4FF), Color(0xFFF0F4FF)],
    ),
    primaryBtnBgColor: Color(0xFF1F6FEB),
    primaryBtnFgColor: AppColors.white,
  ),
  const OnboardingContentDummyDto(
    image: AppImages.onboardingPage2,
    bgGradient: LinearGradient(
      colors: [Color(0xFFF0F4FF), Color(0xFFF0F4FF)],
    ),
    primaryBtnBgColor: Color(0xFF1F6FEB),
    primaryBtnFgColor: AppColors.white,
  ),
  const OnboardingContentDummyDto(
    image: AppImages.onboardingPage3,
    bgGradient: LinearGradient(
      colors: [Color(0xFF1F6FEB), Color(0xFF123F85)],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    ),
    primaryBtnBgColor: AppColors.white,
    primaryBtnFgColor: Color(0xFF1F6FEB),
  ),
];
