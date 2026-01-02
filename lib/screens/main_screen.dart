import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/booking_provider.dart';
import '../providers/favorite_provider.dart';
import 'home/home_screen.dart';
import 'attractions/attractions_screen.dart' as attractions;
import 'foods/foods_screen.dart' as foods;
import 'events/events_screen.dart' as events;
import 'vehicles/vehicles_screen.dart';
import 'profile/profile_screen.dart' as profile;

class MainScreen extends StatefulWidget {
  @override
  // ignore: library_private_types_in_public_api
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  // Lazy load screens
  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return const HomeScreen();
      case 1:
        return attractions.AttractionsScreen();
      case 2:
        return foods.FoodsScreen();
      case 3:
        return events.EventsScreen();
      case 4:
        return const VehiclesScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  void initState() {
    super.initState();
    // Load user bookings, rentals, and favorites
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      final bookingProvider =
          Provider.of<BookingProvider>(context, listen: false);
      final favoriteProvider =
          Provider.of<FavoriteProvider>(context, listen: false);

      if (authProvider.user != null) {
        bookingProvider.loadUserBookings(authProvider.user!.uid);
        bookingProvider.loadUserRentals(authProvider.user!.uid);
        favoriteProvider.loadFavorites(authProvider.user!.uid);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _getScreen(_currentIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 5) {
            // Navigate to profile
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => profile.ProfileScreen()),
            );
          } else {
            setState(() => _currentIndex = index);
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Trang chủ',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Địa điểm',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: 'Ẩm thực',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: 'Sự kiện',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.two_wheeler),
            label: 'Thuê xe',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => profile.ProfileScreen()),
          );
        },
        child: Icon(Icons.person),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
