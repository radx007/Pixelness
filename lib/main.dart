import 'package:flutter/material.dart';
import 'package:pixelness/helpers/custom_route.dart';
import 'package:pixelness/providers/auth.dart';
import 'package:pixelness/providers/orders.dart' show Orders;
import 'package:pixelness/screens/auth_screen.dart';
import 'package:pixelness/screens/cart_screen.dart';
import 'package:pixelness/screens/edit_product_screen.dart';
import 'package:pixelness/screens/splash_screen.dart';
import 'package:pixelness/screens/user_products_screen.dart';

import 'package:provider/provider.dart';

import './screens/products_overview_screen.dart';
import './screens/product_detail_screen.dart';
import 'providers/products.dart';
import './providers/cart.dart';
import './screens/orders_screen.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (ctx) => Auth(),
        ),
        ChangeNotifierProxyProvider<Auth, Products>(
          update: (ctx, auth, previousProducts) => Products(
            auth.token,
            auth.userId,
            previousProducts == null ? [] : previousProducts.items,
          ),
          create: (context) => Products('', '', []),
        ),
        ChangeNotifierProvider(
          create: (ctx) => Cart(),
        ),
        ChangeNotifierProxyProvider<Auth, Orders>(
          update: (ctx, auth, previousOrders) {
            final userId = auth.userId;
            if (userId != null) {
              return Orders(
                auth.token,
                userId,
                previousOrders == null ? [] : previousOrders.orders,
              );
            }
            return Orders('', '', []);
          },
          create: (ctx) => Orders('', '', []),
        ),
      ],
      child: Consumer<Auth>(
        builder: (context, auth, _) => MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'MyShop',
          theme: ThemeData(
            useMaterial3: true,
            primarySwatch: Colors.indigo,
            secondaryHeaderColor: const Color.fromARGB(255, 153, 237, 233),
            canvasColor: const Color.fromARGB(255, 108, 165, 245),
            fontFamily: 'Lato',
            appBarTheme: AppBarTheme(
              centerTitle: true,
              elevation: 20,
              backgroundColor: Colors.white.withAlpha(200),
              titleTextStyle: const TextStyle(
                color: Colors.black,
                fontFamily: 'dmSans',
                fontSize: 35,
                fontWeight: FontWeight.w800,
              ),
            ),
            pageTransitionsTheme: PageTransitionsTheme(
              builders: {
                TargetPlatform.android: CustomPageTransitionBuilder(),
                TargetPlatform.iOS: CustomPageTransitionBuilder(),
              },
            ),
          ),
          home: auth.isAuth
              ? const ProductsOverviewScreen()
              : FutureBuilder(
                  future: auth.tryAutoLogin(),
                  builder: (ctx, authresultSnapshot) =>
                      authresultSnapshot.connectionState ==
                              ConnectionState.waiting
                          ? const SplashScreen()
                          : const AuthScreen(),
                ),
          routes: {
            ProductDetailScreen.routeName: (ctx) => const ProductDetailScreen(),
            CartScreen.routeName: (ctx) => const CartScreen(),
            OrdersScreen.routeName: (ctx) => const OrdersScreen(),
            UserProductsScreen.routeName: (ctx) => const UserProductsScreen(),
            EditProductScreen.routeName: (ctx) => const EditProductScreen(),
            // if (!auth.isAuth)
            //   ProductDetailScreen.routeName: (ctx) =>
            //       const ProductDetailScreen(), // Include AuthScreen conditionally
          },
        ),
      ),
    );
  }
}
