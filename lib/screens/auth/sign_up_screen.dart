import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:talksy/providers/auth_provider.dart';
import 'package:talksy/screens/auth/login_screen.dart';
import 'package:talksy/screens/auth/widgets/login_with_google_button.dart';
import 'package:talksy/utils/app_textstyle.dart';
import 'package:talksy/utils/utils.dart';
import 'package:talksy/widgets/primary_button.dart';
import 'package:talksy/widgets/primary_loading_indicator.dart';
import 'package:talksy/widgets/primary_text_field.dart';

class SignUpScreen extends HookConsumerWidget {
  const SignUpScreen({super.key});

  static const routeName = 'sign_up';
  static const String routeLocation = routeName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hidePassword = useState<bool>(true);
    final formkey = GlobalObjectKey<FormState>(context);
    final nameController = useTextEditingController();
    final emailConntroller = useTextEditingController();
    final passwordController = useTextEditingController();
    final confirmPasswordController = useTextEditingController();

    // Animation setup
    final controller = useAnimationController(
      duration: const Duration(seconds: 1),
    )..forward(); // start sliding immediately

    // Slide from −300 px (off-screen left) to 0
    final offsetAnim = Tween<Offset>(
      begin: const Offset(0, -1.2), // Slide from top
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

    return PrimaryLoadingIndicator(
      isLoading: false,
      child: Scaffold(
        appBar: AppBar(title: Text('Sign Up')),
        body: Form(
          key: formkey,
          autovalidateMode: AutovalidateMode.onUnfocus,
          child: SingleChildScrollView(
            child:
                Column(
                  children: [
                    SlideTransition(
                      position: offsetAnim,
                      child: Image.asset(
                        'assets/images/chat_icon.png',
                        width: 180,
                        height: 180,
                      ),
                    ),
                    24.heightBox,
                    PrimaryTextField(
                      controller: nameController,
                      title: 'Name',
                      hintText: 'Enter your Name',
                      validator: Validators.emptyValidator,
                    ),
                    PrimaryTextField(
                      controller: emailConntroller,
                      title: 'Email',
                      hintText: 'Enter your email',
                      validator: Validators.emailValidator,
                    ),
                    PrimaryTextField(
                      obscureText: hidePassword.value,
                      controller: passwordController,
                      title: 'Password',
                      hintText: 'Enter your password',
                      validator: Validators.passwordValidator,
                    ),
                    PrimaryTextField(
                      obscureText: hidePassword.value,
                      controller: confirmPasswordController,
                      title: 'Confirm Password',
                      hintText: 'Confirm your password',
                      validator:
                          (value) => Validators.confirmPasswordValidator(
                            value,
                            confirmPasswordController.text,
                          ),
                    ),
                    12.heightBox,
                    PrimaryButton(
                      onTap: () async {
                        if (formkey.currentState!.validate() != true) return;
                        final email = emailConntroller.text.toString();
                        final password = passwordController.text.toString();
                        await ref
                            .read(authProvider.notifier)
                            .signupWithEmailAndPassword('', email, password);
                      },
                      text: 'Log In',
                    ),
                    24.heightBox,
                    RichText(
                      text: TextSpan(
                        style: AppTextstyle.smRegular.copyWith(
                          color: Colors.black,
                        ),
                        children: [
                          TextSpan(text: 'Already have an account? '),
                          TextSpan(
                            text: 'Sign In',
                            style: AppTextstyle.smMedium.copyWith(
                              color: AppColors.primary,
                            ),
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap = () {
                                    context.pushNamed(LoginScreen.routeName);
                                  },
                          ),
                        ],
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Divider(color: context.adaptive12).expand(),
                        Text('  Or  ', style: AppTextstyle.xsRegular),
                        Divider(color: context.adaptive12).expand(),
                      ],
                    ),
                    24.heightBox,
                    LoginWithGoogleButton(),
                  ],
                ).p16(),
          ),
        ),
      ),
    );
  }
}
