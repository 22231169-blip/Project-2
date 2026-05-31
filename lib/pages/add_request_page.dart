import 'package:flutter/material.dart';
import '../models/category_model.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../widgets/app_button.dart';
import '../widgets/app_text_field.dart';

class AddRequestPage extends StatefulWidget {
  final UserModel user;
  const AddRequestPage({super.key, required this.user});

  @override
  State<AddRequestPage> createState() => _AddRequestPageState();
}

class _AddRequestPageState extends State<AddRequestPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();

  List<CategoryModel> categories = [];
  CategoryModel? selectedCategory;
  String priority = 'Medium';
  bool urgent = false;
  bool loading = true;
  bool saving = false;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  void loadCategories() async {
    final list = await ApiService.getCategories();
    setState(() {
      categories = list;
      if (categories.isNotEmpty) selectedCategory = categories[0];
      loading = false;
    });
  }

  void submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Select category')));
      return;
    }

    setState(() {
      saving = true;
    });

    final success = await ApiService.addRequest(
      userId: widget.user.userId,
      categoryId: selectedCategory!.categoryId,
      title: _titleController.text.trim(),
      description: _descriptionController.text.trim(),
      location: _locationController.text.trim(),
      priority: priority,
      urgent: urgent,
    );

    setState(() {
      saving = false;
    });

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request added successfully')));
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Failed to add request')));
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Service Request')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppTextField(controller: _titleController, label: 'Request Title', icon: Icons.title),
                    const SizedBox(height: 12),
                    AppTextField(controller: _descriptionController, label: 'Description', icon: Icons.description, maxLines: 3),
                    const SizedBox(height: 12),
                    AppTextField(controller: _locationController, label: 'Location', icon: Icons.location_on),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<CategoryModel>(
                      value: selectedCategory,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        prefixIcon: Icon(Icons.category),
                        border: OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      items: categories.map((cat) {
                        return DropdownMenuItem(value: cat, child: Text(cat.categoryName));
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedCategory = value;
                        });
                      },
                    ),
                    const SizedBox(height: 14),
                    const Text('Priority', style: TextStyle(fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        Radio<String>(value: 'Low', groupValue: priority, onChanged: (v) => setState(() => priority = v!)),
                        const Text('Low'),
                        Radio<String>(value: 'Medium', groupValue: priority, onChanged: (v) => setState(() => priority = v!)),
                        const Text('Medium'),
                        Radio<String>(value: 'High', groupValue: priority, onChanged: (v) => setState(() => priority = v!)),
                        const Text('High'),
                      ],
                    ),
                    CheckboxListTile(
                      value: urgent,
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Mark as urgent'),
                      onChanged: (value) {
                        setState(() {
                          urgent = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    saving ? const Center(child: CircularProgressIndicator()) : AppButton(text: 'Submit Request', icon: Icons.send, onPressed: submit),
                  ],
                ),
              ),
            ),
    );
  }
}
