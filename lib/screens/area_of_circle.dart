import 'package:assignment_three/common/my_snackbar.dart';
import 'package:assignment_three/widgets/my_button.dart';
import 'package:assignment_three/widgets/my_textfield.dart';
import 'package:flutter/material.dart';

class AreaOfCircle extends StatefulWidget {
  const AreaOfCircle({super.key});

  @override
  State<AreaOfCircle> createState() => _AreaOfCircleState();
}

class _AreaOfCircleState extends State<AreaOfCircle> {
  final TextEditingController radiusController = TextEditingController();

  final _key = GlobalKey<FormState>();

  double result = 0;

  void calculateArea(double r){
    setState(() {
      result= 3.14 * r * r;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Area of Circle"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _key,
          child: Column(
            children: [
          
              MyTextfield(controller: radiusController,keyboardType: TextInputType.number ,text: "Enter your Radius", errorText: "Enter a number"),

              SizedBox(height: 50,),

              MyButton(
                onPressed: (){
                  if(_key.currentState?.validate() == true){
                    calculateArea(double.parse(radiusController.text));
                  }
                  showMySnackBar(context: context, message: "$result");
                }, 
                text: "Calculate"),
          
            ],
          ),
        ),
      ),
    );
  }
}