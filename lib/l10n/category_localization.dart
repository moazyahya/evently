import 'package:evently/l10n/app_localizations.dart';

extension CategoryLocalization on AppLocalizations {
  String getCategoryName(int id) {
    switch (id) {
      case 1:
        return categoryAll;
      case 2:
        return categorySport;
      case 3:
        return categoryBirthDay;
      case 4:
        return categoryMeeting;
      case 5:
        return categoryWorkShop;
      case 6:
        return categoryEating;
      case 7:
        return categoryHoliday;
      case 8:
        return categoryGaming;
      case 9:
        return categoryBookClub;
      case 10:
        return categoryExhibition;

      default:
        return categoryAll;
    }
  }
}
