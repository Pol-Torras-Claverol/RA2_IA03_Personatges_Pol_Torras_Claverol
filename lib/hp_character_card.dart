import 'package:flutter/material.dart';
import 'hp_character_model.dart';
import 'hp_character_detail_page.dart';

class HpCharacterCard extends StatefulWidget {
  final HpCharacter character;
  const HpCharacterCard(this.character, {super.key});

  @override
  State<HpCharacterCard> createState() => _HpCharacterCardState();
}

class _HpCharacterCardState extends State<HpCharacterCard> {
  @override
  void initState() {
    super.initState();
    loadCharacter();
  }

  Future<void> loadCharacter() async {
    await widget.character.getDetails();
    if (mounted) {
      setState(() {});
    }
  }

  void showDetail() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) {
        return HpCharacterDetailPage(widget.character);
      }),
    ).then((_) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  Widget get avatar {
    String initial = widget.character.name.isNotEmpty ? widget.character.name[0].toUpperCase() : '?';
    String? url = widget.character.imageUrl;
    return Hero(
      tag: widget.character,
      child: CircleAvatar(
        radius: 28.0,
        backgroundColor: const Color(0xFF0B479E),
        backgroundImage: url != null ? NetworkImage(url) : null,
        child: url == null
            ? Text(initial, style: const TextStyle(color: Colors.white, fontSize: 24.0))
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    String subtitle = [widget.character.species, widget.character.house]
        .where((e) => e != null)
        .join(' · ');

    return InkWell(
      onTap: showDetail,
      child: Card(
        color: const Color(0xFFABCAED),
        margin: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 12.0),
        child: ListTile(
          leading: avatar,
          title: Text(
            widget.character.name,
            style: const TextStyle(color: Colors.black, fontSize: 22.0),
          ),
          subtitle: Text(
            subtitle.isEmpty ? '...' : subtitle,
            style: const TextStyle(color: Colors.black87),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(Icons.star, color: Colors.black),
              Text('${widget.character.rating}/10', style: const TextStyle(color: Colors.black, fontSize: 18.0)),
            ],
          ),
        ),
      ),
    );
  }
}