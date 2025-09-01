part of 'country_cubit.dart';

@immutable
sealed class CountryState {}

final class CountryInitial extends CountryState {}

class CountriesLoaded extends CountryState {
  final List<Countries> countries;
  CountriesLoaded(this.countries);
}
