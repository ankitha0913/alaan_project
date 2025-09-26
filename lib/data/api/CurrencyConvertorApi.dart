import 'dart:convert';

import 'package:alaan_project/data/model/CurrencyResponse.dart';
import 'package:http/http.dart' as http;

class CurrencyConvertorApi{

  Future<Map<String,String>> getCurrencies() async {
    var url =
    Uri.parse('https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies.json');

    var response = await http.get(url);
    if (response.statusCode == 200) {
      Map<String, dynamic> jsonResponse = jsonDecode(response.body);

      Map<String, String> currencyMap = {};
      jsonResponse.forEach((key, value) {
        if (value is String) {
          currencyMap[key] = value;
        }
      });

      return currencyMap;
    } else {
      print('Request failed with status: ${response.statusCode}.');
      return {};
    }

  }

  Future<Map<String, double>> getConversionData() async {
    var url = Uri.parse('https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies/eur.json');

    var response = await http.get(url);

    if (response.statusCode == 200) {
      Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      CurrencyResponse currencyData = CurrencyResponse.fromJson(jsonResponse);
      return currencyData.eur ?? {};
    } else {
      print('Request failed with status: ${response.statusCode}.');
      return {};
    }
  }

}