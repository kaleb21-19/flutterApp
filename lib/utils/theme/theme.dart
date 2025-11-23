import 'package:flutter/material.dart';
import 'package:practisemakeperfect/utils/theme/bottomSheet_theme.dart';
import 'package:practisemakeperfect/utils/theme/button_them.dart';
import 'package:practisemakeperfect/utils/theme/card_theme.dart';
import 'package:practisemakeperfect/utils/theme/switch_theme.dart';
import 'package:practisemakeperfect/utils/theme/text_input_theme.dart';
import 'package:practisemakeperfect/utils/theme/text_them.dart';
class TAppTheme{
  static final lightTheme=ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.grey[50],
    colorScheme: ColorScheme.light(),
    textTheme: TTextTheme.lightTextTheme,
    inputDecorationTheme: TInputDecorationTheme.lightInputDecorationTheme,
    elevatedButtonTheme: TButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: TButtonTheme.lightOutlinedButtonTheme,
    textButtonTheme: TButtonTheme.lightTextButtonTheme,
    iconButtonTheme: TButtonTheme.lightIconButtonTheme,
    bottomSheetTheme: TBottomSheetTheme.lightBottomSheetTheme,
    switchTheme: TSwitchTheme.lightSwitchTheme,
    cardTheme: TCardTheme.lightCardTheme,

    
    
    
    
    
    
    
  );

  static final darkTheme=ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: Colors.blue,
    scaffoldBackgroundColor: Colors.grey[50],
    colorScheme: ColorScheme.dark(),
    textTheme: TTextTheme.darkTextTheme,
    
    
    
    
    
  );
}