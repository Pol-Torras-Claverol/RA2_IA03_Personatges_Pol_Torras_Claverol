import 'package:flutter/material.dart';
import 'hp_character_model.dart';
import 'hp_character_list.dart';
import 'new_hp_character_form.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My fav Harry Potter Characters',
      theme: ThemeData(brightness: Brightness.dark),
      home: const MyHomePage(
        title: 'My fav Harry Potter Characters',
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<HpCharacter> initialCharacters = [
    HpCharacter('Harry Potter'),
    HpCharacter('Hermione Granger'),
    HpCharacter('Ron Weasley'),
  ];

  Future _showNewCharacterForm() async {
    HpCharacter? newCharacter = await Navigator.of(context).push<HpCharacter>(
      MaterialPageRoute(builder: (BuildContext context) {
        return const AddCharacterFormPage();
      }),
    );
    if (newCharacter != null) {
      initialCharacters.add(newCharacter);
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: const Color(0xFF0B479E),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _showNewCharacterForm,
          ),
        ],
      ),
      body: Container(
        color: const Color.fromARGB(255, 88, 111, 137),
        child: Center(
          child: HpCharacterList(initialCharacters),
        ),
      ),
    );
  }
}