import 'package:flutter/material.dart';

void main() {
  runApp(const MeasureConverterApp());
}

class MeasureConverterApp extends StatelessWidget {
  const MeasureConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Measures Converter',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MeasureConverter(),
    );
  }
}

class MeasureConverter extends StatefulWidget {
  const MeasureConverter({super.key});

  @override
  _MeasureConverterState createState() => _MeasureConverterState();
}

class _MeasureConverterState extends State<MeasureConverter> {
  final TextEditingController _valueController = TextEditingController();
  String _fromUnit = 'kilometers';
  String _toUnit = 'miles';
  String _result = '';

  final Map<String, double> _conversionFactors = {
    'kilometersToMiles': 0.621371,
    'milesToKilometers': 1.60934,
    'kilogramsToPounds': 2.20462,
    'poundsToKilograms': 0.453592,
    'metersToFeet': 3.28084,
    'feetToMeters': 0.3048,
  };

  void _convert() {
    double value = double.tryParse(_valueController.text) ?? 0;
    double conversionFactor = 1;

    if (_fromUnit == 'kilometers' && _toUnit == 'miles') {
      conversionFactor = _conversionFactors['kilometersToMiles']!;
    } else if (_fromUnit == 'miles' && _toUnit == 'kilometers') {
      conversionFactor = _conversionFactors['milesToKilometers']!;
    } else if (_fromUnit == 'kilograms' && _toUnit == 'pounds') {
      conversionFactor = _conversionFactors['kilogramsToPounds']!;
    } else if (_fromUnit == 'pounds' && _toUnit == 'kilograms') {
      conversionFactor = _conversionFactors['poundsToKilograms']!;
    } else if (_fromUnit == 'meters' && _toUnit == 'feet') {
      conversionFactor = _conversionFactors['metersToFeet']!;
    } else if (_fromUnit == 'feet' && _toUnit == 'meters') {
      conversionFactor = _conversionFactors['feetToMeters']!;
    }

    double resultValue = value * conversionFactor;
    setState(() {
      _result =
      '${value.toStringAsFixed(1)} $_fromUnit is ${resultValue.toStringAsFixed(3)} $_toUnit';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          padding: const EdgeInsets.all(10),
          color: Colors.blue,
          child: const Center(
            child: Text(
              'Measures Converter',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              const Text('Value', style: TextStyle(fontSize: 18)),
              TextField(
                controller: _valueController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Enter value'),
              ),
              const SizedBox(height: 10),
              const Text('From', style: TextStyle(fontSize: 18)),
              Align(
                alignment: Alignment.centerLeft,
                child: DropdownButton<String>(
                  value: _fromUnit,
                  items: const [
                    DropdownMenuItem(value: 'kilometers', child: Text('Kilometers')),
                    DropdownMenuItem(value: 'miles', child: Text('Miles')),
                    DropdownMenuItem(value: 'kilograms', child: Text('Kilograms')),
                    DropdownMenuItem(value: 'pounds', child: Text('Pounds')),
                    DropdownMenuItem(value: 'meters', child: Text('Meters')),
                    DropdownMenuItem(value: 'feet', child: Text('Feet')),
                  ],
                  onChanged: (String? value) {
                    setState(() {
                      _fromUnit = value!;
                    });
                  },
                ),
              ),
              Container(height: 1.0, color: Colors.grey),
              const SizedBox(height: 10),
              const Text('To', style: TextStyle(fontSize: 18)),
              Align(
                alignment: Alignment.centerLeft,
                child: DropdownButton<String>(
                  value: _toUnit,
                  items: const [
                    DropdownMenuItem(value: 'kilometers', child: Text('Kilometers')),
                    DropdownMenuItem(value: 'miles', child: Text('Miles')),
                    DropdownMenuItem(value: 'kilograms', child: Text('Kilograms')),
                    DropdownMenuItem(value: 'pounds', child: Text('Pounds')),
                    DropdownMenuItem(value: 'meters', child: Text('Meters')),
                    DropdownMenuItem(value: 'feet', child: Text('Feet')),
                  ],
                  onChanged: (String? value) {
                    setState(() {
                      _toUnit = value!;
                    });
                  },
                ),
              ),
              Container(height: 1.0, color: Colors.grey),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _convert,
                child: const Text('Convert'),
              ),
              const SizedBox(height: 10),
              Text(
                _result,
                style: const TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
