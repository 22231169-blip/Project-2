class CategoryModel {
  int categoryId;
  String categoryName;

  CategoryModel({required this.categoryId, required this.categoryName});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      categoryId: int.parse(json['category_id'].toString()),
      categoryName: json['category_name'].toString(),
    );
  }

  @override
  String toString() {
    return categoryName;
  }
}
