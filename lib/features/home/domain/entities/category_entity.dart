class CategoryEntity {
  final int id;
  final String name;
  final String? image;
  final String? status;

  const CategoryEntity({
    required this.id,
    required this.name,
    this.image,
    this.status,
  });
}
