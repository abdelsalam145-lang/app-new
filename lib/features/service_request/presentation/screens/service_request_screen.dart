import 'dart:async';

import 'package:asemaa_elkoon/features/service_request/presentation/widgets/contact_info_section.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/elevator_selection_section.dart';
import 'package:asemaa_elkoon/features/service_request/presentation/widgets/request_details_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/theme/custom_colors.dart';
import '../../../../core/constants/theme/custom_font.dart';
import '../../../../core/helper/size_helper.dart';
import '../../../../core/widgets/snack_bar/app_snack_bar.dart';
import '../../../../core/widgets/snack_bar/snack_bar_type.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../auth/domain/entities/user_entity.dart';
import '../../../home/domain/entities/category_entity.dart';
import '../../domain/entities/service_request_params.dart';
import '../cubit/service_request_cubit.dart';
import '../cubit/service_request_state.dart';

import '../../../widgets/custom_elvated_button.dart';

class ServiceRequestScreen extends StatefulWidget {
  final CategoryEntity category;
  final UserEntity user;

  const ServiceRequestScreen({
    super.key,
    required this.category,
    required this.user,
  });

  @override
  State<ServiceRequestScreen> createState() => _ServiceRequestScreenState();
}

class _ServiceRequestScreenState extends State<ServiceRequestScreen> {
  final _formKey = GlobalKey<FormState>();

  StreamSubscription<ServiceRequestEffect>? _effectsSubscription;
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _notesController;
  late String _contactPhone;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _effectsSubscription = context.read<ServiceRequestCubit>().effects.listen(
      _onEffect,
    );
    _fetchInitialElevators();
  }

  void _initializeControllers() {
    _nameController = TextEditingController(text: widget.user.fullName);
    _phoneController = TextEditingController(text: widget.user.phoneNumber);
    _descriptionController = TextEditingController();
    _notesController = TextEditingController();
    _contactPhone = widget.user.phoneNumber;
  }

  void _fetchInitialElevators() {
    context.read<ServiceRequestCubit>().loadElevators(
      initialCity: widget.user.city.apiValue,
    );
  }

  void _onEffect(ServiceRequestEffect effect) {
    if (!mounted) return;
    final loc = AppLocalizations.of(context)!;

    if (effect is ServiceRequestOperationFailed) {
      if (effect.operation == ServiceRequestOperation.createElevator ||
          effect.operation == ServiceRequestOperation.updateElevator) {
        return;
      }

      AppSnackBar.show(
        context: context,
        message: effect.message.isNotEmpty ? effect.message : loc.error_title,
        type: SnackBarType.error,
      );
      return;
    }

    if (effect is ServiceRequestSubmittedSuccessfully) {
      Navigator.of(context).pop();
      AppSnackBar.show(
        context: context,
        message: loc.service_request_submitted,
        type: SnackBarType.success,
      );
    }
  }

  @override
  void dispose() {
    _effectsSubscription?.cancel();
    _nameController.dispose();
    _phoneController.dispose();
    _descriptionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submitRequest() {
    if (!_formKey.currentState!.validate()) return;

    final cubit = context.read<ServiceRequestCubit>();
    final state = cubit.state;
    final loc = AppLocalizations.of(context)!;

    if (state.selectedElevator == null || state.selectedElevator?.id == null) {
      AppSnackBar.show(
        context: context,
        message: loc.select_elevator_error,
        type: SnackBarType.error,
      );
      return;
    }

    cubit.submitRequest(
      ServiceRequestParams(
        categoryId: widget.category.id,
        contactName: _nameController.text.trim(),
        contactPhone: _contactPhone,
        elevatorId: state.selectedElevator!.id!,
        elevatorNumber: state.selectedElevatorNumber,
        description: _descriptionController.text.trim(),
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.category.name,
          style: CustomFont.cairoBold(
            fontSize: SizeConfig.h(18),
            color: AppColors.primaryColor,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.primaryColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: SizeConfig.h(16)),
                ContactInfoSection(
                  nameController: _nameController,
                  phoneController: _phoneController,
                  onPhoneChanged: (phone) => _contactPhone = phone,
                ),
                SizedBox(height: SizeConfig.h(24)),
                ElevatorSelectionSection(
                  initialCity: widget.user.city,
                  showMaintenanceCoveredBadge: true,
                ),
                SizedBox(height: SizeConfig.h(24)),
                RequestDetailsSection(
                  descriptionController: _descriptionController,
                  notesController: _notesController,
                ),
                SizedBox(height: SizeConfig.h(24)),
                BlocBuilder<ServiceRequestCubit, ServiceRequestState>(
                  buildWhen: (previous, current) =>
                      previous.isSubmittingRequest !=
                      current.isSubmittingRequest,
                  builder: (context, state) => CustomButton(
                    text: loc.submit_request,
                    isLoading: state.isSubmittingRequest,
                    onPressed: _submitRequest,
                  ),
                ),
                SizedBox(height: SizeConfig.h(32)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
