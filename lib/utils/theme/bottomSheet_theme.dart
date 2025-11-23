import 'package:flutter/material.dart';
import 'package:practisemakeperfect/utils/constatnt/size.dart';

class TBottomSheetTheme{
  static final lightBottomSheetTheme=BottomSheetThemeData(
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(TSize.radiusMd),
        topRight: Radius.circular(TSize.radiusMd),
      ),
    ),
    

  );

  static final darkBottomSheetTheme=BottomSheetThemeData(
    backgroundColor: Colors.black,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(TSize.radiusMd),
        topRight: Radius.circular(TSize.radiusMd),
      ),
    ),


  );
}