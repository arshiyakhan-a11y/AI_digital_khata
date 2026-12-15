import 'package:flutter/material.dart';
class AppColors{static const primary=Color(0xFF0F766E),gold=Color(0xFFB45309),paper=Color(0xFFFBF7F0),danger=Color(0xFFDC2626),ok=Color(0xFF16A34A);}
ThemeData appTheme()=>ThemeData(useMaterial3:true,colorSchemeSeed:AppColors.primary,scaffoldBackgroundColor:AppColors.paper,appBarTheme:const AppBarTheme(backgroundColor:AppColors.paper,centerTitle:false));
