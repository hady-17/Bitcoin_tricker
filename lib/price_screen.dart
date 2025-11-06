import 'dart:io' show Platform;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'coin_data.dart';
import 'networking/networking.dart';

class PriceScreen extends StatefulWidget {
  @override
  _PriceScreenState createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  String selectedCurrency = 'USD';
  String coinValue1 = '?';
  String coinValue2 = '?';
  String coinValue3 = '?';
  String coinValue = '?';
  String coinType1 = 'BTC';
  String coinType2 = 'ETH';
  String coinType3 = 'LTC';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('🤑 Coin Ticker'),
          backgroundColor: Colors.lightBlueAccent,
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 0),
              child: Card(
                color: Colors.lightBlueAccent,
                elevation: 5.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 15.0,
                    horizontal: 28.0,
                  ),
                  child: Text(
                    '1 $coinType1 = $coinValue1 $selectedCurrency',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20.0, color: Colors.white),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 0),
              child: Card(
                color: Colors.lightBlueAccent,
                elevation: 5.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 15.0,
                    horizontal: 28.0,
                  ),
                  child: Text(
                    '1 $coinType2 = $coinValue2 $selectedCurrency',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20.0, color: Colors.white),
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 0),
              child: Card(
                color: Colors.lightBlueAccent,
                elevation: 5.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 15.0,
                    horizontal: 28.0,
                  ),
                  child: Text(
                    '1 $coinType3 = $coinValue3 $selectedCurrency',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20.0, color: Colors.white),
                  ),
                ),
              ),
            ),

            Container(
              height: 150.0,
              alignment: Alignment.center,
              padding: EdgeInsets.only(bottom: 30.0),
              color: Colors.lightBlue,
              // DropdownButton for Android and CupertinoPicker for iOS
              child: Platform.isIOS ? iosPicker() : androidDropdown(),
            ),
          ],
        ),
      ),
    );
  }

  Widget iosPicker() {
    return CupertinoPicker(
      itemExtent: 32.0,
      onSelectedItemChanged: (int index) {
        setState(() {
          selectedCurrency = currenciesList[index];
          getData(coinType1);
        });
      },
      children: currenciesList.map<Widget>((String currency) {
        return Center(
          child: Text(
            currency,
            style: TextStyle(
              color: currency == selectedCurrency ? Colors.white : Colors.black,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget androidDropdown() {
    return DropdownButton<String>(
      value: selectedCurrency,
      dropdownColor: Colors.lightBlue,
      items: currenciesList.map<DropdownMenuItem<String>>((String value) {
        return DropdownMenuItem<String>(value: value, child: Text(value));
      }).toList(),
      onChanged: (String? newValue) {
        setState(() {
          selectedCurrency = newValue!;
          getData(coinType1);
        });
      },
    );
  }

  void getData(String crypto) async {
    NetworkHelper networkHelper = NetworkHelper();
    var data1 = networkHelper.getMockDataBasedOnCurrency(
      selectedCurrency,
      crypto,
    );
    var data2 = networkHelper.getMockDataBasedOnCurrency(
      selectedCurrency,
      coinType2,
    );
    var data3 = networkHelper.getMockDataBasedOnCurrency(
      selectedCurrency,
      coinType3,
    );
    setState(() {
      coinValue1 = data1['rate']!;
      coinValue2 = data2['rate']!;
      coinValue3 = data3['rate']!;
    });
  }
}
