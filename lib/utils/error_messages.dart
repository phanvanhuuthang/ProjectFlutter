/// Centralized error messages for the application
class ErrorMessages {
  // Private constructor to prevent instantiation
  ErrorMessages._();

  // Network errors
  static const String networkError =
      'Lỗi kết nối mạng. Vui lòng kiểm tra internet.';
  static const String timeoutError =
      'Yêu cầu quá thời gian chờ. Vui lòng thử lại.';
  static const String noInternetConnection = 'Không có kết nối internet.';

  // Server errors
  static const String serverError = 'Lỗi máy chủ. Vui lòng thử lại sau.';
  static const String internalServerError =
      'Lỗi hệ thống. Vui lòng thử lại sau.';
  static const String serviceUnavailable = 'Dịch vụ tạm thời không khả dụng.';

  // Authentication errors
  static const String unauthorized = 'Bạn không có quyền truy cập.';
  static const String loginRequired = 'Vui lòng đăng nhập để tiếp tục.';
  static const String sessionExpired =
      'Phiên làm việc đã hết hạn. Vui lòng đăng nhập lại.';
  static const String invalidCredentials = 'Email hoặc mật khẩu không đúng.';
  static const String emailAlreadyInUse = 'Email này đã được sử dụng.';
  static const String weakPassword =
      'Mật khẩu quá yếu. Vui lòng chọn mật khẩu mạnh hơn.';
  static const String userNotFound = 'Không tìm thấy người dùng.';
  static const String wrongPassword = 'Mật khẩu không đúng.';
  static const String tooManyRequests =
      'Quá nhiều yêu cầu. Vui lòng thử lại sau.';

  // Permission errors
  static const String permissionDenied =
      'Bạn không có quyền thực hiện thao tác này.';
  static const String adminOnly = 'Chỉ quản trị viên mới có quyền truy cập.';
  static const String insufficientPermissions =
      'Bạn không đủ quyền để thực hiện thao tác này.';

  // Data errors
  static const String notFound = 'Không tìm thấy dữ liệu.';
  static const String dataNotFound = 'Dữ liệu không tồn tại.';
  static const String invalidData = 'Dữ liệu không hợp lệ.';
  static const String dataCorrupted = 'Dữ liệu bị hỏng.';
  static const String noDataAvailable = 'Không có dữ liệu.';

  // CRUD operation errors
  static const String createFailed = 'Tạo mới thất bại. Vui lòng thử lại.';
  static const String updateFailed = 'Cập nhật thất bại. Vui lòng thử lại.';
  static const String deleteFailed = 'Xóa thất bại. Vui lòng thử lại.';
  static const String fetchFailed = 'Tải dữ liệu thất bại. Vui lòng thử lại.';
  static const String saveFailed = 'Lưu dữ liệu thất bại. Vui lòng thử lại.';

  // Validation errors
  static const String invalidInput = 'Dữ liệu nhập không hợp lệ.';
  static const String requiredField = 'Trường này không được để trống.';
  static const String invalidEmail = 'Email không hợp lệ.';
  static const String invalidPhone = 'Số điện thoại không hợp lệ.';
  static const String invalidUrl = 'URL không hợp lệ.';
  static const String invalidDate = 'Ngày không hợp lệ.';
  static const String invalidPrice = 'Giá không hợp lệ.';

  // Upload/Download errors
  static const String uploadFailed = 'Tải lên thất bại. Vui lòng thử lại.';
  static const String downloadFailed = 'Tải xuống thất bại. Vui lòng thử lại.';
  static const String fileTooLarge = 'Tệp quá lớn. Vui lòng chọn tệp nhỏ hơn.';
  static const String invalidFileType = 'Loại tệp không hợp lệ.';
  static const String imageUploadFailed = 'Tải ảnh lên thất bại.';

  // Booking errors
  static const String bookingFailed = 'Đặt phòng thất bại. Vui lòng thử lại.';
  static const String bookingNotFound = 'Không tìm thấy đơn đặt phòng.';
  static const String cannotCancelBooking = 'Không thể hủy đơn đặt phòng này.';
  static const String roomNotAvailable = 'Phòng không còn trống.';

