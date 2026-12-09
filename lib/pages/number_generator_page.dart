import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const new({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  int number1 = 0;
  int number2 = 0;
  int correct = 0;
  int incorrect = 0;
  int round =1;
  bool gameOver = false;

  final Random random = Random();
  final _gap = const SizedBox(height: 30);

  void generateNumbers(){
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    while(number1 == number2){
      number2 = random.nextInt(100) + 1;
    }
  }

  @override
    void initState() {
      super.initState();
      generateNumbers();
    }

  void checkAnswer(int selectedNumber){
    setState(() {
      if(selectedNumber == max(number1, number2)){
        correct++;
      }else{
        incorrect++;
      }

      if(round == 10){
        gameOver = true;
      }else{
        round++;
        generateNumbers();
      }
    });
  }

  void reset(){
    setState(() {
      correct=0;
      incorrect=0;
      round=1;
      gameOver=false;
      generateNumbers();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Number Generator"),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: .all(20),
          child: Column(
            children: [
              Text(
                "Choose the greater number",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black,
                ),
              ),
              _gap,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    width: 150,
                    height: 50,

                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        )
                      ),
                        onPressed: gameOver ? null: ()=> checkAnswer(number1),
                        child: Text(
                          "$number1",
                          style: TextStyle(
                            fontSize: 25
                          ),
                        ),
                    ),
                  ),

                  SizedBox(
                    width: 150,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)
                        )
                      ),
                        onPressed: gameOver ? null : ()=> checkAnswer(number2),
                        child: Text(
                          "$number2",
                          style: TextStyle(
                            fontSize: 25
                          ),
                        ),
                    ),
                  ),
                ],
              ),
              _gap,
              Text(
                "Result",
                style: TextStyle(
                    fontSize: 22,
                    fontWeight: .bold
                ),
              ),
              _gap,
              Text(
                "Correct: $correct",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
              _gap,
              Text(
                "Incorrect: $incorrect",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
              _gap,

              if (gameOver)...[
                Text(
                  correct>=6 ? "You win" : "You Lose!",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: .bold,
                  ),
                ),
                _gap,

                SizedBox(
                  width: 200,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueGrey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                      )
                    ),
                      onPressed: reset,
                      child: Text(
                        "Reset Game",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: .bold,
                        ),
                      ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}