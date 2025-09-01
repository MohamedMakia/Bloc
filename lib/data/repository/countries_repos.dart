import 'package:bloc_countries/data/model/countries.dart';
import 'package:bloc_countries/data/web_services/countries_web_services.dart';

class CountriesRepos {
  final CountriesWebServices countriesWebServices;
  CountriesRepos({required this.countriesWebServices});

  Future<List<Countries>> getAllCountries() async {
    final countries = await countriesWebServices.getAllCountries();
    return countries.map((country) => Countries.fromJson(country)).toList();
  }
}
