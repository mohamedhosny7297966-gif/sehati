import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:sehati/feature/auth/data/repo/auth_repo.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  login ({required String email, required String password})async{
    emit(AuthLoading());
    try{
     await AuthRepo.loginWithEmailAndPassword(email: email, password: password);
     emit(AuthSuccess());
    }catch(e){
      emit(AuthError());
    }
  }
  register({
    required String name,
    required String email,
    required String password,
  }) async {
    emit(AuthLoading());
    try {
      await AuthRepo.registerWithNameEmailPassword(
        name: name,
        email: email,
        password: password,
      );
      emit(AuthSuccess());
    } catch (e) {
      emit(AuthError());
    }
  }
}

