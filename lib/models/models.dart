import 'package:flutter/material.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final IconData icon;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.icon = Icons.shopping_bag,
  });
}

class Shop {
  final String id;
  final String name;
  final String address;
  final List<Product> products;
  final IconData icon;

  Shop({
    required this.id,
    required this.name,
    required this.address,
    required this.products,
    this.icon = Icons.store,
  });
}
