import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../advice/domain/services/suitability_engine.dart';
import '../../domain/services/planner_engine.dart';

final plannerEngineProvider = Provider<PlannerEngine>(
  (ref) => const PlannerEngine(SuitabilityEngine()),
);
