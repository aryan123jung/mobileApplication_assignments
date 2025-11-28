import 'package:assignment_three/common/my_snackbar.dart';
import 'package:assignment_three/widgets/my_button.dart';
import 'package:assignment_three/widgets/my_textfield.dart';
import 'package:flutter/material.dart';

class PalindromeNumberScreen extends StatefulWidget {
  const PalindromeNumberScreen({super.key});

  @override
  State<PalindromeNumberScreen> createState() => _PalindromeNumberScreenState();
}

class _PalindromeNumberScreenState extends State<PalindromeNumberScreen> {
  final TextEditingController palindromeController = TextEditingController();

  final _key = GlobalKey<FormState>();

  bool resultMessage = true;

  void checkPalindrome(int palindrome){
    if(palindrome < 0){
      setState(() {
        resultMessage = false; 
      });
      return;
    }
    
    final String numberString = palindrome.toString();
    final String reversedString = numberString.split('').reversed.join();
    setState(() {
      resultMessage = (reversedString == numberString);
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Palindrome Number Screen"),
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
                controller: palindromeController,
                keyboardType: TextInputType.number ,
                text: "Enter a number", errorText: "Please enter a number"),
          
              SizedBox(height: 60,),
          
              MyButton(
                onPressed: (){
                  if(_key.currentState?.validate() == true){
                    checkPalindrome(int.parse(palindromeController.text));
                    if(resultMessage == true){
                      showMySnackBar(context: context, message: "It is a Palindrome");
                    }else{
                      showMySnackBar(context: context, message: "It is not a Palindrome",color: Colors.red);
                    }
                  }
                  
                }, 
                text: "Check"),
          
            ],
          ),
        ),
      ),
    );
  }
}