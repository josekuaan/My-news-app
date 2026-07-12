/// Simple response wrapper for authentication results.
class AppBaseResponse {
  const AppBaseResponse({this.message = '', this.status = false});

  final String message;
  final bool status;
}
