import 'package:flutter/material.dart';
import 'package:products/models/product.dart';
import 'package:products/services/api_service.dart';
import 'package:products/view/widgets/discount_banner_widget.dart';
import 'package:products/view/widgets/greetings.dart';
import 'package:products/view/widgets/product_card.dart';
import 'package:products/view/widgets/search_bar_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();
  late Future<List<Product>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = _apiService.fetchProducts();
  }

  void _handleSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _futureProducts = _apiService.fetchProducts();
      } else {
        _futureProducts = _apiService.searchProducts(query);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            Greetings(),
            const SizedBox(height: 20),
            SearchBarWidget(
              searchController: _searchController,
              onSearch: _handleSearch,
            ),
            const SizedBox(height: 20),
            DiscountBannerWidget(),
            const SizedBox(height: 20),
            FutureBuilder<List<Product>>(
              future: _futureProducts,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No products found'));
                }
                final products = snapshot.data!;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.7,
                  ),
                  itemBuilder: (context, index) {
                    final product = products[index];
                    return ProductCard(product: product);
                  },
                  itemCount: products.length,
                );
              },
            ),
          ],
        ),
      ),
      // Center(child: Text('Home Screen')),
    );
  }
}
