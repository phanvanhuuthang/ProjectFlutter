# CRUD Implementation Plan - Hue Travel App

## Tổng quan dự án
Dự án Hue Travel App hiện tại đã có:
- ✅ **READ operations** cho tất cả entities (Hotels, Attractions, Foods, Events, Vehicles)
- ✅ **CREATE operations** cho Bookings và Rentals
- ❌ **CREATE/UPDATE/DELETE operations** cho các sản phẩm chính (Hotels, Attractions, Foods, Events, Vehicles) - **CẦN BỔ SUNG**

## Mục tiêu
Xây dựng hệ thống CRUD đầy đủ cho quản trị viên (Admin) để quản lý các sản phẩm:
1. **Hotels** - Khách sạn
2. **Attractions** - Điểm tham quan
3. **Foods** - Món ăn
4. **Events** - Sự kiện
5. **Vehicles** - Phương tiện thuê

---

## Phase 1: Firebase Service Layer
### File: `lib/services/firebase_service.dart`

#### 1.1. Hotels CRUD
```dart
// CREATE
Future<String?> createHotel(Hotel hotel) async {
  try {
    DocumentReference docRef = await _firestore
        .collection(AppConstants.hotelsCollection)
        .add(hotel.toMap());
    return docRef.id;
  } catch (e) {
    print('Error creating hotel: $e');
    return null;
  }
}

// UPDATE
Future<bool> updateHotel(String hotelId, Map<String, dynamic> data) async {
  try {
    await _firestore
        .collection(AppConstants.hotelsCollection)
        .doc(hotelId)
        .update(data);
    return true;
  } catch (e) {
    print('Error updating hotel: $e');
    return false;
  }
}

// DELETE
Future<bool> deleteHotel(String hotelId) async {
  try {
    await _firestore
        .collection(AppConstants.hotelsCollection)
        .doc(hotelId)
        .delete();
    return true;
  } catch (e) {
    print('Error deleting hotel: $e');
    return false;
  }
}
```

#### 1.2. Attractions CRUD
```dart
Future<String?> createAttraction(Attraction attraction) async {...}
Future<bool> updateAttraction(String id, Map<String, dynamic> data) async {...}
Future<bool> deleteAttraction(String attractionId) async {...}
```

#### 1.3. Foods CRUD
```dart
Future<String?> createFood(Food food) async {...}
Future<bool> updateFood(String id, Map<String, dynamic> data) async {...}
Future<bool> deleteFood(String foodId) async {...}
```

#### 1.4. Events CRUD
```dart
Future<String?> createEvent(Event event) async {...}
Future<bool> updateEvent(String id, Map<String, dynamic> data) async {...}
Future<bool> deleteEvent(String eventId) async {...}
```

#### 1.5. Vehicles CRUD
```dart
Future<String?> createVehicle(Vehicle vehicle) async {...}
Future<bool> updateVehicle(String id, Map<String, dynamic> data) async {...}
Future<bool> deleteVehicle(String vehicleId) async {...}
```

---

## Phase 2: Provider Layer Enhancement
### Files: `lib/providers/*_provider.dart`

Cập nhật các providers với các methods:

#### 2.1. HotelProvider
```dart
Future<bool> addHotel(Hotel hotel) async {
  _isLoading = true;
  notifyListeners();
  
  try {
    String? hotelId = await _firebaseService.createHotel(hotel);
    if (hotelId != null) {
      await fetchHotels(); // Refresh list
      return true;
    }
    return false;
  } catch (e) {
    _error = e.toString();
    return false;
  } finally {
    _isLoading = false;
    notifyListeners();
  }
}

Future<bool> updateHotel(String hotelId, Map<String, dynamic> data) async {...}
Future<bool> deleteHotel(String hotelId) async {...}
```

Tương tự cho: AttractionProvider, FoodProvider, EventProvider, VehicleProvider

---

## Phase 3: Admin UI Screens
### Cấu trúc thư mục mới:
```
lib/
  screens/
    admin/
      hotel_management_screen.dart
      attraction_management_screen.dart
      food_management_screen.dart
      event_management_screen.dart
      vehicle_management_screen.dart
      forms/
        hotel_form_screen.dart
        attraction_form_screen.dart
        food_form_screen.dart
        event_form_screen.dart
        vehicle_form_screen.dart
```

### 3.1. Hotel Management Screen
**File:** `lib/screens/admin/hotel_management_screen.dart`

