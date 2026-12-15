import 'package:sqflite/sqflite.dart';import 'package:path/path.dart';import '../models/entry.dart';
class KhataDb{Database? _d;
  Future<Database> get db async=>_d??=await openDatabase(join(await getDatabasesPath(),'khata.db'),version:2,
    onCreate:(d,_)async{await d.execute('CREATE TABLE entries(id INTEGER PRIMARY KEY AUTOINCREMENT,customer TEXT,amount INTEGER,type TEXT,note TEXT,date TEXT,due TEXT)');
      await d.execute('CREATE TABLE phones(name TEXT PRIMARY KEY,phone TEXT)');},
    onUpgrade:(d,o,n)async{if(o<2){await d.execute('ALTER TABLE entries ADD COLUMN due TEXT');await d.execute('CREATE TABLE phones(name TEXT PRIMARY KEY,phone TEXT)');}});
  Future<void> add(Entry e)async{await (await db).insert('entries',e.toMap());}
  Future<List<Entry>> all()async=>(await (await db).query('entries',orderBy:'id DESC')).map(Entry.fromMap).toList();
  Future<void> delete(int id)async{await (await db).delete('entries',where:'id=?',whereArgs:[id]);}
  Future<Map<String,String>> phones()async=>{for(final r in await (await db).query('phones'))r['name'] as String:r['phone'] as String};
  Future<void> setPhone(String n,String p)async{await (await db).insert('phones',{'name':n,'phone':p},conflictAlgorithm:ConflictAlgorithm.replace);}}
