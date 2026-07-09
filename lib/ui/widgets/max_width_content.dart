import 'package:flutter/material.dart';

/// Caps content width and centers it. Diecast Vault's layouts (stat grids
/// especially) are tuned for phone-width screens; without this, a wide
/// desktop/tablet window stretches things like the dashboard's stat tiles
/// into absurdly tall, mostly-empty cards.
class MaxWidthContent extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const MaxWidthContent({super.key, required this.child, this.maxWidth = 600});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
