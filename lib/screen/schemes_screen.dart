import 'package:flutter/material.dart';

class SchemesScreen extends StatefulWidget {
  const SchemesScreen({super.key});

  @override
  State<SchemesScreen> createState() => _SchemesScreenState();
}

class _SchemesScreenState extends State<SchemesScreen> {
  final List<Scheme> _allSchemes = [
    Scheme(
      name: 'Pradhan Mantri Awas Yojana',
      category: 'Housing',
      description: 'Affordable housing for all by 2022',
      eligibility: 'Economically weaker sections, low and middle income groups',
      benefits: 'Subsidy on home loan interest rates up to ₹2.67 lakh',
      icon: Icons.house,
      color: Colors.blue,
      lastDate: '31-Dec-2024',
    ),
    Scheme(
      name: 'Ayushman Bharat Yojana',
      category: 'Health',
      description: 'National Health Protection Scheme',
      eligibility: 'Families based on deprivation criteria in SECC database',
      benefits: 'Health coverage of ₹5 lakh per family per year',
      icon: Icons.medical_services,
      color: Colors.green,
      lastDate: 'Ongoing',
    ),
    Scheme(
      name: 'PM Kisan Samman Nidhi',
      category: 'Agriculture',
      description: 'Income support scheme for farmers',
      eligibility: 'Small and marginal farmer families',
      benefits: '₹6,000 per year in three equal installments',
      icon: Icons.agriculture,
      color: Colors.orange,
      lastDate: 'Ongoing',
    ),
    Scheme(
      name: 'Ujjwala Yojana',
      category: 'Social Welfare',
      description: 'Free LPG connections to women from BPL households',
      eligibility: 'Women from Below Poverty Line families',
      benefits: 'Free LPG connection, first refill and stove free of cost',
      icon: Icons.fireplace,
      color: Colors.red,
      lastDate: 'Ongoing',
    ),
    Scheme(
      name: 'Startup India',
      category: 'Employment',
      description: 'Support for entrepreneurs and startups',
      eligibility: 'Registered startups meeting DPIIT definition',
      benefits: 'Tax benefits, funding support, and easier compliance',
      icon: Icons.business_center,
      color: Colors.purple,
      lastDate: 'Ongoing',
    ),
    Scheme(
      name: 'Digital India',
      category: 'Technology',
      description: 'Digital empowerment of citizens',
      eligibility: 'All citizens, businesses and government departments',
      benefits: 'Digital infrastructure, digital literacy, and digital services',
      icon: Icons.laptop,
      color: Colors.teal,
      lastDate: 'Ongoing',
    ),
  ];

  List<Scheme> _filteredSchemes = [];
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';

  @override
  void initState() {
    super.initState();
    _filteredSchemes = _allSchemes;
  }

  void _filterSchemes(String query, String category) {
    setState(() {
      _filteredSchemes = _allSchemes.where((scheme) {
        final matchesQuery = scheme.name.toLowerCase().contains(query.toLowerCase()) ||
            scheme.description.toLowerCase().contains(query.toLowerCase());
        final matchesCategory = category == 'All' || scheme.category == category;
        return matchesQuery && matchesCategory;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['All', ..._allSchemes.map((s) => s.category).toSet().toList()];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Government Schemes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Filter by Category'),
                  content: SizedBox(
                    width: double.maxFinite,
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(categories[index]),
                          trailing: _selectedCategory == categories[index]
                              ? const Icon(Icons.check, color: Colors.blue)
                              : null,
                          onTap: () {
                            setState(() {
                              _selectedCategory = categories[index];
                              _filterSchemes(_searchController.text, _selectedCategory);
                            });
                            Navigator.pop(context);
                          },
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search schemes...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _filterSchemes('', _selectedCategory);
                  },
                ),
              ),
              onChanged: (value) => _filterSchemes(value, _selectedCategory),
            ),
          ),
          if (_selectedCategory != 'All')
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Chip(
                label: Text('Category: $_selectedCategory'),
                onDeleted: () {
                  setState(() {
                    _selectedCategory = 'All';
                    _filterSchemes(_searchController.text, 'All');
                  });
                },
              ),
            ),
          Expanded(
            child: _filteredSchemes.isEmpty
                ? const Center(
              child: Text(
                'No schemes found',
                style: TextStyle(fontSize: 18),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: _filteredSchemes.length,
              itemBuilder: (context, index) {
                final scheme = _filteredSchemes[index];
                return SchemeCard(scheme: scheme);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class Scheme {
  final String name;
  final String category;
  final String description;
  final String eligibility;
  final String benefits;
  final IconData icon;
  final Color color;
  final String lastDate;

  Scheme({
    required this.name,
    required this.category,
    required this.description,
    required this.eligibility,
    required this.benefits,
    required this.icon,
    required this.color,
    required this.lastDate,
  });
}

class SchemeCard extends StatelessWidget {
  final Scheme scheme;

  const SchemeCard({super.key, required this.scheme});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(scheme.icon, color: scheme.color, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    scheme.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Chip(
                  label: Text(
                    scheme.category,
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                  backgroundColor: scheme.color,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              scheme.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 12),
            const Text(
              'Eligibility:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(scheme.eligibility),
            const SizedBox(height: 8),
            const Text(
              'Benefits:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(scheme.benefits),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Last Date: ${scheme.lastDate}',
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
                ElevatedButton(
                  onPressed: () {
                    // Handle apply action
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Apply for Scheme'),
                        content: Text('Would you like to apply for ${scheme.name}?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Application for ${scheme.name} submitted!'),
                                ),
                              );
                            },
                            child: const Text('Apply'),
                          ),
                        ],
                      ),
                    );
                  },
                  child: const Text('Apply Now'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}