import 'package:redat_mobile/features/employee/model/employee.dart';
import 'package:redat_mobile/features/category/model/category.dart';
import 'package:redat_mobile/features/category/model/subcategory.dart';
import 'package:redat_mobile/core/utils/image_utils.dart';

class EmployeeService {
  // Mock data for categories
  static List<Category> getCategories() {
    return [
      Category(
        id: '1',
        name: 'Cleaning',
        imageUrl: ImageUtils.getCategoryImagePath('cleaning'),
        description: 'Professional cleaning services',
        employeeCount: 45,
      ),
      Category(
        id: '2',
        name: 'Cooking',
        imageUrl: ImageUtils.getCategoryImagePath('cooking'),
        description: 'Expert chefs and cooks',
        employeeCount: 32,
      ),
      Category(
        id: '3',
        name: 'Laundry',
        imageUrl: ImageUtils.getCategoryImagePath('laundry'),
        description: 'Laundry and ironing services',
        employeeCount: 28,
      ),
      Category(
        id: '4',
        name: 'Childcare',
        imageUrl: ImageUtils.getCategoryImagePath('childcare'),
        description: 'Professional childcare providers',
        employeeCount: 38,
      ),
      Category(
        id: '5',
        name: 'Elderly Care',
        imageUrl: ImageUtils.getCategoryImagePath('elderly_care'),
        description: 'Compassionate elderly care',
        employeeCount: 25,
      ),
      Category(
        id: '6',
        name: 'Gardening',
        imageUrl: ImageUtils.getCategoryImagePath('gardening'),
        description: 'Landscaping and gardening',
        employeeCount: 20,
      ),
    ];
  }

  // Mock data for subcategories
  static List<Subcategory> getSubcategoriesByCategory(String categoryId) {
    final subcategories = {
      '1': [ // Cleaning
        Subcategory(id: '1', categoryId: '1', name: 'House Cleaning', description: 'Regular house cleaning services'),
        Subcategory(id: '2', categoryId: '1', name: 'Deep Cleaning', description: 'Thorough deep cleaning services'),
        Subcategory(id: '3', categoryId: '1', name: 'Office Cleaning', description: 'Commercial office cleaning'),
      ],
      '2': [ // Cooking
        Subcategory(id: '4', categoryId: '2', name: 'Home Cooking', description: 'Home meal preparation'),
        Subcategory(id: '5', categoryId: '2', name: 'Event Catering', description: 'Special event catering'),
        Subcategory(id: '6', categoryId: '2', name: 'Dietary Specialists', description: 'Special dietary requirements'),
      ],
      '3': [ // Laundry
        Subcategory(id: '7', categoryId: '3', name: 'Regular Laundry', description: 'Standard laundry services'),
        Subcategory(id: '8', categoryId: '3', name: 'Dry Cleaning', description: 'Professional dry cleaning'),
        Subcategory(id: '9', categoryId: '3', name: 'Ironing', description: 'Professional ironing services'),
      ],
      '4': [ // Childcare
        Subcategory(id: '10', categoryId: '4', name: 'Babysitting', description: 'Child supervision and care'),
        Subcategory(id: '11', categoryId: '4', name: 'Tutoring', description: 'Educational support for children'),
        Subcategory(id: '12', categoryId: '4', name: 'Special Needs Care', description: 'Specialized childcare'),
      ],
      '5': [ // Elderly Care
        Subcategory(id: '13', categoryId: '5', name: 'Companionship', description: 'Elderly companionship services'),
        Subcategory(id: '14', categoryId: '5', name: 'Medical Care', description: 'Medical assistance and care'),
        Subcategory(id: '15', categoryId: '5', name: 'Daily Assistance', description: 'Help with daily activities'),
      ],
      '6': [ // Gardening
        Subcategory(id: '16', categoryId: '6', name: 'Landscaping', description: 'Garden design and landscaping'),
        Subcategory(id: '17', categoryId: '6', name: 'Plant Care', description: 'Plant maintenance and care'),
        Subcategory(id: '18', categoryId: '6', name: 'Seasonal Maintenance', description: 'Seasonal garden maintenance'),
      ],
    };

    return subcategories[categoryId] ?? [];
  }

  // Mock data for employees
  static List<Employee> getEmployeesBySubcategory(String subcategoryId) {
    final employees = [
      // House Cleaning employees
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
        profilePicture: ImageUtils.getEmployeeImagePath('1'),
        rating: 4.8,
        bio: 'Experienced professional cleaner with 5+ years of experience. Specializes in deep cleaning, eco-friendly products, and attention to detail.',
        categoryName: 'Cleaning',
        subcategoryName: 'House Cleaning',
        imageUrl: 'https://as2.ftcdn.net/jpg/06/36/94/27/1000_F_636942772_50sjVSej3AtdpJ4W2494gSa4MkkE2XyZ.webp'
      ),
      Employee(
        id: '2',
        firstName: 'Maria',
        lastName: 'Rodriguez',
        email: 'maria.rodriguez@email.com',
        phoneNumber: '+1-555-0124',
        address: '456 Oak Ave, Suburbs',
        religion: 'Catholic',
        nationality: 'Mexican',
        subcategoryId: '1',
        experienceYears: 3,
        availability: true,
        profilePicture: ImageUtils.getEmployeeImagePath('2'),
        rating: 4.9,
        bio: 'Dedicated housekeeper with excellent organizational skills. Provides regular cleaning services and household management.',
        categoryName: 'Cleaning',
        subcategoryName: 'House Cleaning',
      ),
      
      // Home Cooking employees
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
        profilePicture: ImageUtils.getEmployeeImagePath('3'),
        rating: 4.9,
        bio: 'Professional chef with culinary arts degree. Specializes in international cuisine, meal planning, and dietary restrictions.',
        categoryName: 'Cooking',
        subcategoryName: 'Home Cooking',
      ),
      Employee(
        id: '4',
        firstName: 'Lisa',
        lastName: 'Thompson',
        email: 'lisa.thompson@email.com',
        phoneNumber: '+1-555-0126',
        address: '321 Elm St, Westside',
        religion: 'Protestant',
        nationality: 'Canadian',
        subcategoryId: '4',
        experienceYears: 4,
        availability: true,
        profilePicture: ImageUtils.getEmployeeImagePath('4'),
        rating: 4.7,
        bio: 'Home cook with passion for healthy and delicious meals. Specializes in family-friendly recipes and meal prep.',
        categoryName: 'Cooking',
        subcategoryName: 'Home Cooking',
      ),
      
