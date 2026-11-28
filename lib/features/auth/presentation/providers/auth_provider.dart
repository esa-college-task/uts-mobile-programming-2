import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:uts_mobile_programming_2/features/auth/data/dummy_user.dart';
import 'package:uts_mobile_programming_2/features/auth/domain/user_model.dart';

final currentUserProvider = Provider<UserProfile>((ref) => dummyCurrentUser);
