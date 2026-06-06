import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:miniproject/Controllers/CategoryController.dart';
import 'package:miniproject/Controllers/ProductController.dart';
class AddProduct extends StatefulWidget {
  const AddProduct({super.key});
  @override
  State<AddProduct> createState() => _AddProductState();
}
class _AddProductState extends State<AddProduct> {
  final _formkey = GlobalKey<FormState>();
  // ================= BASIC =================
  TextEditingController ProdName = TextEditingController();
  TextEditingController ProdPrice = TextEditingController();
  TextEditingController prodDescription = TextEditingController();
  TextEditingController discountController = TextEditingController();
  // ================= EXTRA =================
  TextEditingController stockController = TextEditingController();
  TextEditingController brandController = TextEditingController();
  TextEditingController deliveryController = TextEditingController();
  TextEditingController materialController = TextEditingController();
  TextEditingController ageGroupController = TextEditingController();
  TextEditingController washableController = TextEditingController();
  TextEditingController skinFriendlyController = TextEditingController();
  TextEditingController deliveryDaysController = TextEditingController();
  TextEditingController ratingController = TextEditingController();
  TextEditingController reviewController = TextEditingController();
  // ================= CATEGORY =================
  String? selectCategory;
  // ================= DELIVERY =================
  String deliveryType = "Free Delivery";
  // ================= STATUS =================
  bool isFeatured = false;
  bool isAvailable = true;
  // ================= IMAGE =================

  final ImagePicker imagePicker = ImagePicker();

  Uint8List? imageBytes;

  // ================= CONTROLLERS =================

  ProductController productController = Get.put(ProductController());

  CategoryController categoryController = Get.put(CategoryController());

  final Color primaryPink = const Color.fromARGB(255, 243, 92, 130);

  @override
  void initState() {
    super.initState();

    categoryController.FetchCategory();
  }

  // ================= PICK IMAGE =================

