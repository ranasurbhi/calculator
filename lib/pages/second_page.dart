import 'package:calculator/key_pad.dart';
import 'package:flutter/material.dart';

class SecondHome extends StatefulWidget {
  const SecondHome({super.key});

  @override
  State<SecondHome> createState() => _SecondHomeState();
}

class _SecondHomeState extends State<SecondHome> {
  
  String firstNum = "";
  String secondNum = "";
  String operator = "";
  String result = "";

  void onKeyPress(String key) {

    // 1. Clear Screen
    if (key == "AC") {
      setState(() {
        firstNum = "";
        secondNum = "";
        operator = "";
        result = "";
      });
      return;
    }

    // 2. Operator Press Logic
    if ("+-x/".contains(key)) {
      if (firstNum.isNotEmpty) {
        operator = key;
      }
      setState(() {});
      return;
    }

    // 3. If "=" pressed → calculate
    if (key == "=") {
      if (firstNum.isNotEmpty && secondNum.isNotEmpty && operator.isNotEmpty) {
        calculate();
      }
      return;
    }

    // 4. Input digits
    if (operator.isEmpty) {
      firstNum += key;
    } else {
      secondNum += key;
    }

    setState(() {});
  }

  void calculate() {
    double n1 = double.parse(firstNum);
    double n2 = double.parse(secondNum);

    double ans = 0;

    switch (operator) {
      case "+": ans = n1 + n2; break;
      case "-": ans = n1 - n2; break;
      case "x": ans = n1 * n2; break;
      case "/": ans = n1 / n2; break;
    }

    setState(() {
      result = ans.toString();
      firstNum = result;   // store result for next operation
      secondNum = "";
      operator = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(9.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    "$firstNum $operator $secondNum",
                    style: TextStyle(fontSize: 30, color: Colors.grey[100]),
                  ),
                  Text(
                    result.isEmpty ? "0" : result,
                    style: TextStyle(fontSize: 45, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),

          KeyPad(onKeyPress: onKeyPress),
        ],
      ),
    );
  }
}
