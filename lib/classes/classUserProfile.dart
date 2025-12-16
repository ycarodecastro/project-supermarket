class UserProfile{
  final String name;
  final String email;
  final String password;
  final String? address;
  final String? phone;

  UserProfile({
    required this.name,
    required this.email,
    required this.password,
    this.address,
    this.phone
  });

  Map<String, dynamic> toJson(){
    return {
      "nome" : name,
      "email" : email,
      "senha" : password,
      "telefone" : phone,
      "endereco" : address
    };
  }
}