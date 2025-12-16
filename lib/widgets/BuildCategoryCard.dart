import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';
import 'package:ofertoo/pages/AddProductPage.dart';

// Constantes de Design (Importadas ou Replicadas)
const Color kPrimaryColor = Color(0xFF1E63C1); // Azul Principal
const Color kAccentColor = Color(0xFF28C76F); // Verde de Oferta
const Color kPromoColor = Color(0xFFE53935); // Vermelho de Desconto
const double kCardRadius = 16.0; // Bordas mais arredondadas

// Função auxiliar para limitar o texto
String _limitText(String text, int limit) {
  if (text.length <= limit) return text;
  return '${text.substring(0, limit)}...';
}

class BuildCategoryCards extends StatelessWidget {
  final Offers product;
  final VoidCallback? onAdd; // Adicionado VoidCallback para o botão de ação

  const BuildCategoryCards({
    super.key, 
    required this.product,
    this.onAdd, // Torna opcional, mas recomendável
  });

  @override
  Widget build(BuildContext context) {
    // Verifica se a promoção existe
    final bool hasPromo = product.oldPrice > product.currentPrice;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Volta para a tela anterior
          },
        ),
        title: const Text(
          "Detalhes da Oferta", 
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      backgroundColor: kBackgroundColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(kCardRadius),
            boxShadow: [
              // Sombra suave e profissional
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center, // Alinhamento centralizado verticalmente
              children: [
                // 1. IMAGEM DO PRODUTO
                _ProductImage(product: product),
                
                const SizedBox(width: 15),

                // 2. DETALHES E PREÇOS (Colunas)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Nome do Produto (Maior destaque)
                      Text(
                        _limitText(product.name, 35),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.black87,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      
                      const SizedBox(height: 4),

                      // Loja e Categoria (Informações secundárias)
                      Row(
                        children: [
                          Icon(Icons.store_outlined, size: 14, color: Colors.grey.shade600),
                          const SizedBox(width: 4),
                          Text(
                            _limitText(product.store, 15),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const Text(" • ", style: TextStyle(color: Colors.grey)),
                          Text(
                            product.category,
                            style: TextStyle(
                              fontSize: 12,
                              color: kPrimaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 8),

                      // Preços
                      Row(
                        children: [
                          // Preço Antigo / Promoção
                          if (hasPromo)
                            Text(
                              "R\$ ${product.oldPrice.toStringAsFixed(2)}",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade500,
                                decoration: TextDecoration.lineThrough,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          
                          if (hasPromo) const SizedBox(width: 8),

                          // Preço Atual
                          Text(
                            "R\$ ${product.currentPrice.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: kAccentColor, // Verde de Oferta
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(width: 10),

                // 3. BOTÃO DE AÇÃO (Adicionar)
                _AddActionButton(onAdd: onAdd),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --------------------------------------------------
// WIDGET AUXILIAR 1: IMAGEM DO PRODUTO
// --------------------------------------------------

class _ProductImage extends StatelessWidget {
  final Offers product;

  const _ProductImage({required this.product});

  @override
  Widget build(BuildContext context) {
    final bool hasPromo = product.promo > 0;

    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            product.image ?? "",
            fit: BoxFit.cover,
            height: 90,
            width: 90,
            errorBuilder: (context, error, stackTrace) => Container(
              height: 90,
              width: 90,
              color: Colors.grey.shade200,
              alignment: Alignment.center,
              child: Icon(
                Icons.image_not_supported,
                color: Colors.grey.shade400,
                size: 30,
              ),
            ),
          ),
        ),
        // Tag de Promoção no canto superior esquerdo
        if (hasPromo)
          Positioned(
            top: 4,
            left: 4,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
              decoration: BoxDecoration(
                color: kPromoColor,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                "-${product.promo.toStringAsFixed(0)}%",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 10,
                ),
              ),
            ),
          ),
      ],
    );
  }
}


// --------------------------------------------------
// WIDGET AUXILIAR 2: BOTÃO DE ADIÇÃO
// --------------------------------------------------

class _AddActionButton extends StatelessWidget {
  final VoidCallback? onAdd;

  const _AddActionButton({this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50, // Tamanho fixo para o botão de ação
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: kPrimaryColor.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: kPrimaryColor, // Cor primária do app
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.zero, // Padding mínimo
          elevation: 0,
        ),
        onPressed: onAdd ?? () {}, // Usa a função passada ou uma vazia
        child: const Icon(
          Icons.add_rounded,
          size: 30,
        ),
      ),
    );
  }
}
