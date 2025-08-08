import 'package:flutter/material.dart';
import 'package:redat_mobile/features/employee/model/employee.dart';
import 'package:redat_mobile/features/employee/screens/employee_detail_screen.dart';
import 'package:redat_mobile/features/employee/widgets/employee_card.dart';
import 'package:redat_mobile/features/booking/screens/booking_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Employee> _favorites = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    // TODO: Load favorites from local storage or API
    // For now, using mock data
    await Future.delayed(const Duration(seconds: 1));
    
    // Mock favorites data
    final mockFavorites = [
      Employee(
        id: '1',
        firstName: 'Sarah',
        lastName: 'Johnson',
        email: 'sarah.johnson@email.com',
        phoneNumber: '+1-555-0123',
        address: '123 Main St, Downtown',
        religion: 'Christian',
        nationality: 'American',
        subcategoryId: '1',
        experienceYears: 5,
        availability: true,
        profilePicture: null,
        rating: 4.8,
        bio: 'Experienced professional cleaner with 5+ years of experience.',
        categoryName: 'Cleaning',
        subcategoryName: 'House Cleaning',
      ),
      Employee(
        id: '3',
        firstName: 'Michael',
        lastName: 'Chen',
        email: 'michael.chen@email.com',
        phoneNumber: '+1-555-0125',
        address: '789 Pine St, City Center',
        religion: 'Buddhist',
        nationality: 'Chinese',
        subcategoryId: '4',
        experienceYears: 8,
        availability: true,
        profilePicture: null,
        rating: 4.9,
        bio: 'Professional chef with culinary arts degree.',
        categoryName: 'Cooking',
        subcategoryName: 'Home Cooking',
      ),
    ];

    setState(() {
      _favorites = mockFavorites;
      _isLoading = false;
    });
  }

  void _removeFromFavorites(Employee employee) {
    setState(() {
      _favorites.removeWhere((e) => e.id == employee.id);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${employee.fullName} removed from favorites'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _favorites.add(employee);
            });
          },
        ),
      ),
    );
  }

  void _bookEmployee(Employee employee) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BookingScreen(employee: employee),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'My Favorites',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          if (_favorites.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep, color: Colors.red),
              onPressed: _showClearAllDialog,
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _favorites.isEmpty
              ? _buildEmptyState()
              : _buildFavoritesList(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            'No favorites yet',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Start exploring and add employees to your favorites',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[500],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              // Navigate to categories screen
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
            child: const Text('Explore Employees'),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        final employee = _favorites[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Column(
            children: [
              EmployeeCard(
                employee: employee,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EmployeeDetailScreen(
                        employee: employee,
                      ),
                    ),
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _bookEmployee(employee),
                        icon: const Icon(Icons.calendar_today),
                        label: const Text('Book Now'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blue,
                          side: const BorderSide(color: Colors.blue),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _removeFromFavorites(employee),
                        icon: const Icon(Icons.favorite),
                        label: const Text('Remove'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showClearAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All Favorites'),
        content: const Text(
          'Are you sure you want to remove all employees from your favorites? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _favorites.clear();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('All favorites cleared'),
                ),
              );
            },
            child: const Text(
              'Clear All',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }
} 