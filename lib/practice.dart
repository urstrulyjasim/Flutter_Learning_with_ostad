import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Practice extends StatelessWidget {
  const Practice({super.key});

  @override
  Widget build(BuildContext context) {
    final keyForm = GlobalKey<FormState>();
    return Scaffold(
      appBar: AppBar(title: Text('Login Page'),centerTitle: true,backgroundColor: Colors.orange,),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: keyForm,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              
              TextFormField(
                keyboardType: TextInputType.phone,
                maxLength: 11,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  hintText: 'Enter your Phone Number',
                  hintStyle: TextStyle(color: Colors.orange),
                  labelText:'Phone Number',
                  labelStyle: TextStyle(color: Colors.orange),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.orange,
                    ),
                  ),
                ),
                validator: (value){
                  if(value==null || value.length>11 || value.length<11){
                    return 'Enter a valid number';
                  }
                  else{
                    return null;
                  }
                },
              ),
              SizedBox(height: 20,),
              TextFormField(
                obscureText: true,
                obscuringCharacter: '*',

                
                decoration: InputDecoration(
                  hintText: 'Enter your Password',
                  hintStyle: TextStyle(color: Colors.orange),
                  labelText:'Password',
                  labelStyle: TextStyle(color: Colors.orange),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(
                      color: Colors.orange,
                    ),
                  ),
                ),
                validator: (value){
                  if(value==null || value.length<8){
                    return 'Enter a valid password';
                  }
                  else{
                    return null;
                  }
                },
              ),
              SizedBox(height: 30,),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                )
                
                ,onPressed: (){
                  if(keyForm.currentState!.validate()){
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Logged in Successfully')));
                  }
                }, child: Text('Submit'))
            ],
          ),
        ),
      ),


    );
  }
}