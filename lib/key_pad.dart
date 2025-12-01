import 'package:calculator/calc_key.dart';
import 'package:flutter/material.dart';

class KeyPad extends StatelessWidget {
  const KeyPad({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                CalcKey(label: "AC",textColor: Colors.black,),
                // SizedBox(width: 10,),
                CalcKey(label: "+/-",textColor: Colors.black,),
                CalcKey(label: "%",textColor: Colors.black,),
                CalcKey(label: "/",bgColor: Colors.deepPurple,),
              ],
              ),
            
               Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                CalcKey(label: "7",bgColor: Colors.grey[700],),
                // SizedBox(width: 10,),
                CalcKey(label: "8",bgColor: Colors.grey[700]),
                CalcKey(label: "9",bgColor: Colors.grey[700]),
                CalcKey(label: "x",bgColor: Colors.deepPurple,),
              ],
              ),    
            
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                CalcKey(label: "4",bgColor: Colors.grey[700],),
                // SizedBox(width: 10,),
                CalcKey(label: "5",bgColor: Colors.grey[700]),
                CalcKey(label: "6",bgColor: Colors.grey[700]),
                CalcKey(label: "-",bgColor: Colors.deepPurple,),
              ],
              ),       
            
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                CalcKey(label: "1",bgColor: Colors.grey[700],),
                // SizedBox(width: 10,),
                CalcKey(label: "2",bgColor: Colors.grey[700]),
                CalcKey(label: "3",bgColor: Colors.grey[700]),
                CalcKey(label: "+",bgColor: Colors.deepPurple,),
              ],
              ),     
            
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                CalcKey(label: "0",bgColor: Colors.grey[700],width: 170,),
                // SizedBox(width: 10,),
                // CalcKey(label: "8",bgColor: Colors.grey[700]),
                CalcKey(label: ".",bgColor: Colors.grey[700]),
                CalcKey(label: "=",bgColor: Colors.deepPurple,),
              ],
              ),          
              ]
              ),
          ),
        );
  }
}