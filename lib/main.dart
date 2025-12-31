import 'package:flutter/material.dart';

void main() {
  runApp(const CalApp());
}

class CalApp extends StatefulWidget {
  const CalApp({super.key});

  @override
  State<CalApp> createState() => _CalAppState();
}

class _CalAppState extends State<CalApp> {
  String inputValue = "";
  String CalculatedValue = "";
  String operator = "";

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width / 5;

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: Column(
          children: [
            Container(
              alignment: Alignment.topRight,
              child: Text(
                inputValue,
                style: TextStyle(color: Colors.white, fontSize: 100),
              ),
            ),

            Column(
              children: [
                Row(
                  children: [
                    CaluButton("7", Colors.white, size),
                    CaluButton("8", Colors.white, size),
                    CaluButton("9", Colors.white, size),
                    CaluButton("/", Colors.deepOrange, size),
                  ],
                ),
                Row(
                  children: [
                    CaluButton("4", Colors.white, size),
                    CaluButton("5", Colors.white, size),
                    CaluButton("6", Colors.white, size),
                    CaluButton("*", Colors.deepOrange, size),
                  ],
                ),
                Row(
                  children: [
                    CaluButton("1", Colors.white, size),
                    CaluButton("2", Colors.white, size),
                    CaluButton("3", Colors.white, size),
                    CaluButton("+", Colors.deepOrange, size),
                  ],
                ),
                Row(
                  children: [
                    CaluButton("0", Colors.white, size),
                    CaluButton(".", Colors.white, size),
                    CaluButton("=", Colors.deepOrange, size),
                    CaluButton("-", Colors.deepOrange, size),
                  ],
                ),
              ],
            ),
            CaluButton("Clear", Colors.white, size),
          ],
        ),
      ),
    );
  }

  Widget CaluButton(String text, Color bgColor, double size) {
    return InkWell(
      onTap: () {
        setState(() {
          if (text == "Clear") {
            inputValue = "";
          } else if (text == "+" || text == "-" || text == "*" || text == "/") {
            CalculatedValue = "";
            inputValue = "";
            operator = text;
          } else if (text == "=") {
            double calc = double.parse(CalculatedValue);
            double input = double.parse(inputValue);

            if (operator == "+") {
              inputValue = (calc + input).toString();
            } else if (operator == "-") {
              inputValue = (calc - input).toString();
            } else if (operator == "*") {
              inputValue = (calc * input).toString();
            } else if (operator == "/") {
              inputValue = (calc / input).toString();
            }
          } else {
            inputValue = inputValue + text;
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(80),
        ),
        margin: EdgeInsets.all(10),
        height: size,
        width: size,
        alignment: Alignment.center,

        child: Text(text, style: TextStyle(color: Colors.black, fontSize: 30)),
      ),
    );
  }
}
