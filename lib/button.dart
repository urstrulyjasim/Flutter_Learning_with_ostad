
import 'package:flutter/material.dart';

class ButtonGrp extends StatelessWidget {
  const ButtonGrp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('button'),backgroundColor: Colors.blue,),
      
      body: Center(
          
        child: Column(
          children: [
            SizedBox(height: 20,),
            ElevatedButton(style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.black,
            ),onPressed: (){}, child: Text('submit')),
            SizedBox(height: 20,),
            ElevatedButton(style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.black,
            ),onPressed: (){}, child: Text('submit')),
            SizedBox(height: 20),
            SizedBox(
              width: 300,
              height: 100,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(0),
                  )
                      
                ),
                onPressed: (){}, child: Text('outline')),
            ),
            SizedBox(height: 20,),
            TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.blue,
              ),
              onPressed: (){}, child: Text('...read more', )),
              IconButton(
                style: IconButton.styleFrom(
                  foregroundColor: Colors.red,
                  iconSize: 50,
                )
                
                ,onPressed: (){}, icon: Icon(Icons.delete)),
                
                
            
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        onPressed: (){}, child: Icon(Icons.add),),
    );
  }
}
