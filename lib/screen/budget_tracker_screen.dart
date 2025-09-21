import 'package:flutter/material.dart';

class BudgetTrackerScreen extends StatefulWidget {
  @override
  _BudgetTrackerScreenState createState() => _BudgetTrackerScreenState();
}

class _BudgetTrackerScreenState extends State<BudgetTrackerScreen> {
  double _totalBudget = 500000; // Example initial budget
  List<BudgetItem> _budgetItems = [
    BudgetItem("Office Expenses", 150000, 120000),
    BudgetItem("Travel Allowance", 100000, 85000),
    BudgetItem("Staff Salary", 200000, 200000),
    BudgetItem("Public Events", 50000, 35000),
  ];

  @override
  Widget build(BuildContext context) {
    double _usedBudget = _budgetItems.fold(0, (sum, item) => sum + item.used);
    double _remainingBudget = _totalBudget - _usedBudget;

    return Scaffold(
      appBar: AppBar(
        title: Text('MLA Budget Tracker'),
        backgroundColor: Colors.blue[700],
        elevation: 0,
      ),
      body: Column(
        children: [
          // Budget Summary Card
          Container(
            padding: EdgeInsets.all(16),
            color: Colors.blue[50],
            child: Column(
              children: [
                Text(
                  'Total Budget: ₹${_totalBudget.toStringAsFixed(2)}',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                LinearProgressIndicator(
                  value: _usedBudget / _totalBudget,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Used: ₹${_usedBudget.toStringAsFixed(2)}'),
                    Text('Remaining: ₹${_remainingBudget.toStringAsFixed(2)}'),
                  ],
                ),
              ],
            ),
          ),

          // Budget Items List
          Expanded(
            child: ListView.builder(
              itemCount: _budgetItems.length,
              itemBuilder: (context, index) {
                final item = _budgetItems[index];
                double percentage = (item.used / item.allocated) * 100;

                return Card(
                  margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  child: ListTile(
                    title: Text(item.category),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 5),
                        LinearProgressIndicator(
                          value: item.used / item.allocated,
                          backgroundColor: Colors.grey[300],
                          valueColor: AlwaysStoppedAnimation<Color>(
                              percentage > 90 ? Colors.red : Colors.green
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Allocated: ₹${item.allocated}'),
                            Text('Used: ₹${item.used}'),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Add new budget item functionality
          _showAddBudgetDialog(context);
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.blue[700],
      ),
    );
  }

  void _showAddBudgetDialog(BuildContext context) {
    // Implementation for adding new budget item
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Add Budget Item"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: InputDecoration(labelText: "Category")),
              TextField(decoration: InputDecoration(labelText: "Allocated Amount"), keyboardType: TextInputType.number),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () {
                // Add logic to save new budget item
                Navigator.pop(context);
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }
}

class BudgetItem {
  final String category;
  final double allocated;
  final double used;

  BudgetItem(this.category, this.allocated, this.used);
}