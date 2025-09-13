import 'package:flutter/material.dart';
import 'package:myapp/utils/hmp_calculator.dart';

class DataInputScreen extends StatefulWidget {
  const DataInputScreen({super.key});

  @override
  State<DataInputScreen> createState() => _DataInputScreenState();
}

class _DataInputScreenState extends State<DataInputScreen> {
  final _formKey = GlobalKey<FormState>();
  double _locationValue = 0.0;
  double _pollutionIndex = 0.0;
  double _heavyMetalPollutionIndex = 0.0;
  double _contaminationFactor = 0.0;
  double _ecologicalRiskIndex = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Input'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Location',
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter location';
                  }
                  return null;
                },
              ),
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Value',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter value';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
                onSaved: (value) {
                  _locationValue = double.parse(value!);
                },
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    setState(() {
                      _pollutionIndex = calculatePollutionIndex(_locationValue);
                      _heavyMetalPollutionIndex =
                          calculateHeavyMetalPollutionIndex(_locationValue);
                      _contaminationFactor =
                          calculateContaminationFactor(_locationValue);
                      _ecologicalRiskIndex =
                          calculateEcologicalRiskIndex(_locationValue);
                    });
                  }
                },
                child: const Text('Submit'),
              ),
              const SizedBox(height: 20),
              Text('Pollution Index: $_pollutionIndex'),
              Text('Heavy Metal Pollution Index: $_heavyMetalPollutionIndex'),
              Text('Contamination Factor: $_contaminationFactor'),
              Text('Ecological Risk Index: $_ecologicalRiskIndex'),
            ],
          ),
        ),
      ),
    );
  }
}
