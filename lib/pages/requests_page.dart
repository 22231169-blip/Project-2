import 'package:flutter/material.dart';
import '../models/service_request.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../widgets/request_card.dart';
import 'request_details_page.dart';

class RequestsPage extends StatefulWidget {
  final UserModel user;
  const RequestsPage({super.key, required this.user});

  @override
  State<RequestsPage> createState() => _RequestsPageState();
}

class _RequestsPageState extends State<RequestsPage> {
  List<ServiceRequest> requests = [];
  bool loading = true;
  String statusFilter = 'All';
  String priorityFilter = 'All';
  bool urgentOnly = false;

  bool get isAdmin => widget.user.role == 'admin';

  @override
  void initState() {
    super.initState();
    loadRequests();
  }

  Future<void> loadRequests() async {
    final list = await ApiService.getRequests(userId: widget.user.userId, role: widget.user.role);
    setState(() {
      requests = list;
      loading = false;
    });
  }

  List<ServiceRequest> filteredRequests() {
    return requests.where((r) {
      bool okStatus = statusFilter == 'All' || r.status == statusFilter;
      bool okPriority = priorityFilter == 'All' || r.priority == priorityFilter;
      bool okUrgent = !urgentOnly || r.urgent == '1';
      return okStatus && okPriority && okUrgent;
    }).toList();
  }

  void openDetails(ServiceRequest request) async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => RequestDetailsPage(request: request, user: widget.user)),
    );
    loadRequests();
  }

  Widget buildFilters() {
    return Card(
      margin: const EdgeInsets.all(12),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(isAdmin ? 'Admin Filters' : 'Request Filters', style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', 'Pending', 'In Progress', 'Solved', 'Rejected'].map((s) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(s),
                      selected: statusFilter == s,
                      onSelected: (_) => setState(() => statusFilter = s),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 6),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['All', 'Low', 'Medium', 'High'].map((p) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: ChoiceChip(
                      label: Text(p == 'All' ? 'All Priority' : p),
                      selected: priorityFilter == p,
                      onSelected: (_) => setState(() => priorityFilter = p),
                    ),
                  );
                }).toList(),
              ),
            ),
            CheckboxListTile(
              value: urgentOnly,
              contentPadding: EdgeInsets.zero,
              title: const Text('Urgent only'),
              onChanged: (v) => setState(() => urgentOnly = v!),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visible = filteredRequests();

    return Scaffold(
      appBar: AppBar(
        title: Text(isAdmin ? 'Manage Requests' : 'My Requests'),
        actions: [IconButton(onPressed: loadRequests, icon: const Icon(Icons.refresh))],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                buildFilters(),
                Expanded(
                  child: visible.isEmpty
                      ? const Center(child: Text('No requests found.'))
                      : RefreshIndicator(
                          onRefresh: loadRequests,
                          child: ListView.builder(
                            itemCount: visible.length,
                            itemBuilder: (context, index) {
                              return RequestCard(
                                request: visible[index],
                                onTap: () => openDetails(visible[index]),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
    );
  }
}