      // Regular Laundry employees
      Employee(
        id: '5',
        firstName: 'Emma',
        lastName: 'Wilson',
        email: 'emma.wilson@email.com',
        phoneNumber: '+1-555-0127',
        address: '654 Maple Dr, North District',
        religion: 'Agnostic',
        nationality: 'British',
        subcategoryId: '7',
        experienceYears: 6,
        availability: true,
        profilePicture: ImageUtils.getEmployeeImagePath('5'),
        rating: 4.6,
        bio: 'Professional laundry specialist with expertise in fabric care, stain removal, and garment preservation.',
        categoryName: 'Laundry',
        subcategoryName: 'Regular Laundry',
      ),
      
      // Babysitting employees
      Employee(
        id: '6',
        firstName: 'Jennifer',
        lastName: 'Davis',
        email: 'jennifer.davis@email.com',
        phoneNumber: '+1-555-0128',
        address: '987 Cedar Ln, Family District',
        religion: 'Christian',
        nationality: 'American',
        subcategoryId: '10',
        experienceYears: 7,
        availability: true,
        profilePicture: ImageUtils.getEmployeeImagePath('6'),
        rating: 4.9,
        bio: 'Certified childcare provider with extensive experience in early childhood development. Creates engaging activities and ensures safety.',
        categoryName: 'Childcare',
        subcategoryName: 'Babysitting',
      ),
      
      // Elderly Care employees
      Employee(
        id: '7',
        firstName: 'Robert',
        lastName: 'Brown',
        email: 'robert.brown@email.com',
        phoneNumber: '+1-555-0129',
        address: '147 Birch Rd, Senior Community',
        religion: 'Methodist',
        nationality: 'American',
        subcategoryId: '13',
        experienceYears: 10,
        availability: true,
        profilePicture: ImageUtils.getEmployeeImagePath('7'),
        rating: 4.8,
        bio: 'Compassionate elderly care specialist with medical background. Provides companionship and medication management.',
        categoryName: 'Elderly Care',
        subcategoryName: 'Companionship',
      ),
      
      // Landscaping employees
      Employee(
        id: '8',
        firstName: 'David',
        lastName: 'Green',
        email: 'david.green@email.com',
        phoneNumber: '+1-555-0130',
        address: '258 Garden Way, Garden District',
        religion: 'Protestant',
        nationality: 'Irish',
        subcategoryId: '16',
        experienceYears: 9,
        availability: true,
        profilePicture: ImageUtils.getEmployeeImagePath('8'),
        rating: 4.7,
        bio: 'Professional landscaper and gardener with expertise in plant care, landscaping design, and seasonal maintenance.',
        categoryName: 'Gardening',
        subcategoryName: 'Landscaping',
      ),
    ];

    return employees.where((employee) => employee.subcategoryId == subcategoryId).toList();
  }

  static Employee? getEmployeeById(String id) {
    final allEmployees = getEmployeesBySubcategory('1') + 
                        getEmployeesBySubcategory('4') + 
                        getEmployeesBySubcategory('7') + 
                        getEmployeesBySubcategory('10') + 
                        getEmployeesBySubcategory('13') + 
                        getEmployeesBySubcategory('16');
    
    try {
      return allEmployees.firstWhere((employee) => employee.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<Employee> searchEmployees({
    String? query,
    String? categoryId,
    String? subcategoryId,
    bool? availability,
  }) {
    final allEmployees = getEmployeesBySubcategory('1') + 
                        getEmployeesBySubcategory('4') + 
                        getEmployeesBySubcategory('7') + 
                        getEmployeesBySubcategory('10') + 
                        getEmployeesBySubcategory('13') + 
                        getEmployeesBySubcategory('16');

    return allEmployees.where((employee) {
      bool matches = true;
      
      if (query != null && query.isNotEmpty) {
        final searchQuery = query.toLowerCase();
        matches = matches && (
          employee.fullName.toLowerCase().contains(searchQuery) ||
          employee.bio.toLowerCase().contains(searchQuery) ||
          employee.categoryName?.toLowerCase().contains(searchQuery) == true ||
          employee.subcategoryName?.toLowerCase().contains(searchQuery) == true
        );
      }
      
      if (categoryId != null) {
        matches = matches && employee.categoryName == getCategories()
            .firstWhere((cat) => cat.id == categoryId).name;
      }
      
      if (subcategoryId != null) {
        matches = matches && employee.subcategoryId == subcategoryId;
      }
      
      if (availability != null) {
        matches = matches && employee.availability == availability;
      }
      
      return matches;
    }).toList();
  }
} 