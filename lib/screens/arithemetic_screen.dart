import 'package:assignment_three/common/my_snackbar.dart';
import 'package:assignment_three/widgets/my_button.dart';
import 'package:assignment_three/widgets/my_radio_button.dart';
import 'package:assignment_three/widgets/my_textfield.dart';
import 'package:flutter/material.dart';

class ArithemeticScreen extends StatefulWidget {
  const ArithemeticScreen({super.key});

  @override
  State<ArithemeticScreen> createState() => _ArithemeticScreenState();
}

class _ArithemeticScreenState extends State<ArithemeticScreen> {

  final _key = GlobalKey<FormState>();
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  String selectedOperation = "add";

  double result = 0;

  void calculateAdd(double num1, double num2){
    setState(() {
      result = num1 + num2;
    });
  }

  void calculateSubtract(double num1, double num2){
    setState(() {
      result = num1 - num2;
    });
  }
  void calculateMultiply(double num1, double num2){
    setState(() {
      result = num1 * num2;
    });
  }
  void calculateDivide(double num1, double num2){
    setState(() {
      result = num1 / num2;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Arithemetic Screen"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Form(
            key: _key,
            child: Column(
              children: [
            
                MyTextfield(
                  controller: firstController, 
                  keyboardType: TextInputType.number,
                  text: "Enter first number", 
                  errorText: "Please enter first number",
                ),
            
                SizedBox(height: 20,),
            
                MyTextfield(
                  controller: secondController, 
                  keyboardType: TextInputType.number,
                  text: "Enter second number", 
                  errorText: "Please enter second number",
                ),
            
                SizedBox(height: 30,),
            
                MyRadioButton(
                  value: "add", 
                  groupValue: selectedOperation, 
                  onChanged: (value){
                    setState(() {
                      selectedOperation = value!;
                    });
                  }, 
                  label: "Add"),
        
                MyRadioButton(
                  value: "subtract", 
                  groupValue: selectedOperation, 
                  onChanged: (value){
                    setState(() {
                      selectedOperation = value!;
                    });
                  }, 
                  label: "Subtract"),
        
                MyRadioButton(
                  value: "multiply", 
                  groupValue: selectedOperation, 
                  onChanged: (value){
                    setState(() {
                      selectedOperation = value!;
                    });
                  }, 
                  label: "Multiply"),
        
                MyRadioButton(
                  value: "divide", 
                  groupValue: selectedOperation, 
                  onChanged: (value){
                    setState(() {
                      selectedOperation = value!;
                    });
                  }, 
                  label: "Divide"),
                
                SizedBox(height: 30,),
            
                MyButton(onPressed: (){
                  if(_key.currentState?.validate() == true){
                    double num1 = double.parse(firstController.text);
                    double num2 = double.parse(secondController.text);
        
                     if(selectedOperation == "add"){
                      calculateAdd(num1, num2);           
                     }
        
                     if(selectedOperation == "subtract"){
                      calculateSubtract(num1, num2);
                     }
        
                     if(selectedOperation == "multiply"){
                      calculateMultiply(num1, num2);
                     }
        
                     if(selectedOperation == "divide"){
                      calculateDivide(num1, num2);
                     }
                  showMySnackBar(context: context, message: "$result");
                  }
                 
                }, text: "Calculate"),
        
        
            
              ],
            ),
          ),
        ),
      ),
    );
  }
}