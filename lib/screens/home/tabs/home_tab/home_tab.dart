import 'package:evently/common/widgets/card_details.dart';
import 'package:evently/screens/home/tabs/home_tab/views/header.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Header(),
          Expanded(child: CardDetails()),
        ],
      ),
    );
  }
}
