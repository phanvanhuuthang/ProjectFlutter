# Flutter Best Practices - Hue Travel App

> Tài liệu này mô tả các best practices được áp dụng trong dự án Hue Travel App và các guidelines để contributors có thể follow.

## 📋 Table of Contents
- [Project Structure](#project-structure)
- [Architecture](#architecture)
- [State Management](#state-management)
- [Firebase Best Practices](#firebase-best-practices)
- [Code Style](#code-style)
- [Error Handling](#error-handling)
- [Security](#security)
- [Testing](#testing)
- [Git Workflow](#git-workflow)
- [Performance](#performance)

---

## 🏗️ Project Structure

### Recommended Folder Structure
```
lib/
├── main.dart                    # Entry point
├── firebase_options.dart        # Firebase configuration
├── models/                      # Data models
│   ├── hotel_model.dart
│   ├── attraction_model.dart
│   └── ...
├── providers/                   # State management (Provider pattern)
│   ├── auth_provider.dart
│   ├── hotel_provider.dart
│   └── ...
├── screens/                     # UI screens
│   ├── home/
│   ├── hotels/
│   ├── admin/                   # Admin screens
│   └── auth/
├── widgets/                     # Reusable widgets
│   ├── common/
│   └── custom/
├── services/                    # Business logic & API calls
│   ├── firebase_service.dart
│   ├── storage_service.dart
│   └── notification_service.dart
└── utils/                       # Utilities & helpers
    ├── constants.dart
    ├── themes.dart
    ├── validators.dart
    └── helpers.dart
```

### File Naming Conventions
- **Files**: `snake_case.dart` (e.g., `hotel_management_screen.dart`)
- **Classes**: `PascalCase` (e.g., `HotelManagementScreen`)
- **Variables/Functions**: `camelCase` (e.g., `fetchHotels()`)
- **Constants**: `camelCase` or `SCREAMING_SNAKE_CASE` (e.g., `kDefaultPadding` or `API_KEY`)

---

## 🏛️ Architecture

### MVVM Pattern with Provider

```
View (UI) ← Provider (State) ← Service (Data)
                                    ↓
                                Firebase
```

#### Components:

1. **Models**: Pure data classes
```dart
class Hotel {
  final String id;
  final String name;
  final double price;
  // ...
  
  factory Hotel.fromFirestore(DocumentSnapshot doc) {...}
  Map<String, dynamic> toMap() {...}
}
```

2. **Services**: Business logic & API calls
```dart
class FirebaseService {
  Future<List<Hotel>> getHotels() async {...}
  Future<String?> createHotel(Hotel hotel) async {...}
  Future<bool> updateHotel(String id, Map<String, dynamic> data) async {...}
}
```

3. **Providers**: State management
```dart
class HotelProvider extends ChangeNotifier {
  List<Hotel> _hotels = [];
  bool _isLoading = false;
  
  Future<void> fetchHotels() async {
    _isLoading = true;
    notifyListeners();
    // Fetch data...
    _isLoading = false;
    notifyListeners();
  }
}
```

4. **Views**: UI components
```dart
class HotelListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<HotelProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) return LoadingWidget();
        return ListView.builder(...);
      },
    );
  }
}
```

---

## 🔄 State Management

### Provider Pattern (Current Implementation)

#### 1. Define Provider
```dart
class HotelProvider extends ChangeNotifier {
  List<Hotel> _hotels = [];
  bool _isLoading = false;
  String _error = '';

  // Getters
  List<Hotel> get hotels => _hotels;
  bool get isLoading => _isLoading;
  String get error => _error;

  // Methods
  Future<void> fetchHotels() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _hotels = await _firebaseService.getHotels();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

#### 2. Register Provider in main.dart
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => HotelProvider()..fetchHotels()),
    ChangeNotifierProvider(create: (_) => AuthProvider()),
  ],
  child: MaterialApp(...),
)
```

#### 3. Consume Provider in Widgets
```dart
// Method 1: Consumer (rebuilds only this widget)
Consumer<HotelProvider>(
  builder: (context, provider, child) {
    return Text('Hotels: ${provider.hotels.length}');
  },
)

// Method 2: Provider.of (can disable listen)
final hotelProvider = Provider.of<HotelProvider>(context);

// Method 3: Context extension (cleaner syntax)
final hotels = context.watch<HotelProvider>().hotels;
context.read<HotelProvider>().fetchHotels(); // Don't rebuild
```

---

## 🔥 Firebase Best Practices

### 1. Firestore Structure
```
firestore/
├── users/
│   └── {userId}/
│       ├── email: string
│       ├── name: string
│       ├── role: string ('admin' | 'user')
│       └── favorites: array<string>
├── hotels/
│   └── {hotelId}/
│       ├── name: string
│       ├── price: number
│       ├── ...
│       └── reviews/ (subcollection)
├── attractions/
├── foods/
├── events/
├── vehicles/
├── bookings/
└── rentals/
```

### 2. Query Best Practices

#### ✅ DO:
```dart
// Use pagination
Query query = FirebaseFirestore.instance
    .collection('hotels')
    .orderBy('rating', descending: true)
    .limit(20);

// Use indexes for complex queries
Query query = FirebaseFirestore.instance
    .collection('hotels')
    .where('city', isEqualTo: 'Hue')
    .where('rating', isGreaterThan: 4.0)
    .orderBy('rating');

// Use streams for real-time data
Stream<List<Hotel>> getHotelsStream() {
  return _firestore
      .collection('hotels')
      .snapshots()
      .map((snapshot) => snapshot.docs
          .map((doc) => Hotel.fromFirestore(doc))
          .toList());
}
```

#### ❌ DON'T:
```dart
// Don't fetch all documents at once
QuerySnapshot snapshot = await _firestore.collection('hotels').get();

// Don't use multiple where clauses without indexes
// This will fail without composite index
.where('city', isEqualTo: 'Hue')
.where('rating', isGreaterThan: 4)
.orderBy('price');
```

### 3. Security Rules Example
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own data
    match /users/{userId} {
      allow read: if request.auth != null;
      allow write: if request.auth.uid == userId;
    }
    
    // Only admins can write hotels
    match /hotels/{hotelId} {
      allow read: if true;
      allow write: if request.auth != null && 
                     get(/databases/$(database)/documents/users/$(request.auth.uid)).data.role == 'admin';
    }
    
    // Users can only read/write their bookings
    match /bookings/{bookingId} {
      allow read: if request.auth != null && 
                    resource.data.userId == request.auth.uid;
      allow create: if request.auth != null;
    }
  }
}
```

### 4. Offline Persistence
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  
  // Enable offline persistence
  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
    cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
  );
  
  runApp(MyApp());
}
```

---

## 💅 Code Style

### 1. Use Dart Conventions

#### Naming
```dart
// Classes and Types: PascalCase
class HotelBooking {}
typedef PriceCalculator = double Function(int nights);

// Functions, variables, parameters: camelCase
void calculatePrice() {}
String userName = 'John';

// Constants: lowerCamelCase or SCREAMING_SNAKE_CASE
const double kDefaultPadding = 16.0;
const String API_KEY = 'your-key';

// Private members: prefix with _
String _privateVariable;
void _privateMethod() {}
```

#### Formatting
```dart
// Use trailing commas for better formatting
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      title: Text('Title'),
      actions: [
        IconButton(
          icon: Icon(Icons.search),
          onPressed: () {},
        ),
      ],
    ), // Trailing comma
    body: Container(...), // Trailing comma
  );
}

// Prefer => for single expressions
String get fullName => '$firstName $lastName';
void sayHello() => print('Hello');

// Use const where possible
const EdgeInsets.all(16.0)
const SizedBox(height: 20)
```

### 2. Widget Organization

```dart
class HotelCard extends StatelessWidget {
  // 1. Fields
  final Hotel hotel;
  final VoidCallback? onTap;
  
  // 2. Constructor
  const HotelCard({
    Key? key,
    required this.hotel,
    this.onTap,
  }) : super(key: key);
  
  // 3. Build method
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          _buildImage(),
          _buildInfo(),
          _buildActions(),
        ],
      ),
    );
  }
  
  // 4. Private helper methods
  Widget _buildImage() {...}
  Widget _buildInfo() {...}
  Widget _buildActions() {...}
}
```

### 3. Async/Await Best Practices

```dart
// ✅ DO: Handle errors properly
Future<void> fetchHotels() async {
  try {
    _isLoading = true;
    notifyListeners();
    
    final hotels = await _firebaseService.getHotels();
    _hotels = hotels;
    _error = '';
  } catch (e) {
    _error = 'Failed to fetch hotels: ${e.toString()}';
    print(_error);
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

// ❌ DON'T: Ignore errors
Future<void> fetchHotels() async {
  _hotels = await _firebaseService.getHotels();
}
```

---

## ⚠️ Error Handling

### 1. User-Friendly Error Messages

```dart
class ErrorMessages {
  static String getFirebaseError(dynamic error) {
    if (error.toString().contains('network')) {
      return 'Lỗi kết nối mạng. Vui lòng kiểm tra internet.';
    } else if (error.toString().contains('permission-denied')) {
      return 'Bạn không có quyền truy cập.';
    } else if (error.toString().contains('not-found')) {
      return 'Không tìm thấy dữ liệu.';
    }
    return 'Đã xảy ra lỗi. Vui lòng thử lại.';
  }
}
```

### 2. Show Errors to Users

```dart
void _showError(String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.red,
      action: SnackBarAction(
        label: 'Đóng',
        textColor: Colors.white,
        onPressed: () {},
      ),
    ),
  );
}

// Usage
try {
  await hotelProvider.deleteHotel(hotelId);
  _showSuccess('Xóa khách sạn thành công');
} catch (e) {
  _showError(ErrorMessages.getFirebaseError(e));
}
```

### 3. Loading States

```dart
class HotelProvider extends ChangeNotifier {
  bool _isLoading = false;
  String? _error;
  
  bool get isLoading => _isLoading;
  String? get error => _error;
  
  Future<void> fetchHotels() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    
    try {
      _hotels = await _service.getHotels();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

// In UI
if (provider.isLoading) {
  return Center(child: CircularProgressIndicator());
}

if (provider.error != null) {
  return ErrorWidget(message: provider.error!);
}

return ListView.builder(...);
```

---

## 🔒 Security

### 1. Authentication Checks

```dart
// Check if user is authenticated
Future<void> _requireAuth() async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    Navigator.pushReplacementNamed(context, '/login');
    return;
  }
}

// Check admin role
Future<bool> _checkAdminRole() async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return false;
  
  final userDoc = await FirebaseFirestore.instance
      .collection('users')
      .doc(user.uid)
      .get();
  
  return userDoc.data()?['role'] == 'admin';
}
```

### 2. Input Validation

```dart
class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email không được để trống';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Email không hợp lệ';
    }
    return null;
  }
  
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Mật khẩu không được để trống';
    }
    if (value.length < 6) {
      return 'Mật khẩu phải có ít nhất 6 ký tự';
    }
    return null;
  }
  
  static String? price(String? value) {
    if (value == null || value.isEmpty) {
      return 'Giá không được để trống';
    }
    final price = double.tryParse(value);
    if (price == null || price < 0) {
      return 'Giá phải là số dương';
    }
    return null;
  }
}
```

### 3. Sanitize User Input

```dart
String sanitizeInput(String input) {
  return input
      .trim()
      .replaceAll(RegExp(r'<[^>]*>'), '') // Remove HTML tags
      .replaceAll(RegExp(r'[^\w\s\-.,!?]'), ''); // Remove special chars
}
```

---

## 🧪 Testing

### 1. Unit Tests

```dart
// test/services/firebase_service_test.dart
void main() {
  group('FirebaseService', () {
    late FirebaseService service;
    
    setUp(() {
      service = FirebaseService();
    });
    
    test('getHotels returns list of hotels', () async {
      final hotels = await service.getHotels();
      expect(hotels, isA<List<Hotel>>());
    });
    
    test('createHotel returns hotel id', () async {
      final hotel = Hotel(...);
      final hotelId = await service.createHotel(hotel);
      expect(hotelId, isNotNull);
    });
  });
}
```

### 2. Widget Tests

```dart
// test/widgets/hotel_card_test.dart
void main() {
  testWidgets('HotelCard displays hotel information', (WidgetTester tester) async {
    final hotel = Hotel(
      id: '1',
      name: 'Test Hotel',
      price: 500000,
    );
    
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: HotelCard(hotel: hotel),
        ),
      ),
    );
    
    expect(find.text('Test Hotel'), findsOneWidget);
    expect(find.text('500,000 ₫'), findsOneWidget);
  });
}
```

### 3. Integration Tests

```dart
// integration_test/app_test.dart
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  
  testWidgets('User can login and view hotels', (tester) async {
    app.main();
    await tester.pumpAndSettle();
    
    // Login
    await tester.enterText(find.byType(TextField).first, 'test@example.com');
    await tester.enterText(find.byType(TextField).last, 'password');
    await tester.tap(find.text('Đăng nhập'));
    await tester.pumpAndSettle();
    
    // Verify hotels are displayed
    expect(find.byType(HotelCard), findsWidgets);
  });
}
```

---

## 🌿 Git Workflow

### Branch Naming
- `main` - Production code
- `develop` - Development branch
- `feature/feature-name` - New features
- `bugfix/bug-description` - Bug fixes
- `hotfix/critical-fix` - Critical fixes

### Commit Messages
Follow Conventional Commits:

```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types:**
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Code style changes
- `refactor`: Code refactoring
- `test`: Adding tests
- `chore`: Maintenance tasks

**Examples:**
```bash
feat(hotels): add CRUD operations for hotels
fix(auth): resolve login error on iOS
docs(readme): update installation instructions
refactor(providers): simplify state management
```

### Pull Request Template

```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
- [ ] Unit tests pass
- [ ] Widget tests pass
- [ ] Manual testing completed

## Screenshots (if applicable)
[Add screenshots]

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-reviewed code
- [ ] Commented complex code
- [ ] Updated documentation
- [ ] No new warnings
```

---

## ⚡ Performance

### 1. Image Optimization

```dart
// Use CachedNetworkImage for network images
CachedNetworkImage(
  imageUrl: hotel.imageUrl,
  placeholder: (context, url) => Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: Container(color: Colors.white),
  ),
  errorWidget: (context, url, error) => Icon(Icons.error),
  fit: BoxFit.cover,
  memCacheWidth: 400, // Limit cache size
)

// Resize images before upload
Future<File> compressImage(File file) async {
  final bytes = await file.readAsBytes();
  final image = img.decodeImage(bytes);
  final resized = img.copyResize(image!, width: 800);
  return File(file.path)..writeAsBytesSync(img.encodeJpg(resized, quality: 85));
}
```

### 2. List Performance

```dart
// Use ListView.builder instead of ListView
ListView.builder(
  itemCount: hotels.length,
  itemBuilder: (context, index) {
    return HotelCard(hotel: hotels[index]);
  },
)

// Add keys for list items
ListView.builder(
  itemCount: hotels.length,
  itemBuilder: (context, index) {
    final hotel = hotels[index];
    return HotelCard(
      key: ValueKey(hotel.id), // Important!
      hotel: hotel,
    );
  },
)
```

### 3. Const Constructors

```dart
// ✅ Use const where possible
const SizedBox(height: 20)
const Padding(padding: EdgeInsets.all(16))
const Text('Static text')

// Define const widgets
class LoadingWidget extends StatelessWidget {
  const LoadingWidget({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(),
    );
  }
}
```

### 4. Lazy Loading

```dart
class HotelProvider extends ChangeNotifier {
  List<Hotel> _hotels = [];
  DocumentSnapshot? _lastDocument;
  bool _hasMore = true;
  
  Future<void> fetchMoreHotels() async {
    if (!_hasMore || _isLoading) return;
    
    _isLoading = true;
    notifyListeners();
    
    Query query = _firestore
        .collection('hotels')
        .orderBy('rating')
        .limit(20);
    
    if (_lastDocument != null) {
      query = query.startAfterDocument(_lastDocument!);
    }
    
    final snapshot = await query.get();
    
    if (snapshot.docs.isEmpty) {
      _hasMore = false;
    } else {
      _lastDocument = snapshot.docs.last;
      _hotels.addAll(
        snapshot.docs.map((doc) => Hotel.fromFirestore(doc)).toList()
      );
    }
    
    _isLoading = false;
    notifyListeners();
  }
}
```

---

## 📚 Additional Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Style Guide](https://dart.dev/guides/language/effective-dart/style)
- [Firebase Best Practices](https://firebase.google.com/docs/firestore/best-practices)
- [Provider Documentation](https://pub.dev/packages/provider)

---

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'feat: add some amazing feature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

---

**Last Updated:** January 3, 2026
