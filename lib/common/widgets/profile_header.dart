import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    UserModel user = Provider.of<CurrentAuthProvider>(context).userModel!;
    double width = MediaQuery.widthOf(context);
    double height = MediaQuery.heightOf(context);
    return Container(
      padding: EdgeInsets.all(16),
      width: width,
      height: 0.242 * height,
      decoration: BoxDecoration(
        color: AppColors.mainColor,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(84)),
      ),
      child: SafeArea(
        child: Row(
          spacing: 16,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.only(
                topRight: Radius.circular(62),
                bottomLeft: Radius.circular(62),
                bottomRight: Radius.circular(62),
              ),
              child: Assets.images.routeLogoo.image(
                width: 124,
                height: 124,
                fit: BoxFit.cover,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 10,
              children: [
                Text(
                  user.name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  user.email,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
