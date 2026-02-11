import 'package:hive/hive.dart';
import '../models/pokemon_model.dart';
import '../providers/pokemon_provider.dart';

class PokemonRepository {
  final PokemonProvider _provider = PokemonProvider();
  static const String boxName = 'pokemonBox';

  Future<List<PokemonModel>> getPokemonList({bool forceRefresh = false}) async {
    final box = await Hive.openBox<PokemonModel>(boxName);

    // Si hay datos locales y no se fuerza la actualización, usar datos locales
    if (box.isNotEmpty && !forceRefresh) {
      return box.values.toList();
    }

    try {
      // Intentar obtener datos de la API
      final pokemons = await _provider.fetchPokemonList(limit: 20);

      // Guardar en Hive solo si la box está vacía
      if (box.isEmpty) {
        await box.clear();
        for (var pokemon in pokemons) {
          await box.add(pokemon);
        }
      }

      return pokemons;
    } catch (e) {
      // Si falla la API, retornar datos locales si existen
      if (box.isNotEmpty) {
        return box.values.toList();
      }
      rethrow;
    }
  }

  Future<void> clearLocalData() async {
    final box = await Hive.openBox<PokemonModel>(boxName);
    await box.clear();
  }
}