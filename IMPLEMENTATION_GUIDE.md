# Hướng dẫn Triển khai CRUD Features

## 📖 Tổng quan

Dự án Hue Travel App hiện tại đã có đầy đủ chức năng **READ** (xem dữ liệu) cho tất cả các loại sản phẩm, nhưng chưa có chức năng **CREATE, UPDATE, DELETE** cho Admin quản lý sản phẩm.

Bộ tài liệu này cung cấp:
1. **Plan chi tiết** để triển khai CRUD
2. **Best practices** để code maintainable và scalable

---

## 📚 Tài liệu

### 1. [CRUD Implementation Plan](./CRUD_IMPLEMENTATION_PLAN.md)
**Mục đích:** Hướng dẫn từng bước để triển khai CRUD operations

**Nội dung:**
- ✅ Phân tích hiện trạng
- ✅ 8 Phases triển khai chi tiết:
  - Phase 1: Firebase Service Layer (CRUD methods)
  - Phase 2: Provider Layer Enhancement
  - Phase 3: Admin UI Screens
  - Phase 4: Authentication & Authorization
  - Phase 5: Image Management
  - Phase 6: Validation & Error Handling
  - Phase 7: Testing & QA
  - Phase 8: UI/UX Polish
- ✅ Timeline ước tính (13-21 ngày)
- ✅ Checklist đầy đủ cho từng entity
- ✅ Code examples cụ thể

**Khi nào đọc:** Khi bắt đầu implement CRUD features

---

### 2. [Best Practices Guide](./BEST_PRACTICES.md)
**Mục đích:** Coding standards và best practices cho dự án

**Nội dung:**
- 🏗️ Project Structure
- 🏛️ Architecture (MVVM with Provider)
- 🔄 State Management
- 🔥 Firebase Best Practices
- 💅 Code Style Guidelines
- ⚠️ Error Handling Strategies
- 🔒 Security Best Practices
- 🧪 Testing Guidelines
- 🌿 Git Workflow
- ⚡ Performance Optimization

**Khi nào đọc:** Trước khi code bất kỳ feature nào

---

## 🚀 Quick Start Guide

### Bước 1: Đọc tài liệu
```bash
1. Đọc BEST_PRACTICES.md trước (30-45 phút)
2. Đọc CRUD_IMPLEMENTATION_PLAN.md (20-30 phút)
3. Bookmark cả 2 file để tham khảo khi code
```

### Bước 2: Setup môi trường
```bash
# Clone repository (nếu chưa có)
git clone <repository-url>
cd hue_travel_app

# Install dependencies
flutter pub get

# Check for any issues
flutter doctor
```

### Bước 3: Tạo branch mới
```bash
git checkout develop
git pull origin develop
git checkout -b feature/admin-crud-hotels
```

### Bước 4: Bắt đầu implementation
Theo thứ tự trong CRUD_IMPLEMENTATION_PLAN.md:

**Week 1:**
1. Phase 1: Thêm CRUD methods vào `firebase_service.dart`
2. Phase 2: Cập nhật các providers
3. Kiểm tra và test services/providers

**Week 2:**
4. Phase 3: Tạo Admin UI screens
5. Phase 4: Authentication & Authorization
6. Phase 5: Image management

**Week 3:**
7. Phase 6: Validation & Error handling
8. Phase 7: Testing
9. Phase 8: Polish UI/UX

---

## 📋 Checklist Implementation

### Pre-implementation
- [ ] Đọc xong BEST_PRACTICES.md
- [ ] Đọc xong CRUD_IMPLEMENTATION_PLAN.md
- [ ] Hiểu rõ architecture hiện tại
- [ ] Setup development environment
- [ ] Tạo branch mới

### Hotels CRUD (Example)
- [ ] **Phase 1:** Add CRUD methods to FirebaseService
  - [ ] `createHotel()`
  - [ ] `updateHotel()`
  - [ ] `deleteHotel()`
- [ ] **Phase 2:** Update HotelProvider
  - [ ] `addHotel()`
  - [ ] `updateHotel()`
  - [ ] `removeHotel()`
- [ ] **Phase 3:** Create Admin UI
  - [ ] `HotelManagementScreen`
  - [ ] `HotelFormScreen` (Create/Edit)
- [ ] **Phase 4:** Add role checks
- [ ] **Phase 5:** Image upload/delete
- [ ] **Phase 6:** Form validation
- [ ] **Phase 7:** Write tests
- [ ] **Phase 8:** Polish UI

### Lặp lại cho Attractions, Foods, Events, Vehicles

---

## 🛠️ Development Workflow

