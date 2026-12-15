import 'package:flutter/material.dart';import 'package:shared_preferences/shared_preferences.dart';import 'home.dart';
class Lock extends StatefulWidget{const Lock({super.key});@override State<Lock> createState()=>_L();}
class _L extends State<Lock>{final t=TextEditingController();String? saved;String msg='';bool ready=false;
  @override void initState(){super.initState();SharedPreferences.getInstance().then((p)=>setState((){saved=p.getString('pin');ready=true;}));}
  Future<void> go()async{final p=await SharedPreferences.getInstance();
    if(saved==null){if(t.text.length<4){setState(()=>msg='Kam az kam 4 digit');return;}await p.setString('pin',t.text);}
    else if(t.text!=saved){setState(()=>msg='Galat PIN');return;}
    if(mounted)Navigator.pushReplacement(context,MaterialPageRoute(builder:(_)=>const Home()));}
  @override Widget build(BuildContext c)=>Scaffold(body:Center(child:SizedBox(width:280,child:!ready?const SizedBox():Column(mainAxisSize:MainAxisSize.min,children:[
    const Icon(Icons.lock,size:48),const SizedBox(height:8),Text(saved==null?'Naya PIN banayein':'PIN daalein',style:Theme.of(c).textTheme.titleLarge),
    TextField(controller:t,obscureText:true,keyboardType:TextInputType.number,textAlign:TextAlign.center,maxLength:6),
    if(msg.isNotEmpty)Text(msg,style:const TextStyle(color:Colors.red)),FilledButton(onPressed:go,child:const Text('Kholein'))]))));}
