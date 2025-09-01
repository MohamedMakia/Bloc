import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_countries/data/repository/countries_repos.dart';
import 'package:bloc_countries/data/model/countries.dart';
part 'country_state.dart';

class CountryCubit extends Cubit<CountryState> {
  final CountriesRepos countriesRepos;
  late List<Countries> countries;
  CountryCubit({required this.countriesRepos}) : super(CountryInitial());
  List<Countries> getAllCountries() {
    countriesRepos.getAllCountries().then((countries) {
      emit(CountriesLoaded(countries));
      this.countries = countries;
    });
    return countries;
  }
}
