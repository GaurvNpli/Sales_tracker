import 'package:flutter/material.dart';
import '../models/lead_model.dart';
import '../services/api_service.dart';

class LeadProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<Lead> _leads = [];
  bool _isLoading = false;

  List<Lead> get leads => _leads;
  bool get isLoading => _isLoading;

  Future<void> fetchLeads() async {
    _isLoading = true;
    notifyListeners();
    try {
      _leads = await _apiService.fetchLeads();
    } catch (e) {
      // Ignore error for simplicity
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void addLead(Lead lead) {
    _leads.add(lead);
    notifyListeners();
  }
}
