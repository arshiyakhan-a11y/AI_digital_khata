import 'package:flutter/material.dart';import 'extra.dart';import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../core/theme.dart';import '../viewmodels/khata_vm.dart';
class Home extends StatefulWidget{const Home({super.key});@override State<Home> createState()=>_H();}
class _H extends State<Home>{final sp=stt.SpeechToText();bool on=false;String q='';
  Future<void> mic()async{final vm=context.read<KhataVm>();
    if(on){await sp.stop();setState(()=>on=false);return;}
    if(!await sp.initialize())return;setState(()=>on=true);
    sp.listen(onResult:(r)async{if(!r.finalResult)return;setState(()=>on=false);
      final ok=await vm.addVoice(r.recognizedWords);
      if(!ok&&mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Samajh nahi aaya, dobara bolein')));});}
  @override Widget build(BuildContext c){final vm=c.watch<KhataVm>();
    return Scaffold(appBar:AppBar(title:const Text('Digital Khata'),actions:[IconButton(tooltip:'Munshi AI',icon:const Icon(Icons.chat_bubble_outline),onPressed:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>const AskKhata()))),IconButton(tooltip:'Nayi entry',icon:const Icon(Icons.add),onPressed:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>const AddEntry()))),IconButton(tooltip:'Reports',icon:const Icon(Icons.bar_chart),onPressed:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>const Reports()))),IconButton(tooltip:'Weekly AI report',icon:const Icon(Icons.auto_awesome),onPressed:vm.weekly)]),
      body:ListView(children:[
        Card(margin:const EdgeInsets.fromLTRB(12,12,12,0),child:ListTile(title:const Text('Total baqaya'),trailing:Text('Rs ${vm.balances.values.fold<int>(0,(a,b)=>a+b)}',style:const TextStyle(fontSize:20,fontWeight:FontWeight.bold)))),
        Padding(padding:const EdgeInsets.all(12),child:TextField(decoration:const InputDecoration(prefixIcon:Icon(Icons.search),hintText:'Customer dhoondein',border:OutlineInputBorder()),onChanged:(v)=>setState(()=>q=v))),
        if(vm.balances.isEmpty)const Padding(padding:EdgeInsets.all(40),child:Center(child:Text('Abhi koi entry nahi.\nMic dabayein aur boliye:\n"Ali ko 500 udhaar diya"',textAlign:TextAlign.center))),
        if(vm.busy)const LinearProgressIndicator(),
        if(vm.report.isNotEmpty)Card(margin:const EdgeInsets.all(12),child:Padding(padding:const EdgeInsets.all(12),child:Text(vm.report))),
        for(final e in vm.balances.entries.where((k)=>k.key.toLowerCase().contains(q.toLowerCase())))ListTile(leading:CircleAvatar(child:Text(e.key[0])),title:Row(children:[Text(e.key),if(vm.overdue.contains(e.key))const Padding(padding:EdgeInsets.only(left:8),child:Text('Overdue',style:TextStyle(color:AppColors.danger,fontSize:12,fontWeight:FontWeight.bold)))]),
          trailing:Text('Rs ${e.value}',style:TextStyle(color:e.value>0?AppColors.danger:AppColors.ok,fontWeight:FontWeight.bold)),
          onTap:()=>Navigator.push(c,MaterialPageRoute(builder:(_)=>Ledger(e.key))))]),
      floatingActionButton:FloatingActionButton.large(onPressed:mic,child:Icon(on?Icons.stop:Icons.mic)));}}
class Ledger extends StatelessWidget{final String name;const Ledger(this.name,{super.key});
  @override Widget build(BuildContext c){final l=c.watch<KhataVm>().entries.where((e)=>e.customer==name);
    return Scaffold(appBar:AppBar(title:Text(name),actions:[IconButton(tooltip:'AI risk check',icon:const Icon(Icons.shield_outlined),onPressed:()=>showRisk(c,name)),IconButton(tooltip:'WhatsApp par bhejein',icon:const Icon(Icons.share),onPressed:()=>shareLedger(name,l.toList(),c.read<KhataVm>().balances[name]??0,c.read<KhataVm>().phones[name])),IconButton(tooltip:'AI reminder',icon:const Icon(Icons.notifications_active),onPressed:()=>showReminder(c,name,c.read<KhataVm>().balances[name]??0))]),body:ListView(children:[for(final e in l)ListTile(title:Text('${e.type}  Rs ${e.amount}'),subtitle:Text(e.date.substring(0,10)),trailing:IconButton(tooltip:'Delete',icon:const Icon(Icons.delete_outline),onPressed:()=>c.read<KhataVm>().remove(e.id!)))]));}}
