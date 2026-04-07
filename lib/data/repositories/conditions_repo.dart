import 'package:flutter/services.dart';
import 'dart:convert';
import '../models/condition.dart';

class ConditionsRepository {
  List<EmergencyCondition>? _cache;

  Future<List<EmergencyCondition>> loadConditions() async {
    if (_cache != null) return _cache!;
    final jsonString = await rootBundle.loadString('assets/data/conditions.json');
    final List<dynamic> jsonList = jsonDecode(jsonString) as List<dynamic>;
    _cache = jsonList
        .map((e) => EmergencyCondition.fromJson(e as Map<String, dynamic>))
        .toList();
    return _cache!;
  }

  EmergencyCondition? findById(List<EmergencyCondition> conditions, String id) {
    try {
      return conditions.firstWhere((c) => c.id == id);
    } catch (_) {
      return null;
    }
  }
}
