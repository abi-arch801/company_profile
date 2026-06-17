class ProductModel {
  final String id;
  final String name;
  final String capacity;
  final double capacityM3;
  final String category;
  final String description;
  final String imageUrl;
  final List<String> specs;
  final List<String> materials;
  final String dimensions;
  final List<String> usageAreas;
  final List<String> benefits;
  final List<String> gallery;
  final double price;
  final String priceNote;
  final String badge;

  const ProductModel({
    required this.id,
    required this.name,
    required this.capacity,
    required this.capacityM3,
    required this.category,
    required this.description,
    required this.imageUrl,
    required this.specs,
    required this.materials,
    required this.dimensions,
    required this.usageAreas,
    required this.benefits,
    required this.gallery,
    required this.price,
    required this.priceNote,
    this.badge = '',
  });
}
