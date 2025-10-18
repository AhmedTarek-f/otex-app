import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/utils/common_widgets/custom_text_form_field.dart';

class PriceSection extends StatelessWidget {
  const PriceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              AppText.thePrice,
              style: theme.textTheme.labelLarge?.copyWith(
                color: theme.colorScheme.onSecondary.withValues(alpha: 0.5),
              ),
            ),
          ),
          const RSizedBox(height: 12),
          const Row(
            children: [
              Expanded(
                child: CustomTextFormField(
                  label: "",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: AppText.lowestPrice,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.number,
                ),
              ),
              RSizedBox(width: 12),
              Expanded(
                child: CustomTextFormField(
                  label: "",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: AppText.maximumPrice,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          const RSizedBox(height: 20),
        ],
      ),
    );
  }
}
