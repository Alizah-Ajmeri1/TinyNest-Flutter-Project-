import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:miniproject/Controllers/ProductController.dart';
class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});
  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}
class _ProductListScreenState extends State<ProductListScreen> {
  ProductController controller = Get.put(ProductController());
  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);
  TextEditingController searchController = TextEditingController();
  bool isGrid = false;
  String selectedCategory = "All";
  @override
  void initState() {
    super.initState();
    controller.FetchCategories();
    controller.FetchProduct();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: primaryPink,
        centerTitle: true,
        title: const Text(
          "Product List",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        iconTheme: IconThemeData(color: primaryPink),

        actions: [
          IconButton(
            icon: Icon(isGrid ? Icons.list : Icons.grid_view_rounded),

            onPressed: () {
              setState(() {
                isGrid = !isGrid;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // ================= SEARCH =================
          Padding(
            padding: const EdgeInsets.all(12),

            child: TextField(
              controller: searchController,

              onChanged: (_) => setState(() {}),

              decoration: InputDecoration(
                hintText: "Search products...",

                prefixIcon: const Icon(Icons.search),

                filled: true,

                fillColor: Colors.white,

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),

                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // ================= CATEGORY =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),

            child: Obx(() {
              return DropdownButtonFormField(
                value: selectedCategory,

                decoration: InputDecoration(
                  filled: true,

                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),

                    borderSide: BorderSide.none,
                  ),
                ),

                items: [
                  const DropdownMenuItem(
                    value: "All",

                    child: Text("All Categories"),
                  ),

                  ...controller.categoryMap.entries.map((e) {
                    return DropdownMenuItem(value: e.key, child: Text(e.value));
                  }),
                ],

                onChanged: (val) {
                  setState(() {
                    selectedCategory = val.toString();
                  });
                },
              );
            }),
          ),

          const SizedBox(height: 10),

          // ================= PRODUCTS =================
          Expanded(
            child: Obx(() {
              var filtered = controller.productList.where((p) {
                final matchSearch = p.prodName.toLowerCase().contains(
                  searchController.text.toLowerCase(),
                );

                final matchCategory = selectedCategory == "All"
                    ? true
                    : p.categoryId == selectedCategory;

                return matchSearch && matchCategory;
              }).toList();

              if (filtered.isEmpty) {
                return const Center(child: Text("No Products Found"));
              }

              return isGrid
                  ? GridView.builder(
                      padding: const EdgeInsets.all(12),

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,

                            crossAxisSpacing: 12,

                            mainAxisSpacing: 12,

                            childAspectRatio: 0.60,
                          ),

                      itemCount: filtered.length,

                      itemBuilder: (_, i) {
                        return productCard(filtered[i]);
                      },
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),

                      itemCount: filtered.length,

                      itemBuilder: (_, i) {
                        return productTile(filtered[i]);
                      },
                    );
            }),
          ),
        ],
      ),
    );
  }

  // ================= LIST TILE =================

  Widget productTile(product) {
    double price = product.prodPrice;

    double discount = product.discount ?? 0;

    bool hasDiscount = discount > 0;

    double finalPrice = hasDiscount ? price - (price * discount / 100) : price;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),

        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),

      child: Padding(
        padding: const EdgeInsets.all(10),

        child: Row(
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(14),

              child: Image.memory(
                base64Decode(product.prodImage),

                width: 90,
                height: 90,

                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 12),

            // DETAILS
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    product.prodName,
                    maxLines: 2,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,

                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    product.prodDescription ?? "",

                    maxLines: 2,

                    overflow: TextOverflow.ellipsis,

                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    controller.categoryMap[product.categoryId] ?? "",

                    style: TextStyle(
                      color: primaryPink,

                      fontSize: 12,

                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      if (hasDiscount)
                        Text(
                          "Rs ${price.toStringAsFixed(0)}",

                          style: const TextStyle(
                            decoration: TextDecoration.lineThrough,
                             fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),

                      const SizedBox(width: 6),

                      Text(
                        "Rs ${finalPrice.toStringAsFixed(0)}",

                        style: TextStyle(
                          color: primaryPink,

                          fontWeight: FontWeight.bold,

                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                     

                      Text(
                        "Stock: ${product.stock ?? 0}",

                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            actionButtons(product),
          ],
        ),
      ),
    );
  }

  // ================= GRID CARD =================

  Widget productCard(product) {
    double price = product.prodPrice;

    double discount = product.discount ?? 0;

    bool hasDiscount = discount > 0;

    double finalPrice = hasDiscount ? price - (price * discount / 100) : price;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // IMAGE
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),

                  child: Image.memory(
                    base64Decode(product.prodImage),

                    width: double.infinity,

                    fit: BoxFit.cover,
                  ),
                ),

                if (hasDiscount)
                  Positioned(
                    top: 10,
                    left: 10,

                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),

                      decoration: BoxDecoration(
                        color: Colors.red,

                        borderRadius: BorderRadius.circular(8),
                      ),

                      child: Text(
                        "-${discount.toStringAsFixed(0)}%",

                        style: const TextStyle(
                          color: Colors.white,

                          fontSize: 11,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // DETAILS
          Padding(
            padding: const EdgeInsets.all(10),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  product.prodName,

                  maxLines: 1,

                  overflow: TextOverflow.ellipsis,

                  style: const TextStyle(
                    fontWeight: FontWeight.bold,

                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  product.prodDescription ?? "",

                  maxLines: 2,

                  overflow: TextOverflow.ellipsis,

                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),

                const SizedBox(height: 6),

                Text(
                  controller.categoryMap[product.categoryId] ?? "",

                  style: TextStyle(
                    color: primaryPink,

                    fontWeight: FontWeight.w600,

                    fontSize: 12,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    if (hasDiscount)
                      Text(
                        "Rs ${price.toStringAsFixed(0)}",

                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,

                          color: Colors.grey,

                          fontSize: 11,
                        ),
                      ),

                    const SizedBox(width: 5),

                    Text(
                      "Rs ${finalPrice.toStringAsFixed(0)}",

                      style: TextStyle(
                        color: primaryPink,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.orange, size: 15),

                    Text(" ${product.rating ?? 0}"),

                    const Spacer(),

                    Text(
                      "${product.stock ?? 0} left",

                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ),

                const SizedBox(height: 6),

                actionButtons(product),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= ACTION BUTTONS =================

  Widget actionButtons(product) {
    return Row(
      mainAxisSize: MainAxisSize.min,

      children: [
        IconButton(
          icon: const Icon(Icons.edit, color: Colors.blue),
          onPressed: () => showEditDialog(product),
        ),

        IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),

          onPressed: () {
            controller.deleteProduct(product.prodId);
          },
        ),
      ],
    );
  }

  // ================= EDIT DIALOG =================

  void showEditDialog(product) {
    TextEditingController name = TextEditingController(text: product.prodName);

    TextEditingController prodDescription = TextEditingController(
      text: product.prodDescription ?? "",
    );

    TextEditingController price = TextEditingController(
      text: product.prodPrice.toString(),
    );

    TextEditingController discount = TextEditingController(
      text: (product.discount ?? 0).toString(),
    );

    TextEditingController material = TextEditingController(
      text: product.material ?? "",
    );

    TextEditingController ageGroup = TextEditingController(
      text: product.ageGroup ?? "",
    );

    TextEditingController washable = TextEditingController(
      text: product.washable ?? "",
    );

    TextEditingController skinFriendly = TextEditingController(
      text: product.skinFriendly ?? "",
    );

    TextEditingController deliveryDays = TextEditingController(
      text: product.deliveryDays ?? "",
    );

    TextEditingController stock = TextEditingController(
      text: (product.stock ?? 0).toString(),
    );

    TextEditingController rating = TextEditingController(
      text: (product.rating ?? 0).toString(),
    );

    TextEditingController reviewCount = TextEditingController(
      text: (product.reviewCount ?? 0).toString(),
    );

    String selectedCategory = product.categoryId;

    Uint8List? newImage;

    Get.bottomSheet(
      StatefulBuilder(
        builder: (context, setState) {
          return Container(
            height: MediaQuery.of(context).size.height * 0.9,

            padding: const EdgeInsets.all(16),

            decoration: const BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),

            child: SingleChildScrollView(
              child: Column(
                children: [
                  const Text(
                    "Edit Product",

                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 20),

                  // IMAGE
                  GestureDetector(
                    onTap: () async {
                      final picker = ImagePicker();

                      final XFile? img = await picker.pickImage(
                        source: ImageSource.gallery,
                      );

                      if (img != null) {
                        final bytes = await img.readAsBytes();

                        setState(() {
                          newImage = bytes;
                        });
                      }
                    },

                    child: Container(
                      height: 160,
                      width: double.infinity,

                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),

                        image: DecorationImage(
                          image: newImage != null
                              ? MemoryImage(newImage!)
                              : MemoryImage(base64Decode(product.prodImage)),

                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  buildField(name, "Product Name"),

                  buildField(prodDescription, "Description", maxLines: 3),

                  Row(
                    children: [
                      Expanded(child: buildField(price, "Price")),

                      const SizedBox(width: 10),

                      Expanded(child: buildField(discount, "Discount %")),
                    ],
                  ),

                  buildField(material, "Material"),

                  buildField(ageGroup, "Age Group"),

                  buildField(washable, "Washable"),

                  buildField(skinFriendly, "Skin Friendly"),

                  Row(
                    children: [
                      Expanded(
                        child: buildField(deliveryDays, "Delivery Days"),
                      ),

                      const SizedBox(width: 10),

                      Expanded(child: buildField(stock, "Stock")),
                    ],
                  ),

                  Row(
                    children: [
                      Expanded(child: buildField(rating, "Rating")),

                      const SizedBox(width: 10),

                      Expanded(child: buildField(reviewCount, "Reviews")),
                    ],
                  ),

                  const SizedBox(height: 12),

                  Obx(() {
                    return DropdownButtonFormField(
                      value:
                          controller.categoryMap.containsKey(selectedCategory)
                          ? selectedCategory
                          : null,

                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: "Category",
                      ),
                      items: controller.categoryMap.entries.map((e) {
                        return DropdownMenuItem(
                          value: e.key,
                          child: Text(e.value),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedCategory = val.toString();
                        });
                      },
                    );
                  }),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryPink,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                      onPressed: () async {
                        await controller.updateProduct(
                          id: product.prodId,
                          name: name.text.trim(),
                          price: price.text.trim(),
                          prodDescription: prodDescription.text.trim(),
                          discount: discount.text.trim(),
                          material: material.text.trim(),
                          ageGroup: ageGroup.text.trim(),
                          washable: washable.text.trim(),
                          skinFriendly: skinFriendly.text.trim(),
                          deliveryDays: deliveryDays.text.trim(),
                          stock: stock.text.trim(),
                          brand: product.brand ?? "",
                          deliveryCharges:
                              product.deliveryCharges?.toString() ?? "0",
                          deliveryType: product.deliveryType ?? "Standard",
                          isFeatured: product.isFeatured ?? false,
                          isAvailable: product.isAvailable ?? true,
                          rating: rating.text.trim(),
                          reviewCount: reviewCount.text.trim(),
                          newImage: newImage,
                        );
                        await controller.firestore
                            .collection("products")
                            .doc(product.prodId)
                            .update({"categoryId": selectedCategory});
                        Get.back();
                      },
                      child: const Text(
                        "Update Product",
                        style: TextStyle(
                          color: Colors.white,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

  // ================= COMMON FIELD =================

  Widget buildField(
    TextEditingController controllerText,
    String label, {
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controllerText,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}
