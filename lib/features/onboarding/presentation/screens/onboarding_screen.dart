import 'package:asemaa_elkoon/core/constants/custom_images.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:asemaa_elkoon/features/auth/presentation/screens/login_screen.dart';
import 'package:asemaa_elkoon/features/widgets/secondary_gradient_bg.dart';
import 'package:asemaa_elkoon/features/onboarding/domain/entities/onboarding_page_entity.dart';
import 'package:asemaa_elkoon/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:asemaa_elkoon/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:asemaa_elkoon/features/onboarding/presentation/widgets/onboarding_dot_indicator.dart';
import 'package:asemaa_elkoon/features/onboarding/presentation/widgets/onboarding_page_widget.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();
    if (cubit.currentPage < OnboardingCubit.pageCount - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    } else {
      cubit.finish();
    }
  }

  void _navigateToLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => di.sl<AuthCubit>(),
          child: const LoginScreen(),
        ),
      ),
    );
  }

  List<OnboardingPageEntity> _buildPages(AppLocalizations loc) => [
    OnboardingPageEntity(
      imagePath: Images.onboarding1,
      title: loc.onboarding_title_1,
      subtitle: loc.onboarding_subtitle_1,
    ),
    OnboardingPageEntity(
      imagePath: Images.onboarding2,
      title: loc.onboarding_title_2,
      subtitle: loc.onboarding_subtitle_2,
      imageAlignment: Alignment.centerRight,
    ),
    OnboardingPageEntity(
      imagePath: Images.onboarding3,
      title: loc.onboarding_title_3,
      subtitle: loc.onboarding_subtitle_3,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final pages = _buildPages(loc);

    return BlocListener<OnboardingCubit, OnboardingState>(
      listener: (context, state) {
        if (state is OnboardingCompleted) _navigateToLogin();
      },
      child: BlocBuilder<OnboardingCubit, OnboardingState>(
        builder: (context, state) {
          final currentPage = context.read<OnboardingCubit>().currentPage;
          final isLast = currentPage == OnboardingCubit.pageCount - 1;

          return Scaffold(
            backgroundColor: Colors.white,
            body: Stack(
              children: [
                //use secondary linear gradient as background
                const SecondaryGradient(),
                SafeArea(
                  child: Column(
                    children: [
                      Expanded(
                        child: PageView.builder(
                          controller: _pageController,
                          onPageChanged: (i) =>
                              context.read<OnboardingCubit>().onPageChanged(i),
                          itemCount: OnboardingCubit.pageCount,
                          itemBuilder: (_, i) =>
                              OnboardingPageWidget(page: pages[i]),
                        ),
                      ),

                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.w(24),
                          vertical: SizeConfig.h(24),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Visibility(
                              visible: !isLast,
                              maintainSize: true,
                              maintainAnimation: true,
                              maintainState: true,
                              child: TextButton(
                                onPressed: () =>
                                    context.read<OnboardingCubit>().finish(),
                                child: Text(
                                  loc.skip,
                                  style: CustomFont.cairoRegular(
                                    fontSize: SizeConfig.h(14),
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                            // Dot indicators
                            Row(
                              children: List.generate(
                                OnboardingCubit.pageCount,
                                (i) => OnboardingDotIndicator(
                                  active: i == currentPage,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _nextPage(context),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 300),
                                padding: EdgeInsets.symmetric(
                                  horizontal: SizeConfig.w(isLast ? 32 : 24),
                                  vertical: SizeConfig.h(14),
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primaryColor,
                                  borderRadius: BorderRadius.circular(
                                    SizeConfig.w(30),
                                  ),
                                ),
                                child: Text(
                                  isLast ? loc.get_started : loc.next,
                                  style: CustomFont.cairoBold(
                                    fontSize: SizeConfig.h(15),
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
