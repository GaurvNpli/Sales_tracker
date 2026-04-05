import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/lead_provider.dart';
import 'add_lead_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Zylux Sales Tracker'),
      ),
      body: Consumer<LeadProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.leads.isEmpty) {
            return const Center(child: Text('No leads found'));
          }
          return ListView.builder(
            itemCount: provider.leads.length,
            itemBuilder: (context, index) {
              final lead = provider.leads[index];
              final isHot = lead.status == 'Hot';
              final isCold = lead.status == 'Cold';
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: ListTile(
                  title: Text(lead.name),
                  subtitle: Text(lead.email),
                  trailing: Chip(
                    label: Text(
                      lead.status,
                      style: const TextStyle(color: Colors.white),
                    ),
                    backgroundColor: isHot
                        ? Colors.red
                        : (isCold ? Colors.blue : Colors.orange),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddLeadScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
