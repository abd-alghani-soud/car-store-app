import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;

  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

class UnAuthenticatedFailure extends Failure {
  const UnAuthenticatedFailure(super.message);
}

class OfflineFailure extends Failure {
  const OfflineFailure(super.message);
}

class EmptyCacheFailure extends Failure {
  const EmptyCacheFailure(super.message);
}

/// Helper function to sanitize raw database/system/backend exception dumps
String _sanitizeErrorMessage(String rawMessage) {
  final lower = rawMessage.toLowerCase();

  if (lower.contains('microsoft') ||
      lower.contains('sqlclient') ||
      lower.contains('sqlexception') ||
      lower.contains('reference constraint') ||
      lower.contains('foreign key') ||
      lower.contains('fk_') ||
      lower.contains('sql')) {
    return 'Cannot delete account: You have active orders or saved favorites linked to your account.';
  }

  if (lower.contains('system.exception') ||
      lower.contains('nullreferenceexception') ||
      lower.contains('dbcontext')) {
    return 'An internal server error occurred. Please try again later.';
  }

  return rawMessage;
}

String mapExceptionToMessage(dynamic e) {
  if (e is String) {
    return _sanitizeErrorMessage(e);
  }

  if (e is DioException) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Connection timed out. Please check your network and try again.';

      case DioExceptionType.connectionError:
        return 'Unable to connect to server. Please check your internet connection.';

      case DioExceptionType.badResponse:
        final responseData = e.response?.data;
        final statusCode = e.response?.statusCode;

        if (responseData is String) {
          return _sanitizeErrorMessage(responseData);
        }

        if (responseData is Map) {
          // 1. ASP.NET Core Validation Errors Dictionary
          if (responseData.containsKey('errors') &&
              responseData['errors'] is Map) {
            final errorsMap = responseData['errors'] as Map;
            if (errorsMap.isNotEmpty) {
              final firstKey = errorsMap.keys.first;
              final firstErrorList = errorsMap[firstKey];
              if (firstErrorList is List && firstErrorList.isNotEmpty) {
                return _sanitizeErrorMessage(firstErrorList.first.toString());
              }
            }
          }

          // 2. Standard API message or title
          if (responseData.containsKey('message') &&
              responseData['message'] != null &&
              responseData['message'].toString().trim().isNotEmpty) {
            return _sanitizeErrorMessage(responseData['message'].toString());
          }

          if (responseData.containsKey('title') &&
              responseData['title'] != null &&
              responseData['title'].toString().trim().isNotEmpty) {
            return _sanitizeErrorMessage(responseData['title'].toString());
          }
        }

        // Status code fallbacks
        if (statusCode == 400) {
          return 'Invalid request details. Please check your input.';
        } else if (statusCode == 401) {
          return 'Session expired. Please log in again.';
        } else if (statusCode == 403) {
          return 'Access denied. You do not have permission for this action.';
        } else if (statusCode == 404) {
          return 'The requested resource was not found.';
        } else if (statusCode == 409) {
          return 'Conflict occurred. This item already exists.';
        } else if (statusCode != null && statusCode >= 500) {
          return 'Server error occurred. Please try again later.';
        }

        return 'An error occurred. Please try again later.';

      case DioExceptionType.cancel:
        return 'Request was cancelled.';

      default:
        return 'Something went wrong. Please try again later.';
    }
  }

  final String errorStr = e.toString();
  if (errorStr.contains('Connection refused') ||
      errorStr.contains('SocketException') ||
      errorStr.contains('Network is unreachable') ||
      errorStr.contains('Failed host lookup')) {
    return 'Unable to connect. Please check your internet connection.';
  }

  return _sanitizeErrorMessage(errorStr);
}
