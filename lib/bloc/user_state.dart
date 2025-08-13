abstract class UserState {}

class InicialState extends UserState {}

class LoadingState extends UserState {}

class ErrorState extends UserState {
  final String mensagem;
  ErrorState({required this.mensagem});
 
}

class SucessState extends UserState {}