import 'dart:math';
import 'package:flutter/material.dart';

class NumberGeneraterScreen extends StatefulWidget {
  const NumberGeneraterScreen({super.key});

  @override
  State<NumberGeneraterScreen> createState() => _NumberGeneraterScreenState();
}

class _NumberGeneraterScreenState extends State<NumberGeneraterScreen> {

    int leftNumber = 0;
    int rightNumber = 0;

    void generateNumbers(){
      setState(() {
        leftNumber = Random().nextInt(99);
        
        do {
          rightNumber = Random().nextInt(99);
        } while (rightNumber == leftNumber);
      });
    }

  @override
      void initState(){
      super.initState();
      generateNumbers();
    }



  int correct = 0;
  int incorrect = 0;
  int rounds = 0;
  String? resultText;

  void checkAnswer(bool userSelectedLeft){

    // if(rounds >= 10){
    //   return;
    // }

    setState(() {
      rounds++;

      bool leftIsGreater = leftNumber > rightNumber;

      if(userSelectedLeft == leftIsGreater){
        correct++;
      }else{
        incorrect++;
      }

      if(rounds<10){
        generateNumbers();
      }else{
        if(correct > incorrect){
          resultText = "You won";
        }else if(correct < incorrect){
          resultText = "You Lost";
        } else{
          resultText = "No Result";
        }
      }


    });
  }

  void resetButton(){
    setState(() {
      correct = 0;
      incorrect = 0;
      rounds = 0;
      resultText = '';
      generateNumbers();
    });
  }


  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 194, 182, 148),
      body: SingleChildScrollView(
        child: SafeArea( 
          child:Center(
            child: Column(
                    children: [
                      Text("Number Game",style: TextStyle(fontSize: 28,fontWeight: FontWeight.bold),),

                      SizedBox(height: 40,),


                      
                       Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [

                            SizedBox(
                              height: 90,
                              width: 150,
                                child: FloatingActionButton(
                                  onPressed: rounds >= 10 ? null : (){
                                    checkAnswer(true);
                                  },
                                  child: Text("$leftNumber",style: TextStyle(fontSize: 40)),
                                ),
                            ),
                        
                            SizedBox(
                              height: 90,
                              width: 150,
                                child: FloatingActionButton(
                                  onPressed: rounds >= 10 ? null : (){
                                    checkAnswer(false);
                                  },
                                  child: Text("$rightNumber",style: TextStyle(fontSize: 40),),
                                ),
                            ),
                          ],
                      ),


                        SizedBox(height:150),


                       Padding(
                         padding: const EdgeInsets.all(12.0),
                         child: Container(
                          // color: Colors.blueGrey,
                          height: 450,
                          width: double.infinity,
                          decoration: BoxDecoration(color:const Color.fromARGB(255, 198, 189, 189),borderRadius: BorderRadius.circular(20)),
                            child: Column(
                              children: [

                                SizedBox(height: 20,),
                                Text("Score",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),

                                SizedBox(height: 40,),

                                Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Container(
                                    width:double.infinity,
                                    height: 300,
                                    decoration: BoxDecoration(color: const Color.fromARGB(255, 179, 175, 161),borderRadius: BorderRadius.circular(20)) ,
                                    child: Padding(
                                      padding: const EdgeInsets.fromLTRB(40, 40, 40, 0),
                                      child: Column(
                                        
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text("Correct: $correct",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                                          SizedBox(height: 10,),
                                          Text("Incorrect: $incorrect",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                                          SizedBox(height: 10,),
                                          Text("Round: $rounds",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),

                                          SizedBox(height: 10,),

                                          Padding(
                                            padding: const EdgeInsets.fromLTRB(50,15,0,0),
                                            child: Text("Result: ${resultText ?? ''}",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
                                          ),

                                          SizedBox(height: 20,),

                                         
                                         SizedBox(
                                              width: double.infinity,
                                              child: FloatingActionButton(onPressed: resetButton,backgroundColor: Colors.blue,
                                              child: Text("Reset",style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,),),)),
                                          
                                        ],
                                      ),
                                    ),
                                  ),
                                )


                                
                              ],
                            ),
                          ),
                       )
                    ],

                  ),
          ),
          ),
      )
    );
    
  }
}