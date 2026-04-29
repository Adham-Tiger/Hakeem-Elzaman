import 'package:flutter_bloc/flutter_bloc.dart';
import '../services/auth_service.dart';
import 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthService _authService;

  AuthCubit(this._authService) : super(AuthInitial()) {
    // Listen to auth state changes
    _authService.user.listen((user) {
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(Unauthenticated());
      }
    });
  }

  Future<void> signIn(String email, String password) async {
    try {
      emit(AuthLoading());
      await _authService.signInWithEmailAndPassword(email, password);
    } catch (e) {
      emit(AuthError(_mapErrorToMessage(e.toString())));
    }
  }

  Future<void> signUp(String email, String password) async {
    try {
      emit(AuthLoading());
      await _authService.registerWithEmailAndPassword(email, password);
    } catch (e) {
      emit(AuthError(_mapErrorToMessage(e.toString())));
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  String _mapErrorToMessage(String error) {
    if (error.contains('user-not-found')) return 'المستخدم غير موجود';
    if (error.contains('wrong-password')) return 'كلمة المرور خاطئة';
    if (error.contains('email-already-in-use')) return 'البريد الإلكتروني مستخدم بالفعل';
    if (error.contains('invalid-email')) return 'بريد إلكتروني غير صالح';
    if (error.contains('weak-password')) return 'كلمة المرور ضعيفة جداً';
    return 'حدث خطأ ما، يرجى المحاولة مرة أخرى';
  }
}
