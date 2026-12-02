import 'package:flutter/material.dart';
import 'hp_character_model.dart';
import 'dart:async';

class HpCharacterDetailPage extends StatefulWidget {
  final HpCharacter character;
  const HpCharacterDetailPage(this.character, {super.key});

  @override
  State<HpCharacterDetailPage> createState() => _HpCharacterDetailPageState();
}

class _HpCharacterDetailPageState extends State<HpCharacterDetailPage> {
  final double avatarSize = 150.0;
  double _sliderValue = 10.0;

  Widget get addYourRating {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                flex: 1,
                child: Slider(
                  activeColor: const Color(0xFF0B479E),
                  min: 0.0,
                  max: 10.0,
                  value: _sliderValue,
                  onChanged: (newRating) {
                    setState(() {
                      _sliderValue = newRating;
                    });
                  },
                ),
              ),
              Container(
                width: 50.0,
                alignment: Alignment.center,
                child: Text(
                  '${_sliderValue.toInt()}',
                  style: const TextStyle(color: Colors.black, fontSize: 25.0),
                ),
              ),
            ],
          ),
        ),
        submitRatingButton,
      ],
    );
  }

  void updateRating() {
    if (_sliderValue < 5) {
      _ratingErrorDialog();
    } else {
      setState(() {
        widget.character.rating = _sliderValue.toInt();
      });
    }
  }

  Future<void> _ratingErrorDialog() async {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error!'),
          content: const Text("Come on! They're magical!"),
          actions: <Widget>[
            TextButton(
              child: const Text('Try Again'),
              onPressed: () => Navigator.of(context).pop(),
            )
          ],
        );
      },
    );
  }

  Widget get submitRatingButton {
    return ElevatedButton(
      onPressed: () => updateRating(),
      child: const Text('Submit'),
    );
  }

  Widget get characterAvatar {
    String initial = widget.character.name.isNotEmpty ? widget.character.name[0].toUpperCase() : '?';
    String? url = widget.character.imageUrl;
    return Hero(
      tag: widget.character,
      child: Container(
        height: avatarSize,
        width: avatarSize,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF0B479E),
          boxShadow: const [
            BoxShadow(offset: Offset(1.0, 2.0), blurRadius: 2.0, spreadRadius: -1.0, color: Color(0x33000000)),
            BoxShadow(offset: Offset(2.0, 1.0), blurRadius: 3.0, spreadRadius: 0.0, color: Color(0x24000000)),
            BoxShadow(offset: Offset(3.0, 1.0), blurRadius: 4.0, spreadRadius: 2.0, color: Color(0x1f000000)),
          ],
          image: url != null ? DecorationImage(fit: BoxFit.cover, image: NetworkImage(url)) : null,
        ),
        child: url == null
            ? Text(initial, style: const TextStyle(color: Colors.white, fontSize: 72.0))
            : null,
      ),
    );
  }

  Widget get rating {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        const Icon(
          Icons.star,
          size: 40.0,
          color: Colors.black,
        ),
        Text('${widget.character.rating}/10', style: const TextStyle(color: Colors.black, fontSize: 30.0)),
      ],
    );
  }

  Widget infoRow(String label, String? value) {
    if (value == null) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0, horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text('$label: ', style: const TextStyle(color: Colors.black, fontSize: 16.0, fontWeight: FontWeight.bold)),
          Flexible(
            child: Text(value, style: const TextStyle(color: Colors.black, fontSize: 16.0)),
          ),
        ],
      ),
    );
  }

  Widget get characterProfile {
    String? aliveText;
    if (widget.character.alive != null) {
      aliveText = widget.character.alive! ? 'Yes' : 'No';
    }
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32.0),
      decoration: const BoxDecoration(
        color: Color(0xFFABCAED),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          characterAvatar,
          const SizedBox(height: 12.0),
          Text(widget.character.name, style: const TextStyle(color: Colors.black, fontSize: 32.0)),
          const SizedBox(height: 8.0),
          infoRow('House', widget.character.house),
          infoRow('Species', widget.character.species),
          infoRow('Gender', widget.character.gender),
          infoRow('Birth', widget.character.dateOfBirth),
          infoRow('Ancestry', widget.character.ancestry),
          infoRow('Eyes', widget.character.eyeColour),
          infoRow('Hair', widget.character.hairColour),
          infoRow('Wand', widget.character.wand),
          infoRow('Patronus', widget.character.patronus),
          infoRow('Actor', widget.character.actor),
          infoRow('Alive', aliveText),
          Padding(
            padding: const EdgeInsets.only(top: 20.0),
            child: rating,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFABCAED),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B479E),
        title: Text('Meet ${widget.character.name}'),
      ),
      body: ListView(
        children: <Widget>[characterProfile, addYourRating],
      ),
    );
  }
}