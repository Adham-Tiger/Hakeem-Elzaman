import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/gemini_service.dart';
import 'character_state.dart';

class CharacterCubit extends Cubit<CharacterState> {
  final GeminiService geminiService;

  CharacterCubit({required this.geminiService}) : super(CharacterInitial());

  Future<void> fetchCharacter(String name) async {
    if (name.isEmpty) return;
    
    emit(CharacterLoading());
    try {
      final character = await geminiService.fetchCharacterInfo(name);
      emit(CharacterLoaded(character));
    } catch (e) {
      emit(CharacterError(e.toString()));
    }
  }
}
