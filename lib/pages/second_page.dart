
import 'package:calculator/key_pad.dart';
import 'package:flutter/material.dart';

class SecondHome extends StatelessWidget {
  const SecondHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar:AppBar(title:Text("second home")) ,
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(9.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [Text("00 + 00",style: TextStyle(fontSize: 30, color: Colors.grey[100]),)]),
                  Text("00",style: TextStyle(fontSize: 45,color: Colors.white)),
                ],
              ),
            ),
          ),

          SizedBox(height:0),

          KeyPad(),
        ],
      ),
    );
  }

  
}