### 1. Daily Workflow
```bash
# Morning: Pull latest changes
git checkout develop
git pull origin develop
git checkout feature/your-branch
git merge develop

# Code...

# Evening: Commit and push
git add .
git commit -m "feat(hotels): add CRUD operations"
git push origin feature/your-branch
```

### 2. Code Review Checklist
Trước khi tạo Pull Request:
- [ ] Code follows style guide trong BEST_PRACTICES.md
- [ ] All tests pass
- [ ] No console warnings/errors
- [ ] Đã test trên ít nhất 2 devices/emulators
- [ ] Comments cho complex logic
- [ ] Updated relevant documentation

### 3. Testing Checklist
- [ ] Unit tests cho services
- [ ] Widget tests cho UI components
- [ ] Manual testing:
  - [ ] Create operation
  - [ ] Update operation
  - [ ] Delete operation (with confirmation)
  - [ ] Form validation
  - [ ] Error handling
  - [ ] Loading states
  - [ ] Permission checks

---

## 📂 File Structure sau khi implement

```
lib/
├── models/                      # ✅ Đã có
│   ├── hotel_model.dart
│   └── ...
├── services/                    # ⚠️ Cần update
│   ├── firebase_service.dart    # + Thêm CRUD methods
│   └── storage_service.dart     # + Thêm image upload/delete
├── providers/                   # ⚠️ Cần update
│   ├── hotel_provider.dart      # + Thêm CRUD operations
│   └── ...
├── screens/
│   ├── admin/                   # 🆕 Cần tạo mới
│   │   ├── hotel_management_screen.dart
│   │   ├── attraction_management_screen.dart
│   │   ├── food_management_screen.dart
│   │   ├── event_management_screen.dart
│   │   ├── vehicle_management_screen.dart
│   │   └── forms/
│   │       ├── hotel_form_screen.dart
│   │       ├── attraction_form_screen.dart
│   │       └── ...
│   └── ...
├── utils/                       # 🆕 Cần tạo mới
│   ├── validators.dart
│   ├── error_messages.dart
│   └── ...
└── widgets/
    └── common/                  # 🆕 Có thể cần thêm
        ├── loading_widget.dart
        ├── error_widget.dart
        └── ...
```

---

## 💡 Tips

### 1. Bắt đầu với entity đơn giản nhất
Recommend: **Events** (ít fields, structure đơn giản)
- Tạo CRUD cho Events trước
- Test kỹ
- Áp dụng pattern tương tự cho Hotels, Attractions, etc.

### 2. Commit thường xuyên
```bash
# Commit từng phase
git commit -m "feat(events): add CRUD methods to FirebaseService"
git commit -m "feat(events): add CRUD operations to EventProvider"
git commit -m "feat(events): create EventManagementScreen"
```

### 3. Sử dụng code snippets
Tạo Flutter snippets trong VS Code để generate code nhanh:
- `crud-service`: Generate CRUD methods
- `crud-provider`: Generate provider methods
- `admin-screen`: Generate management screen template

### 4. Test ngay khi code xong một phase
Không đợi code xong hết rồi mới test!

---

## 🐛 Troubleshooting

### Lỗi thường gặp:

#### 1. Permission denied khi tạo/sửa/xóa
**Nguyên nhân:** Firestore Security Rules chưa cho phép
**Giải pháp:** Cập nhật Firestore Rules (xem CRUD_IMPLEMENTATION_PLAN.md Phase 4)

#### 2. Không cập nhật UI sau khi CRUD
**Nguyên nhân:** Quên gọi `notifyListeners()`
**Giải pháp:** 
```dart
Future<void> addHotel(Hotel hotel) async {
  // ... operation
  notifyListeners(); // Đừng quên!
}
```

#### 3. Image upload failed
**Nguyên nhân:** Firebase Storage rules hoặc path không đúng
**Giải pháp:** Kiểm tra Storage rules và đường dẫn upload

---

## 📞 Support

Nếu gặp vấn đề:
1. Đọc lại tài liệu liên quan
2. Check console logs để debug
3. Google error message
4. Hỏi team members

---

## 🎯 Goal

Sau khi hoàn thành:
- ✅ Admin có thể **tạo mới** sản phẩm
- ✅ Admin có thể **chỉnh sửa** thông tin sản phẩm
- ✅ Admin có thể **xóa** sản phẩm
- ✅ Có validation đầy đủ
- ✅ Error handling tốt
- ✅ UI/UX smooth
- ✅ Code maintainable & scalable
- ✅ Tests coverage tốt

---

**Good luck coding! 🚀**

*Nếu có suggestions để improve tài liệu này, vui lòng tạo PR hoặc issue.*
