import 'package:aula_bloc/bloc/user_event.dart';
import 'package:aula_bloc/bloc/user_state.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent, UserState>{

  final Dio dio = Dio();

  UserBloc(): super(InicialState()) {
    on<LoginEvent>((event, emit) {
      emit(LoadingState());
      final String user = "thiago@email.com";
      if(event.email == user){
        emit(SucessState());
      } else {
        emit(ErrorState(mensagem: "Email incorreto"));
      }
    });

  }



}