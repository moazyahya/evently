import 'package:evently/common/network/auth_services.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/widgets/card_details.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/providers/auth_provider.dart';
import 'package:evently/screens/home/event_details/event_detail.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EventCard extends StatefulWidget {
  const EventCard({super.key, required this.eventModel});
  final EventModel eventModel;
  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  @override
  Widget build(BuildContext context) {
    bool isFav =
        (Provider.of<CurrentAuthProvider>(context).userModel?.favEvents ?? [])
            .indexWhere((element) => element.id == widget.eventModel.id) !=
        -1;
    String catImagePath = CategoryModel.Categories.firstWhere(
      (element) => element.id == widget.eventModel.categoryId,
    ).designPath!;
    return Material(
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EventDetail(eventModel: widget.eventModel),
            ),
          );
        },
        child: Container(
          width: double.infinity,
          height: 203,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.mainColor),
            borderRadius: BorderRadius.circular(16),
            image: DecorationImage(
              image: AssetImage(catImagePath),
              fit: BoxFit.cover,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 5),
                      width: 90,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Theme.of(context).cardColor,
                      ),
                      child: Center(
                        child: Text(
                          widget.eventModel.date,
                          style: TextStyle(
                            color: AppColors.mainColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Theme.of(context).cardColor,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        Text(
                          widget.eventModel.title,
                          style: TextStyle(
                            color: Theme.of(context).hoverColor,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                        Spacer(),
                        IconButton(
                          onPressed: () async {
                            showDialog(
                              barrierDismissible: false,
                              context: context,
                              builder: (context) {
                                return Center(
                                  child: Container(
                                    padding: EdgeInsets.all(30),
                                    decoration: BoxDecoration(
                                      color: Theme.of(
                                        context,
                                      ).scaffoldBackgroundColor,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              },
                            );
                            String uid = FirebaseAuth.instance.currentUser!.uid;
                            if (isFav) {
                              await AuthServices.removeFavEvent(
                                uid,
                                widget.eventModel.id!,
                              );
                            } else {
                              await AuthServices.addFavEvent(
                                uid,
                                widget.eventModel,
                              );
                            }
                            UserModel? user = await AuthServices.getUserInfo(
                              uid,
                            );
                            Provider.of<CurrentAuthProvider>(
                              context,
                              listen: false,
                            ).setCurrentUser(user!);
                            Navigator.of(context).pop();
                          },
                          icon: Icon(
                            isFav
                                ? Icons.favorite
                                : Icons.favorite_border_outlined,
                            color: AppColors.mainColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
