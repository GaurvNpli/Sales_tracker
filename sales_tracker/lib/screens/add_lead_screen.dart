import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/lead_model.dart';
import '../providers/lead_provider.dart';

class AddLeadScreen extends StatefulWidget {
  const AddLeadScreen({super.key});

  @override
  State<AddLeadScreen> createState() => _AddLeadScreenState();
}

class _AddLeadScreenState extends State<AddLeadScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _email = '';
  String _status = 'Cold';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Lead')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: 'Name'),
                validator: (val) =>
                    val == null || val.isEmpty ? 'Please enter a name' : null,
                onSaved: (val) => _name = val ?? '',
              ),
              const SizedBox(height: 10),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (val) {
                  if (val == null || val.isEmpty) return 'Please enter an email';
                  if (!val.contains('@')) return 'Please enter a valid email';
                  return null;
                },
                onSaved: (val) => _email = val ?? '',
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: _status,
                items: ['Hot', 'Warm', 'Cold']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (val) => setState(() => _status = val!),
                decoration: const InputDecoration(labelText: 'Status'),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      final newLead = Lead(
                        id: DateTime.now().toString(),
                        name: _name,
                        email: _email,
                        status: _status,
                      );
                      context.read<LeadProvider>().addLead(newLead);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Lead Added Successfully!')),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Save Lead'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
