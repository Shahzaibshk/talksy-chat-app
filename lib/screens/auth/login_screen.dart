// import 'package:flutter/gestures.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_hooks/flutter_hooks.dart';
// import 'package:go_router/go_router.dart';
// import 'package:hooks_riverpod/hooks_riverpod.dart';
// import 'package:rive/rive.dart' hide Image;
// import 'package:talksy/screens/auth/sign_up_screen.dart';
// import 'package:talksy/screens/auth/widgets/login_with_apple_button.dart';
// import 'package:talksy/screens/auth/widgets/login_with_google_button.dart';
// import 'package:talksy/screens/tabs_view/home_tab.dart';
// import 'package:talksy/utils/app_textstyle.dart';
// import 'package:talksy/utils/utils.dart';
// import 'package:talksy/widgets/primary_button.dart';
// import 'package:talksy/widgets/primary_loading_indicator.dart';
// import 'package:talksy/widgets/primary_text_field.dart';

// class LoginScreen extends StatefulHookConsumerWidget {
//   const LoginScreen({super.key});

//   static const routeName = 'login';
//   static const String routeLocation = '/$routeName';

//   @override
//   ConsumerState<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends ConsumerState<LoginScreen> {
//   StateMachineController? stateMachineController;
//   Artboard? mainArtBoard;
//   SMIBool? isChecking, isHandsUp;
//   SMINumber? numLook;
//   SMITrigger? trigSuccess, trigFail;
//   @override
//   void initState() {
//     rootBundle.load('assets/rive/login_rive.riv').then((riveData) {
//       final riveFile = RiveFile.import(riveData);

//       var mArtBoard = riveFile.mainArtboard;
//       stateMachineController = StateMachineController.fromArtboard(
//         mArtBoard,
//         'Login Machine',
//       );
//       mainArtBoard = mArtBoard;
//       'hero initial'.log('initial');
//       if (stateMachineController != null) {
//         'hero 1'.log('hero 1');
//         mArtBoard.addController(stateMachineController!);
//         mainArtBoard = mainArtBoard;
//         isChecking =
//             stateMachineController!.findInput<bool>('isChecking') as SMIBool?;
//         isHandsUp =
//             stateMachineController!.findInput<bool>('isHandsUp') as SMIBool?;
//         numLook =
//             stateMachineController!.findInput<double>('numLook') as SMINumber?;
//         trigSuccess =
//             stateMachineController!.findInput<bool>('trigSuccess')
//                 as SMITrigger?;
//         trigFail =
//             stateMachineController!.findInput<bool>('trigFail') as SMITrigger?;
//       }
//       setState(() {});
//     });
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final hidePassword = useState<bool>(true);
//     final formkey = GlobalObjectKey<FormState>(context);
//     final emailConntroller = useTextEditingController(
//       text: 'gulzeb@example.com',
//     );
//     final passwordController = useTextEditingController();

//     // Animation setup
//     final controller = useAnimationController(
//       duration: const Duration(seconds: 1),
//     )..forward(); // start sliding immediately

//     // Slide from −300 px (off-screen left) to 0
//     final offsetAnim = Tween<Offset>(
//       begin: const Offset(0, -1.2), // Slide from top
//       end: Offset.zero,
//     ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutBack));

//     return PrimaryLoadingIndicator(
//       isLoading: false,
//       child: Scaffold(
//         appBar: AppBar(title: Text('Log In')),
//         body: Form(
//           key: formkey,
//           autovalidateMode: AutovalidateMode.onUnfocus,
//           child: SingleChildScrollView(
//             child:
//                 Column(
//                   children: [
//                     mainArtBoard != null
//                         ? SizedBox(
//                           height: 0.28.sh(context),
//                           child: Rive(artboard: mainArtBoard!),
//                         )
//                         : SlideTransition(
//                           position: offsetAnim,
//                           child: Image.asset(
//                             'assets/images/chat_icon.png',
//                             width: 180,
//                             height: 180,
//                           ),
//                         ),
//                     24.heightBox,
//                     PrimaryTextField(
//                       controller: emailConntroller,
//                       title: 'Email',
//                       hintText: 'Enter your email',
//                       validator: Validators.emailValidator,
//                     ),
//                     PrimaryTextField(
//                       obscureText: hidePassword.value,
//                       controller: passwordController,
//                       title: 'Password',
//                       hintText: 'Enter your password',
//                       validator: Validators.passwordValidator,
//                       onChanged: (value) {
//                         isHandsUp?.value = !isHandsUp!.value;
//                       },
//                     ),
//                     12.heightBox,
//                     PrimaryButton(
//                       onTap: () async {
//                         if (formkey.currentState!.validate() != true) return;
//                         final email = emailConntroller.text.toString();
//                         final password = passwordController.text.toString();

