sealed class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  const ServerFailure([
    super.message = 'Unable to reach the Mobility Hub server.',
  ]);
}

class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message =
        'Network error. Please verify that the local API is running.',
  ]);
}

class DataParsingFailure extends Failure {
  const DataParsingFailure([
    super.message = 'Received unexpected data format from the API.',
  ]);
}
