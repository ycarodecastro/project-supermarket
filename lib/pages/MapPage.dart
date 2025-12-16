import 'package:flutter/material.dart';
import 'package:ofertoo/classes/classOffers.dart';

// Variáveis de estilo globais (Ajustadas para um look Premium)
const Color kPrimaryColor = Color(0Xff1E63C1);
const Color kBackgroundColor = Color(0XFFF5F5F5); // Fundo mais neutro e claro
const Color kAccentColor = Color(0XFFe53935);
const double kCardBorderRadius = 20.0; // Bordas mais arredondadas
const double kPadding = 20.0; // Mais espaçamento para um layout mais arejado

// Estilo de Sombra - Mais suave e difusa
const List<BoxShadow> kBoxShadow = [
  BoxShadow(
    color: Color.fromRGBO(0, 0, 0, 0.1),
    offset: Offset(0, 6),
    blurRadius: 20,
  ),
];

class MapPage extends StatelessWidget {
  final Offers product;

  const MapPage({required this.product, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: CustomScrollView(
        slivers: [
          // 1. SliverAppBar para o efeito de encolhimento da imagem
          SliverAppBar(
            backgroundColor: kPrimaryColor,
            expandedHeight: 280.0, // Altura da imagem antes de diminuir
            pinned: true, // A barra ficará fixa quando a imagem diminuir
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                product.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              centerTitle: false,
              titlePadding: const EdgeInsets.only(left: kPadding, bottom: 16),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // 2. Imagem de fundo que encolhe ao rolar
                  _ProductImage(imageUrl: product.image ?? ""),
                  // Gradiente sutil para melhorar contraste do título
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 3. Restante do conteúdo em Column
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: const EdgeInsets.all(kPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _ProductTitleAndPrice(product: product),
                    const SizedBox(height: 24),
                    _InfoCard(child: _StoreAndRatings(store: product.store)),
                    const SizedBox(height: 24),
                    _InfoCard(child: _ProductLocation()),
                    const SizedBox(height: 24),
                    _InfoCard(child: _ProductStock(stock: product.stock)),
                    const SizedBox(height: 24),
                    _InfoCard(child: _ProductCategory(category: product.category)),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------
// NOVO WIDGET: Card de Informação Padrão (Com animação suave)
// ---------------------------------------------------------------------
class _InfoCard extends StatelessWidget {
  final Widget child;

  const _InfoCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(kCardBorderRadius),
        boxShadow: kBoxShadow,
      ),
      padding: const EdgeInsets.all(kPadding),
      child: child,
    );
  }
}

// ---------------------------------------------------------------------
// 1. Product Image Section
// ---------------------------------------------------------------------
class _ProductImage extends StatelessWidget {
  final String? imageUrl;

  const _ProductImage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return imageUrl != null && imageUrl!.isNotEmpty
        ? Image.asset(
            imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) => _ImagePlaceholder(),
          )
        : _ImagePlaceholder();
  }
}

class _ImagePlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade300,
      alignment: Alignment.center,
      child: Icon(
        Icons.image_not_supported,
        color: Colors.grey.shade500,
        size: 80,
      ),
    );
  }
}

// ---------------------------------------------------------------------
// 2. Product Name & Price Section (Foco no preço)
// ---------------------------------------------------------------------
class _ProductTitleAndPrice extends StatelessWidget {
  final Offers product;

  const _ProductTitleAndPrice({required this.product});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Oferta Exclusiva",
          style: TextStyle(
            color: kPrimaryColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              "R\$ ${product.currentPrice.toStringAsFixed(2)}",
              style: TextStyle(
                color: kAccentColor,
                fontSize: 32,
                fontWeight: FontWeight.w900,
              ),
            ),
            if (product.promo > 0)
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "R\$ ${product.oldPrice.toStringAsFixed(2)}",
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: kAccentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      "${product.promo.toStringAsFixed(0)}% OFF",
                      style: TextStyle(
                        color: kAccentColor,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------
// 3. Store and Ratings Section
// ---------------------------------------------------------------------
class _StoreAndRatings extends StatelessWidget {
  final String store;

  const _StoreAndRatings({required this.store});

  Widget _buildRatingStar() {
    return Row(
      children: const [
        Icon(Icons.star_rounded, color: Colors.amber, size: 20),
        SizedBox(width: 4),
        Text('4.8', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Icons.storefront_rounded, color: kPrimaryColor, size: 24),
            const SizedBox(width: 10),
            Text(
              store,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey[800],
              ),
            ),
          ],
        ),
        _buildRatingStar(),
      ],
    );
  }
}

// ---------------------------------------------------------------------
// 4. Product Location Section
// ---------------------------------------------------------------------
class _ProductLocation extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.location_on_rounded,
                      color: kPrimaryColor,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      "Rua Augusta, 500 - São Paulo, SP",
                      style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.only(left: 28.0),
                  child: Text(
                    "1.5 km de você",
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  ),
                ),
              ],
            ),
            Container(
              decoration: BoxDecoration(
                color: kPrimaryColor.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon: Icon(Icons.near_me_rounded, color: kPrimaryColor),
                onPressed: () {
                  // Lógica para abrir o mapa
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------
// 5. Product Stock Section
// ---------------------------------------------------------------------
class _ProductStock extends StatelessWidget {
  final int stock;

  const _ProductStock({required this.stock});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Estoque Disponível",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        const Divider(height: 20, thickness: 1),
        Text(
          "$stock unidades",
          style: TextStyle(fontSize: 16, color: Colors.grey[700], height: 1.6),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------
// 6. Product Category Section
// ---------------------------------------------------------------------
class _ProductCategory extends StatelessWidget {
  final String category;

  const _ProductCategory({required this.category});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Categoria",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
        const Divider(height: 20, thickness: 1),
        Text(
          category,
          style: TextStyle(fontSize: 16, color: Colors.grey[700], height: 1.6),
        ),
      ],
    );
  }
}