**Features:**
- List view với search và filter
- Add button (floating action button)
- Edit button cho mỗi item
- Delete button với confirmation dialog
- Loading states và error handling

**Components:**
```dart
class HotelManagementScreen extends StatefulWidget {...}

- AppBar với title "Quản lý Khách sạn"
- Search bar
- ListView.builder with hotel cards
  - Hotel name, rating, price
  - Edit và Delete buttons
- FloatingActionButton (Add new hotel)
```

### 3.2. Hotel Form Screen
**File:** `lib/screens/admin/forms/hotel_form_screen.dart`

**Features:**
- Create/Edit mode (based on constructor parameter)
- Form fields:
  - Name (required)
  - Location, Address (required)
  - Phone (required)
  - Price per night (required, numeric)
  - Description (multiline)
  - Amenities (chips/tags)
  - Image URLs (list)
  - Latitude, Longitude (numeric)
  - Rating (0-5)
  
**Validation:**
- Required fields validation
- Format validation (phone, price, coordinates)
- Image URL validation

**Actions:**
- Save button (Create/Update based on mode)
- Cancel button
- Image picker integration (optional)

---

## Phase 4: Authentication & Authorization
### File: `lib/services/auth_service.dart`

#### 4.1. User Roles
Thêm role vào UserModel:
```dart
class UserModel {
  final String id;
  final String email;
  final String name;
  final String role; // 'admin', 'user'
  ...
}
```

#### 4.2. Role Check Methods
```dart
bool isAdmin(User? user) {
  // Check if user has admin role
  return user?.role == 'admin';
}

Future<bool> checkAdminAccess(String userId) async {
  // Fetch user from Firestore and check role
}
```

#### 4.3. Protected Routes
Chỉ admin mới access được:
- `/admin/hotels`
- `/admin/attractions`
- `/admin/foods`
- `/admin/events`
- `/admin/vehicles`

---

## Phase 5: Image Management
### File: `lib/services/storage_service.dart`

#### 5.1. Upload Images to Firebase Storage
```dart
Future<String?> uploadImage(File imageFile, String path) async {
  try {
    String fileName = DateTime.now().millisecondsSinceEpoch.toString();
    Reference ref = _storage.ref().child('$path/$fileName');
    UploadTask uploadTask = ref.putFile(imageFile);
    TaskSnapshot snapshot = await uploadTask;
    return await snapshot.ref.getDownloadURL();
  } catch (e) {
    print('Error uploading image: $e');
    return null;
  }
}
```

#### 5.2. Delete Images
```dart
Future<bool> deleteImage(String imageUrl) async {
  try {
    Reference ref = _storage.refFromURL(imageUrl);
    await ref.delete();
    return true;
  } catch (e) {
    print('Error deleting image: $e');
    return false;
  }
}
```

---

## Phase 6: Validation & Error Handling

### 6.1. Form Validation
**File:** `lib/utils/validators.dart`

```dart
class Validators {
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName không được để trống';
    }
    return null;
  }
  
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) return 'Số điện thoại không được để trống';
    final phoneRegex = RegExp(r'^[0-9]{10,11}$');
    if (!phoneRegex.hasMatch(value)) return 'Số điện thoại không hợp lệ';
    return null;
  }
  
  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) return 'Giá không được để trống';
    final price = double.tryParse(value);
    if (price == null || price < 0) return 'Giá phải là số dương';
    return null;
  }
  
  static String? validateCoordinate(String? value, String coordType) {
    if (value == null || value.isEmpty) return '$coordType không được để trống';
    final coord = double.tryParse(value);
    if (coord == null) return '$coordType phải là số';
    return null;
  }
  
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) return null;
    final urlRegex = RegExp(
      r'^https?:\/\/(www\.)?[-a-zA-Z0-9@:%._\+~#=]{1,256}\.[a-zA-Z0-9()]{1,6}\b([-a-zA-Z0-9()@:%_\+.~#?&//=]*)$'
    );
    if (!urlRegex.hasMatch(value)) return 'URL không hợp lệ';
    return null;
  }
}
```

### 6.2. Error Messages
**File:** `lib/utils/error_messages.dart`

```dart
class ErrorMessages {
  static const String networkError = 'Lỗi kết nối mạng';
  static const String serverError = 'Lỗi máy chủ';
  static const String unauthorized = 'Bạn không có quyền truy cập';
  static const String notFound = 'Không tìm thấy dữ liệu';
  static const String createFailed = 'Tạo mới thất bại';
  static const String updateFailed = 'Cập nhật thất bại';
  static const String deleteFailed = 'Xóa thất bại';
}
```

