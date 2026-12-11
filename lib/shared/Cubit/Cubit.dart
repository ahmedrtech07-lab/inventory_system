import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:inventory_system/models/Categories/Categories.dart';
import 'package:inventory_system/models/Categories/Products.dart';
import 'package:inventory_system/models/Invoice.dart';
import 'package:inventory_system/models/Relation.dart';
import 'package:inventory_system/models/des.dart';
import 'package:inventory_system/modules/Add.dart';
import 'package:inventory_system/modules/CardScreen.dart';
import 'package:inventory_system/modules/HomeScreen.dart';
import 'package:inventory_system/modules/InventoryDes/Inventorydes.dart';
import 'package:inventory_system/modules/ProductDes/ProductDes.dart';
import 'package:inventory_system/modules/ProductScreen.dart';
import 'package:inventory_system/modules/Sales.dart';
import 'package:inventory_system/modules/Settings.dart';
import 'package:inventory_system/shared/Cubit/states.dart';
import 'package:inventory_system/shared/Network/Local/shared_Prefernces.dart';
import 'package:sqflite/sqflite.dart';

class AppCubit extends Cubit<AppStates> {
  AppCubit() : super(AppInitialState());

  static AppCubit get(context) => BlocProvider.of(context);

  int currentIndex = 0;
  Database? db;
  bool isDark = false;
  List<Categories> allCategories = [];
  List<Products> allproduct = [];
  List<Products> lowStockItem = [];
  int indexAddScreen = 0;
  int indexProductsScreen = 0;

  int cartCount = 0;
  List<Products> cartProducts = [];
  Products? selectedProduct;
  int productQuantity = 1;
  List<Invoice> allInvoice = [];
  List<RelationItem> allRelationInvoice = [];
  List<Products> allProductInvoice = [];
  Invoice? selectedInvoice;

  final TextEditingController searchProductsController = TextEditingController();

  void addToCart({int quantity = 1, Products? product}) {
    if (quantity <= 0 || product == null) return;
    for (int i = 0; i < quantity; i++) {
      cartProducts.add(product);
    }
    cartCount = cartProducts.length;
    emit(AppUpdateCartState());
  }

  void removeFromCart({int quantity = 1, Products? product}) {
    if (quantity <= 0 || product == null) return;
    for (int i = 0; i < quantity; i++) {
      final removed = cartProducts.remove(product);
      if (!removed) break;
    }
    cartCount = cartProducts.length;
    emit(AppUpdateCartState());
  }

  void clearCart() {
    cartCount = 0;
    cartProducts = [];
    emit(AppUpdateCartState());
  }

  void searchProducts(String query) {
    emit(AppProductsSearchButtonState());
  }

  void clearProductSearch() {
    searchProductsController.clear();
    emit(AppProductsSearchButtonState());
  }

  void openProductDetails(Products product) {
    selectedProduct = product;
    productQuantity = 1;
    emit(AppOpenProductDetailsState());
  }

  void closeProductDetails() {
    selectedProduct = null;
    resetProductQuantity();
    emit(ProductsSuccessState());
  }

  void closeInventoryDetails2() {
    closeInventoryDetails();
    emit(InventorySuccessState());
  }

  void openInventoryDetails(Invoice invoice) {
    selectedInvoice = invoice;
    emit(AppOpenInventoryDetailsState());
  }

  void closeInventoryDetails() {
    selectedInvoice = null;
    emit(AppCloseInventoryDetailsState());
  }

  void incrementProductQuantity(int maxStock) {
    if (maxStock <= 0) return;
    if (productQuantity < maxStock) {
      productQuantity++;
      emit(AppUpdateNumberState());
    }
  }

  void decrementProductQuantity() {
    if (productQuantity > 1) {
      productQuantity--;
      emit(AppUpdateNumberState());
    }
  }

  void resetProductQuantity() {
    productQuantity = 1;
  }

