import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'dart:convert';
import '../config/env.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String _baseUrl = Environment.nagarDostBaseUrl;

  // Headers for API requests
  static Map<String, String> get _headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  // Send OTP to phone number
  static Future<Map<String, dynamic>> sendOTP(String phoneNumber,
      {String? fcmToken}) async {
    try {
      final url = Uri.parse('$_baseUrl/auth/send-otp');
      final body = json.encode({
        'phone': phoneNumber,
        if (fcmToken != null) 'notification_token': fcmToken,
      });

      final response = await http.post(
        url,
        headers: _headers,
        body: body,
      );

      return _handleResponse(response);
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Verify OTP
  static Future<Map<String, dynamic>> verifyOTP(
      String phoneNumber, String otp) async {
    try {
      final url = Uri.parse('$_baseUrl/auth/verify-otp');
      final body = json.encode({
        'phone': phoneNumber,
        'otp_code': otp,
      });

      final response = await http.post(
        url,
        headers: _headers,
        body: body,
      );

      return _handleResponse(response);
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Fetch local body data based on coordinates
  static Future<Map<String, dynamic>> fetchLocalBodyData(
      double latitude, double longitude) async {
    try {
      final url = Uri.parse(
          'https://nagardost-api.sudeepmishra.com.np/api/v1/public/localbody-data?lat=$latitude&lon=$longitude');

      final response = await http.get(
        url,
        headers: _headers,
      );

      return _handleResponse(response);
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Fetch user's reports
  static Future<Map<String, dynamic>> fetchUserReports() async {
    try {
      final url = Uri.parse('$_baseUrl/citizen/reports');

      // Get authorization token
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('accessToken');

      final headers = Map<String, String>.from(_headers);
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }

      final response = await http.get(
        url,
        headers: headers,
      );

      return _handleResponse(response);
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Submit issue report
  static Future<Map<String, dynamic>> submitIssueReport({
    required String categoryId,
    required String title,
    required String description,
    required double latitude,
    required double longitude,
    required String address,
    required bool isAnonymous,
    required String localbodyId,
    List<String>? filePaths,
  }) async {
    try {
      final url = Uri.parse('$_baseUrl/citizen/reports');

      // Create multipart request for file upload
      var request = http.MultipartRequest('POST', url);

      // Add headers
      // NOTE: For MultipartRequest, do NOT set Content-Type manually; it will be set with the boundary.
      // We only add Accept and Authorization.
      request.headers['Accept'] = 'application/json';

      // fetch user session access_token and pass to header authorization bearer
      try {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('accessToken');
        if (token != null && token.isNotEmpty) {
          request.headers['Authorization'] = 'Bearer ' + token;
        }
      } catch (_) {}

      // Add form fields
      request.fields['category_id'] = categoryId;
      request.fields['title'] = title;
      request.fields['description'] = description;
      request.fields['latitude'] = latitude.toString();
      request.fields['longitude'] = longitude.toString();
      request.fields['address'] = address;
      request.fields['is_anonymous'] = isAnonymous.toString();
      request.fields['localbody_id'] = localbodyId;

      // Add files if provided
      if (filePaths != null && filePaths.isNotEmpty) {
        for (String filePath in filePaths) {
          var file = await http.MultipartFile.fromPath(
            'files',
            filePath,
            contentType: _getContentType(filePath),
          );
          request.files.add(file);
        }
      }

      // Send request
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      return _handleResponse(response);
    } catch (e) {
      return {
        'success': false,
        'message': 'Network error: $e',
      };
    }
  }

  // Get content type based on file extension
  static MediaType _getContentType(String filePath) {
    final extension = filePath.toLowerCase().split('.').last;

    switch (extension) {
      // Images
      case 'jpg':
      case 'jpeg':
        return MediaType('image', 'jpeg');
      case 'png':
        return MediaType('image', 'png');
      case 'gif':
        return MediaType('image', 'gif');
      case 'webp':
        return MediaType('image', 'webp');
      case 'bmp':
        return MediaType('image', 'bmp');

      // Videos
      case 'mp4':
        return MediaType('video', 'mp4');
      case 'avi':
        return MediaType('video', 'x-msvideo');
      case 'mov':
        return MediaType('video', 'quicktime');
      case 'wmv':
        return MediaType('video', 'x-ms-wmv');
      case 'flv':
        return MediaType('video', 'x-flv');
      case 'webm':
        return MediaType('video', 'webm');
      case 'mkv':
        return MediaType('video', 'x-matroska');

      // Documents
      case 'pdf':
        return MediaType('application', 'pdf');
      case 'doc':
        return MediaType('application', 'msword');
      case 'docx':
        return MediaType('application',
            'vnd.openxmlformats-officedocument.wordprocessingml.document');
      case 'xls':
        return MediaType('application', 'vnd.ms-excel');
      case 'xlsx':
        return MediaType('application',
            'vnd.openxmlformats-officedocument.spreadsheetml.sheet');
      case 'ppt':
        return MediaType('application', 'vnd.ms-powerpoint');
      case 'pptx':
        return MediaType('application',
            'vnd.openxmlformats-officedocument.presentationml.presentation');
      case 'txt':
        return MediaType('text', 'plain');
      case 'rtf':
        return MediaType('application', 'rtf');

      // Audio
      case 'mp3':
        return MediaType('audio', 'mpeg');
      case 'wav':
        return MediaType('audio', 'wav');
      case 'aac':
        return MediaType('audio', 'aac');
      case 'ogg':
        return MediaType('audio', 'ogg');
      case 'm4a':
        return MediaType('audio', 'mp4');

      default:
        // Fallback to binary for unknown types
        return MediaType('application', 'octet-stream');
    }
  }

  // Handle API response
  static Map<String, dynamic> _handleResponse(http.Response response) {
    try {
      final data = json.decode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return {
          'success': data['success'] ?? false,
          'message': data['message'] ?? 'Request completed',
          'data': data['data'],
        };
      } else {
        final detailsMsg = (data['details'] is List &&
                (data['details'] as List).isNotEmpty &&
                (data['details'][0] is Map) &&
                (data['details'][0] as Map).containsKey('msg'))
            ? data['details'][0]['msg'] as String?
            : null;

        return {
          'success': false,
          'message': detailsMsg ??
              data['error'] ??
              data['message'] ??
              'Request failed with status: ${response.statusCode}',
          'details': data['details'],
          'statusCode': response.statusCode,
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Invalid response format: $e',
        'statusCode': response.statusCode,
      };
    }
  }
}
