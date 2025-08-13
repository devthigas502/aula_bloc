// Criar um classe pai
import 'package:aula_bloc/model/user_model.dart';

abstract class UserEvent {}

class LoginEvent extends UserEvent {
  final String email;
  final String senha;
  LoginEvent({required this.email, required this.senha});

  
}
class RegistroEvent extends UserEvent {
  final UserModel user;
  RegistroEvent({required this.user});

}

class LogoutEvent extends UserEvent {}

class EditarPerfilEvent extends UserEvent {
  final UserModel user;
  EditarPerfilEvent({required this.user});
}