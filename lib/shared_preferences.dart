import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
class SharedPreferencesExp extends StatefulWidget {
  const SharedPreferencesExp({super.key});

  @override
  State<SharedPreferencesExp> createState() => _SharedPreferencesExpState();
}

class _SharedPreferencesExpState extends State<SharedPreferencesExp> {
  String name ='';
  late int  age ;
  double lucky_number= 10.0;
  bool Login = false;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    isLogin();
  }
  void isLogin()async{
    SharedPreferences sp = await SharedPreferences.getInstance();
    name = sp.getString('name') ?? '';
    age = sp.getInt('age') ?? 0;
    lucky_number = sp.getDouble('lucky_number') ?? 10.0;
    Login = sp.getBool('isLogin') ?? false;
    setState(() {

    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text(name.toString()),
            Text(age.toString()),
            Text(lucky_number.toString()),
            Text(Login.toString()),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          onPressed: ()async{
            SharedPreferences sp = await SharedPreferences.getInstance();
            sp.setString('name', 'Abubakar');
            sp.setInt('age', 26);
            sp.setDouble('lucky_number', 10.0);
            sp.setBool('isLogin', false);

            print(sp.getString('name'));
            print(sp.getInt('age'));
            print(sp.getDouble('lucky_number'));
            print(sp.getBool('isLogin'));
          },
        backgroundColor: Colors.blue,
          child: const Icon(Icons.add, color: Colors.white,),
      ),
    );
  }
}

