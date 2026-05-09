import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart'; // Import this for rootBundle
import 'package:imagegenerator/feature/prompt/repos/prompt_repo.dart';
import 'package:meta/meta.dart';

part 'prompt_event.dart';
part 'prompt_state.dart';

class PromptBloc extends Bloc<PromptEvent, PromptState> {
  PromptBloc() : super(PromptInitial()) {
    on<PromptInitialEvent>(promptInitialEvent);
    on<PromptEnteredEvent>(promptEnteredEvent);
  }

  /// When user enters a prompt → generate image from repo
  FutureOr<void> promptEnteredEvent(
    PromptEnteredEvent event,
    Emitter<PromptState> emit,
  ) async {
    emit(PromptGeneratingImageLoadState());
    try {
      Uint8List? uint8list = await PromptRepo.generatingImage(event.prompt);
      if (uint8list != null) {
        emit(PromptGeneratingImageSuccessState(uint8list: uint8list));
      } else {
        emit(PromptGeneratingImageErrorState());
      }
    } catch (e) {
      emit(PromptGeneratingImageErrorState());
    }
  }

  /// Initial Event → just emit initial state (no default image)
  Future<void> promptInitialEvent(
    PromptInitialEvent event,
    Emitter<PromptState> emit,
  ) async {
    emit(PromptInitial());
  }
}
