import 'package:flutter/material.dart';import '../core/theme.dart';import 'lock.dart';
class Splash extends StatefulWidget{const Splash({super.key});@override State<Splash> createState()=>_S();}
class _S extends State<Splash> with SingleTickerProviderStateMixin{
  late final AnimationController _c=AnimationController(vsync:this,duration:const Duration(milliseconds:1200))..forward();
  @override void initState(){super.initState();
    Future.delayed(const Duration(milliseconds:2200),(){if(mounted)Navigator.pushReplacement(context,PageRouteBuilder(transitionDuration:const Duration(milliseconds:500),
      pageBuilder:(_,__,___)=>const Lock(),transitionsBuilder:(_,a,__,w)=>FadeTransition(opacity:a,child:w)));});}
  @override void dispose(){_c.dispose();super.dispose();}
  @override Widget build(BuildContext c)=>Scaffold(backgroundColor:AppColors.primary,body:Center(child:FadeTransition(opacity:CurvedAnimation(parent:_c,curve:Curves.easeOut),
    child:ScaleTransition(scale:Tween(begin:.85,end:1.0).animate(CurvedAnimation(parent:_c,curve:Curves.easeOutBack)),child:Column(mainAxisSize:MainAxisSize.min,children:[
      Container(width:96,height:96,decoration:BoxDecoration(color:AppColors.paper,borderRadius:BorderRadius.circular(28)),child:const Icon(Icons.menu_book_rounded,size:52,color:AppColors.primary)),
      const SizedBox(height:20),const Text('Digital Khata AI',style:TextStyle(color:Colors.white,fontSize:28,fontWeight:FontWeight.w700)),
      const SizedBox(height:6),const Text('Udhaar ka hisaab, ab aasaan',style:TextStyle(color:Color(0xFFCCFBF1),fontSize:15))])))));}
