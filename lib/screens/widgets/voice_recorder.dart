import 'dart:async';
import 'dart:io';
import 'package:assignment/constants/app_icons.dart';
import 'package:assignment/screens/widgets/wave_progress_bar.dart';
import 'package:assignment/services/audio_permission_service.dart';
import 'package:assignment/theme/app_color.dart';
import 'package:assignment/theme/app_typography.dart';
import 'package:assignment/utils/padding_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:path_provider/path_provider.dart';

class VoiceRecorderWidget extends StatefulWidget {
  const VoiceRecorderWidget({super.key, required this.onAudioFilePathChanged});

  final Function(String) onAudioFilePathChanged;

  @override
  State<VoiceRecorderWidget> createState() => _VoiceRecorderWidgetState();
}

class _VoiceRecorderWidgetState extends State<VoiceRecorderWidget> {
  String? audioFilePath;
  late final RecorderController recorderController;
  late PlayerController playerController;
  int durationInSeconds = 0;
  bool isRecording = false;
  bool isRecordingCompleted = false;
  bool isPreparingPlayback = false;
  int maximumDuration = 30;
  late int recordingTimer;
  Timer? recordingTimerObj;
  Timer? playTimerObj;
  bool isPlaying = false;
  StreamSubscription<void>? _onCompletionSub;
  Duration duration = const Duration(seconds: 0);
  List<double> waveForm = [];

  @override
  void initState() {
    super.initState();
    initRecorder();
    recordingTimer = maximumDuration;
    _initialiseController();
  }

