import 'package:evently/common/network/events_services.dart';
import 'package:evently/common/theme/app_colors.dart';
import 'package:evently/common/views/category_selecter_view.dart';
import 'package:evently/common/widgets/custom_main_button.dart';
import 'package:evently/common/widgets/custom_textFilled.dart';
import 'package:evently/gen/assets.gen.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/models/category_model.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/screens/home/google_maps/google_maps_screen.dart';
import 'package:evently/screens/home/main_layer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

class NewEvent extends StatefulWidget {
  const NewEvent({super.key});
  static String routeName = '/newEvent';

  @override
  State<NewEvent> createState() => _NewEventState();
}

class _NewEventState extends State<NewEvent> {
  String? selectedAddress;
  double? latitude;
  double? longitude;
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  TextEditingController titleController = TextEditingController();
  TextEditingController descripctionController = TextEditingController();
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  CategoryModel selectedCategory = CategoryModel.Categories[1];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.createEvent)),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              spacing: 16,
              children: [
                CategorySelecterView(
                  onChanged: (value) {
                    setState(() {
                      selectedCategory = value;
                    });
                  },
                  selectedCtegory: selectedCategory,
                ),
                CustomTextfilled(
                  controller: titleController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.requiredField;
                    }
                  },
                  title: AppLocalizations.of(context)!.title,
                  hintText: AppLocalizations.of(context)!.titleHint,
                  prefixIconPath: Assets.icons.edit,
                ),
                CustomTextfilled(
                  controller: descripctionController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppLocalizations.of(context)!.requiredField;
                    }
                  },
                  maxLines: 5,
                  title: AppLocalizations.of(context)!.description,
                  hintText: AppLocalizations.of(context)!.descriptionHint,
                ),
                // التاريخ والوقت
                Row(
                  children: [
                    Icon(
                      Icons.calendar_month_outlined,
                      color: AppColors.mainColor,
                    ),
                    SizedBox(width: 10),
                    Text(AppLocalizations.of(context)!.eventDate),
                    Spacer(),
                    TextButton(
                      onPressed: () async {
                        DateTime? date = await showDatePicker(
                          context: context,
                          initialDate: selectedDate ?? DateTime.now(),
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2050),
                        );
                        if (date != null) setState(() => selectedDate = date);
                      },
                      child: Text(
                        selectedDate == null
                            ? 'Choose Date'
                            : DateFormat.yMMMEd().format(selectedDate!),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.schedule, color: AppColors.mainColor),
                    SizedBox(width: 10),
                    Text(AppLocalizations.of(context)!.eventTime),
                    Spacer(),
                    TextButton(
                      onPressed: () async {
                        TimeOfDay? time = await showTimePicker(
                          context: context,
                          initialTime: selectedTime ?? TimeOfDay.now(),
                        );
                        if (time != null) setState(() => selectedTime = time);
                      },
                      child: Text(
                        selectedTime == null
                            ? 'Choose Time'
                            : selectedTime!.format(context),
                      ),
                    ),
                  ],
                ),
                // الموقع
                InkWell(
                  onTap: () async {
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => GoogleMapsScreen()),
                    );
                    if (result != null && result is Map<String, dynamic>) {
                      setState(() {
                        selectedAddress = result['address'];
                        latitude = result['latitude'];
                        longitude = result['longitude'];
                      });
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    height: 64,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.mainColor),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                            width: 46,
                            height: 46,
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppColors.mainColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                Assets.icons.locIcon,
                                colorFilter: ColorFilter.mode(
                                  Colors.white,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            selectedAddress ??
                                AppLocalizations.of(context)!.chooseLocation,
                            style: Theme.of(context).textTheme.titleMedium!
                                .copyWith(color: AppColors.mainColor),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 20),
                        SizedBox(width: 5),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),
                CustomMainButton(
                  text: AppLocalizations.of(context)!.addEvent,
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      if (selectedAddress == null ||
                          latitude == null ||
                          longitude == null) {
                        Fluttertoast.showToast(
                          msg: "Please choose a location",
                          backgroundColor: Colors.red,
                        );
                        return;
                      }
                      if (selectedDate == null || selectedTime == null) {
                        Fluttertoast.showToast(
                          msg: "Please choose date & time",
                          backgroundColor: Colors.red,
                        );
                        return;
                      }

                      selectedDate = selectedDate!.copyWith(
                        hour: selectedTime!.hour,
                        minute: selectedTime!.minute,
                      );

                      EventModel eventModel = EventModel(
                        categoryId: selectedCategory.id,
                        des: descripctionController.text,
                        isFav: false,
                        title: titleController.text,
                        date: DateFormat(
                          'yyy-MM-dd hh:mm',
                        ).format(selectedDate!),
                        location: selectedAddress,
                        latitude: latitude,
                        longitude: longitude,
                      );

                      try {
                        await EventsServices.createNewEvent(eventModel);
                        Fluttertoast.showToast(
                          msg: "Event created",
                          backgroundColor: Colors.green,
                        );
                        Navigator.of(
                          context,
                        ).pushReplacementNamed(MainLayer.routname);
                      } catch (e) {
                        Fluttertoast.showToast(
                          msg: "Error creating event",
                          backgroundColor: Colors.red,
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
