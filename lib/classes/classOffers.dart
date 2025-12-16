//FEITOOOOO

class Offers {
  final int? id;
  final int stock;
  final String name;
  final String store;
  final String? image;
  final double oldPrice;
  final double currentPrice;
  final String description;
  final String category;

  Offers({
    this.id,
    required this.name,
    required this.store,
    this.image,
    required this.stock,
    required this.oldPrice,
    required this.description,
    required this.currentPrice,
    required this.category
  });

  double get promo {
    if (oldPrice <= 0 || currentPrice >= oldPrice) {
      return 0;
    }
    return ((oldPrice - currentPrice) / oldPrice) * 100;
  }

  // factory é um construtor que é um INTERMEDIARIO, ou seja, ele inicia antes da criação do objeto. Ja o Oferta.fromJson é uma instancia 
  // que espera que a classe Oferta vai receber um Json e o resto é ele pegando do json os id nomez
  factory Offers.fromJson(Map<String, dynamic> json) {
    return Offers(
      id: json['id'],
      name: json['nome'],
      store: json["loja"],
      image: json["image"],
      stock: json["estoque"],
      description: json['descricao'],
      currentPrice: (json['precoAtual'] as num).toDouble(),
      oldPrice: (json["precoAntigo"] as num).toDouble(),
      category: json["categoria"]
    );
  }
}
