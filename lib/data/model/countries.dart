import 'dart:ffi';

class Countries {
  late String abbreviation;
  late String capital;
  late String currency;
  late String name;
  late String phone;
  late Long population;
  late String image;

  Countries.fromJson(Map<String, dynamic> json) {
    abbreviation = json['abbreviation'];
    capital = json['capital'];
    currency = json['currency'];
    name = json['name'];
    phone = json['phone'];
    population = json['population'];
    image = json['media'];
  }
}
