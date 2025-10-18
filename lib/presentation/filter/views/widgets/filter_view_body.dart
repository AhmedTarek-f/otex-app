import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:otex_app/presentation/filter/views/widgets/category_section.dart';
import 'package:otex_app/presentation/filter/views/widgets/horizontal_line.dart';
import 'package:otex_app/presentation/filter/views/widgets/location_section.dart';
import 'package:otex_app/presentation/filter/views/widgets/monthly_installments_section.dart';
import 'package:otex_app/presentation/filter/views/widgets/number_of_rooms_section.dart';
import 'package:otex_app/presentation/filter/views/widgets/payment_method_section.dart';
import 'package:otex_app/presentation/filter/views/widgets/price_section.dart';
import 'package:otex_app/presentation/filter/views/widgets/property_condition_section.dart';
import 'package:otex_app/presentation/filter/views/widgets/type_section.dart';
import 'package:otex_app/presentation/filter/views/widgets/view_result_button.dart';

class FilterViewBody extends StatelessWidget {
  const FilterViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const Directionality(
      textDirection: TextDirection.rtl,
      child: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RSizedBox(height: 32),
            CategorySection(),
            HorizontalLine(),
            LocationSection(),
            HorizontalLine(),
            MonthlyInstallmentsSection(),
            TypeSection(),
            NumberOfRoomsSection(),
            PriceSection(),
            PaymentMethodSection(),
            PropertyConditionSection(),
            RSizedBox(height: 78),
            ViewResultButton(),
            RSizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
