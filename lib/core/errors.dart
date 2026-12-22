/// Base sealed class for domain and data-layer failures.
sealed class AppError {
  const AppError(this.message, [this.cause]);

  final String message;
  final Object? cause;

  @override
  String toString() => '$runtimeType($message)';
}

final class DatabaseError extends AppError {
  const DatabaseError(super.message, [super.cause]);
}

final class ValidationError extends AppError {
  const ValidationError(super.message, [super.cause]);
}

final class NotFoundError extends AppError {
  const NotFoundError(super.message, [super.cause]);
}

final class SyncError extends AppError {
  const SyncError(super.message, [super.cause]);
}
