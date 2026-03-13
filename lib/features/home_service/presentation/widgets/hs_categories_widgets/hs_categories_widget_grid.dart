import 'package:flutter/material.dart';
import '../../../../../configs/app_font_style.dart';
import '../../../../../core/utils/assets_manager.dart';
import '../../../../../generated/l10n.dart';
import '../../../data/models/service_category_model.dart';

class HsCategoriesWidgetGrid extends StatelessWidget {
  const HsCategoriesWidgetGrid({
    super.key,
    required this.categories,
    required this.loading,
    required this.onNavi,
  });

  final List<ServiceCategoryModel> categories;
  final Function(ServiceCategoryModel category) onNavi;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          S.of(context).categories,
          style: AppFontStyle(fontSize: 18).getFontStyle(),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: loading ? _buildLoadingGrid() : _buildCategoriesGrid(context),
        ),
      ],
    );
  }

  Widget _buildCategoriesGrid(BuildContext context) {
    return GridView.count(
      key: const ValueKey('categories_grid'),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.25,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      children: List.generate(
        categories.length,
        (index) => GestureDetector(
          onTap: () {
            onNavi(categories[index]);
          },
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: categories[index].image == null
                      ? DecorationImage(
                          fit: BoxFit.cover,
                          image: AssetImage(ImgAsset.serviceDefaultImage))
                      : DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(categories[index].image!),
                        ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.4, 2.5],
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.8),
                    ],
                  ),
                ),
              ),
              const SizedBox.shrink(),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  categories[index].name ?? S.of(context).Services,
                  style: AppFontStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                          color: Colors.white)
                      .getFontStyle(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingGrid() {
    return GridView.count(
      key: const ValueKey('loading_grid'),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      childAspectRatio: 1.25,
      crossAxisSpacing: 20,
      mainAxisSpacing: 20,
      children: List.generate(
        4, // number of skeleton items while loading
        (index) => _CategorySkeletonCard(),
      ),
    );
  }
}

class _CategorySkeletonCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      // You can tweak height via aspectRatio in GridView
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey.shade300,
      ),
      child: Stack(
        children: [
          // Image placeholder
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.grey.shade300,
              ),
            ),
          ),
          // Bottom bar placeholder (title)
          Align(
            alignment: Alignment.bottomLeft,
            child: Container(
              margin: const EdgeInsets.all(8),
              height: 12,
              width: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                color: Colors.grey.shade400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
