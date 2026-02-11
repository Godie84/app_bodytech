import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon_model.dart';

class PokemonProvider {
  final String baseUrl = 'https://pokeapi.co/api/v2';

  Future<List<PokemonModel>> fetchPokemonList({int limit = 20}) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/pokemon?limit=$limit'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final results = data['results'] as List;

        List<PokemonModel> pokemons = [];

        for (var pokemon in results) {
          final pokemonDetail = await fetchPokemonDetail(pokemon['url']);
          if (pokemonDetail != null) {
            pokemons.add(pokemonDetail);
          }
        }

        return pokemons;
      } else {
        throw Exception('Error al cargar pokémons');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  Future<PokemonModel?> fetchPokemonDetail(String url) async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return PokemonModel.fromJson(data);
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}