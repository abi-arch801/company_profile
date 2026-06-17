class PortfolioModel {
  final String id;
  final String name;
  final String location;
  final String capacity;
  final String year;
  final String description;
  final String imageUrl;
  final List<String> gallery;
  final String client;
  final String sector;
  final String sectorIcon;
  final String status;
  final List<String> timeline;
  final String duration;

  const PortfolioModel({
    required this.id,
    required this.name,
    required this.location,
    required this.capacity,
    required this.year,
    required this.description,
    required this.imageUrl,
    required this.gallery,
    required this.client,
    required this.sector,
    this.sectorIcon = '🏗️',
    this.status = 'Selesai',
    this.timeline = const [],
    this.duration = '',
  });
}
