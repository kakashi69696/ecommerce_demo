import 'package:flutter/material.dart';
import '../data/product_data.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  String searchText = "";
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {

    final filteredProducts =
        products.where((product) {

      final matchesSearch = product.name
          .toLowerCase()
          .contains(
              searchText.toLowerCase());

      final matchesCategory =
          selectedCategory == "All" ||
          product.category ==
              selectedCategory;

      return matchesSearch &&
          matchesCategory;

    }).toList();

    return Scaffold(
      appBar: AppBar(
        title:
            const Text("DADA STORE"),
        centerTitle: true,
      ),

      body: Column(
        children: [

          Padding(
            padding:
                const EdgeInsets.all(10),
            child:
                DropdownButtonFormField<
                    String>(
              value: selectedCategory,

              decoration:
                  const InputDecoration(
                labelText: "Category",
                border:
                    OutlineInputBorder(),
              ),

              items: const [
                DropdownMenuItem(
                  value: "All",
                  child: Text(
                      "All Products"),
                ),
                DropdownMenuItem(
                  value: "Phone",
                  child:
                      Text("Phones"),
                ),
                DropdownMenuItem(
                  value: "Laptop",
                  child:
                      Text("Laptops"),
                ),
                DropdownMenuItem(
                  value: "Accessories",
                  child: Text(
                      "Accessories"),
                ),
              ],

              onChanged: (value) {
                setState(() {
                  selectedCategory =
                      value!;
                });
              },
            ),
          ),

          Padding(
            padding:
                const EdgeInsets.all(10),
            child: TextField(
              decoration:
                  const InputDecoration(
                hintText:
                    "Search Product",
                prefixIcon:
                    Icon(Icons.search),
                border:
                    OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),

          Expanded(
            child: GridView.builder(
              padding:
                  const EdgeInsets.all(
                      10),

              itemCount:
                  filteredProducts
                      .length,

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                childAspectRatio:
                    2.0,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),

              itemBuilder:
                  (context, index) {

                final product =
                    filteredProducts[
                        index];

                return ProductCard(
                  product: product,

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailScreen(
                          product:
                              product,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}