/// File: lib/core/error/exceptions.dart
///
/// Exception được throw bởi tầng Data (ví dụ: DataSource)
/// và sẽ được bắt ở Repository để chuyển đổi thành Failure.
class ServerException implements Exception {}

class CacheException implements Exception {}