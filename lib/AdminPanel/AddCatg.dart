import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:miniproject/Controllers/CategoryController.dart';
class AddCategory extends StatefulWidget {
  @override
  State<AddCategory> createState() => _AddCategoryState();
}
class _AddCategoryState extends State<AddCategory> {
  final _formkey = GlobalKey<FormState>();
  TextEditingController CatgName = TextEditingController();
  CategoryController categoryController = Get.put(CategoryController());
  final ImagePicker picker = ImagePicker();
  Uint8List? imageBytes;
  String? selectedSection; // 🔥 NEW
  final Color primaryPink = Color.fromARGB(255, 243, 92, 130);
  List<String> sections = [
    "baby",
    "kidsFashion",
    "footwear",
    "toys",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfffafafa),
      appBar: AppBar(
        title: Text("Add Category"),
        backgroundColor: Colors.white,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: primaryPink,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
        iconTheme: IconThemeData(color: primaryPink),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formkey,
          child: Column(
            children: [

              // IMAGE
              GestureDetector(
                onTap: () async {
                  final XFile? picked =
                      await picker.pickImage(source: ImageSource.gallery);

                  if (picked != null) {
                    imageBytes = await picked.readAsBytes();
                    setState(() {});
                  }
                },
                child: Container(
                  height: 140,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 6)
                    ],
                  ),
                  child: imageBytes == null
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_a_photo, color: primaryPink),
                            SizedBox(height: 5),
                            Text("Select Image"),
                          ],
                        )
                      : ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.memory(imageBytes!, fit: BoxFit.cover),
                        ),
                ),
              ),

              SizedBox(height: 20),

              // NAME
              TextFormField(
                controller: CatgName,
                decoration: InputDecoration(
                  hintText: "Category Name",
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) =>
                    value!.isEmpty ? "Enter name" : null,
              ),

              SizedBox(height: 15),

              // 🔥 SECTION DROPDOWN
              DropdownButtonFormField(
                value: selectedSection,
                hint: Text("Select Section"),
                items: sections.map((e) {
                  return DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  );
                }).toList(),
                onChanged: (val) {
                  setState(() {
                    selectedSection = val.toString();
                  });
                },
              ),

              SizedBox(height: 20),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryPink,
                  minimumSize: Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () {
                  if (_formkey.currentState!.validate()) {

                    if (imageBytes == null) {
                      Get.snackbar("Error", "Select Image");
                      return;
                    }

                    if (selectedSection == null) {
                      Get.snackbar("Error", "Select Section");
                      return;
                    }

                    categoryController.AddCategory(
                      CatgName.text.trim(),
                      imageBytes!,
                      selectedSection!, // 🔥
                    );

                    Get.back();
                  }
                },
                child: Text("Add Category"),
              )
            ],
          ),
        ),
      ),
    );
  }
}