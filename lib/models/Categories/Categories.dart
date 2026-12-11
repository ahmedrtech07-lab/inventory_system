class Categories {
  final int categorieId;
  final String categorieName;

  Categories({
    this.categorieId = 0,
    required this.categorieName,
  });

  factory Categories.fromMap(Map<String, Object?> map) {
    return Categories(
      categorieId: (map['categories_id'] as num?)?.toInt() ?? 0,
      categorieName: (map['categories_name'] as String?) ?? '',
    );
  }

  Map<String, Object?> toMap() {
    return {
      if (categorieId != 0) 'categories_id': categorieId,
      'categories_name': categorieName,
    };
  }
}