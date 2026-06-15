import 'package:flutter/material.dart';
import 'package:mobile_app/ui/widgets/custom_app_bar.dart';

class DiagnosticHeader extends StatelessWidget {
  const DiagnosticHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomAppBar(
      title: 'Evaluacion',
      subtitle: 'Selecciona la respuesta arrastrando el circulo.',
    );
  }
}

// class DiagnosticHeader extends StatelessWidget {
//   const DiagnosticHeader({
//     super.key,
//     required this.user,
//     this.currentQuestion,
//     this.totalQuestions,
//   });

//   final UserEntityModel? user;
//   final int? currentQuestion;
//   final int? totalQuestions;

//   @override
//   Widget build(BuildContext context) {
//     final firstName = user?.firstName ?? '';
//     final title = firstName.trim().isNotEmpty ? firstName : 'Evaluacion';
//     final styles = context.styles;

//     return Padding(
//       padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
//       child: Row(
//         children: [
//           HeaderIconButton(
//             icon: Icons.arrow_back_rounded,
//             onTap: () => Navigator.maybePop(context),
//             label: 'Regresar',
//           ),
//           const SizedBox(width: 14),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                   style: styles.diagnosticTitle.copyWith(
//                     fontSize: 30,
//                     letterSpacing: -0.4,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   'Selecciona la respuesta arrastrando el circulo.',
//                   style: styles.diagnosticBody.copyWith(
//                     fontSize: 15,
//                     height: 1.15,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           // if ((totalQuestions ?? 0) > 0) ...[
//           //   const SizedBox(width: 12),
//           //   ProgressPill(
//           //     current: (currentQuestion ?? 1).clamp(1, totalQuestions!),
//           //     total: totalQuestions!,
//           //   ),
//           // ],
//         ],
//       ),
//     );
//   }
// }

// class HeaderIconButton extends StatelessWidget {
//   const HeaderIconButton({
//     super.key,
//     required this.icon,
//     required this.onTap,
//     required this.label,
//   });

//   final IconData icon;
//   final VoidCallback onTap;
//   final String label;

//   @override
//   Widget build(BuildContext context) {
//     return Semantics(
//       button: true,
//       label: label,
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(18),
//         child: Container(
//           width: 48,
//           height: 48,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(18),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withValues(alpha: 0.05),
//                 blurRadius: 10,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           alignment: Alignment.center,
//           child: Icon(icon, color: AppColors.diagnosticTitle, size: 26),
//         ),
//       ),
//     );
//   }
// }

// class ProgressPill extends StatelessWidget {
//   const ProgressPill({super.key, required this.current, required this.total});

//   final int current;
//   final int total;

//   @override
//   Widget build(BuildContext context) {
//     final styles = context.styles;

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: AppColors.primary,
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Text(
//         '$current/$total',
//         style: styles.bodyMedium.copyWith(
//           color: AppColors.white,
//           fontSize: 14,
//           fontWeight: FontWeight.w700,
//         ),
//       ),
//     );
//   }
// }
