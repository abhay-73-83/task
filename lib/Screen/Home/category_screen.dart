import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:task/api_data.dart';
import 'package:task/api_service.dart' as api;

import '../../widget/master_widgets.dart';

class CategoryBody extends StatefulWidget {
  final VoidCallback onAdd;
  final Function(String, String, String) onOpen;

  const CategoryBody({super.key, required this.onAdd, required this.onOpen});

  @override
  State<CategoryBody> createState() => _CategoryBodyState();
}

class _CategoryBodyState extends State<CategoryBody> {
  final categories = <Map<String, String>>[];
  bool isLoading = false;
  String message = '';

  @override
  void initState() {
    super.initState();
    getCategoryApi();
  }

  Future<void> getCategoryApi() async {
    if (orgId.isEmpty || userId.isEmpty) {
      await loadLoginData();
    }

    if (!mounted) return;

    if (orgId.isEmpty || userId.isEmpty) {
      setState(() {
        message = 'Please login again';
      });
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final data = await api.getCategoryApi();

      if (data['statuscode'] == '1') {
        final list = data['data']['CategoryList'] as List;
        categories.clear();

        for (var item in list) {
          final id = item['id'] ?? '';
          final name = item['categoryname'] ?? '';

          categories.add({
            'id': id,
            'name': name,
            'oldeditdata': jsonEncode({'id': id, 'categoryname': name}),
          });
        }
        message = '';
      } else {
        categories.clear();
        message = data['message'] ?? 'No category found';
      }
    } catch (e) {
      categories.clear();
      message = 'Category API failed';
    }

    if (!mounted) return;
    setState(() {
      isLoading = false;
    });
  }

  Future<void> deleteCategoryApi(int index) async {
    final id = categories[index]['id'] ?? '';

    if (id.isEmpty) {
      return;
    }

    try {
      final data = await api.deleteCategoryApi(id);

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(data['message'] ?? 'Done')));

      if (data['statuscode'] == '1') {
        setState(() {
          categories.removeAt(index);
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Category delete failed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          appHeader('Category Master', onBack: () {}),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: searchAddRow(widget.onAdd),
          ),
          const SizedBox(height: 16),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.only(top: 30),
              child: CircularProgressIndicator(color: appBlue),
            )
          else if (message.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Text(message, style: const TextStyle(color: Colors.white)),
            )
          else
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return listCard(
                    onTap: () => widget.onOpen(
                      categories[index]['id'] ?? '',
                      categories[index]['name'] ?? '',
                      categories[index]['oldeditdata'] ?? '',
                    ),
                    child: Row(
                      children: [
                        const Text(
                          'Category',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            categories[index]['name'] ?? '',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            deleteDialog(context, () {
                              deleteCategoryApi(index);
                            });
                          },
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.redAccent,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class CategoryDetailScreen extends StatefulWidget {
  final String categoryId;
  final String categoryName;
  final String oldEditData;
  final bool isAdd;
  final VoidCallback onBack;

  const CategoryDetailScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
    required this.oldEditData,
    required this.isAdd,
    required this.onBack,
  });

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  final categoryController = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    categoryController.text = widget.categoryName;
  }

  @override
  void dispose() {
    categoryController.dispose();
    super.dispose();
  }

  Future<void> addCategoryApi() async {
    if (categoryController.text.isEmpty) {
      showMessage('Please enter category name');
      return;
    }

    if (orgId.isEmpty || userId.isEmpty) {
      await loadLoginData();
    }

    if (!mounted) return;

    setState(() {
      isLoading = true;
    });

    try {
      final data = await api.addCategoryApi(categoryController.text);

      if (!mounted) return;

      showMessage(data['message'] ?? 'Done');

      if (data['statuscode'] == '1') {
        widget.onBack();
      }
    } catch (e) {
      if (!mounted) return;
      showMessage('Category add failed');
    }

    if (!mounted) return;
    setState(() {
      isLoading = false;
    });
  }

  Future<void> editCategoryApi() async {
    if (categoryController.text.isEmpty) {
      showMessage('Please enter category name');
      return;
    }

    if (widget.categoryId.isEmpty) {
      showMessage('Category id not found');
      return;
    }

    if (orgId.isEmpty || userId.isEmpty) {
      await loadLoginData();
    }

    if (!mounted) return;

    setState(() {
      isLoading = true;
    });

    try {
      final data = await api.editCategoryApi(
        id: widget.categoryId,
        categoryName: categoryController.text,
        oldEditData: widget.oldEditData,
      );

      if (!mounted) return;

      showMessage(data['message'] ?? 'Done');

      if (data['statuscode'] == '1') {
        widget.onBack();
      }
    } catch (e) {
      if (!mounted) return;
      showMessage('Category edit failed');
    }

    if (!mounted) return;
    setState(() {
      isLoading = false;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            appHeader('Category Master', onBack: widget.onBack),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: sectionTitle(Icons.apps, 'Basic information'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  fieldLabel('Category Name', requiredField: true),
                  textBox('Category Name', controller: categoryController),
                  const SizedBox(height: 16),
                  actionButton(
                    isLoading
                        ? 'Please wait'
                        : widget.isAdd
                        ? 'Save'
                        : 'Edit',
                    onTap: isLoading
                        ? null
                        : widget.isAdd
                        ? addCategoryApi
                        : editCategoryApi,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
