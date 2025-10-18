import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/utils/common_widgets/custom_elevated_button.dart';

class ViewResultButton extends StatelessWidget {
  const ViewResultButton({super.key});

  @override
  Widget build(BuildContext context) {
    return RPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: CustomElevatedButton(
        onPressed: () {},
        buttonTitle: AppText.viewResults,
      ),
    );
  }
}
