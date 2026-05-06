class ServerException implements Exception {
  final String message;
  const ServerException({this.message = 'Server error occurred.'});
}

class NetworkException implements Exception {
  final String message;
  const NetworkException({this.message = 'No internet connection.'});
}
