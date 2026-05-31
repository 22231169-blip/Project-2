import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';
import '../services/session_service.dart';
import '../widgets/app_button.dart';
import '../widgets/dashboard_card.dart';
import 'add_request_page.dart';
import 'login_page.dart';
import 'requests_page.dart';
import 'students_page.dart';

class DashboardPage extends StatefulWidget {
  final UserModel user;
  const DashboardPage({super.key, required this.user});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int total = 0;
  int pending = 0;
  int inProgress = 0;
  int solved = 0;
  int rejected = 0;
  int urgent = 0;
  bool loading = true;

  bool get isAdmin => widget.user.role == 'admin';

  @override
  void initState() {
    super.initState();
    loadDashboard();
  }

  void loadDashboard() async {
    final data = await ApiService.getDashboardData(userId: widget.user.userId, role: widget.user.role);
    setState(() {
      total = int.parse(data['total'].toString());
      pending = int.parse(data['pending'].toString());
      inProgress = int.parse(data['in_progress'].toString());
      solved = int.parse(data['solved'].toString());
      rejected = int.parse(data['rejected'].toString());
      urgent = int.parse(data['urgent'].toString());
      loading = false;
    });
  }

  void openRequests() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => RequestsPage(user: widget.user)),
    );
    loadDashboard();
  }

  void openAddRequest() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => AddRequestPage(user: widget.user)),
    );
    loadDashboard();
  }

  void openStudents() async {
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const StudentsPage()),
    );
  }

  void logout() async {
    await SessionService.clear();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isAdmin ? 'Admin Dashboard' : 'Student Dashboard'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: loadDashboard),
          IconButton(icon: const Icon(Icons.logout), tooltip: 'Logout', onPressed: logout),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async => loadDashboard(),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    'Welcome, ${widget.user.fullName}',
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    isAdmin ? 'Role: Admin - University Office Employee' : 'Role: Student',
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 18),
                  DashboardCard(title: isAdmin ? 'All Requests' : 'My Requests', value: '$total', icon: Icons.list_alt, color: Colors.blue),
                  DashboardCard(title: 'Pending', value: '$pending', icon: Icons.hourglass_top, color: Colors.orange),
                  DashboardCard(title: 'In Progress', value: '$inProgress', icon: Icons.sync, color: Colors.indigo),
                  DashboardCard(title: 'Solved', value: '$solved', icon: Icons.check_circle, color: Colors.green),
                  DashboardCard(title: 'Rejected', value: '$rejected', icon: Icons.cancel, color: Colors.red),
                  DashboardCard(title: 'Urgent', value: '$urgent', icon: Icons.priority_high, color: Colors.deepOrange),
                  const SizedBox(height: 18),
                  if (!isAdmin) AppButton(text: 'Add New Request', icon: Icons.add, onPressed: openAddRequest),
                  if (!isAdmin) const SizedBox(height: 12),
                  AppButton(text: isAdmin ? 'Manage Requests' : 'View My Requests', icon: Icons.assignment, onPressed: openRequests),
                  if (isAdmin) const SizedBox(height: 12),
                  if (isAdmin) AppButton(text: 'Registered Students', icon: Icons.people, onPressed: openStudents),
                  const SizedBox(height: 20),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        isAdmin
                            ? 'Admin can filter requests, update status, assign offices, add notes, delete requests, and view students.'
                            : 'Student can create university service requests and track the admin response.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
