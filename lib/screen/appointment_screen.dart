import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AppointmentScreen extends StatefulWidget {
  @override
  _AppointmentScreenState createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  List<Appointment> _appointments = [
    Appointment(
      "Village Development Meeting",
      DateTime(2023, 12, 15, 10, 0),
      "Panchayat Office",
      "Discuss road construction in village area",
      "Approved",
      "Mr. Sharma (Sarpanch)",
    ),
    Appointment(
      "Public Grievance Hearing",
      DateTime(2023, 12, 16, 14, 0),
      "Constituency Office",
      "Water shortage issue in Sector 5",
      "Approved",
      "RWA President",
    ),
    Appointment(
      "School Inauguration",
      DateTime(2023, 12, 18, 11, 0),
      "Government School",
      "New building inauguration ceremony",
      "Approved",
      "School Principal",
    ),
  ];

  List<AppointmentRequest> _pendingRequests = [];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('MLA Appointments'),
          backgroundColor: const Color(0xFFFF9933),
          bottom: const TabBar(
            labelColor: Colors.white,            // ✅ Visible text
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'My Appointments'),
              Tab(text: 'Request Appointment'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // ---------- My Appointments ----------
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.orange[50],
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        DateFormat('MMMM yyyy').format(DateTime.now()),
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.calendar_today),
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _appointments.length,
                    itemBuilder: (context, index) {
                      final appointment = _appointments[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            vertical: 8, horizontal: 16),
                        child: ListTile(
                          leading: const CircleAvatar(
                            backgroundColor: Color(0xFFFF9933),
                            child: Icon(Icons.event, color: Colors.white),
                          ),
                          title: Text(
                            appointment.title,
                            style:
                            const TextStyle(fontWeight: FontWeight.bold),
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  const Icon(Icons.access_time, size: 16),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      DateFormat('dd MMM, hh:mm a')
                                          .format(appointment.time),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  const Icon(Icons.location_on, size: 16),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(appointment.location),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 3),
                              Text(
                                "Purpose: ${appointment.purpose}",
                                style: const TextStyle(
                                    fontStyle: FontStyle.italic),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  const Icon(Icons.person, size: 16),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child:
                                    Text("With: ${appointment.withPerson}"),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Chip(
                            label: Text(
                              appointment.status,
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 12),
                            ),
                            backgroundColor: appointment.status == "Approved"
                                ? Colors.green
                                : Colors.orange,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),

            // ---------- Request Appointment ----------
            SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Request Appointment with MLA',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  AppointmentRequestForm(onSubmit: (request) {
                    setState(() {
                      // Add to pending requests list
                      _pendingRequests.add(request);

                      // ✅ Also add to main appointments list as Pending
                      _appointments.add(
                        Appointment(
                          request.purpose,
                          request.preferredDate,
                          "To be confirmed",
                          request.purpose,
                          "Pending",
                          request.name,
                        ),
                      );
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Appointment request submitted successfully!'),
                      ),
                    );
                  }),
                  const SizedBox(height: 20),
                  const Divider(),
                  const Text(
                    'Your Pending Requests',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.4,
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _pendingRequests.length,
                      itemBuilder: (context, index) {
                        final request = _pendingRequests[index];
                        return Card(
                          child: ListTile(
                            title: Text(request.purpose,
                                overflow: TextOverflow.ellipsis),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Requested by: ${request.name}'),
                                Text('Phone: ${request.phone}'),
                                Text(
                                  'Preferred Date: ${DateFormat('dd MMM yyyy').format(request.preferredDate)}',
                                ),
                              ],
                            ),
                            trailing: Chip(
                              label: Text(
                                request.status,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                              backgroundColor: Colors.orange,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------- Models ----------------
class Appointment {
  final String title;
  final DateTime time;
  final String location;
  final String purpose;
  final String status;
  final String withPerson;

  Appointment(this.title, this.time, this.location, this.purpose, this.status,
      this.withPerson);
}

class AppointmentRequest {
  final String name;
  final String purpose;
  String status;
  final DateTime preferredDate;
  final String phone;

  AppointmentRequest(
      this.name, this.purpose, this.status, this.preferredDate, this.phone);
}

// ---------------- Form ----------------
class AppointmentRequestForm extends StatefulWidget {
  final Function(AppointmentRequest) onSubmit;
  const AppointmentRequestForm({required this.onSubmit, Key? key})
      : super(key: key);

  @override
  _AppointmentRequestFormState createState() => _AppointmentRequestFormState();
}

class _AppointmentRequestFormState extends State<AppointmentRequestForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _purposeController = TextEditingController();
  final _phoneController = TextEditingController();
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Your Name',
              border: OutlineInputBorder(),
            ),
            validator: (v) =>
            v == null || v.isEmpty ? 'Please enter your name' : null,
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _phoneController,
            decoration: const InputDecoration(
              labelText: 'Phone Number',
              border: OutlineInputBorder(),
            ),
            keyboardType: TextInputType.phone,
            validator: (v) {
              if (v == null || v.isEmpty) return 'Please enter your phone';
              if (v.length != 10) return 'Enter valid 10-digit number';
              return null;
            },
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: _purposeController,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Purpose of Meeting',
              border: OutlineInputBorder(),
              hintText: 'Explain in detail why you want to meet the MLA',
            ),
            validator: (v) {
              if (v == null || v.isEmpty) {
                return 'Please describe the purpose';
              }
              if (v.length < 20) {
                return 'Please provide at least 20 characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Preferred Date'),
            subtitle: Text(DateFormat('dd MMM yyyy').format(_selectedDate)),
            trailing: IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 30)),
                );
                if (picked != null) {
                  setState(() => _selectedDate = picked);
                }
              },
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                widget.onSubmit(
                  AppointmentRequest(
                    _nameController.text,
                    _purposeController.text,
                    "Pending",
                    _selectedDate,
                    _phoneController.text,
                  ),
                );
                _nameController.clear();
                _phoneController.clear();
                _purposeController.clear();
                setState(() {
                  _selectedDate = DateTime.now().add(const Duration(days: 1));
                });
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF9933),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Submit Request'),
          ),
        ],
      ),
    );
  }
}
