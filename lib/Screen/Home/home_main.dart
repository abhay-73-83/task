import 'package:flutter/material.dart';

import '../../widget/custom_bottom_bar.dart';
import 'category_screen.dart';
import 'home_screen.dart';
import 'item_screen.dart';
import 'party_screen.dart';

class HomeMain extends StatefulWidget {
  const HomeMain({super.key});

  @override
  State<HomeMain> createState() => _HomeMainState();
}

class _HomeMainState extends State<HomeMain> {
  int selectedIndex = 0;

  // 0 = main tab, 1 = category detail, 2 = item detail,
  // 3 = party detail, 4 = shipping list, 5 = shipping form
  int page = 0;

  String categoryName = 'Grocery';
  String categoryId = '';
  String categoryOldData = '';
  String itemName = 'OPPO A17 PRO';
  String partyName = 'MULTIPLE SHIPPING PARTY';
  bool isAdd = false;

  @override
  Widget build(BuildContext context) {
    Widget screen = const HomeScreen();

    if (page == 0) {
      if (selectedIndex == 0) {
        screen = const HomeScreen();
      } else if (selectedIndex == 1) {
        screen = CategoryBody(
          onAdd: () {
            setState(() {
              categoryName = '';
              categoryId = '';
              categoryOldData = '';
              isAdd = true;
              page = 1;
            });
          },
          onOpen: (id, name, oldData) {
            setState(() {
              categoryId = id;
              categoryName = name;
              categoryOldData = oldData;
              isAdd = false;
              page = 1;
            });
          },
        );
      } else if (selectedIndex == 2) {
        screen = ItemScreen(
          onAdd: () {
            setState(() {
              itemName = 'OPPO A17 PRO';
              isAdd = true;
              page = 2;
            });
          },
          onOpen: (name) {
            setState(() {
              itemName = name;
              isAdd = false;
              page = 2;
            });
          },
        );
      } else {
        screen = PartyScreen(
          onAdd: () {
            setState(() {
              partyName = 'Multiple shipping party';
              isAdd = true;
              page = 3;
            });
          },
          onOpen: (name) {
            setState(() {
              partyName = name;
              isAdd = false;
              page = 3;
            });
          },
        );
      }
    } else if (page == 1) {
      screen = CategoryDetailScreen(
        categoryId: categoryId,
        categoryName: categoryName,
        oldEditData: categoryOldData,
        isAdd: isAdd,
        onBack: () {
          setState(() {
            page = 0;
          });
        },
      );
    } else if (page == 2) {
      screen = ItemDetailScreen(
        itemName: itemName,
        isAdd: isAdd,
        onBack: () {
          setState(() {
            page = 0;
          });
        },
      );
    } else if (page == 3) {
      screen = PartyDetailScreen(
        partyName: partyName,
        isAdd: isAdd,
        onBack: () {
          setState(() {
            page = 0;
          });
        },
        onShippingAddress: () {
          setState(() {
            page = 4;
          });
        },
      );
    } else if (page == 4) {
      screen = ShippingAddressListScreen(
        onBack: () {
          setState(() {
            page = 3;
          });
        },
        onAdd: () {
          setState(() {
            page = 5;
          });
        },
      );
    } else if (page == 5) {
      screen = ShippingAddressFormScreen(
        onBack: () {
          setState(() {
            page = 4;
          });
        },
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: screen,
      bottomNavigationBar: CustomBottomBar(
        selectedIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
            page = 0;
          });
        },
      ),
    );
  }
}
