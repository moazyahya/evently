import 'package:evently/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  int id;
  String name;
  IconData icon;
  String? designPath;
  CategoryModel({
    required this.id,
    required this.icon,
    required this.name,
    this.designPath,
  });
  static List<CategoryModel> get Categories => [
    CategoryModel(id: 1, icon: Icons.explore, name: 'All'),
    CategoryModel(
      id: 2,
      icon: Icons.directions_bike_outlined,
      name: 'Sport',
      designPath: Assets.images.sportCard.path,
    ),
    CategoryModel(
      id: 3,
      icon: Icons.cake,
      name: 'BirthDay',
      designPath: Assets.images.birthdayCard.path,
    ),
    CategoryModel(
      id: 4,
      icon: Icons.meeting_room,
      name: 'Meeting',
      designPath: Assets.images.meetingCard.path,
    ),
    CategoryModel(
      id: 5,
      icon: Icons.handyman_outlined,
      name: 'WorkShop',
      designPath: Assets.images.workshopCard.path,
    ),
    CategoryModel(
      id: 6,
      icon: Icons.dining_outlined,
      name: 'Eating',
      designPath: Assets.images.eatingCard.path,
    ),
    CategoryModel(
      id: 7,
      icon: Icons.holiday_village_outlined,
      name: 'Holiday',
      designPath: Assets.images.holidayCard.path,
    ),
    CategoryModel(
      id: 8,
      icon: Icons.gamepad_outlined,
      name: 'Gaming',
      designPath: Assets.images.gamingCard.path,
    ),
    CategoryModel(
      id: 9,
      icon: Icons.book_outlined,
      name: 'Book Club',
      designPath: Assets.images.bookClubCard.path,
    ),
    CategoryModel(
      id: 10,
      icon: Icons.museum_rounded,
      name: 'EXhibition',
      designPath: Assets.images.exhibitionCard.path,
    ),
  ];
}
