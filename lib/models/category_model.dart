import 'package:flutter/material.dart';

class CategoryModel {
  int id;
  String name;
  IconData icon;
  CategoryModel({required this.id, required this.icon, required this.name});
  static List<CategoryModel> get Categories => [
    CategoryModel(id: 1, icon: Icons.explore, name: 'All'),
    CategoryModel(id: 2, icon: Icons.directions_bike_outlined, name: 'Sport'),
    CategoryModel(id: 3, icon: Icons.cake, name: 'BirthDay'),
    CategoryModel(id: 4, icon: Icons.meeting_room, name: 'Meeting'),
    CategoryModel(id: 5, icon: Icons.handyman_outlined, name: 'WorkShop'),
  ];
}
