import 'package:bloc_countries/presentation/widgets/countries_item.dart';
import 'package:flutter/material.dart';
import 'package:bloc_countries/data/model/countries.dart';
import 'package:bloc_countries/business_logic/cubit/country_cubit.dart';
import 'package:bloc_countries/router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_countries/constants/colors.dart';
import 'package:bloc_countries/constants/strings.dart';

class CountriesPage extends StatefulWidget {
  const CountriesPage({super.key});

  @override
  State<CountriesPage> createState() => _CountriesPageState();
}

class _CountriesPageState extends State<CountriesPage> {
  late List<Countries> allCountries;
  @override
  void initState() {
    super.initState();
    allCountries = BlocProvider.of<CountryCubit>(context).getAllCountries();
  }

  Widget buildBlocWidget() {
    return BlocBuilder<CountryCubit, CountryState>(
      builder: (context, state) {
        if (state is CountriesLoaded) {
          allCountries = (state).countries;
          return buildLoadedListWidgets();
        } else {
          return showLoadingIndictor();
        }
      },
    );
  }

  Widget showLoadingIndictor() {
    return Center(child: CircularProgressIndicator(color: Mycolors.myBlue));
  }

  Widget buildLoadedListWidgets() {
    return SingleChildScrollView(
      child: Container(
        color: Mycolors.myGray,
        child: Column(children: [buildCountriesList()]),
      ),
    );
  }

  Widget buildCountriesList() {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 1,
        crossAxisSpacing: 1,
        childAspectRatio: 2 / 3,
      ),
      shrinkWrap: true,
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: allCountries.length,
      itemBuilder: (ctx, index) {
        return CountriesItem(countries: allCountries[index]);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Mycolors.myYellow,
        title: Text("Countries", style: TextStyle(color: Mycolors.myWhite)),
      ),
      body: buildBlocWidget(),
    );
  }
}
