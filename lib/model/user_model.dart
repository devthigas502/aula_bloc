// Classe que representa os dados do usuário

class UserModel {
  final int id;
  final String nome;
  final String email;
  final String senha;
  final String cargo; // admin, aluno, professor
  final String cpf;
  final int idade;

  UserModel({required this.id, 
  required this.nome, 
  required this.email, 
  required this.senha, 
  required this.cargo, 
  required this.cpf, 
  required this.idade}
  );

}



