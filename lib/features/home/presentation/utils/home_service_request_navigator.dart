import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/home/domain/entities/category_entity.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/cubit/service_request_cubit.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/screens/service_request_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> openHomeServiceRequestScreen(
  BuildContext context, {
  required CategoryEntity category,
  required UserEntity user,
}) {
  return Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => BlocProvider(
        create: (_) => di.sl<ServiceRequestCubit>(),
        child: ServiceRequestScreen(category: category, user: user),
      ),
    ),
  );
}