  // Payment errors
  static const String paymentFailed = 'Thanh toán thất bại.';
  static const String paymentCancelled = 'Thanh toán đã bị hủy.';
  static const String invalidPaymentMethod =
      'Phương thức thanh toán không hợp lệ.';

  // Generic errors
  static const String unknownError = 'Đã xảy ra lỗi không xác định.';
  static const String somethingWentWrong =
      'Đã có lỗi xảy ra. Vui lòng thử lại.';
  static const String tryAgainLater = 'Vui lòng thử lại sau.';
  static const String operationFailed = 'Thao tác thất bại.';

  // Success messages
  static const String createSuccess = 'Tạo mới thành công!';
  static const String updateSuccess = 'Cập nhật thành công!';
  static const String deleteSuccess = 'Xóa thành công!';
  static const String saveSuccess = 'Lưu thành công!';
  static const String uploadSuccess = 'Tải lên thành công!';
  static const String bookingSuccess = 'Đặt phòng thành công!';
  static const String cancelSuccess = 'Hủy thành công!';
  static const String loginSuccess = 'Đăng nhập thành công!';
  static const String logoutSuccess = 'Đăng xuất thành công!';
  static const String registerSuccess = 'Đăng ký thành công!';

  /// Get user-friendly error message from Firebase error code
  static String getFirebaseAuthError(String errorCode) {
    switch (errorCode) {
      case 'user-not-found':
        return userNotFound;
      case 'wrong-password':
        return wrongPassword;
      case 'email-already-in-use':
        return emailAlreadyInUse;
      case 'weak-password':
        return weakPassword;
      case 'invalid-email':
        return invalidEmail;
      case 'too-many-requests':
        return tooManyRequests;
      case 'user-disabled':
        return 'Tài khoản đã bị vô hiệu hóa.';
      case 'operation-not-allowed':
        return 'Thao tác không được phép.';
      case 'network-request-failed':
        return networkError;
      default:
        return 'Lỗi xác thực: $errorCode';
    }
  }

  /// Get user-friendly error message from Firestore error code
  static String getFirestoreError(String errorCode) {
    switch (errorCode) {
      case 'permission-denied':
        return permissionDenied;
      case 'not-found':
        return notFound;
      case 'already-exists':
        return 'Dữ liệu đã tồn tại.';
      case 'resource-exhausted':
        return 'Đã vượt quá giới hạn tài nguyên.';
      case 'failed-precondition':
        return 'Điều kiện không đúng.';
      case 'aborted':
        return 'Thao tác bị hủy bỏ.';
      case 'out-of-range':
        return 'Giá trị nằm ngoài phạm vi cho phép.';
      case 'unimplemented':
        return 'Chức năng chưa được triển khai.';
      case 'internal':
        return internalServerError;
      case 'unavailable':
        return serviceUnavailable;
      case 'data-loss':
        return 'Mất dữ liệu không thể khôi phục.';
      case 'unauthenticated':
        return loginRequired;
      case 'deadline-exceeded':
        return timeoutError;
      case 'cancelled':
        return 'Thao tác đã bị hủy.';
      default:
        return 'Lỗi cơ sở dữ liệu: $errorCode';
    }
  }

  /// Get error message from exception
  static String getErrorMessage(dynamic error) {
    if (error == null) return unknownError;

    final errorString = error.toString().toLowerCase();

    // Network errors
    if (errorString.contains('network') ||
        errorString.contains('socket') ||
        errorString.contains('connection')) {
      return networkError;
    }

    // Timeout errors
    if (errorString.contains('timeout') || errorString.contains('timed out')) {
      return timeoutError;
    }

    // Permission errors
    if (errorString.contains('permission') || errorString.contains('denied')) {
      return permissionDenied;
    }

    // Not found errors
    if (errorString.contains('not found') || errorString.contains('404')) {
      return notFound;
    }

    // Authentication errors
    if (errorString.contains('unauthorized') ||
        errorString.contains('unauthenticated') ||
        errorString.contains('401')) {
      return unauthorized;
    }

    // Server errors
    if (errorString.contains('500') ||
        errorString.contains('server') ||
        errorString.contains('internal')) {
      return serverError;
    }

    return somethingWentWrong;
  }
}
