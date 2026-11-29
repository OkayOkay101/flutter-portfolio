import '../features/basics/basics_features.dart';
import '../features/games/games_features.dart';
import '../features/local_data/local_data_features.dart';
import '../features/maps/maps_features.dart';
import '../features/media/media_features.dart';
import '../features/mock_api/mock_api_features.dart';
import '../features/tools/tools_features.dart';
import 'feature.dart';

/// Every page in the app, in menu order.
final List<FeatureEntry> featureRegistry = [
  ...toolFeatures,
  ...gameFeatures,
  ...localDataFeatures,
  ...mockApiFeatures,
  ...mapFeatures,
  ...mediaFeatures,
  ...basicsFeatures,
];
