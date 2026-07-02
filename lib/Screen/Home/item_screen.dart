import 'package:flutter/material.dart';

import '../../widget/master_widgets.dart';

class ItemScreen extends StatefulWidget {
  final VoidCallback onAdd;
  final Function(String) onOpen;

  const ItemScreen({super.key, required this.onAdd, required this.onOpen});

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  final items = List<String>.filled(8, 'OPPO A17 PRO');

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          appHeader('Item Master', onBack: () {}),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: searchAddRow(widget.onAdd),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return listCard(
                  onTap: () => widget.onOpen(items[index]),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              items[index],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'HSN:848485',
                              style: TextStyle(
                                color: greyText,
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          deleteDialog(context, () {
                            setState(() {
                              items.removeAt(index);
                            });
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

class ItemDetailScreen extends StatelessWidget {
  final String itemName;
  final bool isAdd;
  final VoidCallback onBack;

  const ItemDetailScreen({
    super.key,
    required this.itemName,
    required this.isAdd,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            appHeader('Item Master', onBack: onBack),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: sectionTitle(Icons.apps, 'Basic information'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  fieldBlock(
                    'Category',
                    'Select category.....',
                    dropdown: true,
                  ),
                  fieldBlock('Item Name', itemName, requiredField: true),
                  fieldBlock('Unit Code', 'PIECES-PCS', dropdown: true),
                  twoFields(
                    fieldBlock('Sales Rate', '0.00', requiredField: true),
                    fieldBlock(
                      'Purchase Rate',
                      '0.00',
                      requiredField: true,
                      dropdown: true,
                    ),
                  ),
                  fieldBlock(
                    'Tax Name',
                    '0% GST',
                    requiredField: true,
                    dropdown: true,
                  ),
                  twoFields(
                    fieldBlock('Cess %', '0.00', requiredField: true),
                    fieldBlock('HSN Code', '848485'),
                  ),
                  fieldBlock(
                    'Maintain Stock',
                    'Yes',
                    requiredField: true,
                    dropdown: true,
                  ),
                  fieldBlock(
                    'Sales A/C',
                    'Sales A/C',
                    requiredField: true,
                    dropdown: true,
                  ),
                  fieldBlock(
                    'Purchase A/C',
                    'Purchase A/C',
                    requiredField: true,
                    dropdown: true,
                  ),
                  actionButton(isAdd ? 'Save' : 'Edit', onTap: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
