class CategoryModel {
  final String category;
  final String image;

  CategoryModel({required this.category, required this.image});

  static List<CategoryModel> categorys = [
    CategoryModel(
      category: "HAE BY HAEKIM",
      image: "assest/cover/Rectangle 441.png",
    ),
    CategoryModel(
      category: "black collection",
      image: "assest/cover/Rectangle 440.png",
    ),
  ];
}
