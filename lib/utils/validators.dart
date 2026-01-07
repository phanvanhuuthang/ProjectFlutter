class Validators {
  // Email validation
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập email';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Email không hợp lệ';
    }

    return null;
  }

  // Password validation
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập mật khẩu';
    }

    if (value.length < 6) {
      return 'Mật khẩu phải có ít nhất 6 ký tự';
    }

    return null;
  }

  // Strong password validation
  static String? validateStrongPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập mật khẩu';
    }

    if (value.length < 8) {
      return 'Mật khẩu phải có ít nhất 8 ký tự';
    }

    final hasUppercase = value.contains(RegExp(r'[A-Z]'));
    final hasLowercase = value.contains(RegExp(r'[a-z]'));
    final hasDigit = value.contains(RegExp(r'[0-9]'));
    final hasSpecialChar = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    if (!hasUppercase) {
      return 'Mật khẩu phải có ít nhất 1 chữ hoa';
    }
    if (!hasLowercase) {
      return 'Mật khẩu phải có ít nhất 1 chữ thường';
    }
    if (!hasDigit) {
      return 'Mật khẩu phải có ít nhất 1 chữ số';
    }
    if (!hasSpecialChar) {
      return 'Mật khẩu phải có ít nhất 1 ký tự đặc biệt';
    }

    return null;
  }

  // Phone validation (Vietnam format)
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập số điện thoại';
    }

    // Remove spaces and dashes
    final cleanedValue = value.replaceAll(RegExp(r'[\s-]'), '');

    // Vietnamese phone number patterns
    final phoneRegex = RegExp(
      r'^(0|\+84)(3[2-9]|5[6|8|9]|7[0|6-9]|8[1-9]|9[0-9])[0-9]{7}$',
    );

    if (!phoneRegex.hasMatch(cleanedValue)) {
      return 'Số điện thoại không hợp lệ';
    }

    return null;
  }

  // Name validation
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập họ tên';
    }

    if (value.trim().length < 2) {
      return 'Họ tên phải có ít nhất 2 ký tự';
    }

    // Check if name contains only letters and spaces
    final nameRegex = RegExp(r'^[a-zA-ZÀ-ỹ\s]+$');
    if (!nameRegex.hasMatch(value)) {
      return 'Họ tên chỉ được chứa chữ cái';
    }

    return null;
  }

  // Required field validation
  static String? validateRequired(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập ${fieldName ?? 'thông tin này'}';
    }
    return null;
  }

  // Number validation
  static String? validateNumber(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập ${fieldName ?? 'số'}';
    }

    final number = num.tryParse(value);
    if (number == null) {
      return '${fieldName ?? 'Giá trị'} phải là số';
    }

    return null;
  }

  // Positive number validation
  static String? validatePositiveNumber(String? value, {String? fieldName}) {
    final numberValidation = validateNumber(value, fieldName: fieldName);
    if (numberValidation != null) return numberValidation;

    final number = num.parse(value!);
    if (number <= 0) {
      return '${fieldName ?? 'Giá trị'} phải lớn hơn 0';
    }

    return null;
  }

  // Min length validation
  static String? validateMinLength(String? value, int minLength,
      {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập ${fieldName ?? 'thông tin này'}';
    }

    if (value.length < minLength) {
      return '${fieldName ?? 'Trường này'} phải có ít nhất $minLength ký tự';
    }

    return null;
  }

  // Max length validation
  static String? validateMaxLength(String? value, int maxLength,
      {String? fieldName}) {
    if (value != null && value.length > maxLength) {
      return '${fieldName ?? 'Trường này'} không được vượt quá $maxLength ký tự';
    }
    return null;
  }

  // Date validation
  static String? validateDate(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng chọn ngày';
    }

    try {
      DateTime.parse(value);
      return null;
    } catch (e) {
      return 'Ngày không hợp lệ';
    }
  }

  // Future date validation
  static String? validateFutureDate(DateTime? date) {
    if (date == null) {
      return 'Vui lòng chọn ngày';
    }

    if (date.isBefore(DateTime.now())) {
      return 'Ngày phải là trong tương lai';
    }

    return null;
  }

  // Credit card validation (Luhn algorithm)
  static String? validateCreditCard(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập số thẻ';
    }

    final cleanedValue = value.replaceAll(RegExp(r'\s'), '');

    if (cleanedValue.length < 13 || cleanedValue.length > 19) {
      return 'Số thẻ không hợp lệ';
    }

    int sum = 0;
    bool alternate = false;

    for (int i = cleanedValue.length - 1; i >= 0; i--) {
      int digit = int.parse(cleanedValue[i]);

      if (alternate) {
        digit *= 2;
        if (digit > 9) {
          digit -= 9;
        }
      }

      sum += digit;
      alternate = !alternate;
    }

    if (sum % 10 != 0) {
      return 'Số thẻ không hợp lệ';
    }

    return null;
  }

  // CVV validation
  static String? validateCVV(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập CVV';
    }

    if (value.length < 3 || value.length > 4) {
      return 'CVV không hợp lệ';
    }

    final cvvRegex = RegExp(r'^[0-9]{3,4}$');
    if (!cvvRegex.hasMatch(value)) {
      return 'CVV chỉ được chứa số';
    }

    return null;
  }

  // URL validation
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập URL';
    }

    final urlRegex = RegExp(
      r'^(https?:\/\/)?([\da-z\.-]+)\.([a-z\.]{2,6})([\/\w \.-]*)*\/?$',
    );

    if (!urlRegex.hasMatch(value)) {
      return 'URL không hợp lệ';
    }

    return null;
  }

  // Vietnamese ID card validation (CMND/CCCD)
  static String? validateVietnameseID(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập số CMND/CCCD';
    }

    final cleanedValue = value.replaceAll(RegExp(r'\s'), '');

    // CMND: 9 or 12 digits, CCCD: 12 digits
    if (cleanedValue.length != 9 && cleanedValue.length != 12) {
      return 'Số CMND/CCCD không hợp lệ';
    }

    final idRegex = RegExp(r'^[0-9]{9}$|^[0-9]{12}$');
    if (!idRegex.hasMatch(cleanedValue)) {
      return 'Số CMND/CCCD chỉ được chứa số';
    }

    return null;
  }

  // Age validation
  static String? validateAge(DateTime? birthDate,
      {int minAge = 18, int? maxAge}) {
    if (birthDate == null) {
      return 'Vui lòng nhập ngày sinh';
    }

    final now = DateTime.now();
    final age = now.year - birthDate.year;

    if (age < minAge) {
      return 'Bạn phải từ $minAge tuổi trở lên';
    }

    if (maxAge != null && age > maxAge) {
      return 'Tuổi không được vượt quá $maxAge';
    }

    return null;
  }

  // Rating validation
  static String? validateRating(double? value,
      {double min = 1, double max = 5}) {
    if (value == null) {
      return 'Vui lòng chọn đánh giá';
    }

    if (value < min || value > max) {
      return 'Đánh giá phải từ $min đến $max sao';
    }

    return null;
  }

  // Price validation
  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập giá';
    }

    final number = num.tryParse(value.replaceAll(',', '').replaceAll('.', ''));
    if (number == null) {
      return 'Giá phải là số';
    }

    if (number < 0) {
      return 'Giá phải lớn hơn hoặc bằng 0';
    }

    return null;
  }

  // Latitude validation
  static String? validateLatitude(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập vĩ độ';
    }

    final number = double.tryParse(value);
    if (number == null) {
      return 'Vĩ độ phải là số';
    }

    if (number < -90 || number > 90) {
      return 'Vĩ độ phải từ -90 đến 90';
    }

    return null;
  }

  // Longitude validation
  static String? validateLongitude(String? value) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập kinh độ';
    }

    final number = double.tryParse(value);
    if (number == null) {
      return 'Kinh độ phải là số';
    }

    if (number < -180 || number > 180) {
      return 'Kinh độ phải từ -180 đến 180';
    }

    return null;
  }

  // Positive integer validation
  static String? validatePositiveInteger(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return 'Vui lòng nhập $fieldName';
    }

    final number = int.tryParse(value);
    if (number == null) {
      return '$fieldName phải là số nguyên';
    }

    if (number <= 0) {
      return '$fieldName phải lớn hơn 0';
    }

    return null;
  }

  // Required field validator (getter)
  static String? Function(String?) get required {
    return (String? value) => validateRequired(value);
  }
}
