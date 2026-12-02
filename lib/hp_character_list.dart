import 'package:flutter/material.dart';
import 'hp_character_card.dart';
import 'hp_character_model.dart';

class HpCharacterList extends StatelessWidget {
  final List<HpCharacter> characters;
  const HpCharacterList(this.characters, {super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: characters.length,
      itemBuilder: (context, index) {
        return HpCharacterCard(characters[index]);
      },
    );
  }
}