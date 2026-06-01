// Barrel file — re-exports all user-app feature paths under the user_app
// namespace. Import this file instead of individual feature paths when
// working in worker_app or admin_app context that needs to reference user
// entities (e.g. OrderEntity shared with admin).
//
// User-only screens and cubits intentionally not re-exported here; those
// live behind lib/features/home/, lib/features/profile/, etc. and will be
// gradually migrated under user_app/ in subsequent cleanup passes.

export 'package:asemaa_elkoon/features/home/domain/entities/order_entity.dart';
export 'package:asemaa_elkoon/features/service_request/domain/entities/elevator_entity.dart';
export 'package:asemaa_elkoon/features/user_app/presentation/shell/user_shell.dart';
