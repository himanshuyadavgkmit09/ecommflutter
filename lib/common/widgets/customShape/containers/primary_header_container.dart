import 'package:ecomm_flutter/common/widgets/customShape/containers/circular_container.dart';
import 'package:ecomm_flutter/common/widgets/customShape/containers/curved_edges/curved_edges_widget.dart';
import 'package:ecomm_flutter/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class HPrimaryHeaderContainer extends StatelessWidget {
  const HPrimaryHeaderContainer({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CurvedEdge(
      child: Column(
        children: [
          CurvedEdge(
            child: Container(
              color: HColors.primaryColor,
              padding: const EdgeInsets.all(0),
              child: SizedBox(
                height: 400,
                child: Stack(
                  children: [
                    Positioned(
                      top: -150,
                      right: -250,
                      child: HCircularContainer(
                        // ignore: deprecated_member_use
                        backgroundColor: HColors.textWhite,
                      ),
                    ),
                    Positioned(
                      top: 100,
                      right: -250,
                      child: HCircularContainer(
                        // ignore: deprecated_member_use
                        backgroundColor: HColors.textWhite,
                      ),
                    ),
                    if (child != null) Positioned.fill(child: child!),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
