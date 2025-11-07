import 'dart:developer';

import 'package:assignment/bloc/onboarding_cubit.dart';
import 'package:assignment/constants/app_images.dart';
import 'package:assignment/screens/onboarding_question_screen.dart';
import 'package:assignment/screens/widgets/custom_appbar.dart';
import 'package:assignment/theme/app_color.dart';
import 'package:assignment/utils/padding_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
// Removed svg/backdrop blur imports; Next button uses image assets
import 'package:assignment/widgets/next_button.dart';

import '../theme/app_typography.dart';

class ExperienceSelectionScreen extends StatefulWidget {
  const ExperienceSelectionScreen({super.key});

  @override
  State<ExperienceSelectionScreen> createState() =>
      _ExperienceSelectionScreenState();
}

class _ExperienceSelectionScreenState extends State<ExperienceSelectionScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _animateToSelectedCard(int selectedIndex) {
    if (_scrollController.hasClients && selectedIndex >= 0) {
      // Calculate the position to scroll to (first position)
      const double cardWidth = 96;
      const double separatorWidth = 12;
      final targetOffset = selectedIndex * (cardWidth + separatorWidth);

      _scrollController.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(),

      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppImages.backgroundScaffold, fit: BoxFit.cover),
          BlocBuilder<OnboardingCubit, OnboardingState>(
            builder: (context, state) {
              if (state.status == OnboardingStatus.success) {
                // Animate to selected card after the widget builds
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (state.selectedIds.isNotEmpty) {
                    final selectedId = state.selectedIds.last;
                    final selectedIndex = state.experiences.indexWhere(
                      (exp) => exp.id == selectedId,
                    );
                    if (selectedIndex != -1) {
                      _animateToSelectedCard(selectedIndex);
                    }
                  }
                });

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacer(),
                    Text(
                      "01",
                      style: AppTypography.subtextS1Regular.copyWith(
                        color: AppColors.text5,
                      ),
                    ).padSymmetric(horizontal: 16),
                    SizedBox(height: 8),
                    Text(
                      "What kind of hotspots do you want to host?",
                      style: AppTypography.headingH2Bold,
                    ).padSymmetric(horizontal: 16),
                    SizedBox(height: 16),
                    SizedBox(
                      height: 100,
                      child: _ExperienceListView(
                        state: state,
                        scrollController: _scrollController,
                      ),
                    ),
                    SizedBox(height: 18),
                    SizedBox(
                      height: 160,
                      child: TextField(
                        maxLines: null,
                        textAlignVertical: TextAlignVertical.top,

                        expands: true,
                        keyboardType: TextInputType.multiline,
                        textAlign: TextAlign.start,
                        inputFormatters: [
                          LengthLimitingTextInputFormatter(250),
                        ],
                        decoration: InputDecoration(
                          hintText: '/ Describe your perfect hotspot',
                          fillColor: AppColors.surfaceWhite2,
                          filled: true,
                          hintStyle: AppTypography.headingH3Regular.copyWith(
                            color: AppColors.text5,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ).padSymmetric(horizontal: 16),
                    ),
                    SizedBox(height: 16),
                    NextButton(
                      enabled: state.selectedIds.isNotEmpty,
                      onPressed: () {
                        for (final id in state.selectedIds) {
                          log(
                            "SELECTED STATES IDS $id - ${state.experiences.firstWhere((element) => element.id == id).name}",
                          );
                        }
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const OnboardingQuestionScreen(),
                          ),
                        );
                      },
                    ).padOnly(left: 16, right: 16, bottom: 36),
                    //move keyboard up when text field is focused
                    Container(height: MediaQuery.of(context).viewInsets.bottom),
                  ],
                );
              }
              return SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}

class _ExperienceListView extends StatelessWidget {
  final OnboardingState state;
  final ScrollController scrollController;
  const _ExperienceListView({
    required this.state,
    required this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      controller: scrollController,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: state.experiences.length,
      scrollDirection: Axis.horizontal,
      separatorBuilder: (context, index) => const SizedBox(width: 12),
      itemBuilder: (context, index) {
        final exp = state.experiences[index];
        final selected = state.selectedIds.contains(exp.id);
        final angle = index.isEven ? -0.06 : 0.06; // subtle tilt
        return GestureDetector(
          onTap: () {
            context.read<OnboardingCubit>().toggleExperienceSelection(exp.id);
          },
          child: SizedBox(
            height: 96,
            width: 96,
            child: Transform.rotate(
              angle: angle,
              child: selected
                  ? Image.network(exp.imageUrl, fit: BoxFit.cover)
                  : ColorFiltered(
                      colorFilter: const ColorFilter.matrix(<double>[
                        0.2126,
                        0.7152,
                        0.0722,
                        0,
                        0,
                        0.2126,
                        0.7152,
                        0.0722,
                        0,
                        0,
                        0.2126,
                        0.7152,
                        0.0722,
                        0,
                        0,
                        0,
                        0,
                        0,
                        1,
                        0,
                      ]),
                      child: Image.network(exp.imageUrl, fit: BoxFit.cover),
                    ),
            ),
          ),
        );
      },
    );
  }
}

// Next button extracted to lib/widgets/next_button.dart for reuse
