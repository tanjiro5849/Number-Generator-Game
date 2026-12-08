
import 'package:flutter/material.dart';
import '../models/number_game_model.dart';
import '../widgets/number_box_widgets.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  NumberGameModel game = NumberGameModel();

  void selectNumber(bool left) {
    setState(() {
      game.checkAnswer(left);
    });
  }

  void resetGame() {
    setState(() {
      game.resetGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'Select the Bigger Number',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                NumberBox(
                  number: game.leftNumber,
                  onTap: () => selectNumber(true),
                ),

                NumberBox(
                  number: game.rightNumber,
                  onTap: () => selectNumber(false),
                ),
              ],
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: resetGame,
              child: const Text('Reset'),
            ),

            const SizedBox(height: 20),

            Text(
              'Correct : ${game.correct}',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text(
              'Incorrect : ${game.incorrect}',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 25),

            Text(
              game.message,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            if (game.gameOver)
              ElevatedButton(
                onPressed: resetGame,
                child: const Text('Play Again'),
              ),
          ],
        ),
      ),
    );
  }
}
