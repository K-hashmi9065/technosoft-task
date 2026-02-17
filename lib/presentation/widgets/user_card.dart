import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:technosoft_task/data/models/user_model.dart';

class UserCard extends ConsumerWidget {
  final UserModel user;
  final VoidCallback onFavoriteToggle;

  const UserCard({
    super.key,
    required this.user,
    required this.onFavoriteToggle,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(horizontal: isTablet ? 24 : 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Show user details dialog
          _showUserDetails(context);
        },
        child: Padding(
          padding: EdgeInsets.all(isTablet ? 20 : 16),
          child: Row(
            children: [
              // Avatar
              Hero(
                tag: 'avatar_${user.id}',
                child: CircleAvatar(
                  radius: isTablet ? 40 : 30,
                  backgroundImage: NetworkImage(user.avatar),
                  backgroundColor: Colors.grey[300],
                  onBackgroundImageError: (exception, stackTrace) {
                    // Handle image load error
                  },
                  child: user.avatar.isEmpty
                      ? Icon(
                          Icons.person,
                          size: isTablet ? 40 : 30,
                          color: Colors.grey[600],
                        )
                      : null,
                ),
              ),
              SizedBox(width: isTablet ? 20 : 16),

              // User info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name,
                      style: TextStyle(
                        fontSize: isTablet ? 20 : 16,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),

                    Text(
                      'ID: ${user.id}',
                      style: TextStyle(
                        fontSize: isTablet ? 14 : 12,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),

              // Favorite button
              IconButton(
                icon: Icon(
                  user.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: user.isFavorite ? Colors.red : Colors.grey,
                  size: isTablet ? 32 : 24,
                ),
                onPressed: onFavoriteToggle,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showUserDetails(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width > 600;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('User Details'),
        content: SizedBox(
          width: isTablet ? 400 : double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: CircleAvatar(
                  radius: isTablet ? 60 : 50,
                  backgroundImage: NetworkImage(user.avatar),
                  backgroundColor: Colors.grey[300],
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailRow('Name', user.name, isTablet),

              _buildDetailRow('ID', user.id, isTablet),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, bool isTablet) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTablet ? 16 : 14,
              fontWeight: FontWeight.bold,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: isTablet ? 16 : 14)),
        ],
      ),
    );
  }
}
