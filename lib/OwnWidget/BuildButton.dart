import 'package:flutter/material.dart';
class BuildButton extends StatelessWidget {
  var text;
  Color? color;
  final VoidCallback onClick;
   BuildButton({super.key,required this.text,this.color,required this.onClick});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(8),
        child: ElevatedButton(style: ElevatedButton.styleFrom(
          minimumSize: Size(90, 90),
          padding: EdgeInsets.all(5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          backgroundColor: color ?? Colors.grey.shade800
        ),onPressed: onClick, child: Text(text,style: TextStyle(
          fontSize: 35,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),)),
      ),
    );
  }
}
