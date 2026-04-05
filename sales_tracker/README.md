# Sales Tracker (Lite CRM)

A lightweight, professional Flutter mobile application designed for sales teams to track business leads, monitor customer status, and manage potential sales pipelines. 

This project was developed as a technical demonstration of **Clean UI**, **State Management**, and **REST API integration** in a business automation context.

## Key Features
- **Lead Dashboard:** A clean overview of all current business leads with status indicators.
- **Dynamic Filtering:** Categorize leads into "Hot", "Warm", or "Cold" based on sales potential.
- **Real-time Add:** Seamlessly add new leads to the tracker via a validated form.
- **Mock API Integration:** Demonstrates handling asynchronous data fetching and JSON parsing.
- **Material 3 UI:** Modern, enterprise-ready design using the latest Flutter components.

## Tech Stack
- **Framework:** Flutter (Stable)
- **Language:** Dart
- **State Management:** Provider (ChangeNotifier)
- **Networking:** HTTP package for REST API communication
- **Architecture:** Simplified Layered Architecture (Models, Services, Providers, Screens)

##  Project Structure
```text
lib/
├── models/      # Lead data models & JSON serialization
├── services/    # API communication logic
├── providers/   # Global state management
├── screens/     # UI Views (Home & Add Lead)
└── main.dart    # Application entry point & Provider setup