  Future<bool> checkPermission() async {
    try {
      bool isGranted = await AudioPermissionService.isAudioPermissionGranted();
      if (!isGranted) {
        bool requested = await AudioPermissionService.requestAudioPermission();
        if (!requested) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("Audio permission not granted.")),
          );
          return false;
        }
        isGranted = await AudioPermissionService.isAudioPermissionGranted();
      }
      return isGranted;
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
      return false;
    }
  }

  Future<void> initRecorder() async {
    try {
      recorderController = RecorderController()
        ..androidEncoder = AndroidEncoder.aac
        ..androidOutputFormat = AndroidOutputFormat.aac_adts
        ..iosEncoder = IosEncoder.kAudioFormatMPEG4AAC
        ..sampleRate = 16000; // Optional, to prepare the player
    } catch (e, s) {
      debugPrint("Error initializing recorder: $e");
    }
  }

  void _initialiseController() {
    playerController = PlayerController();
  }

  void startRecordingTimer() {
    recordingTimerObj?.cancel();
    setState(() {
      recordingTimer = maximumDuration;
    });
    recordingTimerObj = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (recordingTimer > 1) {
        setState(() {
          recordingTimer--;
        });
      } else {
        timer.cancel();
        stopRecording(context);
      }
    });
  }

  void stopRecordingTimer() {
    recordingTimerObj?.cancel();
  }

  void playRecordingTimer() {
    playTimerObj?.cancel();
    durationInSeconds = duration.inSeconds; // Reset to total duration
    playTimerObj = Timer.periodic(const Duration(milliseconds: 100), (
      timer,
    ) async {
      if (mounted && isPlaying) {
        try {
          // Get current playback position from player controller
          final currentPosition = await playerController.getDuration(
            DurationType.current,
          );

          if (currentPosition >= 0) {
            final remainingSeconds =
                ((duration.inMilliseconds - currentPosition) / 1000).ceil();

            setState(() {
              durationInSeconds = remainingSeconds > 0 ? remainingSeconds : 0;
            });
          } else {
            // Fallback to countdown if we can't get position
            if (durationInSeconds > 0) {
              setState(() {
                durationInSeconds--;
              });
            } else {
              timer.cancel();
            }
          }
        } catch (e) {
          // Fallback to countdown on error
          if (durationInSeconds > 0) {
            setState(() {
              durationInSeconds--;
            });
          } else {
            timer.cancel();
          }
        }
      } else {
        timer.cancel();
      }
    });
  }

  // Function to start the recording
  Future<void> startRecording(BuildContext context) async {
    try {
      // Get the temporary directory to store the file
      bool isGranted = await checkPermission();
      if (!isGranted) return;
      Directory tempDir = await getTemporaryDirectory();
      String filePath = '${tempDir.path}/voice_note.aac';

      // Start recording
      await recorderController.record(path: filePath);

      setState(() {
        isRecording = true;
        audioFilePath = filePath;
      });

      startRecordingTimer();

      // Show feedback via snackbar
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(content: Text('Recording voice note...')),
      // );
    } catch (e, s) {
      debugPrint("Error starting recording: $e");
    }
  }

  // Function to stop the recording
  Future<void> stopRecording(BuildContext context) async {
    try {
      final path = await recorderController.stop();
      if (path != null) {
        audioFilePath = path;
       widget. onAudioFilePathChanged(path);

        // Dispose and recreate player to ensure clean state
        try {
          playerController.dispose();
        } catch (e) {
          // Ignore disposal errors
        }

        playerController = PlayerController();

        // Prepare player with waveform extraction
        await playerController.preparePlayer(
          path: path,
          shouldExtractWaveform: true,
        );

        // Extract waveform data
        final extractedWaveform = await playerController.extractWaveformData(
          path: path,
          noOfSamples: 100,
        );

        final d = await playerController.getDuration(DurationType.max);
        setState(() {
          duration = Duration(milliseconds: d);
          waveForm = extractedWaveform;
        });
      }
      setState(() {
        isRecording = false;
        isRecordingCompleted = true;
      });
      stopRecordingTimer();
    } catch (e, s) {
      debugPrint("Error stopping recording: $e");
    }
  }

  // Function to play the recorded audio
  Future<void> playRecording(BuildContext context, String path) async {
    try {
      // Prevent multiple simultaneous play attempts
      if (isPlaying || isPreparingPlayback) {
        return;
      }

      // Dispose and recreate player to ensure clean state
      try {
        playerController.dispose();
      } catch (e) {
        // Ignore disposal errors
      }

      playerController = PlayerController();

      setState(() {
        isPreparingPlayback = true;
      });

      // Prepare player and wait for it to be ready
      await playerController.preparePlayer(
        path: audioFilePath!,
        shouldExtractWaveform: true,
      );

      // Wait for player to be fully initialized
      await Future.delayed(const Duration(milliseconds: 300));

      // Verify player is ready by checking duration
      try {
        final durationMs = await playerController.getDuration();

        if (durationMs <= 0) {
          throw Exception("Invalid audio duration: ${durationMs}ms");
        }
      } catch (e) {
        throw Exception("Player not ready: $e");
      }

      await playerController.startPlayer();

      setState(() {
        isPlaying = true;
        isPreparingPlayback = false;
      });

      // Start the playback timer for waveform animation
      playRecordingTimer();

      // Setup completion listener
      _onCompletionSub?.cancel();
      _onCompletionSub = playerController.onCompletion.listen((_) {
        pausePlayer();
      });
    } catch (e, s) {
      setState(() {
        isPlaying = false;
        isPreparingPlayback = false;
      });

      debugPrint("Error playing recording: $e");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Failed to play audio. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Function to pause the player
  void pausePlayer() async {
    try {
      await playerController.pausePlayer();
      await playerController.seekTo(0);
    } catch (e) {
      // Ignore pause errors
    }

    setState(() {
      isPlaying = false; // Mark the player as paused
    });

    // Cancel the playback timer
    playTimerObj?.cancel();
  }

  // Function to delete the recorded audio
  void deleteRecording(BuildContext context) async {
    playerController.pausePlayer();
    widget.onAudioFilePathChanged("");
    playerController.seekTo(0);
    if (audioFilePath != null) {
      File(audioFilePath!).delete();
      setState(() {
        isRecording = false;
        audioFilePath = null;
        isPlaying = false;
        isRecordingCompleted = false;
        durationInSeconds = 0;
        duration = const Duration(seconds: 0);
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    recorderController.dispose();
    playerController.dispose();
    recordingTimerObj?.cancel();
    playTimerObj?.cancel();
    _onCompletionSub?.cancel();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Opacity(
          opacity: 0.4,
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topLeft,
                radius: 1.2,
                colors: [
                  Color(0xFF222222),
                  Color(0xFF999999),
                  Color(0xFF222222),
                ],
                stops: [0, 0.5, 1],
              ),
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isRecordingCompleted)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Audio Recorded • ${duration.inMinutes.toString().padLeft(2, '0')}:${duration.inSeconds.remainder(60).toString().padLeft(2, '0')}",
                    style: AppTypography.bodyB1Regular.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => deleteRecording(context),
                    child: SvgPicture.asset(AppIcons.delete),
                  ),
                ],
              ).padAll(20)
            else if (isRecording)
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Recording Audio...",
                  style: AppTypography.bodyB1Regular.copyWith(
                    color: Colors.white,
                  ),
                ).padAll(20),
              )
            else
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Record Audio",
                  style: AppTypography.bodyB1Regular.copyWith(
                    color: Colors.white,
                  ),
                ).padAll(20),
              ),
            Row(
              children: [
                if (!isRecording && !isRecordingCompleted)
                  GestureDetector(
                    onTap: () => startRecording(context),
                    child: SvgPicture.asset(AppIcons.purpleMic),
                  ).padSymmetric(horizontal: 16)
                else if (isRecording)
                  GestureDetector(
                    onTap: () => stopRecording(context),
                    child: SvgPicture.asset(AppIcons.purpleCheck),
                  ).padSymmetric(horizontal: 16)
                else // isRecordingCompleted
                  GestureDetector(
                    onTap: () {
                      if (isPlaying) {
                        pausePlayer();
                      } else {
                        playRecording(context, audioFilePath!);
                      }
                    },
                    child: SvgPicture.asset(AppIcons.playAudio),
                  ).padSymmetric(horizontal: 16),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return
                      //intial state
                      !isRecording && !isRecordingCompleted
                          ? SizedBox(
                              width: constraints.maxWidth,
                              height: 60,
                              child: CustomPaint(
                                painter: WaveProgressPainter(
                                  progress: 0.5,
                                  activeColor: AppColors.primaryAccent,
                                  inactiveColor: AppColors.text5,
                                  strokeWidth: 1,
                                  waveAmplitude: 2,
                                  waveFrequency: 0.4,
                                ),
                              ),
                            ).padOnly(right: 16)
                          : isRecordingCompleted
                          ? AudioFileWaveforms(
                              key: ValueKey(
                                'audio_waveform_$durationInSeconds',
                              ),
                              size: Size(constraints.maxWidth, 60),
                              playerController: playerController,
                              waveformData: waveForm,
                              waveformType: WaveformType.fitWidth,
                              padding: EdgeInsets.zero,
                              margin: EdgeInsets.zero,
                              playerWaveStyle: const PlayerWaveStyle(
                                fixedWaveColor: Colors.white24,
                                liveWaveColor: AppColors.primaryAccent,
                                spacing: 5,
                              ),
                            ).padOnly(right: 16)
                          : AudioWaveforms(
                              size: Size(constraints.maxWidth, 60),
                              waveStyle: const WaveStyle(
                                waveColor: AppColors.primaryAccent,
                                showMiddleLine: false,
                                labelSpacing: 0,
                                extendWaveform: true,
                              ),
                              recorderController: recorderController,
                              margin: EdgeInsets.zero,
                              padding: EdgeInsets.zero,
                            );
                    },
                  ),
                ),
                if (isRecording)
                  Text(
                    "${duration.inMinutes.toString().padLeft(2, '0')}:${duration.inSeconds.remainder(60).toString().padLeft(2, '0')}",
                    style: AppTypography.bodyB1Regular.copyWith(
                      color: AppColors.primaryAccent,
                    ),
                  ).padSymmetric(horizontal: 20)
                else if (isRecordingCompleted && isPlaying)
                  Text(
                    _formatDuration(durationInSeconds),
                    style: AppTypography.bodyB1Regular.copyWith(
                      color: AppColors.primaryAccent,
                    ),
                  ).padSymmetric(horizontal: 20),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

// Helper function to format duration
String _formatDuration(int seconds) {
  final minutes = (seconds / 60).floor();
  final remainingSeconds = seconds % 60;
  return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
}
