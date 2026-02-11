import 'package:get/get.dart';
import '../../../data/models/pokemon_model.dart';
import '../../../data/repositories/pokemon_repository.dart';

class HomeController extends GetxController {
  final PokemonRepository _repository = PokemonRepository();

  final pokemonList = <PokemonModel>[].obs;
  final isLoading = false.obs;
  final hasError = false.obs;
  final errorMessage = ''.obs;
  final isOfflineMode = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadPokemon();
  }

  Future<void> loadPokemon({bool forceRefresh = false}) async {
    isLoading.value = true;
    hasError.value = false;

    try {
      final pokemons = await _repository.getPokemonList(
        forceRefresh: forceRefresh,
      );
      pokemonList.value = pokemons;
      isOfflineMode.value = false;
    } catch (e) {
      hasError.value = true;
      errorMessage.value = e.toString();
      
      // Intentar cargar datos locales
      try {
        final localPokemons = await _repository.getPokemonList();
        if (localPokemons.isNotEmpty) {
          pokemonList.value = localPokemons;
          isOfflineMode.value = true;
        }
      } catch (e) {
        // No hay datos locales
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshPokemon() async {
    await loadPokemon(forceRefresh: true);
  }
}