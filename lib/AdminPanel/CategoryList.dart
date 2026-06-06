import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:miniproject/Controllers/CategoryController.dart';
class CategoryListScreen extends StatefulWidget {
  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}
class _CategoryListScreenState extends State<CategoryListScreen> {
  CategoryController controller = Get.put(CategoryController());
  final Color primaryPink = Color.fromARGB(255, 243, 92, 130);
  TextEditingController searchController = TextEditingController();
  bool isGrid = true;
  @override
  void initState() {
    super.initState();
    controller.FetchCategory();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: primaryPink,
        centerTitle: true,
        title: const Text(
          "Category List",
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
          // 🔍 SEARCH
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: "Search category...",
                prefixIcon: Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // 📦 DATA
          Expanded(
            child: Obx(() {
              var filtered = controller.CategoryList.where((c) {
                return c.catgName.toLowerCase().contains(
                  searchController.text.toLowerCase(),
                );
              }).toList();

              if (filtered.isEmpty) {
                return Center(child: Text("No Categories Found"));
              }

              return isGrid
                  ? GridView.builder(
                      padding: EdgeInsets.all(12),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.9,
                      ),
                      itemCount: filtered.length,
                      itemBuilder: (_, i) {
                        var cat = filtered[i];
                        return categoryCard(cat);
                      },
                    )
                  : ListView.builder(
                      padding: EdgeInsets.all(12),
                      itemCount: filtered.length,
                      itemBuilder: (_, i) {
                        var cat = filtered[i];
                        return categoryTile(cat);
                      },
                    );
            }),
          ),
        ],
      ),
    );
  }

  // ================= LIST TILE =================
  Widget categoryTile(cat) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: cat.catgImage.isNotEmpty
              ? Image.memory(
                  base64Decode(cat.catgImage),
                  width: 55,
                  height: 55,
                  fit: BoxFit.cover,
                )
              : Container(
                  width: 55,
                  height: 55,
                  color: Colors.grey[200],
                  child: Icon(Icons.image),
                ),
        ),
        title: Text(cat.catgName),
        subtitle: Text(
          "Section: ${cat.section}",
          style: TextStyle(fontSize: 12),
        ),
        trailing: actionButtons(cat),
      ),
    );
  }

  // ================= GRID CARD =================
  Widget categoryCard(cat) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
      ),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
              child: cat.catgImage.isNotEmpty
                  ? Image.memory(
                      base64Decode(cat.catgImage),
                      fit: BoxFit.cover,
                      width: double.infinity,
                    )
                  : Container(
                      color: Colors.grey[200],
                      child: Icon(Icons.image, size: 40),
                    ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                Text(
                  cat.catgName,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),

                // 🔥 SECTION LABEL
                Text(
                  cat.section,
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),

                SizedBox(height: 5),

                actionButtons(cat),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= ACTION BUTTONS =================
  Widget actionButtons(cat) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(Icons.edit, color: Colors.blue),
          onPressed: () => showEditDialog(cat),
        ),
        IconButton(
          icon: Icon(Icons.delete, color: Colors.red),
          onPressed: () => controller.deleteCategory(cat.catgId),
        ),
      ],
    );
  }

  // ================= EDIT DIALOG =================
  void showEditDialog(cat) {
    TextEditingController name = TextEditingController(text: cat.catgName);

    Uint8List? newImage;
    String selectedSection = cat.section;

    final ImagePicker picker = ImagePicker();

    List<String> sections = ["baby", "kidsFashion", "footwear", "toys"];

    Get.bottomSheet(
      StatefulBuilder(
        builder: (context, setState) {
          return Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Edit Category",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 15),

                  // IMAGE
                  GestureDetector(
                    onTap: () async {
                      final XFile? picked = await picker.pickImage(
                        source: ImageSource.gallery,
                      );

                      if (picked != null) {
                        newImage = await picked.readAsBytes();
                        setState(() {});
                      }
                    },
                    child: Container(
                      height: 120,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.grey[200],
                      ),
                      child: newImage != null
                          ? Image.memory(newImage!, fit: BoxFit.cover)
                          : (cat.catgImage.isNotEmpty
                                ? Image.memory(
                                    base64Decode(cat.catgImage),
                                    fit: BoxFit.cover,
                                  )
                                : Icon(Icons.image)),
                    ),
                  ),

                  SizedBox(height: 15),

                  TextField(
                    controller: name,
                    decoration: InputDecoration(labelText: "Category Name"),
                  ),

                  SizedBox(height: 10),

                  // 🔥 SECTION DROPDOWN
                  DropdownButtonFormField(
                    value: selectedSection,
                    items: sections.map((e) {
                      return DropdownMenuItem(value: e, child: Text(e));
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        selectedSection = val.toString();
                      });
                    },
                  ),

                  SizedBox(height: 15),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryPink,
                      minimumSize: Size(double.infinity, 50),
                    ),
                    onPressed: () {
                      controller.updateCategory(
                        cat.catgId,
                        name.text,
                        newImage,
                        selectedSection,
                      );
                      Get.back();
                    },
                    child: Text("Update"),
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
