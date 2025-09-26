class CurrencyResponse {
  String? date;
  Map<String, double>? eur;

  CurrencyResponse({this.date, this.eur});

  factory CurrencyResponse.fromJson(Map<String, dynamic> json) {
    return CurrencyResponse(
      date: json['date'],
      eur: Map<String, double>.from(
        (json['eur'] as Map<String, dynamic>).map(
              (key, value) => MapEntry(key, (value as num).toDouble()),
        ),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date,
      'eur': eur,
    };
  }
}
