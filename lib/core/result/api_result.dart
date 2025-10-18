import 'package:otex_app/core/constants/app_text.dart';
import 'package:otex_app/core/exceptions/response_exception.dart';
import 'package:otex_app/core/exceptions/sqlite_exceptions.dart';
import 'package:sqflite/sqflite.dart';

sealed class Result<T> {}

class Success<T> extends Result<T> {
  final T data;

  Success(this.data);
}

class Failure<T> extends Result<T> {
  Failure({required this.responseException});

  final ResponseException responseException;
}

Future<Result<T>> executeApi<T>(Future<T> Function() apiCall) async {
  try {
    final data = await apiCall();
    return Success(data);
  } on DatabaseException catch (error) {
    return Failure(
      responseException: SqliteExceptions.handleError(error).responseException,
    );
  } catch (error) {
    return Failure(
      responseException: ResponseException(
        message: "${AppText.unexpectedError} ${error.toString()}",
      ),
    );
  }
}
