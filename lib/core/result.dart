import 'errors.dart';

/// Discriminated union for operations that can fail without throwing.
sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T data) ok,
    required R Function(AppError error) err,
  }) => switch (this) {
    Ok<T>(:final data) => ok(data),
    Err<T>(:final error) => err(error),
  };

  bool get isOk => this is Ok<T>;
  bool get isErr => this is Err<T>;
}

final class Ok<T> extends Result<T> {
  const Ok(this.data);
  final T data;
}

final class Err<T> extends Result<T> {
  const Err(this.error);
  final AppError error;
}
