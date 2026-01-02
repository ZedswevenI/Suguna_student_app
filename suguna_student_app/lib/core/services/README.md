# API Services

This directory contains all API service classes for making HTTP requests to the backend using **Dio**.

## Structure

- **`api_service.dart`** - Base API service class with common HTTP methods (GET, POST, PUT, DELETE, PATCH) using Dio
- **`service_locator.dart`** - Dependency injection setup for all services
- **Module-specific services:**
  - `auth_api_service.dart` - Authentication APIs
  - `profile_api_service.dart` - Profile APIs
  - `timetable_api_service.dart` - Timetable APIs
  - `circulars_api_service.dart` - Circulars APIs
  - `attendance_api_service.dart` - Attendance APIs
  - `performance_api_service.dart` - Performance Report APIs
  - `fiis_api_service.dart` - FIIS APIs
  - `support_api_service.dart` - Support Ticket APIs
  - `package_completion_api_service.dart` - Package Completion APIs
  - `feedback_api_service.dart` - Feedback APIs

## Usage

### 1. Initialize Services

Services are initialized in `main.dart`:

```dart
void main() {
  ServiceLocator.setupServices();
  runApp(const MyApp());
}
```

### 2. Use in Controllers

```dart
import 'package:suguna_student_app/core/services/service_locator.dart';
import 'package:suguna_student_app/core/services/profile_api_service.dart';

class MyProfileController extends GetxController {
  final _apiService = ServiceLocator.get<ProfileApiService>();
  
  Future<void> loadProfileData() async {
    isLoading.value = true;
    try {
      final response = await _apiService.getProfile();
      // Handle response
      profileData.value = response['data'] ?? {};
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
```

### 3. Update Base URL

Update the `baseUrl` in `api_service.dart`:

```dart
static const String baseUrl = 'https://your-api-url.com/api/v1';
```

### 4. Add Authentication

Uncomment and implement authentication in `api_service.dart`:

```dart
// Add authorization token if available
final token = Get.find<AuthService>().getToken();
if (token != null) {
  headers['Authorization'] = 'Bearer $token';
}
```

## API Endpoints

### Authentication
- `POST /auth/login` - Login
- `POST /auth/logout` - Logout
- `POST /auth/refresh` - Refresh token

### Profile
- `GET /profile` - Get profile
- `PUT /profile` - Update profile

### Timetable
- `GET /timetable` - Get timetable
- `GET /timetable/dates` - Get available dates
- `GET /timetable?date={date}` - Get timetable by date

### Circulars
- `GET /circulars` - Get all circulars
- `POST /circulars/{id}/read` - Mark as read
- `DELETE /circulars/{id}/read` - Mark as unread
- `GET /circulars/{id}/read-status` - Get read status

### Attendance
- `GET /attendance` - Get attendance
- `GET /attendance/summary` - Get summary
- `GET /attendance?date={date}` - Get by date

### Performance
- `GET /performance` - Get performance report
- `GET /performance/subject/{id}` - Get by subject
- `GET /performance/summary` - Get summary

### FIIS
- `GET /fiis` - Get FIIS data
- `GET /fiis/{id}` - Get by ID

### Support
- `POST /support/tickets` - Create ticket
- `GET /support/tickets` - Get all tickets
- `GET /support/tickets/{id}` - Get ticket by ID
- `PUT /support/tickets/{id}/status` - Update status
- `GET /support/security-code` - Get security code

### Package Completion
- `GET /package-completion` - Get report
- `GET /package-completion/{id}` - Get details
- `GET /package-completion/report/{id}` - Open report

### Feedback
- `POST /feedback` - Submit feedback
- `GET /feedback` - Get all feedbacks
- `GET /feedback/{id}` - Get by ID
- `PUT /feedback/{id}` - Update feedback
- `DELETE /feedback/{id}` - Delete feedback

## Dio Features

The API service uses Dio which provides:

- **Automatic JSON serialization** - No need to manually encode/decode JSON
- **Request/Response interceptors** - Logging interceptor included by default
- **Better error handling** - Detailed error types (timeout, connection error, etc.)
- **Request cancellation** - Can cancel ongoing requests
- **Progress tracking** - Can track upload/download progress
- **Request/Response transformation** - Easy data transformation

## Error Handling

All API services throw `ApiException` which can be caught and handled:

```dart
try {
  final response = await _apiService.getProfile();
} on ApiException catch (e) {
  // Handle API error
  print('API Error: ${e.message} (Status: ${e.statusCode})');
} catch (e) {
  // Handle other errors
  print('Error: $e');
}
```

### Dio Error Types

Dio provides specific error types that are automatically converted to `ApiException`:
- **Connection Timeout** - Request took too long
- **Send Timeout** - Sending data took too long
- **Receive Timeout** - Receiving data took too long
- **Bad Response** - Server returned error status code
- **Cancel** - Request was cancelled
- **Connection Error** - No internet connection

