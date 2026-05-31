import 'package:flutter/material.dart';
import '../models/service_request.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';

class RequestDetailsPage extends StatefulWidget {
  final ServiceRequest request;
  final UserModel user;
  const RequestDetailsPage({super.key, required this.request, required this.user});

  @override
  State<RequestDetailsPage> createState() => _RequestDetailsPageState();
}

class _RequestDetailsPageState extends State<RequestDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _locationController;
  late TextEditingController _adminNoteController;
  late String priority;
  late String status;
  late bool urgent;
  late String assignedOffice;
  bool saving = false;

  bool get isAdmin => widget.user.role == 'admin';

  final List<String> offices = const [
    'Not assigned',
    'IT Office',
    'Student Affairs',
    'Registration Office',
    'Events Office',
    'Lost and Found Office',
    'Administration',
  ];

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.request.title);
    _descriptionController = TextEditingController(text: widget.request.description);
    _locationController = TextEditingController(text: widget.request.location);
    _adminNoteController = TextEditingController(text: widget.request.adminNote);
    priority = widget.request.priority;
    status = widget.request.status;
    urgent = widget.request.urgent == '1';
    assignedOffice = offices.contains(widget.request.assignedOffice) ? widget.request.assignedOffice : 'Not assigned';
  }

  void updateRequest() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      saving = true;
    });

    final success = await ApiService.updateRequest(
      requestId: widget.request.requestId,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      location: _locationController.text.trim(),
      priority: priority,
      urgent: urgent,
      status: status,
      adminNote: _adminNoteController.text.trim(),
      assignedOffice: assignedOffice,
    );

    setState(() {
      saving = false;
    });

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request updated')));
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Update failed')));
    }
  }

  void deleteRequest() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Request'),
        content: const Text('Are you sure you want to delete this request?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Delete')),
        ],
      ),
    );

    if (confirm != true) return;

    final success = await ApiService.deleteRequest(widget.request.requestId);
    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request deleted')));
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Delete failed')));
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _adminNoteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Request Details')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Submitted by: ${widget.request.fullName}'),
                      Text('Category: ${widget.request.categoryName}'),
                      Text('Created at: ${widget.request.createdAt}'),
                      Text('Current status: ${widget.request.status}'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              AppTextField(controller: _titleController, label: 'Title', icon: Icons.title, enabled: !isAdmin),
              const SizedBox(height: 12),
              AppTextField(controller: _descriptionController, label: 'Description', icon: Icons.description, maxLines: 3, enabled: !isAdmin),
              const SizedBox(height: 12),
              AppTextField(controller: _locationController, label: 'Location', icon: Icons.location_on, enabled: !isAdmin),
              const SizedBox(height: 12),
              if (isAdmin) ...[
                DropdownButtonFormField<String>(
                  value: status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: const [
                    DropdownMenuItem(value: 'Pending', child: Text('Pending')),
                    DropdownMenuItem(value: 'In Progress', child: Text('In Progress')),
                    DropdownMenuItem(value: 'Solved', child: Text('Solved')),
                    DropdownMenuItem(value: 'Rejected', child: Text('Rejected')),
                  ],
                  onChanged: (value) => setState(() => status = value!),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: assignedOffice,
                  decoration: const InputDecoration(
                    labelText: 'Assigned Office',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                  items: offices.map((office) {
                    return DropdownMenuItem(value: office, child: Text(office));
                  }).toList(),
                  onChanged: (value) => setState(() => assignedOffice = value!),
                ),
                const SizedBox(height: 12),
                AppTextField(controller: _adminNoteController, label: 'Admin Note', icon: Icons.note_alt, maxLines: 3),
                const SizedBox(height: 12),
              ],
              if (!isAdmin) ...[
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Assigned Office: $assignedOffice'),
                        const SizedBox(height: 4),
                        Text('Admin Note: ${_adminNoteController.text.isEmpty ? 'No note yet' : _adminNoteController.text}'),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              const Text('Priority', style: TextStyle(fontWeight: FontWeight.bold)),
              Row(
                children: [
                  Radio<String>(value: 'Low', groupValue: priority, onChanged: isAdmin ? null : (v) => setState(() => priority = v!)),
                  const Text('Low'),
                  Radio<String>(value: 'Medium', groupValue: priority, onChanged: isAdmin ? null : (v) => setState(() => priority = v!)),
                  const Text('Medium'),
                  Radio<String>(value: 'High', groupValue: priority, onChanged: isAdmin ? null : (v) => setState(() => priority = v!)),
                  const Text('High'),
                ],
              ),
              CheckboxListTile(
                value: urgent,
                contentPadding: EdgeInsets.zero,
                title: const Text('Urgent request'),
                onChanged: isAdmin ? null : (value) => setState(() => urgent = value!),
              ),
              const SizedBox(height: 12),
              saving ? const Center(child: CircularProgressIndicator()) : AppButton(text: isAdmin ? 'Save Admin Update' : 'Update My Request', icon: Icons.save, onPressed: updateRequest),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: deleteRequest,
                  icon: const Icon(Icons.delete, color: Colors.red),
                  label: const Text('Delete Request', style: TextStyle(color: Colors.red)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
