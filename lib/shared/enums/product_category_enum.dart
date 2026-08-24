enum ProductCategory {
  textile('textile', 'Textile'),
  chapeaux('chapeaux', 'Chapeaux'),
  livres('livres', 'Livres'),
  deco('deco', 'Déco & artisanat'),
  cosmetique('comestique', 'Cosmétique');

  const ProductCategory(this.id, this.label);

  final String id;
  final String label;

  static ProductCategory fromId(String id) {
    return values.firstWhere(
      (category) => category.id == id,
      orElse: () => throw FormatException('Catégorie de produit invalide: $id'),
    );
  }
}
