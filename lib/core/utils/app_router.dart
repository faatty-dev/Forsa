import 'package:forsa_plus/features/auth/presentation/views/login_view.dart';
import 'package:forsa_plus/features/auth/presentation/views/register_view.dart';
import 'package:forsa_plus/features/home/presentation/views/home_view.dart';
import 'package:forsa_plus/features/home/presentation/views/job_details_view.dart';
import 'package:forsa_plus/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:forsa_plus/features/onboarding/presentation/views/spalsh_view.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/select_information_view.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/set_up_profile_information_view.dart';
import 'package:forsa_plus/features/profile/profile/presentation/views/set_up_profile_view.dart';
import 'package:get/get.dart';

abstract class AppRouter {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const jobDetailView = '/jobDetailView';
  static const loginView = '/loginView';
  static const registerView = '/registerView';
  static const setUpProfileView = '/setUpProfileView';
  static const setUpProfileDetailsView = '/setUpProfileDetailsView';
  static const selectInformationView = '/selectInformationView';

  static List<GetPage> pages = [
    GetPage(
      name: home,
      page: () => const HomeView(),
      transition: Transition.circularReveal,
      transitionDuration: const Duration(seconds: 1),
    ),
    GetPage(
      name: loginView,
      page: () => const LoginView(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 600),
    ),
    GetPage(
      name: '/',
      page: () => const SpalshView(),
    ),
    GetPage(
      name: registerView,
      page: () => const RegisterView(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 600),
    ),
    GetPage(
      name: onboarding,
      page: () => const OnboardingView(),
      transition: Transition.circularReveal,
      transitionDuration: const Duration(milliseconds: 600),
    ),
    GetPage(
      name: jobDetailView,
      page: () => const JobDetailsView(),
      transition: Transition.circularReveal,
      transitionDuration: const Duration(seconds: 1),
    ),
    GetPage(
      name: setUpProfileView,
      page: () => const SetUpProfileView(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 600),
    ),
    GetPage(
      name: setUpProfileDetailsView,
      page: () => const SetUpProfileInformationView(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 600),
    ),
    GetPage(
      name: selectInformationView,
      page: () => const SelectInformationView(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 600),
    ),
  ];
}
