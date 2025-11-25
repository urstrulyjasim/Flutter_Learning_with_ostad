import 'package:flutter/material.dart';

class GridV extends StatelessWidget {
  const GridV({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('GridView Using Count'),backgroundColor: Colors.blue,),
      body: GridView.count(
        
        crossAxisCount: 5,
        
        mainAxisSpacing: 20,
        padding: EdgeInsets.all(10),
        children: List.generate(10, (index)=> Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(          
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [Colors.blue, Colors.purple],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    ),
          
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black,
                      blurRadius: 8,
                      offset: Offset(5, 10),
                    )              
                  ],
                ),
                child: Column(
                  children: [
                    Icon(Icons.phone, size: 50,),
          
                    Text('Phone', style: TextStyle(fontSize: 20),),
          
                  ],)),
        )
        
        
        
        ),
      
    ),
    );

    
  }
}