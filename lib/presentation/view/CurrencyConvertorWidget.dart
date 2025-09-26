import 'package:alaan_project/presentation/provider/CurrencyProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CurrencyConvertor extends StatefulWidget {
  const CurrencyConvertor({super.key});

  @override
  State<CurrencyConvertor> createState() => _CurrencyConvertorState();
}

class _CurrencyConvertorState extends State<CurrencyConvertor> {
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Provider.of<CurrencyProvider>(context, listen: false).fetchCurrencies();
    Provider.of<CurrencyProvider>(context, listen: false).fetchRates();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Currency Converter"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<CurrencyProvider>(
          builder: (context, provider, child) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Currency Converter",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          TextField(
                            controller: _textController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                              labelText: 'Enter amount',
                              prefixIcon: const Icon(Icons.money),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Text("From: ", style: TextStyle(fontSize: 16)),
                              const SizedBox(width: 10),
                              Expanded(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade400),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: DropdownButton<String>(
                                      value: provider.selectedFromCurrency,
                                      isExpanded: true,
                                      underline: const SizedBox(),
                                      icon: const Icon(Icons.arrow_drop_down),
                                      items: provider.currencyKeys.map((String key) {
                                        return DropdownMenuItem<String>(
                                          value: key,
                                          child: Text(provider.currencies[key] ?? key),
                                        );
                                      }).toList(),
                                      onChanged: (newValue) {
                                        if (newValue != null) {
                                          provider.setFromCurrency(newValue);
                                          provider.setConvertedAmount(null);
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Text("To: ", style: TextStyle(fontSize: 16)),
                              const SizedBox(width: 10),
                              Expanded(
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    border: Border.all(color: Colors.grey.shade400),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: DropdownButton<String>(
                                      value: provider.selectedToCurrency,
                                      isExpanded: true,
                                      underline: const SizedBox(),
                                      icon: const Icon(Icons.arrow_drop_down),
                                      items: provider.currencyKeys.map((String key) {
                                        return DropdownMenuItem<String>(
                                          value: key,
                                          child: Text(provider.currencies[key] ?? key),
                                        );
                                      }).toList(),
                                      onChanged: (newValue) {
                                        if (newValue != null) {
                                          provider.setToCurrency(newValue);
                                          provider.setConvertedAmount(null);
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () {
                                final amount = double.tryParse(_textController.text);
                                if (amount != null) {
                                  final from = provider.selectedFromCurrency;
                                  final to = provider.selectedToCurrency;
                                  final rates = provider.rates;
                                  provider.setConvertedAmount(
                                    convertCurrency(amount, from, to, rates),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Please enter a valid amount")),
                                  );
                                }
                              },
                              icon: const Icon(Icons.currency_exchange),
                              label: const Text("Convert"),
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                textStyle: const TextStyle(fontSize: 16),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  if (provider.convertedAmount != null)
                    Center(
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'Converted: ${provider.convertedAmount} ${provider.selectedToCurrency.toUpperCase()}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String convertCurrency(double amount, String from, String to, Map<String, double> rates) {
    final fromRate = rates[from];
    final toRate = rates[to];

    if (fromRate == null || toRate == null) {
      throw Exception("Currency rate not found");
    }

    return (amount * (toRate / fromRate)).toStringAsFixed(2);
  }
}
