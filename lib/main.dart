import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'providers/auth_provider.dart';
import 'providers/hotel_provider.dart';
import 'providers/attraction_provider.dart';
import 'providers/food_provider.dart';
import 'providers/event_provider.dart';
import 'providers/vehicle_provider.dart';
import 'providers/booking_provider.dart';
import 'providers/favorite_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/main_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/vehicles/vehicles_screen.dart';
import 'screens/events/events_screen.dart';
import 'screens/attractions/attractions_screen.dart';
import 'screens/foods/foods_screen.dart';
import 'utils/themes.dart';
import 'services/storage_service.dart';
import 'services/notification_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize services
  await StorageService.init();
  await NotificationService().initialize();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => HotelProvider()..fetchHotels()),
        ChangeNotifierProvider(
            create: (_) => AttractionProvider()..fetchAttractions()),
        ChangeNotifierProvider(create: (_) => FoodProvider()..fetchFoods()),
        ChangeNotifierProvider(create: (_) => EventProvider()..fetchEvents()),
        ChangeNotifierProvider(
            create: (_) => VehicleProvider()..fetchVehicles()),
        ChangeNotifierProvider(create: (_) => BookingProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
      ],
      child: MaterialApp(
        title: 'Khám phá Huế',
        debugShowCheckedModeBanner: false,
        theme: AppThemes.lightTheme,
        home: SplashScreen(),
        routes: {
          '/main': (context) => MainScreen(),
          '/login': (context) => LoginScreen(),
          '/register': (context) => RegisterScreen(),
          '/vehicles': (context) => VehiclesScreen(),
          '/events': (context) => EventsScreen(),
          '/attractions': (context) => AttractionsScreen(),
          '/foods': (context) => FoodsScreen(),
        },
      ),
    );
  }
}
