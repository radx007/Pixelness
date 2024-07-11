import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:pixelness/providers/cart.dart';
import 'package:pixelness/providers/products.dart';

import 'package:pixelness/screens/cart_screen.dart';
import 'package:pixelness/widgets/app_drawer.dart';
import 'package:provider/provider.dart';
import '../widgets/badge.dart';
import '../widgets/products_grid.dart';

enum FilterOptions {
  favorites,
  all,
}

class ProductsOverviewScreen extends StatefulWidget {
  const ProductsOverviewScreen({super.key});
  static const routeName = '/Product_Overview';
  @override
  State<ProductsOverviewScreen> createState() => _ProductsOverviewScreenState();
}

class _ProductsOverviewScreenState extends State<ProductsOverviewScreen> {
  var _showFavoritesOnly = false;
  var _isInit = true;
  var _isLoading = false;
  @override
  void initState() {
    // !! WON'T WORK (CONTEXT NOT EVEN EXISTE AT THE MOMENT)
    // ?? Provider.of<Products>(context).fetchandSetProducts();
    // !! THIS WILL WORK BUT You WON'T GET THE CHANGES IN THE DATA BASE (NOT THE BEST OPTION TO USE)
    // ?? Provider.of<Products>(context,listen: false).fetchandSetProducts();
    // !! A WORK ARROUND NOT RECOMMENDED
    // ?? Future.delayed(Duration.zero).then((value) {
    // ??  Provider.of<Products>(context).fetchandSetProducts();
    // ?? });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if (_isInit) {
      setState(() {
        _isLoading = true;
      });
      Provider.of<Products>(context).fetchandSetProducts().then((value) {
        setState(() {
          _isLoading = false;
        });
      });
      _isInit = false;
    }
    super.didChangeDependencies();
  }

  Future<void> _refreshProducts() async {
    await Provider.of<Products>(context, listen: false).fetchandSetProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 196, 196, 197),
      body: SizedBox(
        child: RefreshIndicator(
          onRefresh: _refreshProducts,
          child: CustomScrollView(
            slivers: [
              SliverAppBar(
                floating: true,
                // pinned: true,
                primary: true,

                expandedHeight: 80,
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  title: Text(
                    'PixelNess',
                    style: GoogleFonts.dmSans(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                ),
                actions: <Widget>[
                  PopupMenuButton(
                    onSelected: (FilterOptions selectedValue) {
                      setState(() {
                        if (selectedValue == FilterOptions.favorites) {
                          _showFavoritesOnly = true;
                        }
                        if (selectedValue == FilterOptions.all) {
                          _showFavoritesOnly = false;
                        }
                      });
                    },
                    icon: const Icon(Icons.more_vert),
                    itemBuilder: (_) => [
                      const PopupMenuItem(
                        value: FilterOptions.favorites,
                        child: Row(
                          children: [
                            Icon(Icons.favorite_rounded),
                            SizedBox(
                              width: 10,
                            ),
                            Text('Only Favorites'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: FilterOptions.all,
                        child: Row(
                          children: [
                            Icon(Icons.all_inbox),
                            SizedBox(
                              width: 10,
                            ),
                            Text('Show All'),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Consumer<Cart>(
                    builder: (_, cartData, ch) => Badges(
                      value: cartData.itemCount.toString(),
                      child: ch,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.shopping_cart,
                      ),
                      onPressed: () {
                        Navigator.of(context).pushNamed(
                          CartScreen.routeName,
                        );
                      },
                    ),
                  ),
                ],
              ),
              _isLoading
                  ? const SliverFillRemaining(
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                  : ProductsGrid(
                      showFavs: _showFavoritesOnly,
                    ),
            ],
          ),
        ),
      ),
      drawer: const AppDrawer(),
    );
  }
}
