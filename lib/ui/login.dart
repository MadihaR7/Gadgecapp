import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gadget/ui/home.dart';
import 'package:gadget/ui/homeone.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 130,),
              Container(
                child: Image(image: NetworkImage('https://financesonline.com/uploads/2024/05/digital-transformation-concept-illustration_114360-8589.jpg'),width: 360,height: 420,),
              ),
              Row(
                children: [
                  Text("     Let\'s begin",
                    style: TextStyle(color: Colors.black,fontWeight: FontWeight.w600,fontSize: 24),),
                ],
              ),
              SizedBox(height: 20,),
              Row(
                children: [
                  Text("        Login with your google account to continue\n        journey to world of Electronics gadgets",
                    style: TextStyle(color: Colors.black,fontWeight: FontWeight.w400,fontSize: 16),),
                ],
              ),
              SizedBox(height: 125,),
              Container(
                  decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(4)
                  ),
                  width: 360,
                  height: 40,
                  child: Center(child: TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => HomeOne(),
                          ),
                        );
                      },
                      child: Row(
                        children: [
                          SizedBox(width: 70,),
                          Image(image: NetworkImage('https://static.vecteezy.com/system/resources/previews/021/496/096/large_2x/google-symbol-logo-design-illustration-with-black-background-free-vector.jpg')),
                          Text(" Continue with Google",
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400,color: Colors.white),),
                        ],
                      )))
              ),
            ],
          ),
        ),
      ),
    );
  }
}
