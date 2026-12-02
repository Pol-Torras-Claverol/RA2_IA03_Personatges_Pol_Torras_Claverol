import 'dart:convert';
import 'dart:io';
import 'dart:async';

class HpCharacter {
  final String name;
  String? imageUrl;
  String? species;
  String? gender;
  String? house;
  String? dateOfBirth;
  String? ancestry;
  String? eyeColour;
  String? hairColour;
  String? wand;
  String? patronus;
  String? actor;
  bool? alive;
  bool loaded = false;

  int rating = 10;

  static Future<List>? _cache;

  HpCharacter(this.name);

  static Future<List> _fetchAll() async {
    HttpClient http = HttpClient();
    try {
      var uri = Uri.https('hp-api.onrender.com', '/api/characters');
      var request = await http.getUrl(uri);
      var response = await request.close();
      var responseBody = await response.transform(utf8.decoder).join();
      return json.decode(responseBody) as List;
    } catch (exception) {
      return [];
    } finally {
      http.close();
    }
  }

  Future getDetails() async {
    if (loaded) {
      return;
    }

    _cache ??= _fetchAll();
    List all = await _cache!;

    if (all.isEmpty) {
      _cache = null;
      return;
    }

    String search = name.toLowerCase();
    Map? found;
    for (var c in all) {
      if ((c['name'] ?? '').toString().toLowerCase() == search) {
        found = c;
        break;
      }
    }
    if (found == null) {
      for (var c in all) {
        if ((c['name'] ?? '').toString().toLowerCase().contains(search)) {
          found = c;
          break;
        }
      }
    }

    if (found != null) {
      imageUrl = _clean(found['image']);
      species = _clean(found['species']);
      gender = _clean(found['gender']);
      house = _clean(found['house']);
      dateOfBirth = _clean(found['dateOfBirth']);
      ancestry = _clean(found['ancestry']);
      eyeColour = _clean(found['eyeColour']);
      hairColour = _clean(found['hairColour']);
      patronus = _clean(found['patronus']);
      actor = _clean(found['actor']);
      alive = found['alive'];
      wand = _formatWand(found['wand']);
    }
    loaded = true;
  }

  String? _formatWand(dynamic wandData) {
    if (wandData == null || wandData is! Map) {
      return null;
    }
    List<String> parts = [];
    if (_clean(wandData['wood']) != null) {
      parts.add(_clean(wandData['wood'])!);
    }
    if (_clean(wandData['core']) != null) {
      parts.add(_clean(wandData['core'])!);
    }
    if (_clean(wandData['length']) != null) {
      parts.add('${_clean(wandData['length'])}"');
    }
    return parts.isEmpty ? null : parts.join(', ');
  }

  String? _clean(dynamic value) {
    if (value == null) {
      return null;
    }
    String text = value.toString().trim();
    if (text.isEmpty) {
      return null;
    }
    return text;
  }
}