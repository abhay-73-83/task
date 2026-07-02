import 'package:flutter/material.dart';

import '../../widget/master_widgets.dart';

class PartyScreen extends StatefulWidget {
  final VoidCallback onAdd;
  final Function(String) onOpen;

  const PartyScreen({super.key, required this.onAdd, required this.onOpen});

  @override
  State<PartyScreen> createState() => _PartyScreenState();
}

class _PartyScreenState extends State<PartyScreen> {
  final parties = List<String>.filled(8, 'MULTIPLE SHIPPING PARTY');

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          appHeader('Party Master', onBack: () {}),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: searchAddRow(widget.onAdd),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: parties.length,
              itemBuilder: (context, index) {
                return listCard(
                  onTap: () => widget.onOpen(parties[index]),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              parties[index],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Rajkot , Gujarat',
                                    style: TextStyle(
                                      color: greyText,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                                Text(
                                  '24AAPFB2595Q1ZP',
                                  style: TextStyle(
                                    color: appBlue,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          deleteDialog(context, () {
                            setState(() {
                              parties.removeAt(index);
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

class PartyDetailScreen extends StatelessWidget {
  final String partyName;
  final bool isAdd;
  final VoidCallback onBack;
  final VoidCallback onShippingAddress;

  const PartyDetailScreen({
    super.key,
    required this.partyName,
    required this.isAdd,
    required this.onBack,
    required this.onShippingAddress,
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
            appHeader('Party Master', onBack: onBack),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: onShippingAddress,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: boxColor,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: borderColor),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.location_on, color: appBlue, size: 20),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'RAJKOT, 360001, Gujarat, INDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right, color: greyText),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  sectionTitle(Icons.apps, 'Basic information'),
                  twoFields(
                    fieldBlock('GST No', 'Enter GST NO'),
                    fieldBlock('Party Code', 'Enter Party code'),
                  ),
                  fieldBlock(
                    'Party Name',
                    partyName,
                    requiredField: true,
                    dropdown: true,
                  ),
                  fieldBlock(
                    'Category',
                    'Buyer',
                    requiredField: true,
                    dropdown: true,
                  ),
                  fieldBlock(
                    'Billing Address',
                    'Enter billing address',
                    maxLines: 3,
                  ),
                  sectionTitle(Icons.person_outline, 'Contact Information'),
                  twoFields(
                    fieldBlock(
                      'City',
                      'RAJKOT',
                      requiredField: true,
                      dropdown: true,
                    ),
                    fieldBlock('Pincode', 'Enter pincode', requiredField: true),
                  ),
                  twoFields(
                    fieldBlock(
                      'State',
                      'Gujarat',
                      requiredField: true,
                      dropdown: true,
                    ),
                    fieldBlock(
                      'Country',
                      'India',
                      requiredField: true,
                      dropdown: true,
                    ),
                  ),
                  twoFields(
                    fieldBlock(
                      'Phone No. 1',
                      '7044443688',
                      requiredField: true,
                    ),
                    fieldBlock('Phone No. 2', 'Enter secondary phn no'),
                  ),
                  twoFields(
                    fieldBlock('Email', 'Enter Email'),
                    fieldBlock('Contact Person Name', 'Enter CP name'),
                  ),
                  sectionTitle(
                    Icons.business_center_outlined,
                    'Business details',
                  ),
                  twoFields(
                    fieldBlock(
                      'Registration Type',
                      'Unregistered',
                      requiredField: true,
                      dropdown: true,
                    ),
                    fieldBlock('PAN No', 'Enter PAN No'),
                  ),
                  twoFields(
                    fieldBlock('Credit Limit', 'Enter Credit limit'),
                    fieldBlock('Credit Day', '0'),
                  ),
                  twoFields(
                    fieldBlock('Bank Name', 'Enter Bank Name'),
                    fieldBlock('Branch Name', 'Enter Branch Name'),
                  ),
                  twoFields(
                    fieldBlock('Account Number', 'Enter Account Number'),
                    fieldBlock('IFSC Code', 'Enter PAN No'),
                  ),
                  twoFields(
                    fieldBlock('Swift Code', 'Enter Swift Code'),
                    fieldBlock('Payment Method', 'BANK', dropdown: true),
                  ),
                  fieldBlock('Bank Address', 'Enter bank address', maxLines: 3),
                  sectionTitle(Icons.info_outline, 'Additional Information'),
                  fieldBlock(
                    'MSME Type',
                    '--select MSME Type--',
                    dropdown: true,
                  ),
                  fieldBlock('MSME No.', 'Enter MSME No.'),
                  fieldBlock('FSSAI No.', 'Enter FSSAI No.'),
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

class ShippingAddressListScreen extends StatelessWidget {
  final VoidCallback onBack;
  final VoidCallback onAdd;

  const ShippingAddressListScreen({
    super.key,
    required this.onBack,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          appHeader('Shipping address', onBack: onBack),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: searchAddRow(onAdd),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: const [
                _ShippingCard(
                  title: 'Shipping Address 1',
                  place: 'RAJKOT, 360001, Gujarat, INDIA',
                  code: '27ABCDE1224FI1Z5, ABCDE1224F',
                  selected: true,
                ),
                _ShippingCard(
                  title: 'Shipping Address 2',
                  place: 'FATEHABAD, 360001, Haryana, INDIA',
                  code: '27ABCDE1224FI1Z5, ABCDE1224F1',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ShippingAddressFormScreen extends StatelessWidget {
  final VoidCallback onBack;

  const ShippingAddressFormScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            appHeader('Shipping address', onBack: onBack),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  twoFields(
                    fieldBlock('GST No', 'Enter GST NO', requiredField: true),
                    fieldBlock('PAN No', 'Enter PAN NO', requiredField: true),
                  ),
                  fieldBlock(
                    'Trader Name',
                    'Enter Trader Name',
                    requiredField: true,
                  ),
                  fieldBlock(
                    'Shipping Address',
                    'Enter shipping address',
                    maxLines: 3,
                  ),
                  fieldBlock('PIN Code', 'Enter Pin code', requiredField: true),
                  fieldBlock(
                    'City',
                    'select city',
                    requiredField: true,
                    dropdown: true,
                  ),
                  fieldBlock(
                    'State',
                    'select city',
                    requiredField: true,
                    dropdown: true,
                  ),
                  fieldBlock(
                    'Country',
                    'select city',
                    requiredField: true,
                    dropdown: true,
                  ),
                  formButtons(
                    cancelText: 'Cancel',
                    onCancel: onBack,
                    onSave: onBack,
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

class _ShippingCard extends StatelessWidget {
  final String title;
  final String place;
  final String code;
  final bool selected;

  const _ShippingCard({
    required this.title,
    required this.place,
    required this.code,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return listCard(
      selected: selected,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
              ),
              const Icon(Icons.edit_square, color: greyText, size: 18),
              const SizedBox(width: 12),
              const Icon(Icons.delete, color: greyText, size: 18),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            place,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
          const SizedBox(height: 10),
          Text(code, style: const TextStyle(color: Colors.white, fontSize: 13)),
        ],
      ),
    );
  }
}