---

## Phase 7: Testing & Quality Assurance

### 7.1. Unit Tests
```
test/
  services/
    firebase_service_test.dart
  providers/
    hotel_provider_test.dart
  utils/
    validators_test.dart
```

### 7.2. Test Cases
- ✅ Create operation with valid data
- ✅ Create operation with invalid data
- ✅ Update operation
- ✅ Delete operation
- ✅ Permission checks (admin vs user)
- ✅ Validation functions
- ✅ Error handling

---

## Phase 8: UI/UX Enhancements

### 8.1. Loading States
- Shimmer effects while loading lists
- Progress indicators during save/delete
- Disabled buttons during operations

### 8.2. Confirmations
- Confirmation dialog trước khi xóa
- Success snackbar sau khi tạo/cập nhật
- Error dialogs với thông báo cụ thể

### 8.3. Search & Filter
- Search by name
- Filter by category/type
- Sort by price, rating, date

---

## Timeline Ước tính

| Phase | Nhiệm vụ | Thời gian |
|-------|----------|-----------|
| 1 | Firebase Service CRUD | 2-3 ngày |
| 2 | Provider Enhancement | 1-2 ngày |
| 3 | Admin UI Screens | 4-5 ngày |
| 4 | Authentication & Authorization | 1-2 ngày |
| 5 | Image Management | 1-2 ngày |
| 6 | Validation & Error Handling | 1-2 ngày |
| 7 | Testing | 2-3 ngày |
| 8 | UI/UX Polish | 1-2 ngày |
| **TOTAL** | | **13-21 ngày** |

---

## Dependencies cần thêm

```yaml
dependencies:
  # Image picker
  image_picker: ^1.0.4
  
  # File picker (for multiple images)
  file_picker: ^6.1.1
  
  # Image cropping
  image_cropper: ^5.0.1
```

---

## Checklist Implementation

### Hotels
- [ ] Service: createHotel
- [ ] Service: updateHotel
- [ ] Service: deleteHotel
- [ ] Provider: addHotel
- [ ] Provider: updateHotel
- [ ] Provider: removeHotel
- [ ] UI: HotelManagementScreen
- [ ] UI: HotelFormScreen
- [ ] Validation: Hotel form
- [ ] Tests: Hotel CRUD

### Attractions
- [ ] Service: createAttraction
- [ ] Service: updateAttraction
- [ ] Service: deleteAttraction
- [ ] Provider: addAttraction
- [ ] Provider: updateAttraction
- [ ] Provider: removeAttraction
- [ ] UI: AttractionManagementScreen
- [ ] UI: AttractionFormScreen
- [ ] Validation: Attraction form
- [ ] Tests: Attraction CRUD

### Foods
- [ ] Service: createFood
- [ ] Service: updateFood
- [ ] Service: deleteFood
- [ ] Provider: addFood
- [ ] Provider: updateFood
- [ ] Provider: removeFood
- [ ] UI: FoodManagementScreen
- [ ] UI: FoodFormScreen
- [ ] Validation: Food form
- [ ] Tests: Food CRUD

### Events
- [ ] Service: createEvent
- [ ] Service: updateEvent
- [ ] Service: deleteEvent
- [ ] Provider: addEvent
- [ ] Provider: updateEvent
- [ ] Provider: removeEvent
- [ ] UI: EventManagementScreen
- [ ] UI: EventFormScreen
- [ ] Validation: Event form
- [ ] Tests: Event CRUD

### Vehicles
- [ ] Service: createVehicle
- [ ] Service: updateVehicle
- [ ] Service: deleteVehicle
- [ ] Provider: addVehicle
- [ ] Provider: updateVehicle
- [ ] Provider: removeVehicle
- [ ] UI: VehicleManagementScreen
- [ ] UI: VehicleFormScreen
- [ ] Validation: Vehicle form
- [ ] Tests: Vehicle CRUD

---

## Notes
1. **Backup**: Luôn backup Firestore data trước khi implement delete operations
2. **Soft Delete**: Consider implementing soft delete (status = 'deleted') thay vì xóa thật
3. **Audit Trail**: Log tất cả CRUD operations với userId, timestamp
4. **Batch Operations**: Implement batch delete/update cho multiple items
5. **Offline Support**: Handle offline scenarios với local cache
