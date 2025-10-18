import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/core/exceptions/response_exception.dart';
import 'package:otex_app/core/result/api_result.dart';
import 'package:sqflite/sqflite.dart';

class SqliteExceptions extends Failure {
  SqliteExceptions({required super.responseException});

  factory SqliteExceptions.handleError(dynamic error) {
    if (error is DatabaseException) {
      final message = error.toString().toLowerCase();

      if (message.contains('no such table')) {
        return SqliteExceptions(
          responseException: const ResponseException(
            message: AppText.tableNotFound,
          ),
        );
      } else if (message.contains('syntax error')) {
        return SqliteExceptions(
          responseException: const ResponseException(
            message: AppText.querySyntaxError,
          ),
        );
      } else if (message.contains('constraint failed')) {
        return SqliteExceptions(
          responseException: const ResponseException(
            message: AppText.constraintFailed,
          ),
        );
      } else if (message.contains('database is locked')) {
        return SqliteExceptions(
          responseException: const ResponseException(
            message: AppText.databaseLocked,
          ),
        );
      } else if (message.contains('disk i/o error')) {
        return SqliteExceptions(
          responseException: const ResponseException(
            message: AppText.diskIOError,
          ),
        );
      } else if (message.contains('database or disk is full')) {
        return SqliteExceptions(
          responseException: const ResponseException(
            message: AppText.databaseFull,
          ),
        );
      } else {
        return SqliteExceptions(
          responseException: const ResponseException(
            message: AppText.unexpectedDatabaseError,
          ),
        );
      }
    } else {
      // Fallback for unknown errors
      return SqliteExceptions(
        responseException: ResponseException(message: error.toString()),
      );
    }
  }
}
