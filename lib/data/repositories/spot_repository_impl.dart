import '../../domain/entities/spot.dart';
import '../../domain/repositories/spot_repository.dart';
import '../datasources/dummy_spot_data.dart';

class SpotRepositoryImpl implements SpotRepository {
  const SpotRepositoryImpl();

  @override
  List<Spot> getSpots() => DummySpotData.spots;
}
