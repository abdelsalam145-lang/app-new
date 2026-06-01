import 'dart:async';

import 'package:asemaa_elkoon/core/di/injection_container.dart' as di;
import 'package:asemaa_elkoon/core/constants/theme/custom_colors.dart';
import 'package:asemaa_elkoon/core/constants/theme/custom_font.dart';
import 'package:asemaa_elkoon/core/helper/map_coordinate_utils.dart';
import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/validators/field_validator.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/snack_bar_type.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/location_map_widget.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/change_phone_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:asemaa_elkoon/features/profile/presentation/cubit/profile_state.dart';
import 'package:asemaa_elkoon/features/profile/domain/entities/update_profile_params.dart';
import 'package:asemaa_elkoon/features/profile/presentation/screens/change_phone_screen.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/edit_profile_phone_section.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:asemaa_elkoon/features/profile/presentation/widgets/save_profile_edits_button.dart';
import 'package:asemaa_elkoon/features/widgets/custom_dropdown_field.dart';
import 'package:asemaa_elkoon/features/widgets/custom_text_field.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileScreen extends StatefulWidget {
  final UserEntity user;
  final bool canChangePhone;
  final bool restrictToNameAndPhoto;

  const EditProfileScreen({
    super.key,
    required this.user,
    this.canChangePhone = false,
    this.restrictToNameAndPhoto = false,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _addressController;
  late String _phoneNumber;
  late UserCity _selectedCity;
  late double _lat;
  late double _lng;
  final _picker = ImagePicker();
  bool _isPickingImage = false;
  String? _selectedImagePath;
  StreamSubscription<ProfileEffect>? _effectsSubscription;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.fullName);
    _addressController = TextEditingController(text: widget.user.address);
    _phoneNumber = widget.user.phoneNumber;
    _nameController.addListener(_handleNameChanged);
    _selectedCity = widget.user.city;
    _lat = widget.user.lat;
    _lng = widget.user.lng;
    _effectsSubscription = context.read<ProfileCubit>().effects.listen((
      effect,
    ) {
      if (!mounted) return;
      final loc = AppLocalizations.of(context)!;

      if (effect is ProfileUpdatedSuccessfully) {
        AppSnackBar.success(context, loc.profile_updated_success);
        Navigator.of(context).pop();
        return;
      }

      if (effect is ProfileOperationFailed &&
          effect.operation == ProfileOperation.update) {
        AppSnackBar.show(
          context: context,
          message: effect.message,
          type: SnackBarType.error,
        );
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  void dispose() {
    _effectsSubscription?.cancel();
    _nameController.removeListener(_handleNameChanged);
    _nameController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _handleNameChanged() {
    if (mounted) setState(() {});
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    context.read<ProfileCubit>().updateProfile(
      UpdateProfileParams(
        fullName: _nameController.text.trim(),
        phoneNumber: _phoneNumber,
        city: _selectedCity,
        address: _addressController.text.trim(),
        lat: _lat,
        lng: _lng,
        imagePath: _selectedImagePath,
      ),
    );
  }

  Future<void> _pickImage() async {
    if (_isPickingImage) return;

    _isPickingImage = true;
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );
      if (file == null || !mounted) return;
      setState(() => _selectedImagePath = file.path);
    } on PlatformException catch (e) {
      if (e.code != 'already_active' && mounted) {
        AppSnackBar.error(context, e.message ?? e.toString());
      }
    } finally {
      _isPickingImage = false;
    }
  }

  Future<void> _editPhone() async {
    final changedPhone = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => BlocProvider(
          create: (_) => di.sl<ChangePhoneCubit>(),
          child: const ChangePhoneScreen(),
        ),
      ),
    );

    if (!mounted || changedPhone == null || changedPhone.isEmpty) return;

    setState(() => _phoneNumber = changedPhone);
    unawaited(context.read<ProfileCubit>().loadProfile());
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
          loc.edit_profile,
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
                Center(
                  child: ProfileAvatar(
                    name: _nameController.text.trim().isEmpty
                        ? widget.user.fullName
                        : _nameController.text.trim(),
                    imageUrl: widget.user.imageUrl,
                    localImagePath: _selectedImagePath,
                    size: 104,
                    onTap: _pickImage,
                  ),
                ),
                SizedBox(height: SizeConfig.h(20)),
                AppTextField(
                  title: loc.full_name,
                  icon: const Icon(
                    Icons.person_outline,
                    color: AppColors.secondaryColor,
                  ),
                  hint: loc.enter_your_name,
                  controller: _nameController,
                  style: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(16),
                    color: Colors.black,
                  ),
                  hintStyle: CustomFont.cairoRegular(
                    fontSize: SizeConfig.h(14),
                    color: Colors.grey,
                  ),
                  inputFormatters: [FieldValidator.nameFormatter],
                  validator: FieldValidator.fullName(
                    requiredMessage: loc.validation_required,
                    tooShortMessage: loc.validation_name_too_short,
                    tooLongMessage: loc.validation_name_too_long,
                    invalidMessage: loc.validation_name_invalid,
                    twoWordsMessage: loc.validation_name_two_words,
                  ),
                ),
                if (widget.canChangePhone) ...[
                  SizedBox(height: SizeConfig.h(16)),
                  EditProfilePhoneSection(
                    phoneNumber: _phoneNumber,
                    onEditPhone: _editPhone,
                  ),
                ],
                if (!widget.restrictToNameAndPhoto) ...[
                  SizedBox(height: SizeConfig.h(16)),
                  AppDropdownField<UserCity>(
                    title: loc.city,
                    icon: const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.secondaryColor,
                    ),
                    hint: loc.select_city,
                    value: _selectedCity,
                    items: [
                      DropdownMenuItem(
                        value: UserCity.makkah,
                        child: Text(
                          loc.mecca,
                          style: CustomFont.cairoRegular(
                            fontSize: SizeConfig.h(16),
                          ),
                        ),
                      ),
                      DropdownMenuItem(
                        value: UserCity.jeddah,
                        child: Text(
                          loc.jeddah,
                          style: CustomFont.cairoRegular(
                            fontSize: SizeConfig.h(16),
                          ),
                        ),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) setState(() => _selectedCity = value);
                    },
                  ),
                  SizedBox(height: SizeConfig.h(16)),
                  AppTextField(
                    title: loc.address,
                    icon: const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.secondaryColor,
                    ),
                    hint: loc.enter_your_address,
                    controller: _addressController,
                    style: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(16),
                      color: Colors.black,
                    ),
                    hintStyle: CustomFont.cairoRegular(
                      fontSize: SizeConfig.h(14),
                      color: Colors.grey,
                    ),
                    validator: FieldValidator.required(
                      message: loc.validation_address_required,
                    ),
                  ),
                  SizedBox(height: SizeConfig.h(16)),
                  LocationMapWidget(
                    initialLocation:
                        MapCoordinateUtils.hasUsableCoordinates(_lat, _lng)
                        ? LatLng(_lat, _lng)
                        : null,
                    initialAddress: _addressController.text.isEmpty
                        ? null
                        : _addressController.text,
                    onLocationPicked: (lat, lng, address) {
                      _lat = lat;
                      _lng = lng;
                      if (address.isNotEmpty) {
                        _addressController.text = address;
                      }
                    },
                  ),
                ],
                SizedBox(height: SizeConfig.h(24)),
                ProfileSaveButton(onPressed: _submit),
                SizedBox(height: SizeConfig.h(24)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
