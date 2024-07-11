import 'package:flutter/material.dart';

class DetailOrder extends StatelessWidget {
  final String id;
  final String image;
  final double price;
  final int quantity;
  final String title;
  const DetailOrder({
    super.key,
    required this.id,
    required this.image,
    required this.price,
    required this.quantity,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 170, 177, 181),
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: ListTile(
          leading:  ClipOval(
              child: CircleAvatar(
              backgroundImage:  NetworkImage(image),
              radius: 30,       ),
            ),
          title: Text(title),
          subtitle: Text(' $quantity * $price '),
          trailing: Text(
            ' Total: \$${price * quantity}',
            style: const TextStyle(
                color: Colors.black, fontSize: 13, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
