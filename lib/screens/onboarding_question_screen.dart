import 'package:assignment/constants/app_icons.dart';
import 'package:assignment/constants/app_images.dart';
import 'package:assignment/screens/widgets/custom_appbar.dart';
import 'package:assignment/screens/widgets/video_record_preview.dart';
import 'package:assignment/screens/widgets/voice_recorder.dart';
import 'package:assignment/services/video_picker_service.dart';
import 'package:assignment/theme/app_color.dart';
import 'package:assignment/theme/app_typography.dart';
import 'package:assignment/utils/padding_extension.dart';
import 'package:assignment/widgets/next_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

enum SelectedState { none, mic, video }

class OnboardingQuestionScreen extends StatefulWidget {
  const OnboardingQuestionScreen({super.key});

  @override
  State<OnboardingQuestionScreen> createState() =>
      _OnboardingQuestionScreenState();
}

class _OnboardingQuestionScreenState extends State<OnboardingQuestionScreen> {
  SelectedState selectedState = SelectedState.none;
  String audioFilePath = "";
  String? videoFilePath;

  void setStateSelected(SelectedState state) {
    setState(() {
      print(state);
      selectedState = state;
    });
  }

  Widget get selectedWidget => Opacity(
    opacity: 0.4,
    child: Container(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topLeft,
          radius: 1.2,
          colors: [Color(0xFF222222), Color(0xFF999999), Color(0xFF222222)],
          stops: [0, 0.5, 1],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: CustomAppBar(),

      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppImages.backgroundScaffold, fit: BoxFit.cover),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(),
              Text(
                "02",
                style: AppTypography.subtextS1Regular.copyWith(
                  color: AppColors.text5,
                ),
              ).padSymmetric(horizontal: 16),
              SizedBox(height: 8),
              Text(
                "Why do you want to host with us?",
                style: AppTypography.headingH2Bold,
              ).padSymmetric(horizontal: 16),
              SizedBox(height: 8),
              Text(
                "Tell us about your intent and what motivates you to create experiences.",
                style: AppTypography.bodyB1Regular.copyWith(
                  color: Colors.white.withOpacity(0.48),
                ),
              ).padSymmetric(horizontal: 16),

              SizedBox(height: 16),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: 320,
                child: TextField(
                  maxLines: null,
                  expands: true,
                  textAlignVertical: TextAlignVertical.top,
                  keyboardType: TextInputType.multiline,
                  inputFormatters: [LengthLimitingTextInputFormatter(250)],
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
              if (selectedState == SelectedState.mic) ...[
                SizedBox(height: 16),
                SizedBox(
                  height: 132,
                  child: VoiceRecorderWidget(
                    onAudioFilePathChanged: (path) {
                      setState(() {
                        audioFilePath = path;
                      });
                    },
                  ),
                ).padSymmetric(horizontal: 16),
              ],
              if (selectedState == SelectedState.video) ...[
                SizedBox(height: 16),
                SizedBox(
                  height: 64,
                  width: double.infinity,
                  child: VideoRecordedPreview(
                    thumbnailUrl: 'https://picsum.photos/400/300',
                    duration: '00:59',
                    onPlay: () {
                      print('Play video');
                    },
                    onDelete: () {
                      print('Delete video');
                    },
                  ),
                ),
              ],
              SizedBox(height: 16),
              Row(
                children: [
                  if (audioFilePath.isEmpty || videoFilePath == null) ...[
                    Container(
                      height: 56,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.08),
                        ),
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => setStateSelected(SelectedState.mic),
                            child: SizedBox(
                              height: 56,
                              width: 56,
                              child: ColoredBox(
                                color: Colors.transparent,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    selectedState == SelectedState.mic
                                        ? selectedWidget
                                        : SizedBox.shrink(),
                                    SvgPicture.asset(AppIcons.mic).padAll(18),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          Container(
                            height: 56,
                            width: 1,
                            color: Colors.white.withOpacity(0.08),
                          ),
                          // Center origin
                          GestureDetector(
                            onTap: () async {
                              try {
                                videoFilePath =
                                    await VideoPickerService.pickVideo();
                                setState(() {
                                  selectedState = SelectedState.video;
                                });
                              } catch (e) {
                                print(e);
                              }
                              setState(() {});
                            },
                            child: SizedBox(
                              height: 56,
                              width: 56,
                              child: ColoredBox(
                                color: Colors.transparent,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    selectedState == SelectedState.video
                                        ? selectedWidget
                                        : SizedBox.shrink(),
                                    SvgPicture.asset(AppIcons.video).padAll(18),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          Container(
                            height: 56,
                            width: 1,
                            color: Colors.white.withOpacity(0.08),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                  ],

                  Expanded(
                    child: NextButton(
                      enabled:
                          videoFilePath != null && audioFilePath.isNotEmpty,
                      onPressed: () {},
                    ),
                  ),
                ],
              ).padSymmetric(horizontal: 16),
              //move keyboard up when text field is focused
              Container(height: MediaQuery.of(context).viewInsets.bottom),
            ],
          ),
        ],
      ),
    );
  }
}
