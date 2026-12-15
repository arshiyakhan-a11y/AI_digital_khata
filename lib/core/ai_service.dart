import 'dart:convert';
import 'package:http/http.dart' as http;
// Demo only: production mein key backend par rakhein, app mein nahi.
class AiService{
  static const key=String.fromEnvironment('ANTHROPIC_KEY');
  Future<String> ask(String system,String prompt)async{
    final r=await http.post(Uri.parse('https://api.anthropic.com/v1/messages'),
      headers:{'x-api-key':key,'anthropic-version':'2023-06-01','content-type':'application/json'},
      body:jsonEncode({'model':'claude-sonnet-5-5','max_tokens':800,'system':system,'messages':[{'role':'user','content':prompt}]}));
    return jsonDecode(r.body)['content'][0]['text'];}}
