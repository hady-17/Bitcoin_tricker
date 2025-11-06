//https://api-realtime.exrates.coinapi.io/v1/exchangerate/BTC/USD?apikey=YOUR_API_KEY_HERE
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class NetworkHelper {
  final String apiKey = '123456789ABCDEF'; // Replace with your actual API key

  String get url =>
      'https://api-realtime.exrates.coinapi.io/v1/exchangerate/BTC/USD?apikey=$apiKey';

  // Mock currency rates for testing
  final Map<String, double> currencyRates = {
    'AUD': 1.49,
    'BRL': 5.39,
    'CAD': 1.37,
    'CNY': 7.19,
    'EUR': 0.92,
    'GBP': 0.79,
    'HKD': 7.80,
    'IDR': 15800.0,
    'ILS': 3.70,
    'INR': 83.68,
    'JPY': 151.35,
    'MXN': 18.33,
    'NOK': 10.76,
    'NZD': 1.65,
    'PLN': 3.68,
    'RON': 4.66,
    'RUB': 92.84,
    'SEK': 10.58,
    'SGD': 1.34,
    'USD': 1.00,
    'ZAR': 18.33,
  };
  final Map<String, double> mockCryptoRates = {
    'BTC': 50000.0,
    'ETH': 4000.0,
    'LTC': 200.0,
  };

  Future getData() async {
    http.Response response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      String data = response.body;
      return jsonDecode(data);
    } else {
      print(response.statusCode);
    }
  }

  // This is a mock function to simulate network data for testing purposes based on model class Exchange
  Map<String, String> getMockDataBasedOnCurrency(
    String currency,
    String crypto,
  ) {
    return {
      'crypto': crypto,
      'currency': currency,
      'rate': (currencyRates[currency]! * mockCryptoRates[crypto]!)
          .toStringAsFixed(2),
    };
  }
}
