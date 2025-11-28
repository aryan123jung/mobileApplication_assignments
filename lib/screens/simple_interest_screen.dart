import 'package:assignment_three/common/my_snackbar.dart';
import 'package:assignment_three/widgets/my_button.dart';
import 'package:assignment_three/widgets/my_textfield.dart';
import 'package:flutter/material.dart';

class SimpleInterestScreen extends StatefulWidget {
  const SimpleInterestScreen({super.key});

  @override
  State<SimpleInterestScreen> createState() => _SimpleInterestScreenState();
}

class _SimpleInterestScreenState extends State<SimpleInterestScreen> {
  final TextEditingController principleController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  final _key = GlobalKey<FormState>();

  double result = 0;

  void calculateSI(double P, double R, double T){
    setState(() {
      result = (P*T*R)/100;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple Interest Screen"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _key,
          child: Column(
            children: [
          
              MyTextfield(
                controller: principleController, 
                keyboardType: TextInputType.number,
                text: "Enter a number(Principle)", 
                errorText: "Enter a number"),

              SizedBox(height: 20,),
              
              MyTextfield(
                controller: rateController, 
                keyboardType: TextInputType.number,
                text: "Enter a number(Rate)", 
                errorText: "Enter a number"),
              
              SizedBox(height: 20,),
              
              MyTextfield(
                controller: timeController, 
                keyboardType: TextInputType.number,
                text: "Enter a number(Time in years)", 
                errorText: "Enter a number"),

              SizedBox(height: 50,),

              MyButton(
                onPressed: (){
                  if(_key.currentState?.validate() == true){
                    setState(() {
                      calculateSI(
                        double.parse(principleController.text), 
                        double.parse(rateController.text), 
                        double.parse(timeController.text), 
                      );
                    });
                    showMySnackBar(context: context, message: "$result");
                  }
                }, 
                text: "Calculate")
          
            ],
          ),
        ),
      ),
    );
  }
}