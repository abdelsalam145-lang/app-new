import 'package:asemaa_elkoon/core/helper/size_helper.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/app_snack_bar.dart';
import 'package:asemaa_elkoon/core/widgets/snack_bar/snack_bar_type.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/city_entity.dart';
import 'package:asemaa_elkoon/features/auth/domain/entities/user_entity.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:asemaa_elkoon/features/auth/presentation/cubit/auth_state.dart';
import 'package:asemaa_elkoon/features/auth/presentation/screens/auth_otp_screen.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/custom_auth_footer.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/register_formfield.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/register_header.dart';
import 'package:asemaa_elkoon/features/auth/presentation/widgets/top_gradient_bg.dart';
import 'package:asemaa_elkoon/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  UserCity? _selectedCity;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  String _fullPhoneNumber = '';
  String _address = '';
  double _lat = 0;
  double _lng = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    SizeConfig.init(context);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _handleRegistration() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_lat == 0 && _lng == 0) {
      final loc = AppLocalizations.of(context)!;
      AppSnackBar.show(
        context: context,
        message: loc.validation_location_required,
        type: SnackBarType.error,
      );
      return;
    }

    context.read<AuthCubit>().register(
      UserEntity(
        fullName: _nameController.text.trim(),
        phoneNumber: _fullPhoneNumber,
        city: _selectedCity!,
        address: _address,
        lat: _lat,
        lng: _lng,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
        if (state is RegisterSuccess) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => BlocProvider.value(
                value: context.read<AuthCubit>(),
                child: AuthOtpScreen(phoneNumber: _fullPhoneNumber),
              ),
            ),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            const TopGradientBackground(),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.w(20)),
                child: Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        const RegisterHeader(),
                        RegisterFormFields(
                          nameController: _nameController,
                          phoneController: _phoneController,
                          selectedCity: _selectedCity,
                          onCityChanged: (value) =>
                              setState(() => _selectedCity = value),
                          onPhoneChanged: (fullNumber) =>
                              _fullPhoneNumber = fullNumber,
                          onLocationPicked: (lat, lng, address) {
                            _lat = lat;
                            _lng = lng;
                            if (address.isNotEmpty) _address = address;
                          },
                        ),
                        RegisterFooter(onSubmit: _handleRegistration),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