  Future<void> pickImage() async {
    final XFile? image = await imagePicker.pickImage(
      source: ImageSource.gallery,
    );

    if (image != null) {
      final bytes = await image.readAsBytes();

      setState(() {
        imageBytes = bytes;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      appBar: AppBar(
        elevation: 0,

        backgroundColor: Colors.white,

        centerTitle: true,

        iconTheme: IconThemeData(color: primaryPink),

        title: Text(
          "Add Product",

          style: TextStyle(
            color: primaryPink,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Form(
          key: _formkey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // ================= IMAGE =================
              GestureDetector(
                onTap: pickImage,

                child: Container(
                  height: 220,

                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(24),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),

                        blurRadius: 10,

                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),

                  child: imageBytes == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,

                          children: [
                            Container(
                              padding: const EdgeInsets.all(18),

                              decoration: BoxDecoration(
                                color: primaryPink.withOpacity(0.1),

                                shape: BoxShape.circle,
                              ),

                              child: Icon(
                                Icons.cloud_upload_rounded,

                                color: primaryPink,

                                size: 38,
                              ),
                            ),

                            const SizedBox(height: 15),

                            Text(
                              "Upload Product Image",

                              style: TextStyle(
                                fontWeight: FontWeight.bold,

                                color: Colors.grey.shade800,

                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              "Tap to choose image",

                              style: TextStyle(color: Colors.grey.shade500),
                            ),
                          ],
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(24),

                          child: Image.memory(imageBytes!, fit: BoxFit.cover),
                        ),
                ),
              ),

              const SizedBox(height: 22),

              // ================= PRODUCT INFO =================
              buildSectionTitle("Product Information"),

              const SizedBox(height: 14),

              customField(
                controller: ProdName,

                hint: "Product Name",

                icon: Icons.shopping_bag_outlined,

                validator: (v) => v!.isEmpty ? "Enter product name" : null,
              ),

              const SizedBox(height: 14),

              customField(
                controller: prodDescription,

                hint: "Product Description",

                icon: Icons.description_outlined,

                maxLines: 4,

                validator: (v) => v!.isEmpty ? "Enter description" : null,
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: customField(
                      controller: ProdPrice,

                      hint: "Price",

                      icon: Icons.currency_rupee,

                      keyboard: TextInputType.number,

                      validator: (v) => v!.isEmpty ? "Enter price" : null,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: customField(
                      controller: discountController,

                      hint: "Discount %",

                      icon: Icons.discount_outlined,

                      keyboard: TextInputType.number,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: customField(
                      controller: stockController,

                      hint: "Stock",

                      icon: Icons.inventory_2_outlined,

                      keyboard: TextInputType.number,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: customField(
                      controller: brandController,

                      hint: "Brand",

                      icon: Icons.branding_watermark_outlined,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              customField(
                controller: materialController,

                hint: "Material",

                icon: Icons.category_outlined,
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: customField(
                      controller: ageGroupController,

                      hint: "Age Group",

                      icon: Icons.child_care,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: customField(
                      controller: washableController,

                      hint: "Washable",

                      icon: Icons.water_drop_outlined,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              customField(
                controller: skinFriendlyController,

                hint: "Skin Friendly",

                icon: Icons.health_and_safety_outlined,
              ),

              const SizedBox(height: 20),

              // ================= CATEGORY =================
              buildSectionTitle("Category"),

              const SizedBox(height: 12),

              Obx(() {
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: DropdownButtonFormField(
                    value: selectCategory,

                    decoration: const InputDecoration(border: InputBorder.none),

                    hint: const Text("Select Category"),

                    items: categoryController.CategoryList.map((cat) {
                      return DropdownMenuItem(
                        value: cat.catgId,

                        child: Text(cat.catgName),
                      );
                    }).toList(),

                    onChanged: (val) {
                      setState(() {
                        selectCategory = val.toString();
                      });
                    },
                  ),
                );
              }),

              const SizedBox(height: 20),

              // ================= DELIVERY =================
              buildSectionTitle("Delivery"),

              const SizedBox(height: 12),

              customField(
                controller: deliveryController,

                hint: "Delivery Charges",

                icon: Icons.delivery_dining_outlined,

                keyboard: TextInputType.number,
              ),

              const SizedBox(height: 14),

              customField(
                controller: deliveryDaysController,

                hint: "Delivery Days",

                icon: Icons.access_time,
              ),

              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(18),
                ),

                child: DropdownButtonFormField(
                  value: deliveryType,

                  decoration: const InputDecoration(border: InputBorder.none),

                  items: const [
                    DropdownMenuItem(
                      value: "Free Delivery",

                      child: Text("Free Delivery"),
                    ),

                    DropdownMenuItem(
                      value: "Standard Delivery",

                      child: Text("Standard Delivery"),
                    ),

                    DropdownMenuItem(
                      value: "Express Delivery",

                      child: Text("Express Delivery"),
                    ),
                  ],

                  onChanged: (val) {
                    setState(() {
                      deliveryType = val.toString();
                    });
                  },
                ),
              ),

              const SizedBox(height: 20),

              // ================= SETTINGS =================
              buildSectionTitle("Settings"),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  children: [
                    SwitchListTile(
                      value: isFeatured,

                      activeColor: primaryPink,

                      contentPadding: EdgeInsets.zero,

                      title: const Text("Featured Product"),

                      subtitle: const Text("Show product in featured section"),

                      onChanged: (v) {
                        setState(() {
                          isFeatured = v;
                        });
                      },
                    ),

                    const Divider(),

                    SwitchListTile(
                      value: isAvailable,

                      activeColor: primaryPink,

                      contentPadding: EdgeInsets.zero,

                      title: const Text("Available in Stock"),

                      subtitle: const Text("Users can purchase this product"),

                      onChanged: (v) {
                        setState(() {
                          isAvailable = v;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // ================= BUTTON =================
              SizedBox(
                width: double.infinity,

                height: 58,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPink,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: () async {
                    if (_formkey.currentState!.validate()) {
                      if (imageBytes == null) {
                        Get.snackbar("Error", "Please select image");

                        return;
                      }

                      if (selectCategory == null) {
                        Get.snackbar("Error", "Please select category");

                        return;
                      }

                      await productController.AddProduct(
                        ProductName: ProdName.text.trim(),

                        ProductPrice: ProdPrice.text.trim(),

                        ProductImage: imageBytes!,

                        prodDescription: prodDescription.text.trim(),

                        CategoryId: selectCategory!,

                        discount: discountController.text.trim(),

                        stock: stockController.text.trim(),

                        material: materialController.text.trim(),

                        ageGroup: ageGroupController.text.trim(),

                        washable: washableController.text.trim(),

                        skinFriendly: skinFriendlyController.text.trim(),

                        deliveryDays: deliveryDaysController.text.trim(),

                        rating: ratingController.text.trim(),

                        reviewCount: reviewController.text.trim(),

                        // 🔥 NEW
                        brand: brandController.text.trim(),

                        deliveryCharges: deliveryController.text.trim(),

                        deliveryType: deliveryType,

                        isFeatured: isFeatured,

                        isAvailable: isAvailable,
                      );

                      // CLEAR

                      ProdName.clear();

                      ProdPrice.clear();

                      prodDescription.clear();

                      discountController.clear();

                      stockController.clear();

                      brandController.clear();

                      deliveryController.clear();

                      materialController.clear();

                      ageGroupController.clear();

                      washableController.clear();

                      skinFriendlyController.clear();

                      deliveryDaysController.clear();

                      ratingController.clear();

                      reviewController.clear();

                      setState(() {
                        imageBytes = null;

                        selectCategory = null;

                        isFeatured = false;

                        isAvailable = true;

                        deliveryType = "Free Delivery";
                      });
                    }
                  },

                  child: const Text(
                    "Add Product",

                    style: TextStyle(
                      fontSize: 17,

                      fontWeight: FontWeight.bold,

                      color: Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // ================= CUSTOM FIELD =================

  Widget customField({
    required TextEditingController controller,

    required String hint,

    required IconData icon,

    int maxLines = 1,

    TextInputType keyboard = TextInputType.text,

    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,

      maxLines: maxLines,

      keyboardType: keyboard,

      validator: validator,

      decoration: InputDecoration(
        hintText: hint,

        prefixIcon: Icon(icon, color: primaryPink),

        filled: true,

        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          vertical: 18,
          horizontal: 16,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),

          borderSide: BorderSide(color: primaryPink, width: 1.5),
        ),
      ),
    );
  }

  // ================= SECTION TITLE =================

  Widget buildSectionTitle(String title) {
    return Text(
      title,

      style: TextStyle(
        fontWeight: FontWeight.bold,

        fontSize: 18,

        color: Colors.grey.shade800,
      ),
    );
  }
}
