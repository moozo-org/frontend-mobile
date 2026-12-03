import 'package:flutter/material.dart';

import '../utils/app_colors.dart';
import '../utils/app_text_styles.dart';
import 'moozo_icon.dart';

/// Rounded checkbox with a label, as a form field (so it can be required).
class MoozoCheckboxField extends FormField<bool> {
  MoozoCheckboxField({
    super.key,
    required Widget label,
    super.validator,
    ValueChanged<bool>? onChanged,
  }) : super(
         initialValue: false,
         builder: (state) {
           final checked = state.value ?? false;
           void toggle() {
             state.didChange(!checked);
             onChanged?.call(!checked);
           }

           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               MergeSemantics(
                 child: Semantics(
                   checked: checked,
                   onTap: toggle,
                   child: GestureDetector(
                     behavior: HitTestBehavior.opaque,
                     onTap: toggle,
                     child: Row(
                       crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         AnimatedContainer(
                           duration: const Duration(milliseconds: 150),
                           width: 20,
                           height: 20,
                           decoration: BoxDecoration(
                             color: checked ? AppColors.sage : AppColors.field,
                             borderRadius: BorderRadius.circular(6),
                             border: checked
                                 ? null
                                 : Border.all(
                                     color: state.hasError
                                         ? AppColors.terracotta
                                         : AppColors.border,
                                     width: 1.5,
                                   ),
                           ),
                           alignment: Alignment.center,
                           child: checked
                               ? const MoozoIcon(
                                   MoozoIcons.check,
                                   size: 13,
                                   color: AppColors.textOnDark,
                                 )
                               : null,
                         ),
                         const SizedBox(width: 10),
                         Expanded(
                           child: DefaultTextStyle.merge(
                             style: AppTextStyles.bodySmall.copyWith(
                               fontSize: 12,
                               height: 1.35,
                             ),
                             child: label,
                           ),
                         ),
                       ],
                     ),
                   ),
                 ),
               ),
               if (state.hasError)
                 Padding(
                   padding: const EdgeInsets.only(top: 6, left: 30),
                   child: Text(
                     state.errorText!,
                     style: AppTextStyles.caption.copyWith(
                       color: AppColors.terracotta,
                     ),
                   ),
                 ),
             ],
           );
         },
       );
}
