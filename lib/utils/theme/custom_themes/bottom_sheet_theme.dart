import 'package:flutter/material.dart';

class TBottomSheetTheme {
  TBottomSheetTheme._(); //to avoid instances

  static final lightBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
    ),
    constraints: BoxConstraints(minWidth: double.infinity),
    modalBackgroundColor: Colors.white,
  );

  static final darkBottomSheetTheme = BottomSheetThemeData(
    showDragHandle: true,
    backgroundColor: Colors.black,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
    constraints: BoxConstraints(minHeight: double.infinity),
    modalBackgroundColor: Colors.black,
  );
}
