class GalleryModel {
  final String id;
  final String title;
  final String imageUrl;
  final String category;
  final String description;

  const GalleryModel({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.category,
    this.description = '',
  });
}
