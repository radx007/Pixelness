import 'package:flutter/material.dart';
import 'package:pixelness/providers/auth.dart';
import 'package:pixelness/widgets/app_drawer.dart';
import 'package:provider/provider.dart';

import '../providers/orders.dart' show Orders;
import '../widgets/order_item.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});
  static const routeName = '/Orders';

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  late Future _ordersFuture;
  Future _obtainOrdersFuture() {
    return Provider.of<Orders>(context, listen: false).fetshAndSetOrders();
  }

  @override
  void initState() {
    _ordersFuture = _obtainOrdersFuture();
    super.initState();
  }

  Future<void> _refresh(BuildContext context) async {
    await Provider.of<Orders>(context, listen: false).fetshAndSetOrders();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<Auth>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Your Orders',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),
      drawer: const AppDrawer(),
      body: RefreshIndicator(
        onRefresh: () => _refresh(context),
        child: FutureBuilder(
          future: _ordersFuture,
          builder: (ctx, dataSnapshot) {
            if (dataSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else {
              if (dataSnapshot.error != null) {
                // print();
                return const SizedBox(
                  height: 700,
                  child: Center(
                    child: Text(
                      'an error occurred!',
                    ),
                  ),
                );
              } else {
                return Consumer<Orders>(
                  builder: (context, orderData, child) => ListView.builder(
                    itemCount:
                        orderData.orders.isEmpty ? 1 : orderData.orders.length,
                    itemBuilder: (context, index) {
                     
                      if (orderData.orders.isEmpty) {
                        return const SizedBox(
                          height: 700,
                          child: Center(
                            child: Text(
                              'No orders found.',
                            ),
                          ),
                        );
                      } else {
                        
                        
                        return OrderItem(order: orderData.orders[index]);
                      }
                    },
                  ),
                );
              }
            }
          },
        ),
      ),
    );
  }
}
