import 'package:calculator/OwnWidget/BuildButton.dart';
import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String output = "0";
  String operator = "";
  var num1 = "";
  var num2 = "";
  var input = "";
  var shouldReset = false;
  var Equalpressed = false;
  void buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "AC") {
        output = "0";
        operator = "";
        num1 = "";
        num2 = "";
        input="";
      }
      else if (buttonText == "C") {
        if (output.length > 0) {
          output = output.substring(0, output.length - 1);
          if (num1.isNotEmpty && operator.isEmpty) {
            num1 = num1.substring(0, num1.length - 1);
            input = num1;
            if(input.isEmpty){
              output = "0";
            }else{
              output = input;
            }
          }
          else if (num2.isNotEmpty && operator.isNotEmpty) {
            num2 = num2.substring(0, num2.length - 1);
            input = "$num1$operator$num2";
            if(num2.isEmpty){
              input = "$num1$operator\0";
              output = input;
            }else{
              output = input;
            }
          }
        } else {
          output = "0";
        }
      }
      else if (buttonText == "+" || buttonText == "-" || buttonText == "×" || buttonText == "÷") {
        operator = buttonText;
        input = "$num1$operator";
        output = input;
        Equalpressed = false;
        if(num1.isEmpty)
          {
            num1 = "0";
            input = "$num1$operator";
            output = input;
          }

      }
      else if (buttonText == "=") {
        double? n1 = double.tryParse(num1);
        double? n2 = double.tryParse(num2);
        shouldReset = true;
        Equalpressed = true;

        if (n1 != null && n2 != null) {
          if (operator == "+") {
            output = (n1 + n2).toString();
          } else if (operator == "-") {
            output = (n1 - n2).toString();
          } else if (operator == "×") {
            output = (n1 * n2).toString();
          } else if (operator == "÷") {
            output = n2 != 0 ? (n1 / n2).toString() : "Error";
          }

        }else {
          output = "Invalid";
        }
      } else {
        if (shouldReset) {
          num1 = "";
          num2 = "";
          operator = "";
          output = "0";
          shouldReset = false;
        }

        if (operator.isEmpty) {
          num1 += buttonText;
          input =num1;
          output = input;
          Equalpressed = false;
        } else {
          num2 += buttonText;
          input = "$num1$operator$num2";
          output = input;
          Equalpressed = false;
          print(num2);
        }
      }
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.all(30),
              alignment: Alignment.bottomRight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if(Equalpressed)
                    Text("$input",
                        style: TextStyle(
                          color: Colors.white54,
                          fontSize: 30,
                        )),
                  SizedBox(height: 20,),
                  Text(output,style: TextStyle(
                    color: Colors.white,
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                  ),),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 80,
            width: 350,
            child: Row(
              children: [
                BuildButton(text: "AC", onClick: ()=>buttonPressed("AC"),color: Colors.grey[500],),
                BuildButton(text: "C", onClick: ()=>buttonPressed("C"),color: Colors.grey[500],),
              ],
            ),
          ),
          Row(
            children: [
              BuildButton(text: "7", onClick: ()=>buttonPressed("7"),),
              BuildButton(text: "8", onClick: ()=>buttonPressed("8"),),
              BuildButton(text: "9", onClick: ()=>buttonPressed("9"),),
              BuildButton(text: "×", onClick: ()=>buttonPressed("×"),color: Colors.amber[700],),
            ],
          ),
          Row(
            children: [
              BuildButton(text: "4", onClick: ()=>buttonPressed("4"),),
              BuildButton(text: "5", onClick: ()=>buttonPressed("5"),),
              BuildButton(text: "6", onClick: ()=>buttonPressed("6"),),
              BuildButton(text: "-", onClick: ()=>buttonPressed("-"),color: Colors.amber[700],),
            ],
          ),
          Row(
            children: [
              BuildButton(text: "1", onClick: ()=>buttonPressed("1"),),
              BuildButton(text: "2", onClick: ()=>buttonPressed("2"),),
              BuildButton(text: "3", onClick: ()=>buttonPressed("3")),
              BuildButton(text: "+", onClick: ()=>buttonPressed("+"),color: Colors.amber[700],),
            ],
          ),
          Row(
            children: [
              BuildButton(text: "0", onClick: ()=>buttonPressed("0"),),
              BuildButton(text: ".", onClick: ()=>buttonPressed("."),),
              BuildButton(text: "=", onClick: ()=>buttonPressed("="),color: Colors.amber[700],),
              BuildButton(text: "÷", onClick: ()=>buttonPressed("÷"),color: Colors.amber[700],),
            ],
          ),
        ],
      )
    );
  }
}

