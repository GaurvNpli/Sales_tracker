# PROJ: ZyluxSales-Lite (CRM Portfolio)
# GOAL: Junior-level Flutter/Dart CRUD app for Zylux IT Solution interview.

## 1. TECH STACK (ENTRY LEVEL)
- Framework: Flutter Stable
- State: Provider (Single ChangeNotifier)
- Network: http package
- Data: Manual JSON (Factory methods)
- UI: Material 3 (Theme: Blue/Grey)

## 2. FILE STRUCTURE (MANDATORY)
lib/
├── models/ lead_model.dart (id, name, status, phone)
├── services/ api_service.dart (fetchLeads, addLead)
├── providers/ lead_provider.dart (List<Lead>, isLoading)
├── screens/ 
│   ├── home_screen.dart (ListView.builder)
│   └── add_lead_screen.dart (Form + Validation)
└── main.dart (MultiProvider setup)

## 3. CORE LOGIC REQUIREMENTS
- Model: String id, String name, String email, String status (Hot, Warm, Cold).
- API Service: Use 'https://jsonplaceholder.typicode.com/users' as mock source. 
- State: `notifyListeners()` on data fetch and local add.
- Form: Validate for empty fields and valid email format.

## 4. UI SPECIFICATIONS
- AppBar: "Zylux Sales Tracker"
- Lead Card: Display Name + Status Chip (Color code: Hot=Red, Cold=Blue).
- Action: FloatingActionButton to navigate to Add Lead.
- Feedback: Use SnackBar after adding a lead.

## 5. AGENT INSTRUCTIONS
1. Create models/lead_model.dart first.
2. Implement lib/services/api_service.dart using `http.get`.
3. Build lib/providers/lead_provider.dart to manage the list.
4. Setup lib/main.dart with `ChangeNotifierProvider`.
5. Code UI screens using standard Material widgets (Card, ListTile, TextField).
6. KEEP CODE BASIC: No advanced patterns, just clean, readable Dart.