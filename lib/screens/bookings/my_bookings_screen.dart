import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/booking_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/booking_model.dart';

class MyBookingsScreen extends StatefulWidget {
  @override
  _MyBookingsScreenState createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // Load user bookings
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final bookingProvider =
        Provider.of<BookingProvider>(context, listen: false);
    if (authProvider.user != null) {
      bookingProvider.loadUserBookings(authProvider.user!.uid);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Đơn đặt phòng của tôi'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          labelStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
          tabs: [
            Tab(
              text: 'Đang hoạt động',
              icon: Icon(Icons.check_circle_outline),
            ),
            Tab(
              text: 'Đã hủy',
              icon: Icon(Icons.cancel_outlined),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildHotelBookings(),
          _buildCancelledBookings(),
        ],
      ),
    );
  }

  Widget _buildHotelBookings() {
    return Consumer<BookingProvider>(
      builder: (context, bookingProvider, _) {
        final activeBookings = bookingProvider.getActiveBookings();

        if (bookingProvider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (activeBookings.isEmpty) {
          return _buildEmptyState(
            icon: Icons.hotel,
            title: 'Chưa có đơn đặt phòng',
            message: 'Bạn chưa có đơn đặt phòng nào',
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: activeBookings.length,
          itemBuilder: (context, index) {
            return _buildBookingCard(activeBookings[index]);
          },
        );
      },
    );
  }

  Widget _buildCancelledBookings() {
    return Consumer<BookingProvider>(
      builder: (context, bookingProvider, _) {
        final cancelledBookings = bookingProvider.getCancelledBookings();

        if (bookingProvider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (cancelledBookings.isEmpty) {
          return _buildEmptyState(
            icon: Icons.cancel,
            title: 'Không có đơn đã hủy',
            message: 'Bạn chưa hủy đơn đặt phòng nào',
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: cancelledBookings.length,
          itemBuilder: (context, index) {
            return _buildBookingCard(cancelledBookings[index],
                isCancelled: true);
          },
        );
      },
    );
  }

  Widget _buildBookingCard(Booking booking, {bool isCancelled = false}) {
    final dateFormat = DateFormat('dd/MM/yyyy');
    final currencyFormat = NumberFormat('#,###', 'vi_VN');

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isCancelled
                  ? Colors.grey[100]
                  : Theme.of(context).primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.hotel,
                  color: isCancelled
                      ? Colors.grey
                      : Theme.of(context).primaryColor,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        booking.hotel.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        booking.room.name,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isCancelled ? Colors.red : Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isCancelled ? 'Đã hủy' : 'Đã xác nhận',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Body
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                _buildInfoRow(Icons.calendar_today, 'Nhận phòng',
                    dateFormat.format(booking.checkIn)),
                SizedBox(height: 8),
                _buildInfoRow(Icons.event, 'Trả phòng',
                    dateFormat.format(booking.checkOut)),
                SizedBox(height: 8),
                _buildInfoRow(Icons.nights_stay, 'Số đêm',
                    '${booking.checkOut.difference(booking.checkIn).inDays} đêm'),
                SizedBox(height: 8),
                _buildInfoRow(
                    Icons.people, 'Số khách', '${booking.guests} người'),
                SizedBox(height: 8),
                _buildInfoRow(Icons.person, 'Tên khách', booking.customerName),
                SizedBox(height: 8),
                _buildInfoRow(Icons.phone, 'Điện thoại', booking.customerPhone),
                Divider(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Tổng tiền:',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      '${currencyFormat.format(booking.totalPrice)} đ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Actions
          if (!isCancelled && booking.checkIn.isAfter(DateTime.now()))
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _showCancelDialog(booking.id),
                      icon: Icon(Icons.cancel),
                      label: Text('Hủy đặt phòng'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey),
        SizedBox(width: 8),
        Text(
          '$label:',
          style: TextStyle(
            color: Colors.grey[600],
            fontSize: 14,
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String message,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 80, color: Colors.grey[300]),
          SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
          SizedBox(height: 8),
          Text(
            message,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  void _showCancelDialog(String id) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Xác nhận hủy'),
        content: Text('Bạn có chắc muốn hủy đặt phòng này?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Không'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);

              final bookingProvider =
                  Provider.of<BookingProvider>(context, listen: false);
              bool success = await bookingProvider.cancelBooking(id);

              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Đã hủy đặt phòng'),
                    backgroundColor: Colors.green,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Có lỗi xảy ra. Vui lòng thử lại!'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: Text('Hủy đơn', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
