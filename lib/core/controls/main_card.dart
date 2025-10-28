import 'package:flutter/material.dart';
import '../constanses/global_constanses.dart';

class MainCard extends StatelessWidget {
  final Widget child;
  final double? height;
  final double width;
  final Color? color;
  final double? opacity;
  final BoxConstraints? boxConstraints;

  const MainCard(
      {super.key,
      required this.height,
      required this.width,
      required this.child,
      this.color,
      this.opacity,
      this.boxConstraints});

  Widget innerMainCard(BuildContext context) {
    return Center(
        child: Opacity(
            opacity: opacity ?? globalOpacity,
            child: Container(
                decoration: color != null
                    ? BoxDecoration(
                        border: Border.all(
                          color: color ?? Theme.of(context).colorScheme.primary,
                        ),
                        borderRadius: defaultBorderRadius,
                        color: Colors.white,
                      )
                    : null,
                margin: const EdgeInsets.all(mainCardMargin),
                height: height,
                width: width,
                constraints: boxConstraints,
                child: ClipPath(
                    clipper: ShapeBorderClipper(
                        shape: RoundedRectangleBorder(
                            borderRadius: defaultBorderRadius)),
                    child: child))));
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        return ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraint.maxHeight),
          child: IntrinsicHeight(
            child: innerMainCard(context),
          ),
        );
      },
    );
  }
}
