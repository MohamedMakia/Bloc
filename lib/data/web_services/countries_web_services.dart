import 'package:bloc_countries/constants/strings.dart';
import 'package:dio/dio.dart';

class CountriesWebServices {
  late Dio dio;

  CountriesWebServices() {
    BaseOptions options = BaseOptions(
      baseUrl: baseUrl,
      receiveDataWhenStatusError: true,
      sendTimeout: Duration(milliseconds: 20000),
      receiveTimeout: Duration(milliseconds: 20000),
    );
    dio = Dio(options);
  }
  Future<List<dynamic>> getAllCountries() async {
    try {
      Response response = await dio.get('countries');
      print(response.data.toString());
      return response.data;
    } catch (e) {
      print(e.toString());
      return [];
    }
  }
}