  List<BottomNavigationBarItem> getBottomNavItems() {
    return [
      const BottomNavigationBarItem(
        icon: Icon(Icons.grid_view),
        label: 'Home',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.indeterminate_check_box),
        label: 'Products',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.shopping_cart_outlined),
        label: 'Sales',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.add),
        label: 'Add',
      ),
      const BottomNavigationBarItem(
        icon: Icon(Icons.settings_outlined),
        label: 'Settings',
      ),
      BottomNavigationBarItem(
        icon: _buildCardIconWithBadge(cartCount),
        label: 'Cart',
      ),
    ];
  }

  Widget get currentScreen {
    if (currentIndex == 1 && selectedProduct != null) {
      return Productdes(
        product: selectedProduct!,
        onBack: () => closeProductDetails(),
      );
    }
    if (currentIndex == 2 && selectedInvoice != null) {
      return inventoryDes(
        onBack: closeInventoryDetails2,
        invoice: selectedInvoice!,
      );
    }
    switch (currentIndex) {
      case 0:
        return Homescreen();
      case 1:
        return Productscreen();
      case 2:
        return Salesscreen();
      case 3:
        return Addscreen();
      case 4:
        return const Settingsscreen();
      case 5:
        return const Cardscreen();
      default:
        return Homescreen();
    }
  }

  void changeIndex(int index) {
    if (index < 0 || index > 5) return;
    currentIndex = index;
    selectedProduct = null;
    selectedInvoice = null;
    resetProductQuantity();
    emit(AppChangeBottomNavBarState());

    switch (index) {
      case 0:
        getHome();
        break;
      case 1:
        getProducts();
        break;
      case 2:
        getSales();
        break;
      case 3:
        getAdd();
        break;
      case 4:
        getSettings();
        break;
      case 5:
        getCard();
        break;
    }
  }

  Future<void> startSplashTimer() async {
    emit(AppLoadingState());
    await Future.delayed(const Duration(seconds: 4));
    if (isClosed) return;
    emit(AppOpenState());
  }

  void getHome() {
    emit(HomeLoadingState());
    emit(HomeSuccessState());
  }

  void getProducts() {
    emit(ProductsLoadingState());
    emit(ProductsSuccessState());
  }

  void getAdd() {
    emit(AddLoadingState());
    emit(AddSuccessState());
  }

  void getSales() {
    emit(SalesLoadingState());
    emit(SalesSuccessState());
  }

  void getSettings() {
    emit(SettingsLoadingState());
    emit(SettingsSuccessState());
  }

  void getCard() {
    emit(CardLoadingState());
    emit(CardSuccessState());
  }

  void changeAppMode({bool? fromShared}) {
    if (fromShared != null) {
      isDark = fromShared;
      emit(AppChangeModeState());
    } else {
      final nextMode = !isDark;
      CashHelper.putBoolean(key: 'isDark', value: nextMode).then((_) {
        if (isClosed) return;
        isDark = nextMode;
        emit(AppChangeModeState());
      });
    }
  }

  Future<void> createDataBase() async {
    final databasesPath = await getDatabasesPath();
    final path = '$databasesPath/shop.db';

    final openedDb = await openDatabase(
      path,
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON;');
      },
      onCreate: (database, version) async {
        try {
          await database.execute(
            'CREATE TABLE Categories ('
                'categories_id INTEGER PRIMARY KEY AUTOINCREMENT, '
                'categories_name TEXT NOT NULL'
                ')',
          );

          await database.execute(
            'CREATE TABLE Products ('
                'product_id INTEGER PRIMARY KEY AUTOINCREMENT, '
                'product_name TEXT NOT NULL, '
                'brand TEXT, '
                'stock INTEGER NOT NULL, '
                'price REAL NOT NULL, '
                'categories_id INTEGER, '
                'FOREIGN KEY(categories_id) REFERENCES Categories(categories_id) ON DELETE CASCADE'
                ')',
          );

          await database.execute(
            'CREATE TABLE invoice ('
                'invoice_id INTEGER PRIMARY KEY AUTOINCREMENT, '
                'invoice_name TEXT NOT NULL, '
                'total_price REAL NOT NULL, '
                'created_at TEXT'
                ')',
          );

          await database.execute(
            'CREATE TABLE relation ('
                'relation_id INTEGER PRIMARY KEY AUTOINCREMENT,'
                'product_id INTEGER NOT NULL,'
                'invoice_id INTEGER NOT NULL,'
                'quantity INTEGER NOT NULL DEFAULT 1,'
                'unit_price REAL NOT NULL,'
                'FOREIGN KEY(product_id) REFERENCES Products(product_id) ON DELETE CASCADE,'
                'FOREIGN KEY(invoice_id) REFERENCES invoice(invoice_id) ON DELETE CASCADE'
                ')',
          );

          debugPrint('All tables created successfully');
        } catch (error) {
          debugPrint('Error When Creating Table: $error');
        }
      },
      onOpen: (database) {
        debugPrint('Database opened');
      },
    );

    if (isClosed) {
      await openedDb.close();
      return;
    }

    db = openedDb;
    await getCategories();
    await getInvoice();
  }

  Future<void> getCategories() async {
    final database = db;
    if (database == null) return;

    emit(AppCategoriesLoadingState());

    try {
      final rows = await database.rawQuery('SELECT * FROM Categories');
      if (isClosed) return;

      allCategories = rows.map((row) => Categories.fromMap(row)).toList();
      await getProduct();

      if (isClosed) return;
      emit(AppCategoriesSuccessState());
    } catch (error) {
      debugPrint('Error When Fetching Categories: $error');
      if (isClosed) return;
      emit(AppCategorieseErrorState());
    }
  }

  Future<void> getProduct() async {
    final database = db;
    if (database == null) return;

    try {
      final rows = await database.rawQuery('SELECT * FROM Products');
      if (isClosed) return;

      allproduct = rows.map((row) => Products.fromMap(row)).toList();
      getLowStockProducts();
      updateDashboardStats();
      emit(ProductsSuccessState());
    } catch (error) {
      debugPrint('Error When Fetching Products: $error');
    }
  }

  List<Products> getLowStockProducts({int threshold = 5}) {
    if (threshold < 0) return [];
    lowStockItem = allproduct.where((item) => item.stock <= threshold).toList();
    return lowStockItem;
  }

  int getTotalStockUnit() {
    int totalStockUnit = 0;
    for (final item in allproduct) {
      totalStockUnit += item.stock;
    }
    return totalStockUnit;
  }

  double getTotalStockValue() {
    double totalStockValue = 0;
    for (final item in allproduct) {
      totalStockValue += item.price * item.stock;
    }
    return totalStockValue;
  }

  Future<void> AddCategories({
    required String categoirs_name,
  }) async {
    final database = db;
    if (database == null) return;

    final trimmedName = categoirs_name.trim();
    if (trimmedName.isEmpty) return;

    final categories = Categories(categorieName: trimmedName);
    final categoriess = categories.toMap();

    try {
      await database.transaction((txn) async {
        await txn.rawInsert(
          'INSERT INTO Categories (categories_name) VALUES (?)',
          [categoriess['categories_name']],
        );
      });
      if (isClosed) return;
      await getCategories();
    } catch (error) {
      debugPrint('Error When Adding Categories: $error');
    }
  }

  Future<void> AddInvoice({
    String invoiceName = 'Invoice',
    required double totalPrice,
    required DateTime createat,
    required List<Products> product,
  }) async {
    final database = db;
    if (database == null || product.isEmpty) return;

    final Map<int, ({Products item, int qty})> grouped = {};

    for (final p in product) {
      final int? prodId = p.product_id;
      if (prodId == null || prodId == 0) continue;

      final int itemQty = p.quantity > 0 ? p.quantity : 1;
      final existing = grouped[prodId];

      if (existing == null) {
        grouped[prodId] = (item: p, qty: itemQty);
      } else {
        grouped[prodId] = (
        item: existing.item,
        qty: existing.qty + itemQty,
        );
      }
    }

    if (grouped.isEmpty) return;

    final invoice = Invoice(
      invoiceName: invoiceName.trim().isEmpty ? 'Invoice' : invoiceName.trim(),
      totalPrice: totalPrice,
      createdAt: createat,
      totalProduct: product,
    );
    final invoiceMap = invoice.toMap();

    try {
      await database.transaction((txn) async {
        for (final entry in grouped.values) {
          final int productId = entry.item.product_id;
          final int qty = entry.qty;

          final rows = await txn.rawQuery(
            'SELECT stock, product_name FROM Products WHERE product_id = ?',
            [productId],
          );
          if (rows.isEmpty) {
            throw Exception('Product #$productId not found');
          }

          final int currentStock = (rows.first['stock'] as num).toInt();
          if (currentStock < qty) {
            throw Exception(
              'Insufficient stock for ${rows.first['product_name']}: available $currentStock, requested $qty',
            );
          }
        }

        final int insertedInvoiceId = await txn.rawInsert(
          'INSERT INTO invoice (invoice_name, total_price, created_at) VALUES (?, ?, ?)',
          [
            invoiceMap['invoice_name'],
            invoiceMap['total_price'],
            invoiceMap['created_at'],
          ],
        );

        for (final entry in grouped.values) {
          final Products p = entry.item;
          final int qty = entry.qty;

          await txn.rawInsert(
            'INSERT INTO relation (product_id, invoice_id, quantity, unit_price) VALUES (?, ?, ?, ?)',
            [p.product_id, insertedInvoiceId, qty, p.price],
          );

          await txn.rawUpdate(
            'UPDATE Products SET stock = stock - ? WHERE product_id = ?',
            [qty, p.product_id],
          );
        }
      });

      if (isClosed) return;
      clearCart();
      await getProduct();
      await getInvoice();
    } catch (error) {
      debugPrint('Error When Adding Invoice: $error');
    }
  }

  Future<void> AddProduct({
    required String product_name,
    required String qr,
    required int stock,
    required double price,
    required String category_name,
  }) async {
    final database = db;
    if (database == null) return;

    final trimmedProductName = product_name.trim();
    final trimmedQr = qr.trim();
    final trimmedCategoryName = category_name.trim();

    if (trimmedProductName.isEmpty ||
        trimmedCategoryName.isEmpty ||
        stock < 0 ||
        price < 0) {
      return;
    }

    try {
      int? resolvedCategoryId;

      for (final category in allCategories) {
        if (category.categorieName.trim().toLowerCase() ==
            trimmedCategoryName.toLowerCase()) {
          resolvedCategoryId = category.categorieId;
          break;
        }
      }

      if (resolvedCategoryId == null) {
        final rows = await database.rawQuery(
          'SELECT categories_id FROM Categories WHERE LOWER(TRIM(categories_name)) = LOWER(?) LIMIT 1',
          [trimmedCategoryName],
        );
        if (rows.isNotEmpty) {
          resolvedCategoryId = (rows.first['categories_id'] as num?)?.toInt();
        }
      }

      if (resolvedCategoryId == null || resolvedCategoryId == 0) {
        debugPrint('Category not found: $trimmedCategoryName');
        return;
      }

      final product = Products(
        price: price,
        categories_id: resolvedCategoryId,
        product_name: trimmedProductName,
        qr: trimmedQr,
        stock: stock,
      );
      final productMap = product.toMap();

      await database.transaction((txn) async {
        await txn.rawInsert(
          'INSERT INTO Products(product_name, brand, stock, price, categories_id) VALUES (?, ?, ?, ?, ?)',
          [
            productMap['product_name'],
            trimmedQr.isNotEmpty ? trimmedQr : productMap['brand'],
            productMap['stock'],
            productMap['price'],
            productMap['categories_id'],
          ],
        );
      });

      if (isClosed) return;
      await getProduct();
    } catch (error) {
      debugPrint('Error When Adding Products: $error');
    }
  }

  void ChangeIndexScreen(int index) {
    if (indexAddScreen == index) {
      return;
    } else {
      indexAddScreen = index;
      emit(AppAddButtonState());
    }
  }

  void ChangeIndexProductsScreen(int index) {
    if (indexProductsScreen == index) {
      return;
    } else {
      indexProductsScreen = index;
      emit(AppProductsButtonState());
    }
  }

  String? selectedCategoryName;

  void changeSelectedCategory(String? categoryName) {
    selectedCategoryName = categoryName;
    emit(AppSelectCategoryState());
  }

  Widget _buildCardIconWithBadge(int count) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const Icon(Icons.production_quantity_limits),
        if (count > 0)
          Positioned(
            top: -6,
            right: -8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              constraints: const BoxConstraints(
                minWidth: 16,
                minHeight: 16,
              ),
              child: Center(
                child: Text(
                  count > 99 ? '99+' : '$count',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Future<void> getInvoice() async {
    final database = db;
    if (database == null) return;

    try {
      final rows = await database.rawQuery('SELECT * FROM invoice');
      if (isClosed) return;
      allInvoice = rows.map((row) => Invoice.fromMap(row)).toList();
      await getProductInvoice();
      if (isClosed) return;
      emit(InvoiceSuccessState());
    } catch (error) {
      debugPrint('Error When Fetching Invoice: $error');
    }
  }

  Future<void> getProductInvoice() async {
    final database = db;
    if (database == null) return;

    try {
      final rows = await database.rawQuery('SELECT * FROM relation');
      debugPrint('RELATION ROWS (${rows.length}): $rows');
      debugPrint(
        'INVOICES (${allInvoice.length}): ${allInvoice.map((e) => e.invoiceId).toList()}',
      );
      debugPrint(
        'PRODUCTS (${allproduct.length}): ${allproduct.map((e) => e.product_id).toList()}',
      );

      if (isClosed) return;

      allRelationInvoice = rows.map((row) => RelationItem.fromMap(row)).toList();
      final Map<int, Products> productsById = {
        for (final p in allproduct)
          if (p.product_id != null) p.product_id!: p,
      };

      for (final invoice in allInvoice) {
        final List<Products> invoiceProducts = [];

        for (final rel in allRelationInvoice) {
          if (invoice.invoiceId != null && rel.invoiceId == invoice.invoiceId) {
            final matchedProduct = productsById[rel.productId];
            if (matchedProduct != null) {
              invoiceProducts.add(matchedProduct);
            }
          }
        }

        invoice.totalProduct = invoiceProducts;
        if (selectedInvoice != null &&
            selectedInvoice!.invoiceId == invoice.invoiceId) {
          selectedInvoice = invoice;
        }
      }
    } catch (error) {
      debugPrint('Error When Fetching allProductInvoice: $error');
    }
  }

  Future<void> deleteProduct(int productId) async {
    final database = db;
    if (database == null) return;

    try {
      await database.delete(
        'Products',
        where: 'product_id = ?',
        whereArgs: [productId],
      );
      if (isClosed) return;

      allproduct.removeWhere((item) => item.product_id == productId);
      getLowStockProducts();
      updateDashboardStats();
      emit(DeleteProductSuccessState());
    } catch (error) {
      debugPrint('Error When Deleting Product: $error');
    }
  }

  Future<void> resetDemoData({bool seedSampleData = false}) async {
    final database = db;
    if (database == null) return;

    try {
      await database.transaction((txn) async {
        await txn.delete('relation');
        await txn.delete('invoice');
        await txn.delete('Products');
        await txn.delete('Categories');

        if (seedSampleData) {
          final int catId = await txn.rawInsert(
            'INSERT INTO Categories (categories_name) VALUES (?)',
            ['General'],
          );
          await txn.rawInsert(
            'INSERT INTO Products (product_name, brand, stock, price, categories_id) VALUES (?, ?, ?, ?, ?)',
            ['Sample Item', 'STK-001', 10, 100.0, catId],
          );
        }
      });

      if (isClosed) return;

      allCategories = [];
      allproduct = [];
      lowStockItem = [];
      allInvoice = [];
      allRelationInvoice = [];
      allProductInvoice = [];
      selectedProduct = null;
      selectedInvoice = null;
      selectedCategoryName = null;
      productQuantity = 1;
      cartCount = 0;
      cartProducts = [];

      await getCategories();
      await getInvoice();

      if (isClosed) return;
      updateDashboardStats();
      emit(SettingsSuccessState());
    } catch (error) {
      debugPrint('Error When Resetting Demo Data: $error');
    }
  }

  List<DashboardStat> dashboardStats = [];

  void updateDashboardStats({int lowStockThreshold = 5}) {
    final int totalProducts = allproduct.length;

    int totalStockUnits = 0;
    int lowStockItems = 0;
    double stockValue = 0.0;

    for (final product in allproduct) {
      final int stock = product.stock < 0 ? 0 : product.stock;
      totalStockUnits += stock;

      if (stock <= lowStockThreshold) {
        lowStockItems++;
      }

      stockValue += stock * product.price;
    }

    dashboardStats = [
      DashboardStat(
        icon: Icons.all_inbox_rounded,
        value: totalProducts,
        label: 'Total Products',
      ),
      DashboardStat(
        icon: Icons.list_alt_rounded,
        value: totalStockUnits,
        label: 'Total Stock Units',
      ),
      DashboardStat(
        icon: Icons.error_outline_rounded,
        value: lowStockItems,
        label: 'Low Stock Items',
      ),
      DashboardStat(
        icon: Icons.monetization_on_rounded,
        value: stockValue,
        label: 'Stock Value (EGP)',
      ),
    ];

    if (!isClosed) {
      emit(DashboardStatsUpdatedState());
    }
  }

  @override
  Future<void> close() {
    searchProductsController.dispose();
    return super.close();
  }
}