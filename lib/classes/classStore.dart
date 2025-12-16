class Store {
  final String name;
  final String email;
  final String password;
  final String address;
  final String time;
  final String cnpj;

  Store({
    required this.name,
    required this.email,
    required this.password,
    required this.address,
    required this.time,
    required this.cnpj,
  });

  Map<String, dynamic> toJson() {
    return {
      "nome": name,
      "email": email,
      "senha": password,
      "endereco": address,
      "horario": time,
      "cnpj": cnpj,
    };
  }
}
