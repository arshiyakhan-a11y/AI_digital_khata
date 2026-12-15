import 'package:flutter/material.dart';import 'package:url_launcher/url_launcher.dart';import 'package:provider/provider.dart';
import '../core/ai_service.dart';import '../core/theme.dart';import '../models/entry.dart';import '../viewmodels/khata_vm.dart';
class AddEntry extends StatefulWidget{const AddEntry({super.key});@override State<AddEntry> createState()=>_A();}
class _A extends State<AddEntry>{final n=TextEditingController(),a=TextEditingController(),note=TextEditingController();String t='udhaar';DateTime? due;final ph=TextEditingController();
  @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Nayi entry')),body:ListView(padding:const EdgeInsets.all(16),children:[
    TextField(controller:n,decoration:const InputDecoration(labelText:'Customer')),
    TextField(controller:a,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Raqam')),
    TextField(controller:note,decoration:const InputDecoration(labelText:'Note')),
    TextField(controller:ph,keyboardType:TextInputType.phone,decoration:const InputDecoration(labelText:'WhatsApp number (923001234567)')),
    ListTile(contentPadding:EdgeInsets.zero,title:Text(due==null?'Wapsi ki tareekh (optional)':'Wapsi: ${due!.toString().substring(0,10)}'),trailing:const Icon(Icons.event),
      onTap:()async{final d=await showDatePicker(context:c,firstDate:DateTime.now(),lastDate:DateTime.now().add(const Duration(days:365)),initialDate:DateTime.now().add(const Duration(days:7)));if(d!=null)setState(()=>due=d);}),const SizedBox(height:12),
    SegmentedButton<String>(segments:const[ButtonSegment(value:'udhaar',label:Text('Udhaar')),ButtonSegment(value:'payment',label:Text('Payment'))],selected:{t},onSelectionChanged:(s)=>setState(()=>t=s.first)),
    const SizedBox(height:16),FilledButton(onPressed:()async{if(ph.text.isNotEmpty)await c.read<KhataVm>().setPhone(n.text.trim(),ph.text.trim());await c.read<KhataVm>().add(Entry(n.text.trim(),int.parse(a.text),t,note:note.text,due:due?.toIso8601String()));if(c.mounted)Navigator.pop(c);},child:const Text('Save'))]));}
class Reports extends StatelessWidget{const Reports({super.key});
  Widget _k(String t,int v,Color col)=>Expanded(child:Card(child:Padding(padding:const EdgeInsets.all(12),child:Column(children:[Text(t),Text('Rs $v',style:TextStyle(fontWeight:FontWeight.bold,color:col))]))));
  @override Widget build(BuildContext c){final vm=c.watch<KhataVm>();final b=vm.balances;final mx=b.values.fold<int>(1,(m,v)=>v>m?v:m);
    final given=vm.entries.where((e)=>e.type=='udhaar').fold<int>(0,(s,e)=>s+e.amount),got=vm.entries.where((e)=>e.type!='udhaar').fold<int>(0,(s,e)=>s+e.amount);
    return Scaffold(appBar:AppBar(title:const Text('Reports')),body:ListView(padding:const EdgeInsets.all(16),children:[
      Row(children:[_k('Diya',given,AppColors.danger),_k('Wapas',got,AppColors.ok),_k('Baqaya',given-got,AppColors.primary)]),
      const SizedBox(height:16),Text('Customer-wise baqaya',style:Theme.of(c).textTheme.titleMedium),
      for(final e in b.entries)Padding(padding:const EdgeInsets.symmetric(vertical:6),child:Row(children:[SizedBox(width:70,child:Text(e.key)),Expanded(child:LinearProgressIndicator(value:e.value<=0?0:e.value/mx,minHeight:14)),Text(' ${e.value}')])),
      const SizedBox(height:16),FilledButton.icon(icon:const Icon(Icons.auto_awesome),label:const Text('AI weekly report'),onPressed:vm.weekly),
      if(vm.busy)const LinearProgressIndicator(),if(vm.report.isNotEmpty)Card(child:Padding(padding:const EdgeInsets.all(12),child:Text(vm.report)))]));}}
void showReminder(BuildContext c,String name,int bal)=>showDialog(context:c,builder:(_)=>AlertDialog(title:Text('Yaad dihani: $name'),
  content:FutureBuilder<String>(future:AiService().ask('Roman Urdu mein 2 line ka naram WhatsApp reminder likho.','Customer $name, baqaya Rs $bal'),
    builder:(_,s)=>s.hasData?SelectableText(s.data!):const SizedBox(height:60,child:Center(child:CircularProgressIndicator()))),
  actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Band'))]));
Future<void> shareLedger(String name,List<Entry> l,int bal,[String? phone]){
  final t='Khata: $name\n${l.map((e)=>'${e.date.substring(0,10)}  ${e.type}  Rs ${e.amount}').join('\n')}\nBaqaya: Rs $bal';
  return launchUrl(Uri.parse('https://wa.me/${phone??''}?text=${Uri.encodeComponent(t)}'),mode:LaunchMode.externalApplication);}
void showRisk(BuildContext c,String name)=>showDialog(context:c,builder:(_)=>AlertDialog(title:Text('Risk check: $name'),
  content:FutureBuilder<String>(future:c.read<KhataVm>().risk(name),builder:(_,s)=>s.hasData?SelectableText(s.data!):const SizedBox(height:60,child:Center(child:CircularProgressIndicator()))),
  actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('Band'))]));
class AskKhata extends StatefulWidget{const AskKhata({super.key});@override State<AskKhata> createState()=>_K();}
class _K extends State<AskKhata>{final t=TextEditingController();String a='';bool busy=false;
  Future<void> go(String q)async{t.text=q;setState(()=>busy=true);try{a=await context.read<KhataVm>().askKhata(q);}catch(_){a='AI se jawab nahi mila';}if(mounted)setState(()=>busy=false);}
  @override Widget build(BuildContext c)=>Scaffold(appBar:AppBar(title:const Text('Munshi AI')),body:ListView(padding:const EdgeInsets.all(16),children:[
    Wrap(spacing:8,children:[for(final s in ['Sab se zyada baqaya kis ka hai?','Is hafte kitna wapas aaya?','Kis ko reminder bhejun?'])ActionChip(label:Text(s),onPressed:()=>go(s))]),
    TextField(controller:t,decoration:InputDecoration(hintText:'Apne khata se kuch bhi poochein',suffixIcon:IconButton(icon:const Icon(Icons.send),onPressed:()=>go(t.text)))),
    if(busy)const LinearProgressIndicator(),Padding(padding:const EdgeInsets.only(top:12),child:Text(a))]));}
