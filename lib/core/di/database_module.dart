import 'package:injectable/injectable.dart';
import 'package:otex_app/core/constants/app_images.dart';
import 'package:otex_app/core/constants/const_keys.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

@module
abstract class DatabaseModule {
  @preResolve
  @singleton
  Future<Database> provideDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'otex_db.db');

    return await openDatabase(path, version: 1, onCreate: _onCreate);
  }

  Future<void> _onCreate(db, version) async {
    await db.transaction((txn) async {
      await txn.execute('''
    CREATE TABLE ${ConstKeys.categoriesTable} (
      ${ConstKeys.categoryIdColumn} INTEGER PRIMARY KEY AUTOINCREMENT,
      ${ConstKeys.categoryNameColumn} TEXT NOT NULL
    )
  ''');

      await txn.execute('''
    CREATE TABLE ${ConstKeys.categoriesTypeTable} (
      ${ConstKeys.categoryTypeIdColumn} INTEGER PRIMARY KEY AUTOINCREMENT,
      ${ConstKeys.categoryTypeNameColumn} TEXT NOT NULL,
      ${ConstKeys.categoryTypeImageColumn} TEXT NOT NULL
    )
  ''');

      await txn.execute('''
    CREATE TABLE ${ConstKeys.productsTable} (
      ${ConstKeys.productIdColumn} INTEGER PRIMARY KEY AUTOINCREMENT,
      ${ConstKeys.productNameColumn} TEXT NOT NULL,
      ${ConstKeys.productImageColumn} TEXT NOT NULL,
      ${ConstKeys.productOfferPriceColumn} TEXT NOT NULL,
      ${ConstKeys.productPriceColumn} TEXT NOT NULL,
      ${ConstKeys.productSoldUnitsColumn} REAL DEFAULT 0
    )
  ''');

      await txn.execute('''
    CREATE TABLE ${ConstKeys.packagesTable} (
      ${ConstKeys.packageIdColumn} INTEGER PRIMARY KEY AUTOINCREMENT,
      ${ConstKeys.packageNameColumn} TEXT NOT NULL,
      ${ConstKeys.packageUpperTitleColumn} TEXT,
      ${ConstKeys.packagePriceColumn} TEXT NOT NULL,
      ${ConstKeys.advertisementValidityDaysColumn} INTEGER NOT NULL,
      ${ConstKeys.moveUpTheListDaysColumn} INTEGER,
      ${ConstKeys.installedSanitaryContractorAmountColumn} INTEGER,
      ${ConstKeys.appearanceInEgyptColumn} INTEGER,
      ${ConstKeys.featuredAdColumn} INTEGER,
      ${ConstKeys.installedSanitaryContractorJahraColumn} INTEGER,
      ${ConstKeys.numberOfViewsColumn} INTEGER
    )
  ''');

      // Insert data in categories table
      await txn.insert(ConstKeys.categoriesTable, {
        ConstKeys.categoryNameColumn: 'كل العروض',
      });
      await txn.insert(ConstKeys.categoriesTable, {
        ConstKeys.categoryNameColumn: 'ملابس',
      });
      await txn.insert(ConstKeys.categoriesTable, {
        ConstKeys.categoryNameColumn: 'أكسسوارات',
      });
      await txn.insert(ConstKeys.categoriesTable, {
        ConstKeys.categoryNameColumn: 'الكترونيات',
      });
      await txn.insert(ConstKeys.categoriesTable, {
        ConstKeys.categoryNameColumn: 'منتجات تجميل',
      });
      await txn.insert(ConstKeys.categoriesTable, {
        ConstKeys.categoryNameColumn: 'عقارات',
      });

      // Insert data in categories type table
      await txn.insert(ConstKeys.categoriesTypeTable, {
        ConstKeys.categoryTypeNameColumn: 'موضة رجالى',
        ConstKeys.categoryTypeImageColumn: AppImages.category1,
      });
      await txn.insert(ConstKeys.categoriesTypeTable, {
        ConstKeys.categoryTypeNameColumn: 'ساعات',
        ConstKeys.categoryTypeImageColumn: AppImages.category2,
      });
      await txn.insert(ConstKeys.categoriesTypeTable, {
        ConstKeys.categoryTypeNameColumn: 'موبايلات',
        ConstKeys.categoryTypeImageColumn: AppImages.category3,
      });
      await txn.insert(ConstKeys.categoriesTypeTable, {
        ConstKeys.categoryTypeNameColumn: 'منتجات تجميل',
        ConstKeys.categoryTypeImageColumn: AppImages.category4,
      });
      await txn.insert(ConstKeys.categoriesTypeTable, {
        ConstKeys.categoryTypeNameColumn: 'فلل',
        ConstKeys.categoryTypeImageColumn: AppImages.category5,
      });

      // Insert data in products table
      await txn.insert(ConstKeys.productsTable, {
        ConstKeys.productNameColumn: 'جاكيت من الصوف مناسب',
        ConstKeys.productImageColumn: AppImages.product1,
        ConstKeys.productOfferPriceColumn: "32,000,000",
        ConstKeys.productPriceColumn: "60,000,000",
        ConstKeys.productSoldUnitsColumn: 3.3,
      });
      await txn.insert(ConstKeys.productsTable, {
        ConstKeys.productNameColumn: 'جاكيت من الصوف مناسب',
        ConstKeys.productImageColumn: AppImages.product2,
        ConstKeys.productOfferPriceColumn: "32,000,000",
        ConstKeys.productPriceColumn: "60,000,000",
        ConstKeys.productSoldUnitsColumn: 3.3,
      });
      await txn.insert(ConstKeys.productsTable, {
        ConstKeys.productNameColumn: 'جاكيت من الصوف مناسب',
        ConstKeys.productImageColumn: AppImages.product3,
        ConstKeys.productOfferPriceColumn: "32,000,000",
        ConstKeys.productPriceColumn: "60,000,000",
        ConstKeys.productSoldUnitsColumn: 3.3,
      });
      await txn.insert(ConstKeys.productsTable, {
        ConstKeys.productNameColumn: 'جاكيت من الصوف مناسب',
        ConstKeys.productImageColumn: AppImages.product1,
        ConstKeys.productOfferPriceColumn: "32,000,000",
        ConstKeys.productPriceColumn: "60,000,000",
        ConstKeys.productSoldUnitsColumn: 3.3,
      });
      await txn.insert(ConstKeys.productsTable, {
        ConstKeys.productNameColumn: 'جاكيت من الصوف مناسب',
        ConstKeys.productImageColumn: AppImages.product3,
        ConstKeys.productOfferPriceColumn: "32,000,000",
        ConstKeys.productPriceColumn: "60,000,000",
        ConstKeys.productSoldUnitsColumn: 3.3,
      });
      await txn.insert(ConstKeys.productsTable, {
        ConstKeys.productNameColumn: 'جاكيت من الصوف مناسب',
        ConstKeys.productImageColumn: AppImages.product1,
        ConstKeys.productOfferPriceColumn: "32,000,000",
        ConstKeys.productPriceColumn: "60,000,000",
        ConstKeys.productSoldUnitsColumn: 3.3,
      });
      await txn.insert(ConstKeys.productsTable, {
        ConstKeys.productNameColumn: 'جاكيت من الصوف مناسب',
        ConstKeys.productImageColumn: AppImages.product1,
        ConstKeys.productOfferPriceColumn: "32,000,000",
        ConstKeys.productPriceColumn: "60,000,000",
        ConstKeys.productSoldUnitsColumn: 3.3,
      });
      await txn.insert(ConstKeys.productsTable, {
        ConstKeys.productNameColumn: 'جاكيت من الصوف مناسب',
        ConstKeys.productImageColumn: AppImages.product2,
        ConstKeys.productOfferPriceColumn: "32,000,000",
        ConstKeys.productPriceColumn: "60,000,000",
        ConstKeys.productSoldUnitsColumn: 3.3,
      });

      // Insert data in packages table
      await txn.insert(ConstKeys.packagesTable, {
        ConstKeys.packageNameColumn: 'أساسية',
        ConstKeys.packagePriceColumn: "3,000",
        ConstKeys.advertisementValidityDaysColumn: 30,
      });
      await txn.insert(ConstKeys.packagesTable, {
        ConstKeys.packageNameColumn: 'أكسترا',
        ConstKeys.packagePriceColumn: "3,000",
        ConstKeys.advertisementValidityDaysColumn: 30,
        ConstKeys.moveUpTheListDaysColumn: 3,
        ConstKeys.installedSanitaryContractorAmountColumn: 1,
        ConstKeys.numberOfViewsColumn: 7,
      });
      await txn.insert(ConstKeys.packagesTable, {
        ConstKeys.packageNameColumn: 'بلس',
        ConstKeys.packageUpperTitleColumn: 'أفضل قيمة مقابل سعر',
        ConstKeys.packagePriceColumn: "3,000",
        ConstKeys.advertisementValidityDaysColumn: 30,
        ConstKeys.moveUpTheListDaysColumn: 2,
        ConstKeys.installedSanitaryContractorAmountColumn: 2,
        ConstKeys.appearanceInEgyptColumn: 1,
        ConstKeys.featuredAdColumn: 1,
        ConstKeys.installedSanitaryContractorJahraColumn: 1,
        ConstKeys.numberOfViewsColumn: 18,
      });
      await txn.insert(ConstKeys.packagesTable, {
        ConstKeys.packageNameColumn: 'سوبر',
        ConstKeys.packageUpperTitleColumn: 'أعلى مشاهدات',
        ConstKeys.packagePriceColumn: "3,000",
        ConstKeys.advertisementValidityDaysColumn: 30,
        ConstKeys.moveUpTheListDaysColumn: 2,
        ConstKeys.installedSanitaryContractorAmountColumn: 2,
        ConstKeys.appearanceInEgyptColumn: 1,
        ConstKeys.featuredAdColumn: 1,
        ConstKeys.installedSanitaryContractorJahraColumn: 1,
        ConstKeys.numberOfViewsColumn: 24,
      });
    });
  }
}