//                         // await ref
//                         //     .read(authProvider.notifier)
//                         //     .signinWithEmailAndPassword(email, password);
//                         context.pushNamed(HomeTab.routeName);
//                       },
//                       text: 'Log In',
//                     ),
//                     24.heightBox,
//                     RichText(
//                       text: TextSpan(
//                         style: AppTextstyle.smRegular.copyWith(
//                           color: Colors.black,
//                         ),
//                         children: [
//                           TextSpan(text: 'Do not have an account? '),
//                           TextSpan(
//                             text: 'Sign Up',
//                             style: AppTextstyle.smMedium.copyWith(
//                               color: AppColors.primary,
//                             ),
//                             recognizer:
//                                 TapGestureRecognizer()
//                                   ..onTap = () {
//                                     context.pushNamed(SignUpScreen.routeName);
//                                   },
//                           ),
//                         ],
//                       ),
//                     ),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Divider(color: context.adaptive12).expand(),
//                         Text('  Or  ', style: AppTextstyle.xsRegular),
//                         Divider(color: context.adaptive12).expand(),
//                       ],
//                     ),
//                     24.heightBox,
//                     LoginWithGoogleButton(),
//                     12.heightBox,
//                     LoginWithAppleButton(),
//                   ],
//                 ).p16(),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:rive/rive.dart' hide Image;
import 'package:talksy/screens/auth/sign_up_screen.dart';
import 'package:talksy/screens/auth/widgets/login_with_apple_button.dart';
import 'package:talksy/screens/auth/widgets/login_with_google_button.dart';
import 'package:talksy/screens/tabs_view/home_tab.dart';
import 'package:talksy/utils/app_textstyle.dart';
import 'package:talksy/utils/utils.dart';
import 'package:talksy/widgets/primary_button.dart';
import 'package:talksy/widgets/primary_loading_indicator.dart';
import 'package:talksy/widgets/primary_text_field.dart';

class LoginScreen extends StatefulHookConsumerWidget {
  const LoginScreen({super.key});

  static const routeName = 'login';
  static const String routeLocation = '/$routeName';

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  // Rive
  Artboard? _mainArtBoard;
  StateMachineController? _stateMachineController;
  SMIBool? _isChecking, _isHandsUp;
  SMINumber? _numLook;
  SMITrigger? _trigSuccess, _trigFail;

  // Text & focus
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();
  final _emailController = TextEditingController(text: 'gulzeb@example.com');
  final _passwordController = TextEditingController(text: '000000');

  // Timers
  Timer? _emailDebounce;
  Timer? _handsUpCooldown;

  @override
  void initState() {
    super.initState();

    // Load Rive
    rootBundle.load('assets/rive/login_rive.riv').then((data) {
      final file = RiveFile.import(data);
      final art = file.mainArtboard;

      final ctrl = StateMachineController.fromArtboard(art, 'Login Machine');
      if (ctrl != null) {
        art.addController(ctrl);

        _isChecking = ctrl.findInput<bool>('isChecking') as SMIBool?;
        _isHandsUp = ctrl.findInput<bool>('isHandsUp') as SMIBool?;
        _numLook = ctrl.findInput<double>('numLook') as SMINumber?;
        _trigSuccess = ctrl.findInput<bool>('trigSuccess') as SMITrigger?;
        _trigFail = ctrl.findInput<bool>('trigFail') as SMITrigger?;
      }
      setState(() {
        _mainArtBoard = art;
        _stateMachineController = ctrl;
      });
    });
    // Focus listeners
    _emailFocus.addListener(() {
      if (_emailFocus.hasFocus) {
        _isHandsUp?.value = false;
      }
    });
    _passwordFocus.addListener(() {
      // hands up while password field focused
      _isHandsUp?.value = _passwordFocus.hasFocus;
    });
  }

