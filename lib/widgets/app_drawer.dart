import 'package:flutter/material.dart';
// import 'package:pixelness/helpers/custom_route.dart';
import 'package:pixelness/providers/auth.dart';
// import 'package:pixelness/screens/auth_screen.dart';

import 'package:pixelness/screens/orders_screen.dart';
import 'package:pixelness/screens/products_overview_screen.dart';

import 'package:pixelness/screens/user_products_screen.dart';
import 'package:provider/provider.dart';

class AppDrawer extends StatefulWidget {
  const AppDrawer({super.key});

  @override
  State<AppDrawer> createState() => _AppDrawerState();
}

class _AppDrawerState extends State<AppDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          AppBar(
            automaticallyImplyLeading: false,
            title: const Text('Hello Friend!'),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.shop),
            title: const Text('Shop'),
            onTap: () {
              Navigator.of(context).pushReplacementNamed('/');
            },
          ),
          ListTile(
            leading: const Icon(Icons.payment),
            title: const Text('Orders'),
            onTap: () {
              Navigator.of(context)
                  .pushReplacementNamed(OrdersScreen.routeName);
              // Navigator.of(context).pushReplacement(
              //   CustomRoute(
              //     builder: (ctx) => const OrdersScreen(),
              //   ),
              // );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.add_business_outlined),
            title: const Text('Products'),
            onTap: () {
              Navigator.of(context)
                  .pushReplacementNamed(UserProductsScreen.routeName);
              // Navigator.of(context).pushReplacement(
              //   CustomRoute(
              //     builder: (context) => const UserProductsScreen(),
              //   ),
              // );
            },
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.exit_to_app),
                  title: const Text('LogOut'),
                  onTap: () {
                    // Navigator.of(context).pop();
                    if (ModalRoute.of(context)?.settings.name !=
                        ProductsOverviewScreen.routeName) {
                      Navigator.of(context).pushReplacementNamed('/');
                    }
                    Provider.of<Auth>(context, listen: false).logOut();
                    // Future.delayed(Duration.zero, () {
                    //   Navigator.of(context)
                    //       .pushReplacementNamed(AuthScreen.routeName);
                    // });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
