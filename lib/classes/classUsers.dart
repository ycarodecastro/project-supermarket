class Users {
  final int id;
  final String nome;
  final String email;
  final String tipo;
  final String? endereco; // para USER
  final String? telefone; // para USER
  final String? cnpj;     // para STORE
  final String? horario;  // para STORE

  Users({
    required this.id,
    required this.nome,
    required this.email,
    required this.tipo,
    this.endereco,
    this.telefone,
    this.cnpj,
    this.horario,
  });

  factory Users.fromJson(Map<String, dynamic> json) {
    return Users(
      id: json['id'],
      nome: json['nome'],
      email: json['email'],
      tipo: json['tipo'],
      endereco: json['endereco'],
      telefone: json['telefone'],
      cnpj: json['cnpj'],
      horario: json['horario'],
    );
  }
}
