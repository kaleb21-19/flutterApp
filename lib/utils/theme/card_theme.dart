
import 'package:flutter/material.dart';
import 'package:practisemakeperfect/utils/constatnt/size.dart';

class TCardTheme{
  static final lightCardTheme=CardThemeData(

    color: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
    ),
    
  );

  static final darkCardTheme=CardThemeData(
    color: Colors.black,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(TSize.radiusMd),
    ),
    
  );
}