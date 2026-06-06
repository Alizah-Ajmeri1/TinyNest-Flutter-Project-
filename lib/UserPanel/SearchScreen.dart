import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../Controllers/ProductController.dart';
import 'ProductDetailScreen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final ProductController productController = Get.find();

  final TextEditingController searchController =
      TextEditingController();

  List filteredProducts = [];

  final Color primaryPink =
      const Color.fromARGB(255, 243, 92, 130);

  @override
  void initState() {
    super.initState();

    filteredProducts =
        productController.productList;
  }

  void searchProduct(String value) {
    setState(() {
      filteredProducts =
          productController.productList.where((product) {
        return product.prodName
            .toString()
            .toLowerCase()
            .contains(value.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),

      appBar: AppBar(
        
        backgroundColor: Colors.white,
        elevation: 0,

        iconTheme: IconThemeData(
          color: primaryPink,
        ),

        title: Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 20),
          child: Container(
            height: 50,
          
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
          
              borderRadius:
                  BorderRadius.circular(15),
            ),
          
            child: TextField(
              controller: searchController,
          
              autofocus: true,
          
              onChanged: searchProduct,
          
              decoration: InputDecoration(
                border: InputBorder.none,
          
                hintText: "Search products...",
          
                prefixIcon: Icon(
                  Icons.search,
                  color: primaryPink,
                ),
              ),
            ),
          ),
        ),
      ),

      body: filteredProducts.isEmpty
          ? const Center(
              child: Text("No Products Found"),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),

              itemCount: filteredProducts.length,

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),

              itemBuilder: (_, index) {
                var product =
                    filteredProducts[index];

                return GestureDetector(
                  onTap: () {
                    Get.to(
                      () => ProductDetailScreen(
                        product: product,
                        categoryName: "Category",
                      ),
                    );
                  },

                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius:
                          BorderRadius.circular(18),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.05),

                          blurRadius: 8,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius:
                                const BorderRadius.vertical(
                              top: Radius.circular(18),
                            ),

                            child: Image.memory(
                              base64Decode(
                                product.prodImage,
                              ),

                              width: double.infinity,

                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        Padding(
                          padding:
                              const EdgeInsets.all(10),

                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,

                            children: [
                              Text(
                                product.prodName,

                                maxLines: 1,

                                overflow:
                                    TextOverflow.ellipsis,

                                style: const TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                "Rs ${product.prodPrice}",

                                style: TextStyle(
                                  color: primaryPink,

                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}