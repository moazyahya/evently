class EventModel {
  String title;
  String des;
  String date;
  String? id;
  bool isFav;
  int categoryId;
  String? location;
  double? latitude;
  double? longitude;

  EventModel({
    required this.categoryId,
    required this.date,
    this.id,
    required this.isFav,
    required this.title,
    required this.des,
    this.location,
    this.latitude,
    this.longitude,
  });

  static EventModel fromJson(Map<String, dynamic> json) {
    return EventModel(
      categoryId: json["categoryId"],
      date: json["date"],
      id: json["id"],
      isFav: json["isFav"],
      des: json["des"],
      title: json["title"],
      location: json["location"],
      latitude: json["latitude"],
      longitude: json["longitude"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "des": des,
      "id": id,
      "isFav": isFav,
      "date": date,
      "categoryId": categoryId,
      "location": location,
      "latitude": latitude,
      "longitude": longitude,
    };
  }
}
