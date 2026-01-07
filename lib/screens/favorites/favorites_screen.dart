import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/favorite_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hotel_provider.dart';
import '../../providers/attraction_provider.dart';
import '../../providers/food_provider.dart';
import '../../providers/event_provider.dart';
import '../../providers/vehicle_provider.dart';
import '../../utils/constants.dart';
import '../hotels/hotel_detail_screen.dart';
import '../attractions/attraction_detail_screen.dart';
import '../foods/food_detail_screen.dart';
import '../events/event_detail_screen.dart';
import '../vehicles/vehicle_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  @override
  _FavoritesScreenState createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 5, vsync: this);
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
        title: Text('Yêu thích của tôi'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          isScrollable: true,
          tabs: [
            Tab(text: 'Khách sạn', icon: Icon(Icons.hotel, size: 20)),
            Tab(text: 'Địa điểm', icon: Icon(Icons.place, size: 20)),
            Tab(text: 'Ẩm thực', icon: Icon(Icons.restaurant, size: 20)),
            Tab(text: 'Sự kiện', icon: Icon(Icons.event, size: 20)),
            Tab(text: 'Thuê xe', icon: Icon(Icons.directions_car, size: 20)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildFavoriteHotels(),
          _buildFavoriteAttractions(),
          _buildFavoriteFoods(),
          _buildFavoriteEvents(),
          _buildFavoriteVehicles(),
        ],
      ),
    );
  }

  Widget _buildFavoriteHotels() {
    return Consumer2<FavoriteProvider, HotelProvider>(
      builder: (context, favoriteProvider, hotelProvider, _) {
        final favoriteHotels = hotelProvider.hotels
            .where((hotel) => favoriteProvider.isFavorite(hotel.id))
            .toList();

        if (favoriteProvider.isLoading || hotelProvider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (favoriteHotels.isEmpty) {
          return _buildEmptyState(
            icon: Icons.hotel_outlined,
            title: 'Chưa có khách sạn yêu thích',
            message: 'Khám phá và lưu những khách sạn bạn thích',
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: favoriteHotels.length,
          itemBuilder: (context, index) {
            final hotel = favoriteHotels[index];
            return _buildHotelCard(hotel);
          },
        );
      },
    );
  }

  Widget _buildFavoriteAttractions() {
    return Consumer2<FavoriteProvider, AttractionProvider>(
      builder: (context, favoriteProvider, attractionProvider, _) {
        final favoriteAttractions = attractionProvider.attractions
            .where((attraction) => favoriteProvider.isFavorite(attraction.id))
            .toList();

        if (favoriteProvider.isLoading || attractionProvider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (favoriteAttractions.isEmpty) {
          return _buildEmptyState(
            icon: Icons.place_outlined,
            title: 'Chưa có địa điểm yêu thích',
            message: 'Khám phá và lưu những địa điểm bạn muốn đến',
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: favoriteAttractions.length,
          itemBuilder: (context, index) {
            final attraction = favoriteAttractions[index];
            return _buildAttractionCard(attraction);
          },
        );
      },
    );
  }

  Widget _buildFavoriteFoods() {
    return Consumer2<FavoriteProvider, FoodProvider>(
      builder: (context, favoriteProvider, foodProvider, _) {
        final favoriteFoods = foodProvider.foods
            .where((food) => favoriteProvider.isFavorite(food.id))
            .toList();

        if (favoriteProvider.isLoading || foodProvider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (favoriteFoods.isEmpty) {
          return _buildEmptyState(
            icon: Icons.restaurant_outlined,
            title: 'Chưa có món ăn yêu thích',
            message: 'Khám phá và lưu những món ăn bạn yêu thích',
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: favoriteFoods.length,
          itemBuilder: (context, index) {
            final food = favoriteFoods[index];
            return _buildFoodCard(food);
          },
        );
      },
    );
  }

  Widget _buildFavoriteEvents() {
    return Consumer2<FavoriteProvider, EventProvider>(
      builder: (context, favoriteProvider, eventProvider, _) {
        final favoriteEvents = eventProvider.events
            .where((event) => favoriteProvider.isFavorite(event.id))
            .toList();

        if (favoriteProvider.isLoading || eventProvider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (favoriteEvents.isEmpty) {
          return _buildEmptyState(
            icon: Icons.event_outlined,
            title: 'Chưa có sự kiện yêu thích',
            message: 'Khám phá và lưu những sự kiện bạn quan tâm',
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: favoriteEvents.length,
          itemBuilder: (context, index) {
            final event = favoriteEvents[index];
            return _buildEventCard(event);
          },
        );
      },
    );
  }

  Widget _buildFavoriteVehicles() {
    return Consumer2<FavoriteProvider, VehicleProvider>(
      builder: (context, favoriteProvider, vehicleProvider, _) {
        final favoriteVehicles = vehicleProvider.vehicles
            .where((vehicle) => favoriteProvider.isFavorite(vehicle.id))
            .toList();

        if (favoriteProvider.isLoading || vehicleProvider.isLoading) {
          return Center(child: CircularProgressIndicator());
        }

        if (favoriteVehicles.isEmpty) {
          return _buildEmptyState(
            icon: Icons.directions_car_outlined,
            title: 'Chưa có xe yêu thích',
            message: 'Khám phá và lưu những xe bạn muốn thuê',
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: favoriteVehicles.length,
          itemBuilder: (context, index) {
            final vehicle = favoriteVehicles[index];
            return _buildVehicleCard(vehicle);
          },
        );
      },
    );
  }

  Widget _buildHotelCard(hotel) {
    final currencyFormat = NumberFormat('#,###', 'vi_VN');
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final favoriteProvider = Provider.of<FavoriteProvider>(context);

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HotelDetailScreen(hotel: hotel),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    hotel.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        color: Colors.grey[300],
                        child: Icon(Icons.hotel, size: 60, color: Colors.grey),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        if (authProvider.user != null) {
                          favoriteProvider.toggleFavorite(
                            authProvider.user!.uid,
                            hotel.id,
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hotel.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          hotel.address,
                          style: TextStyle(color: Colors.grey[600]),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Colors.amber),
                          SizedBox(width: 4),
                          Text(
                            '${hotel.rating}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Text(
                        'Từ ${currencyFormat.format(hotel.pricePerNight)} đ/đêm',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAttractionCard(attraction) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final favoriteProvider = Provider.of<FavoriteProvider>(context);

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  AttractionDetailScreen(attraction: attraction),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    attraction.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        color: Colors.grey[300],
                        child: Icon(Icons.place, size: 60, color: Colors.grey),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        if (authProvider.user != null) {
                          favoriteProvider.toggleFavorite(
                            authProvider.user!.uid,
                            attraction.id,
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    attraction.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          attraction.address,
                          style: TextStyle(color: Colors.grey[600]),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.star, size: 16, color: Colors.amber),
                      SizedBox(width: 4),
                      Text(
                        '${attraction.rating}',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 16),
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          attraction.category,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFoodCard(food) {
    final currencyFormat = NumberFormat('#,###', 'vi_VN');
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final favoriteProvider = Provider.of<FavoriteProvider>(context);

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FoodDetailScreen(food: food),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    food.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        color: Colors.grey[300],
                        child: Icon(Icons.restaurant,
                            size: 60, color: Colors.grey),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        if (authProvider.user != null) {
                          favoriteProvider.toggleFavorite(
                            authProvider.user!.uid,
                            food.id,
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          food.address,
                          style: TextStyle(color: Colors.grey[600]),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Colors.amber),
                          SizedBox(width: 4),
                          Text(
                            '${food.rating}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Text(
                        '${currencyFormat.format(food.price)} đ',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventCard(event) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final favoriteProvider = Provider.of<FavoriteProvider>(context);

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EventDetailScreen(event: event),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    event.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        color: Colors.grey[300],
                        child: Icon(Icons.event, size: 40, color: Colors.grey),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.favorite, color: Colors.red),
                    ),
                    onPressed: () {
                      if (authProvider.user != null) {
                        favoriteProvider.toggleFavorite(
                          authProvider.user!.uid,
                          event.id,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    event.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text(
                        event.date,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          event.location,
                          style: TextStyle(color: Colors.grey[600]),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleCard(vehicle) {
    final currencyFormat = NumberFormat('#,###', 'vi_VN');
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final favoriteProvider = Provider.of<FavoriteProvider>(context);

    return Card(
      margin: EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => VehicleDetailScreen(vehicle: vehicle),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    vehicle.imageUrl,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 180,
                        color: Colors.grey[300],
                        child: Icon(Icons.directions_car,
                            size: 40, color: Colors.grey),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: IconButton(
                    icon: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.favorite, color: Colors.red),
                    ),
                    onPressed: () {
                      if (authProvider.user != null) {
                        favoriteProvider.toggleFavorite(
                          authProvider.user!.uid,
                          vehicle.id,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    vehicle.name,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.category, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text(
                        vehicle.type,
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Colors.amber),
                          SizedBox(width: 4),
                          Text(
                            '${vehicle.rating}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      Text(
                        '${currencyFormat.format(vehicle.pricePerDay)} đ/ngày',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }
}
