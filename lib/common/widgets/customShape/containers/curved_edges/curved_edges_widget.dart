import 'package:ecomm_flutter/common/widgets/customShape/containers/curved_edges/curved_edges.dart';
import 'package:flutter/material.dart';

class CurvedEdge extends StatelessWidget {
  const CurvedEdge({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipPath(clipper: HCustomCurvedEdge(), child: child);
  }
}
