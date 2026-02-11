import 'package:get/get.dart';
import '../../../data/models/pokemon_model.dart';

class DetailController extends GetxController {
  late Rx<PokemonModel> pokemon;

  @override
  void onInit() {
    super.onInit();
    pokemon = (Get.arguments as PokemonModel).obs;
  }
}