// this is a model class for exchange rates of cryptocurrencies
class Exchange {
  final String crypto;
  final String currency;
  final double rate;

  Exchange({required this.crypto, required this.currency, required this.rate});

  factory Exchange.fromJson(
    Map<String, dynamic> json,
    String crypto,
    String currency,
  ) {
    return Exchange(
      crypto: crypto,
      currency: currency,
      rate: json['rate'].toDouble(),
    );
  }
}
