Future<List<String>> fectchNames() async {
  await Future.delayed(const Duration(seconds: 2));
 
  return ['Mouse', 'laptop', 'Keyboard'];
}
 
Future<String> safeFetch({required bool shouldFail}) async{
  try{
    if(shouldFail){
      throw Exception('เครื่องขัดข้อง');
    }
    final item = await fectchNames();
    return 'โหลดสำเร็จ: ${item.length} รายการ';
  }catch(e){
    return 'โหลดไม่สำเร็จ $e';
  }
}
 
void main() async {
  print('Loading.....');
  final names = await fectchNames();
  print(names);
  print('Loading...');
 
  print(await safeFetch(shouldFail: false));
  print(await safeFetch(shouldFail: true));
}
 