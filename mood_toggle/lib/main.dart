import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => MoodModel(), child: MyApp()),
  );
}

// Mood Model - The "Brain" of our app
class MoodModel with ChangeNotifier {
  String _currentMood = '😁';
  String get currentMood => _currentMood;
  Color _moodBgColor = Colors.yellow;
  Color get moodBgColor => _moodBgColor;
  Map<String, int> _moodCounts = {'happy': 0, 'sad': 0, 'excited': 0};
  Map<String, int> get moodCounts => _moodCounts;

  void setHappy() {
    _currentMood = '😁';
    _moodBgColor = Colors.yellow;
    _moodCounts.update('happy', (value) => value + 1);
    notifyListeners();
  }

  void setSad() {
    _currentMood = '🥺';
    _moodBgColor = Colors.blue;
    _moodCounts.update('sad', (value) => value + 1);
    notifyListeners();
  }

  void setExcited() {
    _currentMood = '😃';
    _moodBgColor = Colors.orange;
    _moodCounts.update('excited', (value) => value + 1);
    notifyListeners();
  }
}

// Main App Widget
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Toggle Challenge',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(),
    );
  }
}

// Home Page
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Provider.of<MoodModel>(
        context,
        listen: true,
      ).moodBgColor,
      appBar: AppBar(title: Text('Mood Toggle Challenge')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text('How are you feeling?', style: TextStyle(fontSize: 24)),
            SizedBox(height: 30),
            MoodDisplay(),
            SizedBox(height: 50),
            MoodButtons(),
            MoodCounter(),
          ],
        ),
      ),
    );
  }
}

// Widget that displays the current mood
class MoodDisplay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Text(moodModel.currentMood, style: TextStyle(fontSize: 100));
      },
    );
  }
}

// Widget with buttons to change the mood
class MoodButtons extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          onPressed: () {
            Provider.of<MoodModel>(context, listen: false).setHappy();
          },
          child: Text('Happy 😁'),
        ),
        ElevatedButton(
          onPressed: () {
            Provider.of<MoodModel>(context, listen: false).setSad();
          },
          child: Text('Sad 🥺'),
        ),
        ElevatedButton(
          onPressed: () {
            Provider.of<MoodModel>(context, listen: false).setExcited();
          },
          child: Text('Excited 😃'),
        ),
      ],
    );
  }
}

// Widget that displays the current mood counts
class MoodCounter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<MoodModel>(
      builder: (context, moodModel, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              Provider.of<MoodModel>(
                context,
                listen: false,
              ).moodCounts['happy'].toString(),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              Provider.of<MoodModel>(
                context,
                listen: false,
              ).moodCounts['sad'].toString(),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              Provider.of<MoodModel>(
                context,
                listen: false,
              ).moodCounts['excited'].toString(),
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }
}
