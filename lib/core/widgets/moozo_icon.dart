import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Line icons from the Moozo design (24×24 grid, 1.7 stroke).
enum MoozoIcons {
  eye(
    'M2 12s3.6-6.5 10-6.5S22 12 22 12s-3.6 6.5-10 6.5S2 12 2 12z'
    'M12 9.4a2.6 2.6 0 1 0 0 5.2 2.6 2.6 0 0 0 0-5.2z',
  ),
  eyeOff(
    'M2 12s3.6-6.5 10-6.5S22 12 22 12s-3.6 6.5-10 6.5S2 12 2 12z'
    'M12 9.4a2.6 2.6 0 1 0 0 5.2 2.6 2.6 0 0 0 0-5.2zM4 4l16 16',
  ),
  back('M15 5l-7 7 7 7'),
  check('M5 12.5l4.5 4.5L19 7'),
  edit('M4 20h4L18.5 9.5l-4-4L4 16zM13 6.5l4 4'),
  mail(
    'M5.5 5.5h13a2.5 2.5 0 0 1 2.5 2.5v8a2.5 2.5 0 0 1-2.5 2.5h-13'
    'A2.5 2.5 0 0 1 3 16V8a2.5 2.5 0 0 1 2.5-2.5zM4 7.5l8 5.5 8-5.5',
  ),
  key('M8 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8zM11.8 12H21M18 12v3.4M15 12v2.6'),
  settings(
    'M12 8.9a3.1 3.1 0 1 0 0 6.2 3.1 3.1 0 0 0 0-6.2z'
    'M12 2.5v3M12 18.5v3M2.5 12h3M18.5 12h3M5.1 5.1l2.1 2.1'
    'M16.8 16.8l2.1 2.1M18.9 5.1l-2.1 2.1M7.2 16.8l-2.1 2.1',
  ),
  chevron('M6 9.5l6 6 6-6'),
  chevronRight('M9.5 5l6.5 7-6.5 7'),
  calendar('M4 6.5h16v13H4zM4 10.5h16M8.5 3.5v4M15.5 3.5v4'),
  search('M11 4a7 7 0 1 0 0 14 7 7 0 0 0 0-14zM16 16l4 4'),
  user(
    'M12 4.4a3.6 3.6 0 1 0 0 7.2 3.6 3.6 0 0 0 0-7.2zM5.5 20a6.5 6.5 0 0 1 13 0',
  ),
  card('M3 6h18v12H3zM3 10h18'),
  event('M4.5 19.5l5-13.5 8.5 8.5-13.5 5zM15 5.5l1-2.5M19.5 9l2.5-1'),
  logout(
    'M14 4h3a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2h-3M9 12h11M16.5 8.5L20 12l-3.5 3.5',
  ),
  bell(
    'M6.5 10a5.5 5.5 0 0 1 11 0c0 4 1.5 5.5 1.5 5.5H5S6.5 14 6.5 10z'
    'M10 19a2.2 2.2 0 0 0 4 0',
  ),
  photo('M3.5 5.5h17v13h-17zM3.5 15l4.5-4 4 3.5 3.5-3 5 4.5'),
  message('M4 5.5h16v10H9l-5 4z'),
  lock('M7 10.5V8a5 5 0 0 1 10 0v2.5M5.5 10.5h13v9h-13z'),
  seat('M7 5.5h10v7H7zM5 12.5h14v6M8 18.5v2M16 18.5v2');

  const MoozoIcons(this.path);

  final String path;
}

/// Draws a [MoozoIcons] glyph in [color] (the ambient text color if null).
class MoozoIcon extends StatelessWidget {
  const MoozoIcon(this.icon, {super.key, this.size = 20, this.color});

  final MoozoIcons icon;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = color ?? DefaultTextStyle.of(context).style.color!;
    final hex = c.toARGB32().toRadixString(16).padLeft(8, '0').substring(2);
    return SvgPicture.string(
      '<svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">'
      '<path d="${icon.path}" fill="none" stroke="#$hex" '
      'stroke-opacity="${c.a}" stroke-width="1.7" '
      'stroke-linecap="round" stroke-linejoin="round"/></svg>',
      width: size,
      height: size,
    );
  }
}
