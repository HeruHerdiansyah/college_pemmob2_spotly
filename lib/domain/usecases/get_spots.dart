import '../entities/spot.dart';
import '../repositories/spot_repository.dart';

class GetSpots {
  const GetSpots(this._repository);

  final SpotRepository _repository;

  List<Spot> call() => List<Spot>.unmodifiable(_repository.getSpots());
}
