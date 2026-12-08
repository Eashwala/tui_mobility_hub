import '../error/failures.dart';

typedef Result<T> = ({Failure? failure, T? data});

abstract interface class UseCase<Type, Params> {
  Future<Result<Type>> call(Params params);
}

abstract interface class SyncUseCase<Type, Params> {
  Type call(Params params);
}

class NoParams {
  const NoParams();
}
