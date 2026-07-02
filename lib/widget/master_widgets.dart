import 'package:flutter/material.dart';

const appBlue = Color(0xFF006CFF);
const boxColor = Color(0xFF1A1A1A);
const borderColor = Color(0xFF5A5A5A);
const greyText = Color(0xFF8A8A8A);

Widget roundIcon(IconData icon, {VoidCallback? onTap}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: 40,
      height: 40,
      decoration: const BoxDecoration(
        color: Color(0xFF171717),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.white, size: 23),
    ),
  );
}

Widget appHeader(String title, {VoidCallback? onBack}) {
  return Padding(
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 20),
    child: Row(
      children: [
        roundIcon(Icons.arrow_back, onTap: onBack),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        roundIcon(Icons.person_outline),
      ],
    ),
  );
}

Widget textBox(
  String hint, {
  TextEditingController? controller,
  IconData? prefixIcon,
  IconData? suffixIcon,
  int maxLines = 1,
  bool small = false,
}) {
  return TextField(
    controller: controller,
    maxLines: maxLines,
    style: const TextStyle(color: Colors.white, fontSize: 14),
    decoration: InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        color: greyText,
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      prefixIcon: prefixIcon == null
          ? null
          : Icon(prefixIcon, color: Colors.white, size: 20),
      suffixIcon: suffixIcon == null
          ? null
          : Icon(suffixIcon, color: greyText, size: 20),
      filled: true,
      fillColor: boxColor,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 12,
        vertical: small ? 12 : 14,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: appBlue),
      ),
    ),
  );
}

Widget searchAddRow(VoidCallback onAdd) {
  return Row(
    children: [
      Expanded(child: textBox('Search', prefixIcon: Icons.search, small: true)),
      const SizedBox(width: 12),
      SizedBox(
        height: 40,
        child: ElevatedButton.icon(
          onPressed: onAdd,
          icon: const Icon(Icons.add, color: Colors.white),
          label: const Text(
            'Add',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: appBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    ],
  );
}

Widget sectionTitle(IconData icon, String title) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: const BoxDecoration(
            color: Color(0xFF002D6F),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: appBlue, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            color: appBlue,
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    ),
  );
}

Widget fieldLabel(String text, {bool requiredField = false}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: RichText(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w800,
        ),
        children: [
          if (requiredField)
            const TextSpan(
              text: '*',
              style: TextStyle(color: Colors.red),
            ),
        ],
      ),
    ),
  );
}

Widget fieldBlock(
  String label,
  String hint, {
  bool requiredField = false,
  bool dropdown = false,
  int maxLines = 1,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        fieldLabel(label, requiredField: requiredField),
        textBox(
          hint,
          suffixIcon: dropdown ? Icons.arrow_drop_down : null,
          maxLines: maxLines,
        ),
      ],
    ),
  );
}

Widget twoFields(Widget left, Widget right) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(child: left),
      const SizedBox(width: 12),
      Expanded(child: right),
    ],
  );
}

Widget listCard({
  required Widget child,
  VoidCallback? onTap,
  bool selected = false,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: boxColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: selected ? appBlue : borderColor,
          width: selected ? 1.5 : 1,
        ),
      ),
      child: DefaultTextStyle(
        style: const TextStyle(color: Colors.white, fontSize: 14),
        child: child,
      ),
    ),
  );
}

Widget formButtons({
  String cancelText = 'Edit',
  VoidCallback? onCancel,
  VoidCallback? onSave,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      SizedBox(
        height: 45,
        child: OutlinedButton(
          onPressed: onCancel,
          style: OutlinedButton.styleFrom(
            side: const BorderSide(color: borderColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            backgroundColor: boxColor,
          ),
          child: Text(
            cancelText,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
      const SizedBox(width: 12),
      SizedBox(
        width: 148,
        height: 45,
        child: ElevatedButton(
          onPressed: onSave,
          style: ElevatedButton.styleFrom(
            backgroundColor: appBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: const Text(
            'Save',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800),
          ),
        ),
      ),
    ],
  );
}

Widget actionButton(String text, {VoidCallback? onTap}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: [
      SizedBox(
        width: 148,
        height: 45,
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: appBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    ],
  );
}

void deleteDialog(BuildContext context, VoidCallback onYes) {
  showDialog(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        backgroundColor: boxColor,
        title: const Text(
          'Delete',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        content: const Text(
          'Are you sure?',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
            },
            child: const Text('No'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              onYes();
            },
            child: const Text('Yes', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      );
    },
  );
}
