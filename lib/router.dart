import 'package:bloc_countries/business_logic/cubit/country_cubit.dart';
import 'package:bloc_countries/data/repository/countries_repos.dart';
import 'package:bloc_countries/data/web_services/countries_web_services.dart';
import 'package:bloc_countries/presentation/screens/countries_page.dart';
import 'package:bloc_countries/presentation/screens/home_page.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  late GoRouter router;
  final CountriesWebServices countriesWebServices;
  late CountriesRepos countriesRepos;

  AppRouter() : countriesWebServices = CountriesWebServices() {
    countriesRepos = CountriesRepos(countriesWebServices: countriesWebServices);

    router = GoRouter(
      initialLocation: "/CountriesPage",
      routes: [
        GoRoute(
          name: "HomePage",
          path: "/HomePage",
          builder: (context, state) => const HomePage(),
        ),

        GoRoute(
          name: "CountriesPage",
          path: "/CountriesPage",
          builder:
              (context, state) => BlocProvider(
                create:
                    (context) => CountryCubit(countriesRepos: countriesRepos),
                child: const CountriesPage(),
              ),
        ),
      ],
    );
  }
}
