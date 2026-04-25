

import 'dart:convert';

import 'package:countrylist/data/model/country_model.dart';
import 'package:http/http.dart' as http;

class CountryRepository {
  Future<List<CountryModel>> fetchCountry () async {
    final response = await http.get(Uri.parse("https://restcountries.com/v3.1/all?fields=name,flags"));

    if ( response.statusCode==200){
      final List<dynamic> data = jsonDecode(response.body);

      return data.map((item)=> CountryModel.fromJson(item)).toList();
    }
    else{
      throw Exception("Error data");
    }
  }
}

