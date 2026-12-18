class JobCategory {
  final int id;
  final String name;
  final String slug;

  const JobCategory({
    required this.id,
    required this.name,
    required this.slug,
  });

  factory JobCategory.fromJson(Map<String, dynamic> json) {
    return JobCategory(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      slug: json['slug'] as String? ?? '',
    );
  }
}