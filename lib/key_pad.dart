import 'package:calculator/calc_key.dart';
import 'package:flutter/material.dart';

class KeyPad extends StatelessWidget {

  final Function(String) onKeyPress;
  const KeyPad({super.key, required this.onKeyPress});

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
                CalcKey(label: "AC", textColor: Colors.black, onTap: () => onKeyPress("AC")),
                CalcKey(label: "+/-", textColor: Colors.black, onTap: () => onKeyPress("+/-")),
                CalcKey(label: "%", textColor: Colors.black, onTap: () => onKeyPress("%")),
                CalcKey(label: "/", bgColor: Colors.deepPurple, onTap: () => onKeyPress("/")),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CalcKey(label: "7", bgColor: Colors.grey[700], onTap: () => onKeyPress("7")),
                CalcKey(label: "8", bgColor: Colors.grey[700], onTap: () => onKeyPress("8")),
                CalcKey(label: "9", bgColor: Colors.grey[700], onTap: () => onKeyPress("9")),
                CalcKey(label: "x", bgColor: Colors.deepPurple, onTap: () => onKeyPress("x")),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CalcKey(label: "4", bgColor: Colors.grey[700], onTap: () => onKeyPress("4")),
                CalcKey(label: "5", bgColor: Colors.grey[700], onTap: () => onKeyPress("5")),
                CalcKey(label: "6", bgColor: Colors.grey[700], onTap: () => onKeyPress("6")),
                CalcKey(label: "-", bgColor: Colors.deepPurple, onTap: () => onKeyPress("-")),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CalcKey(label: "1", bgColor: Colors.grey[700], onTap: () => onKeyPress("1")),
                CalcKey(label: "2", bgColor: Colors.grey[700], onTap: () => onKeyPress("2")),
                CalcKey(label: "3", bgColor: Colors.grey[700], onTap: () => onKeyPress("3")),
                CalcKey(label: "+", bgColor: Colors.deepPurple, onTap: () => onKeyPress("+")),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                CalcKey(label: "0", bgColor: Colors.grey[700], width: 170, onTap: () => onKeyPress("0")),
                CalcKey(label: ".", bgColor: Colors.grey[700], onTap: () => onKeyPress(".")),
                CalcKey(label: "=", bgColor: Colors.deepPurple, onTap: () => onKeyPress("=")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
