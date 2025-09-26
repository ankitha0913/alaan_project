import 'package:flutter/cupertino.dart';
import 'package:alaan_project/domain/repo/CurrencyConvertorRepository.dart';

class CurrencyProvider extends ChangeNotifier {
  Map<String, String> currencies = {};
  List<String> currencyKeys = [];
  Map<String, double> rates = {};

  String selectedFromCurrency = "";
  String selectedToCurrency = "";
  String? convertedAmount;

  CurrencyConvertorRepository repository = CurrencyConvertorRepository();

  void fetchCurrencies() async {
    currencies = await repository.getCurrencies();
    currencyKeys = currencies.keys.toList();

    if (currencyKeys.isNotEmpty) {
      selectedFromCurrency = currencyKeys[0];
      selectedToCurrency = currencyKeys[1]; // Second currency
    }

    notifyListeners();
  }

  void fetchRates() async {
    rates = await repository.getConversionData();
    notifyListeners();
  }

  void setFromCurrency(String currencyCode) {
    selectedFromCurrency = currencyCode;
    notifyListeners();
  }

  void setToCurrency(String currencyCode) {
    selectedToCurrency = currencyCode;
    notifyListeners();
  }

  void setConvertedAmount(String? amount) {
    convertedAmount = amount;
    notifyListeners();
  }

}
