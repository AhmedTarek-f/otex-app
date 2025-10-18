abstract final class ConstKeys {
  // Database keys

  // Categories Table
  static const String categoriesTable = 'categories';
  static const String categoryIdColumn = 'category_id';
  static const String categoryNameColumn = 'category_name';

  // Categories Type Table
  static const String categoriesTypeTable = 'categories_type';
  static const String categoryTypeIdColumn = 'category_type_id';
  static const String categoryTypeNameColumn = 'category_type_name';
  static const String categoryTypeImageColumn = 'category_type_image';

  // Products Table
  static const String productsTable = 'products';
  static const String productIdColumn = 'product_id';
  static const String productNameColumn = 'product_name';
  static const String productImageColumn = 'product_image';
  static const String productOfferPriceColumn = 'product_offer_price';
  static const String productPriceColumn = 'product_price';
  static const String productSoldUnitsColumn = 'product_sold_units';

  // Packages Table
  static const String packagesTable = 'packages';
  static const String packageIdColumn = 'package_id';
  static const String packageNameColumn = 'package_name';
  static const String packageUpperTitleColumn = 'package_upper_title';
  static const String packagePriceColumn = 'package_price';
  static const String advertisementValidityDaysColumn =
      'advertisement_validity_days';
  static const String moveUpTheListDaysColumn = 'move_up_the_list_days';
  static const String installedSanitaryContractorAmountColumn =
      'installed_sanitary_contractor_amount';
  static const String appearanceInEgyptColumn = 'appearance_in_egypt';
  static const String featuredAdColumn = 'featured_ad';
  static const String installedSanitaryContractorJahraColumn =
      'installed_sanitary_contractor_jahra';
  static const String numberOfViewsColumn = 'number_of_views';
}
