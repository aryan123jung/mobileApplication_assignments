import 'package:assignment_three/screens/area_of_circle.dart';
import 'package:assignment_three/screens/arithemetic_screen.dart';
import 'package:assignment_three/screens/palindrome_number_screen.dart';
import 'package:assignment_three/screens/simple_interest_screen.dart';
import 'package:assignment_three/widgets/my_button.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard Screen"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [

            MyButton(
              onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => ArithemeticScreen()));}, 
              text: "Arithemetic Screen"
            ),
            MyButton(
              onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => SimpleInterestScreen()));}, 
              text: "Simple Interest Screen"
            ),
            MyButton(
              onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => AreaOfCircle()));}, 
              text: "Area of Circle Screen"
            ),
            MyButton(
              onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => PalindromeNumberScreen()));}, 
              text: "Palindrome Number Screen"),
        
            
          
          ],
        ),
      ),
    );
  }
}