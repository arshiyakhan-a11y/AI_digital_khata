class Entry{final int? id;final String customer,type,note,date;final String? due;final int amount;
  Entry(this.customer,this.amount,this.type,{this.id,this.note='',this.due,String? date}):date=date??DateTime.now().toIso8601String();
  Map<String,Object?> toMap()=>{'customer':customer,'amount':amount,'type':type,'note':note,'date':date,'due':due};
  factory Entry.fromMap(Map m)=>Entry(m['customer'],m['amount'],m['type'],id:m['id'],note:m['note'],date:m['date'],due:m['due']);}
