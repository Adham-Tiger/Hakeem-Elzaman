import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/chat_history.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/gemini_service.dart';
import '../services/local_storage_service.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GeminiService _geminiService;
  final LocalStorageService _localStorageService;
  final FirestoreService _firestoreService;
  final AuthService _authService;

  HomeCubit(
    this._geminiService,
    this._localStorageService,
    this._firestoreService,
    this._authService,
  ) : super(HomeInitial());

  Future<void> searchBiography(String name) async {
    if (name.trim().isEmpty) return;

    emit(HomeLoading());
    try {
      final stream = _geminiService.getBiographyStream(name);
      bool hasData = false;
      String fullContent = '';

      await for (final biography in stream) {
        if (isClosed) return;
        hasData = true;
        fullContent = biography.content;
        emit(HomeLoaded(biography));
      }

      if (isClosed) return;

      if (!hasData) {
        emit(const HomeError('لم يتم العثور على معلومات.'));
      } else {
        final chat = ChatHistory(
          title: name.trim(),
          content: fullContent,
          date: DateTime.now(),
        );

        // الحفظ محلياً (Hive) والسحابة (Firestore) في نفس الوقت
        final userId = _authService.currentUser?.uid;
        if (userId != null) {
          await Future.wait([
            _localStorageService.saveChat(chat),
            _firestoreService.saveChat(chat, userId),
          ]);
        } else {
          // إذا لم يكن مسجلاً، نحفظ محلياً فقط
          await _localStorageService.saveChat(chat);
        }
      }
    } catch (e) {
      emit(HomeError('حدث خطأ: $e'));
    }
  }
}
