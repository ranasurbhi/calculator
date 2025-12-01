import 'package:calculator/pages/second_page.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              child: ElevatedButton(onPressed: (){Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => const SecondHome(),
    ),
  );}, child: Text("second home screen"))
            ),
          ),
          Expanded(
            flex: 3,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                      Expanded(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            color: Colors.grey,
                          ),
                          child: Text(
                            textAlign: TextAlign.center,
                            "AC",
                            style: TextStyle(fontSize: 25, color: Colors.grey[200]),
                          ),
                        ),
                      ),
                      SizedBox(width: 20,),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            color: Colors.grey,
                          ),
                          child: Text(
                            textAlign: TextAlign.center,
                            "AC",
                            style: TextStyle(fontSize: 25, color: Colors.grey[200]),
                          ),
                        ),
                        
                      ),
                      SizedBox(width: 20,),

                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            color: Colors.grey,
                          ),
                          child: Text(
                            textAlign: TextAlign.center,
                            "AC",
                            style: TextStyle(fontSize: 25, color: Colors.grey[200]),
                          ),
                        ),
                      ),
                      SizedBox(width: 20,),
                      
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            color: Colors.grey,
                          ),
                          child: Text(
                            textAlign: TextAlign.center,
                            "AC",
                            style: TextStyle(fontSize: 25, color: Colors.grey[200]),
                          ),
                        ),
                      ),
                      SizedBox(width: 20,),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(20)),
                            color: Colors.grey,
                          ),
                          child: Text(
                            textAlign: TextAlign.center,
                            "AC",
                            style: TextStyle(fontSize: 25, color: Colors.grey[200]),
                          ),
                        ),
                      ),
                  ],
                )
                
                
              ],
            ),
          ),
        ],
      ),
    );
  }
}
