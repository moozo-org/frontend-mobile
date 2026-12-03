import 'package:flutter/widgets.dart';

import 'moozo_icon.dart';

/// Large rounded tile with an icon, above a screen title (mail, key…).
class MoozoBadgeIcon extends StatelessWidget {
  const MoozoBadgeIcon({
    super.key,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final MoozoIcons icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 66,
      height: 66,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      alignment: Alignment.center,
      child: MoozoIcon(icon, size: 26, color: foreground),
    );
  }
}
