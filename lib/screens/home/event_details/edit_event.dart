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
import 'package:evently/screens/home/tabs/home_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';

class EditEvent extends StatefulWidget {
  const EditEvent({super.key, required this.eventModel});
  static String routeName = '/eventDetails';
  final EventModel eventModel;

  @override
  State<EditEvent> createState() => _EditEventState();
}

class _EditEventState extends State<EditEvent> {
  void initState() {
    super.initState();

    selectedCategory = CategoryModel.Categories.firstWhere(
      (cat) => cat.id == widget.eventModel.categoryId,
      orElse: () => CategoryModel.Categories.first,
    );

    titleController.text = widget.eventModel.title;
    descripctionController.text = widget.eventModel.des;
  }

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
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.editEvent)),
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
                  hintText: widget.eventModel.title,
                  prefixIconPath: Assets.icons.edit,
                  textStyle: TextStyle(
                    color: Theme.of(context).hintColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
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
                  hintText: widget.eventModel.des,

                  textStyle: TextStyle(
                    color: Theme.of(context).hintColor,
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_month_outlined,
                          color: Theme.of(context).hoverColor,
                        ),
                        SizedBox(width: 10),
                        Text(
                          widget.eventModel.date.substring(
                            0,
                            widget.eventModel.date.length - 6,
                          ),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Spacer(),
                        TextButton(
                          onPressed: () async {
                            DateTime? date = await showDatePicker(
                              context: context,
                              initialDate: selectedDate,
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2050),
                            );
                            if (date != null) {
                              setState(() {
                                selectedDate = date;
                              });
                            }
                          },
                          child: Text(
                            _getDateOfDay(),
                            style: TextStyle(
                              color: AppColors.mainColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          color: Theme.of(context).hoverColor,
                        ),
                        SizedBox(width: 10),
                        Text(
                          widget.eventModel.date.substring(
                            widget.eventModel.date.length - 5,
                          ),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Spacer(),
                        TextButton(
                          onPressed: () async {
                            TimeOfDay? time = await showTimePicker(
                              context: context,

                              initialTime: TimeOfDay.now(),
                            );
                            if (time != null) {
                              setState(() {
                                selectedTime = time;
                              });
                            }
                          },
                          child: Text(
                            _getTimeOfDay(),
                            style: TextStyle(
                              color: AppColors.mainColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      AppLocalizations.of(context)!.location,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(height: 8),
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
                                    widget.eventModel.location.toString(),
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
                  ],
                ),
                CustomMainButton(
                  text: AppLocalizations.of(context)!.editEvent,
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      DateTime finalDateTime;
                      if (selectedDate != null && selectedTime != null) {
                        finalDateTime = selectedDate!.copyWith(
                          hour: selectedTime!.hour,
                          minute: selectedTime!.minute,
                        );
                      } else {
                        finalDateTime = DateTime.parse(widget.eventModel.date);
                      }

                      try {
                        EventModel updatedEvent = EventModel(
                          latitude: latitude,
                          longitude: longitude,
                          location: selectedAddress,
                          id: widget.eventModel.id,
                          categoryId: selectedCategory.id,
                          title: titleController.text.isNotEmpty
                              ? titleController.text
                              : widget.eventModel.title,
                          des: descripctionController.text.isNotEmpty
                              ? descripctionController.text
                              : widget.eventModel.des,
                          date: DateFormat(
                            'yyyy-MM-dd HH:mm',
                          ).format(finalDateTime),
                          isFav: widget.eventModel.isFav,
                        );

                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (context) => Center(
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
                          ),
                        );

                        await EventsServices.updateEvent(updatedEvent);

                        Navigator.of(context).pop();

                        Fluttertoast.showToast(
                          msg: AppLocalizations.of(context)!.successEdit,
                          backgroundColor: Colors.green,
                          toastLength: Toast.LENGTH_SHORT,
                        );

                        Navigator.of(context).pushNamedAndRemoveUntil(
                          MainLayer.routname,
                          (route) => false,
                        );
                      } catch (e) {
                        Navigator.of(context).pop();
                        Fluttertoast.showToast(
                          msg: AppLocalizations.of(context)!.error,
                          backgroundColor: Colors.red.withValues(alpha: .7),
                          toastLength: Toast.LENGTH_SHORT,
                        );
                      }
                    }
                  },
                ),

                SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _getDateOfDay() {
    if (selectedDate == null) return AppLocalizations.of(context)!.chooseDate;
    return DateFormat.yMMMEd().format(selectedDate!);
  }

  _getTimeOfDay() {
    if (selectedTime == null) return AppLocalizations.of(context)!.chooseTime;
    return selectedTime!.format(context);
  }
}
