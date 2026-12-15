import 'package:flutter/material.dart';import 'package:provider/provider.dart';
import 'core/theme.dart';import 'viewmodels/khata_vm.dart';import 'views/splash.dart';
void main()=>runApp(ChangeNotifierProvider(create:(_)=>KhataVm()..load(),child:MaterialApp(title:'Digital Khata AI',theme:appTheme(),home:const Splash())));
