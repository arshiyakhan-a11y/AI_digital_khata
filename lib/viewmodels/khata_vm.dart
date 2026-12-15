import 'dart:convert';import 'package:flutter/foundation.dart';
import '../core/ai_service.dart';import '../data/khata_db.dart';import '../models/entry.dart';
class KhataVm extends ChangeNotifier{
  final _db=KhataDb();List<Entry> entries=[];Map<String,String> phones={};String report='';bool busy=false;
  Future<void> load()async{entries=await _db.all();phones=await _db.phones();notifyListeners();}
  Future<void> add(Entry e)async{await _db.add(e);await load();}
  Future<void> remove(int id)async{await _db.delete(id);await load();}
  Map<String,int> get balances{final m=<String,int>{};for(final e in entries){m[e.customer]=(m[e.customer]??0)+(e.type=='udhaar'?e.amount:-e.amount);}return m;}
  // "Ali ko 500 udhaar diya" -> udhaar | "Ali se 300 wapas liye" -> payment
  Future<bool> addVoice(String t)async{final s=t.toLowerCase();
    final m=RegExp(r'(\S+)\s+(?:ko|se)\s+(\d+)').firstMatch(s);if(m==null)return _aiParse(t);
    final type=(s.contains('udhaar')||s.contains('diya'))?'udhaar':'payment';
    final n=m[1]!;await _db.add(Entry(n[0].toUpperCase()+n.substring(1),int.parse(m[2]!),type,note:t));await load();return true;}
  Set<String> get overdue{final n=DateTime.now(),b=balances;return {for(final e in entries)if(e.type=='udhaar'&&e.due!=null&&DateTime.parse(e.due!).isBefore(n)&&(b[e.customer]??0)>0)e.customer};}
  Future<void> setPhone(String n,String p)async{await _db.setPhone(n,p);await load();}
  Future<String> risk(String n)=>AiService().ask('Tum udhaar risk analyst ho. Roman Urdu mein: Risk (Low/Medium/High), 1 wajah, aur udhaar limit ka mashwara. Max 3 lines.',jsonEncode({'customer':n,'balance':balances[n],'entries':entries.where((e)=>e.customer==n).map((e)=>e.toMap()).toList()}));
  Future<String> askKhata(String q)=>AiService().ask('Tum dukaandar ke khata assistant (Munshi) ho. Sirf diye gaye data se mukhtasar Roman Urdu mein jawab do.',jsonEncode({'today':DateTime.now().toIso8601String(),'balances':balances,'entries':entries.take(200).map((e)=>e.toMap()).toList()})+'\nSawal: $q');
  Future<bool> _aiParse(String t)async{try{final o=await AiService().ask('Return ONLY JSON {"customer":"","amount":0,"type":"udhaar|payment"} from this Urdu/Roman Urdu khata sentence.',t);
    final j=jsonDecode(o.replaceAll(RegExp(r'```json|```'),'').trim());await _db.add(Entry(j['customer'],(j['amount'] as num).toInt(),j['type'],note:t));await load();return true;}catch(_){return false;}}
  Future<void> weekly()async{busy=true;notifyListeners();
    final from=DateTime.now().subtract(const Duration(days:7));
    final wk=entries.where((e)=>DateTime.parse(e.date).isAfter(from)).map((e)=>e.toMap()).toList();
    try{report=await AiService().ask('Tum Pakistani dukaan ke munshi ho. Roman Urdu mein chhota weekly report do: total udhaar, recovery, sab se zyada baqaya customers, 2 mashwaray.',jsonEncode({'week':wk,'balances':balances}));}
    catch(_){report='Report nahi ban saki. Internet/API key check karein.';}
    busy=false;notifyListeners();}}
