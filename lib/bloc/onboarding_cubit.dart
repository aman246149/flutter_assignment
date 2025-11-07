import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/experience.dart';
import '../repositories/onboarding_repository.dart';

enum OnboardingStatus { initial, loading, success, error }

class OnboardingState {
  final OnboardingStatus status;
  final List<Experience> experiences;
  final String? errorMessage;
  final List<int> selectedIds;
  final String notes;

  const OnboardingState({
    this.status = OnboardingStatus.initial,
    this.experiences = const [],
    this.errorMessage,
    this.selectedIds = const [],
    this.notes = '',
  });

  OnboardingState copyWith({
    OnboardingStatus? status,
    List<Experience>? experiences,
    String? errorMessage,
    List<int>? selectedIds,
    String? notes,
  }) {
    return OnboardingState(
      status: status ?? this.status,
      experiences: experiences ?? this.experiences,
      errorMessage: errorMessage,
      selectedIds: selectedIds ?? this.selectedIds,
      notes: notes ?? this.notes,
    );
  }
}

class OnboardingCubit extends Cubit<OnboardingState> {
  final OnboardingRepository repository;
  OnboardingCubit(this.repository) : super(const OnboardingState());

  Future<void> fetchExperiences() async {
    emit(state.copyWith(status: OnboardingStatus.loading));
    try {
      final list = await repository.getExperiences();
      emit(state.copyWith(status: OnboardingStatus.success, experiences: list));
    } catch (e) {
      emit(state.copyWith(status: OnboardingStatus.error, errorMessage: '$e'));
    }
  }

  void toggleExperienceSelection(int id) {
    final set = state.selectedIds.toSet();
    if (set.contains(id)) {
      set.remove(id);
    } else {
      set.add(id);
    }
    emit(state.copyWith(selectedIds: set.toList()));
  }

  void updateNotes(String text) {
    emit(state.copyWith(notes: text));
  }
}