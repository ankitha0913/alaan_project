import 'package:alaan_project/data/api/CurrencyConvertorApi.dart';

class CurrencyConvertorRepository {
  CurrencyConvertorApi api = CurrencyConvertorApi();
  Future<Map<String,String>> getCurrencies() async {
    return api.getCurrencies();
  }

  Future<Map<String,double>> getConversionData() async {
    return api.getConversionData();
  }
}