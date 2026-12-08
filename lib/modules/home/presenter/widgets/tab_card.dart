import 'package:evently/core/data/models/category_model.dart';
import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class TabCard extends StatefulWidget {
  new({super.key, required this.category, this.isSelected = false});
  CategoryModel category;
  bool isSelected;
  @override
  State<TabCard> createState() => _TabCardState();
}

class _TabCardState extends State<TabCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.stroke(context)),
        color: widget.isSelected
            ? AppColors.main(context)
            : AppColors.inputs(context),
      ),
      child: Row(
        spacing: 4,
        children: [
          widget.isSelected
              ? ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                  child: widget.category.iconImg,
                )
              : ColorFiltered(
                  colorFilter: ColorFilter.mode(
                    AppColors.main(context),
                    BlendMode.srcIn,
                  ),
                  child: widget.category.iconImg,
                ),
          Text(
            widget.category.title,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: .w500,
              color: widget.isSelected
                  ? AppColors.white
                  : AppColors.mainText(context),
            ),
          ),
        ],
      ),
    );
  }
}