  @override
  void dispose() {
    _emailDebounce?.cancel();
    _handsUpCooldown?.cancel();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // ===== Handlers =====

  void _onEmailChanged(String value) {
    // animate "checking"
    _isChecking?.value = true;

    // drive eyes with caret or length
    final caret = _emailController.selection.baseOffset;
    final pos = (caret >= 0 ? caret : value.length).toDouble();
    // Clamp to a sensible range your state machine expects (tweak if needed)
    _numLook?.value = pos.clamp(0, 60);

    _emailDebounce?.cancel();
    _emailDebounce = Timer(const Duration(milliseconds: 350), () {
      _isChecking?.value = false;
    });
  }

  void _onPasswordChanged(String value) {
    // keep hands up briefly while typing
    _isHandsUp?.value = true;
    _handsUpCooldown?.cancel();
    _handsUpCooldown = Timer(const Duration(milliseconds: 600), () {
      if (!_passwordFocus.hasFocus) _isHandsUp?.value = false;
    });
  }

  Future<void> _onLogin(
    GlobalKey<FormState> formKey,
    ValueNotifier<bool> isLoading,
    BuildContext context,
  ) async {
    _isChecking?.value = true;

    final valid = formKey.currentState?.validate() ?? false;
    await Future.delayed(const Duration(milliseconds: 250));

    _isChecking?.value = false;

    if (!valid) {
      _trigFail?.fire();
      return;
    }

    try {
      // TODO: call your auth (uncomment when ready)
      // await ref.read(authProvider.notifier).signinWithEmailAndPassword(
      //   _emailController.text.trim(),
      //   _passwordController.text,
      // );

      _trigSuccess?.fire();
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 2));
      isLoading.value = false;
      if (context.mounted) context.pushNamed(HomeTab.routeName);
    } catch (_) {
      _trigFail?.fire();
    }
  }

  @override
  Widget build(BuildContext context) {
    final hidePassword = useState(true);
    final formKey = GlobalKey<FormState>();
    final isLoading = useState(false);
    // Entrance anim for placeholder image (used while rive loads)
    final slideCtrl = useAnimationController(
      duration: const Duration(milliseconds: 800),
    )..forward();
    final offsetAnim = Tween<Offset>(
      begin: const Offset(0, -1.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: slideCtrl, curve: Curves.easeOutBack));

    return PrimaryLoadingIndicator(
      isLoading: false,
      child: Scaffold(
        appBar: AppBar(title: const Text('Log In')),
        body: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUnfocus,
          child: SingleChildScrollView(
            child:
                Column(
                  children: [
                    // Rive header (bounded)
                    if (_mainArtBoard != null)
                      SizedBox(
                        height: 0.28.sh(
                          context,
                        ), // your extension for screen height
                        child: Rive(
                          artboard: _mainArtBoard!,
                          fit: BoxFit.contain,
                          alignment: Alignment.center,
                        ),
                      )
                    else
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
                      controller: _emailController,
                      focusNode: _emailFocus,
                      title: 'Email',
                      hintText: 'Enter your email',
                      validator: Validators.emailValidator,
                      onChanged: _onEmailChanged,
                    ),

                    PrimaryTextField(
                      controller: _passwordController,
                      focusNode: _passwordFocus,
                      obscureText: hidePassword.value,
                      title: 'Password',
                      hintText: 'Enter your password',
                      validator: Validators.passwordValidator,
                      onChanged: _onPasswordChanged,
                      // If your field supports a trailing icon, you can toggle here:
                      // suffixIcon: IconButton(
                      //   icon: Icon(hidePassword.value ? Icons.visibility : Icons.visibility_off),
                      //   onPressed: () => hidePassword.value = !hidePassword.value,
                      // ),
                    ),

                    12.heightBox,

                    PrimaryButton(
                      text: 'Log In',
                      onTap: () => _onLogin(formKey, isLoading, context),
                      isLoading: isLoading.value,
                    ),

                    24.heightBox,

                    RichText(
                      text: TextSpan(
                        style: AppTextstyle.smRegular.copyWith(
                          color: Colors.black,
                        ),
                        children: [
                          const TextSpan(text: 'Do not have an account? '),
                          TextSpan(
                            text: 'Sign Up',
                            style: AppTextstyle.smMedium.copyWith(
                              color: AppColors.primary,
                            ),
                            recognizer:
                                TapGestureRecognizer()
                                  ..onTap =
                                      () => context.pushNamed(
                                        SignUpScreen.routeName,
                                      ),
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
                    const LoginWithGoogleButton(),
                    12.heightBox,
                    const LoginWithAppleButton(),
                  ],
                ).p16(),
          ),
        ),
      ),
    );
  }
}
