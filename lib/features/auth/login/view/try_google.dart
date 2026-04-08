// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../view_model/login_cubit.dart';
//
// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<LoginCubit, LoginState>(
//       listener: (context, state) {
//         if (state is LoginSuccessState) {
//           // TODO: navigate to home
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text('تم تسجيل الدخول بنجاح ✅'),
//               backgroundColor: Colors.green,
//             ),
//           );
//         } else if (state is LoginErrorState) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(
//               content: Text(LoginCubit.get(context).errorMessage),
//               backgroundColor: Colors.red,
//             ),
//           );
//         } else if (state is LoginRequiresVerificationState) {
//           // TODO: navigate to verification screen
//         }
//       },
//       builder: (context, state) {
//         final cubit = LoginCubit.get(context);
//         final isLoading = state is LoginLoadingState;
//
//         return Scaffold(
//           backgroundColor: const Color(0xFFF8F9FA),
//           body: SafeArea(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 28),
//               child: Column(
//                 children: [
//                   const Spacer(flex: 2),
//
//                   // ── Logo / Title ───────────────────────────────────
//                   Container(
//                     width: 80,
//                     height: 80,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(24),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black.withValues(alpha: 0.08),
//                           blurRadius: 24,
//                           offset: const Offset(0, 8),
//                         ),
//                       ],
//                     ),
//                     child: const Icon(
//                       Icons.school_rounded,
//                       size: 40,
//                       color: Color(0xFF2563EB),
//                     ),
//                   ),
//                   const SizedBox(height: 24),
//                   const Text(
//                     'أهلاً بك',
//                     style: TextStyle(
//                       fontSize: 32,
//                       fontWeight: FontWeight.w800,
//                       color: Color(0xFF111827),
//                       height: 1.2,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'سجّل دخولك للمتابعة',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.grey[500],
//                       fontWeight: FontWeight.w400,
//                     ),
//                   ),
//
//                   const Spacer(flex: 2),
//
//                   // ── Email / Password Form ──────────────────────────
//                   Form(
//                     key: cubit.formKey,
//                     child: Column(
//                       children: [
//                         // Identifier
//                         TextFormField(
//                           controller: cubit.identifierController,
//                           textDirection: TextDirection.ltr,
//                           keyboardType: TextInputType.emailAddress,
//                           decoration: _inputDecoration(
//                             hint: 'البريد الإلكتروني أو رقم الهاتف',
//                             icon: Icons.person_outline_rounded,
//                           ),
//                           validator: (v) =>
//                           v == null || v.trim().isEmpty ? 'هذا الحقل مطلوب' : null,
//                         ),
//                         const SizedBox(height: 16),
//
//                         // Password
//                         BlocBuilder<LoginCubit, LoginState>(
//                           buildWhen: (_, s) => s is ChangePasswordVisibilityState,
//                           builder: (context, _) {
//                             return TextFormField(
//                               controller: cubit.passwordController,
//                               textDirection: TextDirection.ltr,
//                               obscureText: !cubit.isPasswordVisible,
//                               decoration: _inputDecoration(
//                                 hint: 'كلمة المرور',
//                                 icon: Icons.lock_outline_rounded,
//                               ).copyWith(
//                                 suffixIcon: IconButton(
//                                   icon: Icon(
//                                     cubit.isPasswordVisible
//                                         ? Icons.visibility_off_outlined
//                                         : Icons.visibility_outlined,
//                                     color: Colors.grey[400],
//                                     size: 20,
//                                   ),
//                                   onPressed: cubit.togglePasswordVisibility,
//                                 ),
//                               ),
//                               validator: (v) =>
//                               v == null || v.isEmpty ? 'هذا الحقل مطلوب' : null,
//                             );
//                           },
//                         ),
//                         const SizedBox(height: 24),
//
//                         // Login Button
//                         SizedBox(
//                           width: double.infinity,
//                           height: 54,
//                           child: ElevatedButton(
//                             onPressed: isLoading
//                                 ? null
//                                 : () => cubit.loginUser(context),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: const Color(0xFF2563EB),
//                               disabledBackgroundColor:
//                               const Color(0xFF2563EB).withValues(alpha: 0.6),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                               ),
//                               elevation: 0,
//                             ),
//                             child: isLoading
//                                 ? const SizedBox(
//                               width: 22,
//                               height: 22,
//                               child: CircularProgressIndicator(
//                                 color: Colors.white,
//                                 strokeWidth: 2.5,
//                               ),
//                             )
//                                 : const Text(
//                               'تسجيل الدخول',
//                               style: TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w700,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   const SizedBox(height: 24),
//
//                   // ── Divider ────────────────────────────────────────
//                   Row(
//                     children: [
//                       Expanded(child: Divider(color: Colors.grey[300])),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 12),
//                         child: Text(
//                           'أو',
//                           style: TextStyle(
//                             color: Colors.grey[400],
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                       Expanded(child: Divider(color: Colors.grey[300])),
//                     ],
//                   ),
//
//                   const SizedBox(height: 24),
//
//                   // ── Google Sign-In Button ──────────────────────────
//                   SizedBox(
//                     width: double.infinity,
//                     height: 54,
//                     child: OutlinedButton(
//                       onPressed: isLoading ? null : cubit.loginWithGoogle,
//                       style: OutlinedButton.styleFrom(
//                         side: BorderSide(color: Colors.grey[300]!),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(14),
//                         ),
//                         backgroundColor: Colors.white,
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           // Google logo SVG-like using colored letters
//                           _GoogleLogo(),
//                           const SizedBox(width: 12),
//                           const Text(
//                             'تسجيل الدخول بـ Google',
//                             style: TextStyle(
//                               fontSize: 15,
//                               fontWeight: FontWeight.w600,
//                               color: Color(0xFF374151),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   const Spacer(flex: 3),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
//
//   InputDecoration _inputDecoration({
//     required String hint,
//     required IconData icon,
//   }) {
//     return InputDecoration(
//       hintText: hint,
//       hintStyle: TextStyle(
//         color: Colors.grey[400],
//         fontSize: 14,
//       ),
//       prefixIcon: Icon(icon, color: Colors.grey[400], size: 20),
//       filled: true,
//       fillColor: Colors.white,
//       contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: BorderSide(color: Colors.grey[200]!),
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: BorderSide(color: Colors.grey[200]!),
//       ),
//       focusedBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: Color(0xFF2563EB), width: 1.5),
//       ),
//       errorBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(14),
//         borderSide: const BorderSide(color: Colors.red),
//       ),
//     );
//   }
// }
//
// // ── Google Logo Widget ─────────────────────────────────────────────────────
// class _GoogleLogo extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 22,
//       height: 22,
//       child: CustomPaint(painter: _GoogleLogoPainter()),
//     );
//   }
// }
//
// class _GoogleLogoPainter extends CustomPainter {
//   @override
//   void paint(Canvas canvas, Size size) {
//     final double cx = size.width / 2;
//     final double cy = size.height / 2;
//     final double r = size.width / 2;
//
//     // Background circle
//     final bgPaint = Paint()..color = Colors.white;
//     canvas.drawCircle(Offset(cx, cy), r, bgPaint);
//
//     // Blue arc (top-right)
//     final bluePaint = Paint()
//       ..color = const Color(0xFF4285F4)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = size.width * 0.18
//       ..strokeCap = StrokeCap.butt;
//     canvas.drawArc(
//       Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.72),
//       -0.3,
//       2.0,
//       false,
//       bluePaint,
//     );
//
//     // Red arc (top-left)
//     final redPaint = Paint()
//       ..color = const Color(0xFFEA4335)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = size.width * 0.18
//       ..strokeCap = StrokeCap.butt;
//     canvas.drawArc(
//       Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.72),
//       1.7,
//       1.5,
//       false,
//       redPaint,
//     );
//
//     // Yellow arc (bottom-left)
//     final yellowPaint = Paint()
//       ..color = const Color(0xFFFBBC05)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = size.width * 0.18
//       ..strokeCap = StrokeCap.butt;
//     canvas.drawArc(
//       Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.72),
//       3.2,
//       0.9,
//       false,
//       yellowPaint,
//     );
//
//     // Green arc (bottom-right)
//     final greenPaint = Paint()
//       ..color = const Color(0xFF34A853)
//       ..style = PaintingStyle.stroke
//       ..strokeWidth = size.width * 0.18
//       ..strokeCap = StrokeCap.butt;
//     canvas.drawArc(
//       Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.72),
//       4.1,
//       1.1,
//       false,
//       greenPaint,
//     );
//
//     // White horizontal bar (G cutout right side)
//     final whitePaint = Paint()
//       ..color = Colors.white
//       ..strokeWidth = size.width * 0.2
//       ..strokeCap = StrokeCap.square;
//     canvas.drawLine(
//       Offset(cx, cy),
//       Offset(cx + r * 0.72, cy),
//       whitePaint,
//     );
//
//     // White vertical bar (G cutout)
//     canvas.drawLine(
//       Offset(cx + r * 0.72, cy),
//       Offset(cx + r * 0.72, cy - r * 0.25),
//       whitePaint,
//     );
//   }
//
//   @override
//   bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
// }