import 'package:flutter/material.dart';
import 'package:redat_mobile/core/services/employee_service.dart';
import 'package:redat_mobile/features/employee/model/employee.dart';
import 'package:redat_mobile/features/employee/screens/employee_detail_screen.dart';
import 'package:redat_mobile/features/employee/widgets/employee_card.dart';
import 'package:redat_mobile/features/category/model/category.dart';
import 'package:redat_mobile/features/category/model/subcategory.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Employee> _searchResults = [];
  List<Category> _categories = [];
  List<Subcategory> _subcategories = [];
  Category? _selectedCategory;
  Subcategory? _selectedSubcategory;
  bool _isLoading = false;
  bool _showOnlyAvailable = false;

  @override
  void initState() {
    super.initState();
    _categories = EmployeeService.getCategories();
    _loadAllEmployees();
  }

  void _loadAllEmployees() {
    setState(() {
      _isLoading = true;
    });

    // Load employees from all subcategories
    final allEmployees = <Employee>[];
    for (final category in _categories) {
      final subcategories = EmployeeService.getSubcategoriesByCategory(
        category.id,
      );
      for (final subcategory in subcategories) {
        allEmployees.addAll(
          EmployeeService.getEmployeesBySubcategory(subcategory.id),
        );
      }
    }

    setState(() {
      _searchResults = allEmployees;
      _isLoading = false;
    });
  }

  void _performSearch() {
    final query = _searchController.text.trim();

    setState(() {
      _isLoading = true;
    });

    final results = EmployeeService.searchEmployees(
      query: query.isEmpty ? null : query,
      categoryId: _selectedCategory?.id,
      subcategoryId: _selectedSubcategory?.id,
      availability: _showOnlyAvailable ? true : null,
    );

    setState(() {
      _searchResults = results;
      _isLoading = false;
    });
  }

  void _onCategoryChanged(Category? category) {
    setState(() {
      _selectedCategory = category;
      _selectedSubcategory = null;
      if (category != null) {
        _subcategories = EmployeeService.getSubcategoriesByCategory(
          category.id,
        );
      } else {
        _subcategories = [];
      }
    });
    _performSearch();
  }

  void _onSubcategoryChanged(Subcategory? subcategory) {
    setState(() {
      _selectedSubcategory = subcategory;
    });
    _performSearch();
  }

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'Find Employees',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            color: Colors.white,
            child: Column(
              children: [
                // Search Input
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search by name, skill...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        _performSearch();
                      },
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  onChanged: (value) => _performSearch(),
                ),

                const SizedBox(height: 12),

                // Category and Subcategory
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<Category>(
                        value: _selectedCategory,
                        isDense: true,
                        decoration: InputDecoration(
                          labelText: 'Category',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        items: [
                          const DropdownMenuItem<Category>(
                            value: null,
                            child: Text('All Categories'),
                          ),
                          ..._categories.map(
                            (c) =>
                                DropdownMenuItem(value: c, child: Text(c.name)),
                          ),
                        ],
                        onChanged: _onCategoryChanged,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<Subcategory>(
                        value: _selectedSubcategory,
                        isDense: true,
                        isExpanded: true,
                        decoration: InputDecoration(
                          labelText: 'Subcategory',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        items: [
                          const DropdownMenuItem<Subcategory>(
                            value: null,
                            child: Text('All Subcategories'),
                          ),
                          ..._subcategories.map(
                            (s) =>
                                DropdownMenuItem(value: s, child: Text(s.name)),
                          ),
                        ],
                        onChanged: _onSubcategoryChanged,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Availability checkbox
                Row(
                  children: [
                    Checkbox(
                      value: _showOnlyAvailable,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                      onChanged: (val) {
                        setState(() => _showOnlyAvailable = val ?? false);
                        _performSearch();
                      },
                    ),
                    const Text("Only show available"),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),

          // Results
          Expanded(
            child:
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _searchResults.isEmpty
                    ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.sentiment_dissatisfied,
                            size: 64,
                            color: Colors.grey.shade400,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No results found',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Try a different keyword or filter',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey.shade500,
                            ),
                          ),
                        ],
                      ),
                    )
                    : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: _searchResults.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final employee = _searchResults[index];
                        return EmployeeCard(
                          employee: employee,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (_) => EmployeeDetailScreen(
                                      employee: employee,
                                    ),
                              ),
                            );
                          },
                        );
                      },
                    ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
