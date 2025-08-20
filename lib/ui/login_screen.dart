import 'package:aula_bloc/bloc/user_bloc.dart';
import 'package:aula_bloc/bloc/user_event.dart';
import 'package:aula_bloc/bloc/user_state.dart';
import 'package:aula_bloc/ui/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<UserBloc, UserState>(

        listener: (context, state)  {
          if(state is SucessState) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen())
            );
          }
        },

        builder: (context, state) {

          if(state is LoadingState) {
            return CircularProgressIndicator();
          }

          if(state is ErrorState) {
            return Text(state.mensagem);
          }

          return Column(
                children: [
                  TextField(
                    controller: emailController,
                  ),
                  TextField(
                    controller: senhaController,
                  ),
                  ElevatedButton(onPressed: (){
                    context.read<UserBloc>().add(LoginEvent(email: emailController.text, senha: senhaController.text));
                  }, child: Text("Login"))
                ],
              );
        }
      )
    );
  }
}