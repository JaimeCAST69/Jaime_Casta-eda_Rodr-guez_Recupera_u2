import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import '../models/plant.dart';

class PlantProvider with ChangeNotifier {
  List<Plant> _plants = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Plant> get plants => _plants;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadPlants() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final String response = await rootBundle.loadString('assets/plants.json');
      final List<dynamic> data = json.decode(response);
      _plants = data.map((json) => Plant.fromJson(json)).toList();
    } catch (e) {
      _errorMessage = 'Error al cargar las plantas: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
