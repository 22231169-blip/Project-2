import 'package:flutter/material.dart';
import '../models/service_request.dart';

class RequestCard extends StatelessWidget {
  final ServiceRequest request;
  final VoidCallback onTap;

  const RequestCard({super.key, required this.request, required this.onTap});

  Color statusColor() {
    if (request.status == 'Solved') return Colors.green;
    if (request.status == 'In Progress') return Colors.blue;
    if (request.status == 'Rejected') return Colors.red;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: statusColor().withOpacity(0.15),
          child: Icon(Icons.assignment, color: statusColor()),
        ),
        title: Text(
          request.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Student: ${request.fullName}'),
              Text('Category: ${request.categoryName}'),
              Text('Office: ${request.assignedOffice}'),
              Text('Priority: ${request.priority}'),
            ],
          ),
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(request.status, style: TextStyle(color: statusColor(), fontWeight: FontWeight.bold)),
            if (request.urgent == '1') const Text('Urgent', style: TextStyle(color: Colors.red, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
