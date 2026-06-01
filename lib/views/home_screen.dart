import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/product_controller.dart';
import '../models/product_model.dart';
import 'add_edit_product_screen.dart';
import 'widgets/product_card.dart';
import 'widgets/stats_bar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Initialize with sample products if needed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductController>().initializeWithSampleProducts();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hardware Shop'),
        centerTitle: false,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _showAppInfoDialog,
            tooltip: 'App Info',
          ),
        ],
      ),
      body: Column(
        children: [
          // Stats Bar
          const StatsBar(),

          // Search Bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name or category...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          // TabBar
          TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'All Products'),
              Tab(text: 'Red Zone'),
            ],
            labelColor: Theme.of(context).primaryColor,
            unselectedLabelColor: Colors.grey.shade600,
            indicatorSize: TabBarIndicatorSize.label,
          ),

          // TabView
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // All Products Tab
                _buildProductList(context, false),

                // Red Zone Tab
                _buildProductList(context, true),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AddEditProductScreen(),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Product'),
      ),
    );
  }

  Widget _buildProductList(BuildContext context, bool redZoneOnly) {
    return Consumer<ProductController>(
      builder: (context, controller, _) {
        List<Product> products;

        if (redZoneOnly) {
          products = controller.redZoneProducts;
          if (_searchQuery.isNotEmpty) {
            products = controller
                .searchProducts(_searchQuery)
                .where((p) => p.isRedZone)
                .toList();
          }
        } else {
          if (_searchQuery.isNotEmpty) {
            products = controller.searchProducts(_searchQuery);
          } else {
            products = controller.allProducts;
          }
        }

        if (products.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  redZoneOnly ? Icons.warning_outlined : Icons.inbox_outlined,
                  size: 64,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(height: 16),
                Text(
                  redZoneOnly
                      ? 'No products in red zone'
                      : _searchQuery.isNotEmpty
                          ? 'No products found'
                          : 'No products yet. Add one to get started!',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              product: product,
              onEdit: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        AddEditProductScreen(product: product),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  void _showAppInfoDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hardware Shop Inventory'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: [
                Text(
                  'Version 1.0.0',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 12),
                Text(
                  'A complete inventory management app for hardware shops.',
                ),
                SizedBox(height: 8),
                Text(
                  'Features:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('• Fully offline - all data stored locally'),
                Text('• Track products with automatic red zone alerts'),
                Text('• Calculate real-time inventory values'),
                Text('• Search and filter products easily'),
                Text('• Edit quantities on the fly'),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}
