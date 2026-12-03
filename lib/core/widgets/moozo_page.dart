import 'package:flutter/material.dart';

/// Screen layout from the design: content at the top, [bottom] (buttons,
/// links) pinned to the bottom when there is room, everything scrollable
/// when the keyboard or a small screen leaves none.
class MoozoPage extends StatelessWidget {
  const MoozoPage({super.key, required this.content, this.bottom = const []});

  final List<Widget> content;
  final List<Widget> bottom;

  @override
  Widget build(BuildContext context) {
    const padding = EdgeInsets.fromLTRB(22, 12, 22, 22);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: padding,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight - padding.vertical,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ...content,
                    if (bottom.isNotEmpty) ...[
                      const Spacer(),
                      const SizedBox(height: 18),
                      ...bottom,
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
