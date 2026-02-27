import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/user_role.dart';

final roleProvider = StateProvider<UserRole>((ref) => UserRole.admin);
