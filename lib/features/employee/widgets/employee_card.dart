import 'package:flutter/material.dart';
import 'package:redat_mobile/core/theme/colors.dart';
import 'package:redat_mobile/features/employee/model/employee.dart';
import 'package:redat_mobile/core/utils/image_utils.dart';

class EmployeeCard extends StatelessWidget {
  final Employee employee;
  final VoidCallback onTap;

  const EmployeeCard({
    super.key,
    required this.employee,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black12.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Employee image
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: ImageUtils.getImageWidget(
                  imagePath: employee.imageUrl ?? '',
                  width: 70,
                  height: 70,
                ),
              ),
              const SizedBox(width: 16),

              // Employee details
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name and experience
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            employee.fullName,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.blue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '\$${employee.experienceYears.toStringAsFixed(0)}/hr',
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.blue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    // Address
                    Row(
                      children: [
                        const Icon(Icons.location_on, size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            employee.address,
                            style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    // Rating and availability
                    Row(
                      children: [
                        const Icon(Icons.star, size: 14, color: Colors.amber),
                        const SizedBox(width: 4),
                        Text(
                          '${employee.rating} (${employee.rating} reviews)',
                          style: const TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: employee.availability
                                ? Colors.green.withOpacity(0.1)
                                : Colors.red.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            employee.availability ? 'Available' : 'Busy',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: employee.availability ? Colors.green : Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Skills
                    // if (employee.skills.isNotEmpty)
                    //   Wrap(
                    //     spacing: 8,
                    //     runSpacing: 4,
                    //     children: employee.skills.take(3).map((skill) {
                    //       return Container(
                    //         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    //         decoration: BoxDecoration(
                    //           color: AppColors.blue.withOpacity(0.08),
                    //           borderRadius: BorderRadius.circular(8),
                    //         ),
                    //         child: Text(
                    //           skill,
                    //           style: const TextStyle(
                    //             fontSize: 12,
                    //             color: AppColors.blue,
                    //             fontWeight: FontWeight.w500,
                    //           ),
                    //         ),
                    //       );
                    //     }).toList(),
                    //   ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
