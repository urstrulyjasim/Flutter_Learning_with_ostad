
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:my_project/dashboard.dart';


class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    final keyForm = GlobalKey<FormState>();
    TextEditingController phoneController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    return Scaffold(

      appBar: AppBar(title: Text('Login Page'),centerTitle: true, backgroundColor: Colors.orange),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: keyForm,
          
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                maxLength: 11,
                decoration: InputDecoration(
                  hintText: 'Enter Your Phone Number',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  labelText: 'Phone Number',
                  labelStyle: TextStyle(color: Colors.orange),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),

                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.orange)),
                ),
                validator: (value){
                  if(value == null || value.isEmpty || value.length<11){
                    return 'Enter a valid Phone Number';
                  }
                  else{
                    return null;
                  }
                },
              ),
              SizedBox(height: 20,),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                obscuringCharacter: '*',
                decoration: InputDecoration(
                  hintText: 'Enter Your Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  labelText: 'Password',
                  labelStyle: TextStyle(color: Colors.orange),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),

                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.orange)),
                ),
                validator: (value){
                  if(value==null || value.isEmpty){
                    return 'Enter a valid Password';
                  }
                  else if(value.length<8){
                    return 'Password must be at least 8 characters';
                  }
                  else{
                    return null;
                  }
                },
              ),
              SizedBox(height: 20,),
              ElevatedButton(style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),onPressed: (){
                if(keyForm.currentState!.validate()){
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Logged In Succesfully'))
                  );
                }
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Dashboard(phone: phoneController.text,)));

              }, child: Text('Submit'))
            ],
          ),
        ),
      ),


    );
  }
}