import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/booking_provider.dart';
import '../../providers/favorite_provider.dart';
import '../../utils/constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Load user data when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadUserData();
    });
  }

  void _loadUserData() {
    final authProvider = context.read<AuthProvider>();
    if (authProvider.isAuthenticated && authProvider.currentUser != null) {
      final userId = authProvider.currentUser!.id;
      context.read<BookingProvider>().loadUserBookings(userId);
      context.read<BookingProvider>().loadUserRentals(userId);
      context.read<FavoriteProvider>().loadFavorites(userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildProfileHeader(),
                const SizedBox(height: 20),
                _buildStatsCard(),
                const SizedBox(height: 20),
                _buildMenuSection(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primaryColor,
                AppColors.primaryColor.withOpacity(0.8),
              ],
            ),
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.settings),
          onPressed: () {
            _showSettingsDialog();
          },
        ),
      ],
    );
  }

  Widget _buildProfileHeader() {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        final user = authProvider.currentUser;

        return Container(
          transform: Matrix4.translationValues(0, -50, 0),
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 4,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.grey[200],
                      backgroundImage: user?.photoUrl != null
                          ? NetworkImage(user!.photoUrl!)
                          : null,
                      child: user?.photoUrl == null
                          ? const Icon(
                              Icons.person,
                              size: 60,
                              color: Colors.grey,
                            )
                          : null,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {
                        // Change avatar
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: AppColors.primaryColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                user?.name ?? 'Khách',
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                user?.email ?? '',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
              if (user?.phone != null && user!.phone.isNotEmpty)
                Text(
                  user.phone,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.verified,
                          color: AppColors.primaryColor,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          'Đã xác thực',
                          style: TextStyle(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatsCard() {
    return Consumer2<BookingProvider, FavoriteProvider>(
      builder: (context, bookingProvider, favoriteProvider, child) {
        final totalBookings = bookingProvider.bookings.length + bookingProvider.rentals.length;
        final favoriteCount = favoriteProvider.favoriteCount;
        // Calculate points based on completed bookings
        final completedBookings = bookingProvider.bookings
            .where((b) => b.status == 'completed')
            .length;
        final completedRentals = bookingProvider.rentals
            .where((r) => r.status == 'completed')
            .length;
        final points = (completedBookings + completedRentals) * 100;

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem(
                icon: Icons.hotel,
                label: 'Đặt phòng',
                value: '$totalBookings',
                color: Colors.blue,
              ),
              _buildDivider(),
              _buildStatItem(
                icon: Icons.favorite,
                label: 'Yêu thích',
                value: '$favoriteCount',
                color: Colors.red,
              ),
              _buildDivider(),
              _buildStatItem(
                icon: Icons.star,
                label: 'Điểm',
                value: '$points',
                color: Colors.amber,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 60,
      width: 1,
      color: Colors.grey[300],
    );
  }

  Widget _buildMenuSection() {
    return Consumer2<BookingProvider, FavoriteProvider>(
      builder: (context, bookingProvider, favoriteProvider, child) {
        final totalBookings = bookingProvider.bookings.length + bookingProvider.rentals.length;
        final favoriteCount = favoriteProvider.favoriteCount;
        
        return Column(
          children: [
            _buildMenuGroup(
              title: 'Tài khoản',
              items: [
                _buildMenuItem(
                  icon: Icons.person_outline,
                  title: 'Thông tin cá nhân',
                  subtitle: 'Cập nhật thông tin của bạn',
                  onTap: () {
                    // Navigate to edit profile
                  },
                ),
                _buildMenuItem(
                  icon: Icons.lock_outline,
                  title: 'Đổi mật khẩu',
                  subtitle: 'Thay đổi mật khẩu của bạn',
                  onTap: () {
                    // Navigate to change password
                  },
                ),
                _buildMenuItem(
                  icon: Icons.verified_user_outlined,
                  title: 'Xác thực tài khoản',
                  subtitle: 'Xác thực email và số điện thoại',
                  onTap: () {
                    // Navigate to verification
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildMenuGroup(
              title: 'Hoạt động',
              items: [
                _buildMenuItem(
                  icon: Icons.history,
                  title: 'Lịch sử đặt phòng',
                  subtitle: 'Xem các đặt phòng của bạn',
                  trailing: totalBookings > 0 ? _buildBadge('$totalBookings') : null,
                  onTap: () {
                    _showBookingHistory();
                  },
                ),
                _buildMenuItem(
                  icon: Icons.favorite_outline,
                  title: 'Yêu thích',
                  subtitle: 'Danh sách yêu thích của bạn',
                  trailing: favoriteCount > 0 ? _buildBadge('$favoriteCount') : null,
                  onTap: () {
                // Navigate to favorites
              },
            ),
            _buildMenuItem(
              icon: Icons.rate_review_outlined,
              title: 'Đánh giá của tôi',
              subtitle: 'Các đánh giá bạn đã viết',
              onTap: () {
                // Navigate to reviews
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildMenuGroup(
          title: 'Cài đặt',
          items: [
            _buildMenuItem(
              icon: Icons.notifications_outlined,
              title: 'Thông báo',
              subtitle: 'Quản lý thông báo',
              trailing: Switch(
                value: true,
                onChanged: (value) {},
                activeColor: AppColors.primaryColor,
              ),
              onTap: null,
            ),
            _buildMenuItem(
              icon: Icons.language,
              title: 'Ngôn ngữ',
              subtitle: 'Tiếng Việt',
              onTap: () {
                // Change language
              },
            ),
            _buildMenuItem(
              icon: Icons.dark_mode_outlined,
              title: 'Chế độ tối',
              subtitle: 'Bật/tắt chế độ tối',
              trailing: Switch(
                value: false,
                onChanged: (value) {},
                activeColor: AppColors.primaryColor,
              ),
              onTap: null,
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildMenuGroup(
          title: 'Hỗ trợ',
          items: [
            _buildMenuItem(
              icon: Icons.help_outline,
              title: 'Trợ giúp',
              subtitle: 'Câu hỏi thường gặp',
              onTap: () {
                // Navigate to help
              },
            ),
            _buildMenuItem(
              icon: Icons.privacy_tip_outlined,
              title: 'Chính sách bảo mật',
              subtitle: 'Đọc chính sách của chúng tôi',
              onTap: () {
                // Navigate to privacy policy
              },
            ),
            _buildMenuItem(
              icon: Icons.description_outlined,
              title: 'Điều khoản sử dụng',
              subtitle: 'Các điều khoản và điều kiện',
              onTap: () {
                // Navigate to terms
              },
            ),
            _buildMenuItem(
              icon: Icons.info_outline,
              title: 'Về chúng tôi',
              subtitle: 'Phiên bản 1.0.0',
              onTap: () {
                _showAboutDialog();
              },
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildLogoutButton(),
        const SizedBox(height: 40),
          ],
        );
      },
    );
  }

  Widget _buildMenuGroup({
    required String title,
    required List<Widget> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(children: items),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required String subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: AppColors.primaryColor,
          size: 24,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: Colors.grey[600],
        ),
      ),
      trailing: trailing ??
          const Icon(
            Icons.chevron_right,
            color: Colors.grey,
          ),
      onTap: onTap,
    );
  }

  Widget _buildBadge(String count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        count,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: ElevatedButton(
        onPressed: () {
          _showLogoutDialog();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.logout),
            SizedBox(width: 8),
            Text(
              'Đăng xuất',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cài đặt'),
        content: const Text('Tính năng đang được phát triển...'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Về Hue Travel'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hue Travel App',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text('Phiên bản: 1.0.0'),
            SizedBox(height: 8),
            Text(
              'Ứng dụng du lịch Huế - Khám phá vẻ đẹp cố đô',
              style: TextStyle(fontSize: 14),
            ),
            SizedBox(height: 16),
            Text(
              '© 2024 Hue Travel. All rights reserved.',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Đóng'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Xác nhận đăng xuất'),
        content: const Text('Bạn có chắc chắn muốn đăng xuất?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Hủy'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthProvider>().signOut();
              context.read<FavoriteProvider>().clearFavorites();
              // Navigate to login screen
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Đăng xuất'),
          ),
        ],
      ),
    );
  }

  void _showBookingHistory() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Lịch sử đặt phòng',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Expanded(
                  child: Consumer<BookingProvider>(
                    builder: (context, provider, child) {
                      final allBookings = [...provider.bookings];
                      
                      if (allBookings.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.history,
                                size: 64,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Chưa có đơn đặt phòng nào',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      
                      return ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.all(16),
                        itemCount: allBookings.length,
                        itemBuilder: (context, index) {
                          final booking = allBookings[index];
                          return Card(
                            margin: const EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  booking.hotel.imageUrl,
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 60,
                                    height: 60,
                                    color: Colors.grey[200],
                                    child: const Icon(Icons.hotel),
                                  ),
                                ),
                              ),
                              title: Text(
                                booking.hotel.name,
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                '${booking.checkIn.day}/${booking.checkIn.month}/${booking.checkIn.year} - ${booking.checkOut.day}/${booking.checkOut.month}/${booking.checkOut.year}',
                              ),
                              trailing: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: booking.status == 'confirmed'
                                      ? Colors.green.withOpacity(0.1)
                                      : booking.status == 'cancelled'
                                          ? Colors.red.withOpacity(0.1)
                                          : Colors.blue.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  booking.status == 'confirmed'
                                      ? 'Đã xác nhận'
                                      : booking.status == 'cancelled'
                                          ? 'Đã hủy'
                                          : 'Hoàn thành',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: booking.status == 'confirmed'
                                        ? Colors.green
                                        : booking.status == 'cancelled'
                                            ? Colors.red
                                            : Colors.blue,
                                  ),
                                ),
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
        },
      ),
    );
  }
}
