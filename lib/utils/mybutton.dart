import 'package:flutter/material.dart';

// ignore: must_be_immutable
class Mybutton extends StatelessWidget {
  final String name;
  VoidCallback onPressed;
  Mybutton({super.key,required this.name, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20,right: 20,top: 15),
      child: MaterialButton(
        onPressed: onPressed, 
        color: Colors.black,
        child: Text(name,style: TextStyle(color: Colors.white),),
        ),
    );
  }
}