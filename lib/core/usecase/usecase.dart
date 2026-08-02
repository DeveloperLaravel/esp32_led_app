//كل Use Case ستنفذ هذه الواجهة.
// ignore: avoid_types_as_parameter_names
abstract interface class UseCase<Type, Params> {
  Future<Type> call(Params params);
}