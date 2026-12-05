import 'package:flutter/widgets.dart';
import 'package:luxury_fashion_app/core/utils/widgets/element_category_widget.dart';
import 'package:luxury_fashion_app/models/category_model.dart';

class SliverListCategoryWidget extends StatelessWidget {
  const SliverListCategoryWidget({super.key, required this.categorys});
  final List<CategoryModel> categorys;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: SizedBox(
        height: 350,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categorys.length,

          itemBuilder: (BuildContext context, int index) {
            return Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: ElementCategoryWidget(
                image: categorys[index].image,
                category: categorys[index].category,
              ),
            );
          },
        ),
      ),
    );
  }
}
