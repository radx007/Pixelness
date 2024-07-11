import 'package:flutter/material.dart';
import 'package:pixelness/providers/products.dart';
import 'package:pixelness/screens/edit_product_screen.dart';
import 'package:provider/provider.dart';

class UserProductItem extends StatelessWidget {
  final String id;
  final String title;
  final String imageUrl;
  const UserProductItem({
    super.key,
    required this.id,
    required this.title,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final scaffold = ScaffoldMessenger.of(context);
    return ListTile(
      title: Text(title),
      leading: CircleAvatar(
        backgroundImage: NetworkImage(imageUrl),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(
                EditProductScreen.routeName,
                arguments: id,
              );
            },
            icon: const Icon(Icons.edit),
            color: Theme.of(context).colorScheme.primary,
          ),
          IconButton(
            onPressed: () async {
              try {
                await Provider.of<Products>(context, listen: false)
                    .delteProduct(id);
              } catch (error) {
                scaffold.removeCurrentSnackBar();
                scaffold.showSnackBar(
                  const SnackBar(
                    content: Text('Deleting failed'),
                  ),
                );
              }
            },
            icon: const Icon(
              Icons.delete,
            ),
            color: Theme.of(context).colorScheme.error,
          ),
        ],
      ),
    );
  }
}
