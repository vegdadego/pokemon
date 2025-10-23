import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';

/// {@template pokemon_card_repository}
/// Interfaz del repositorio para obtener cartas de Pokémon TCG.
/// {@endtemplate}
abstract class PokemonCardRepository {
  /// Obtiene una lista de cartas de Pokémon.
  ///
  /// Opcionalmente puede recibir un [page] para paginación.
  /// Retorna una lista de [PokemonCard].
  /// Lanza una excepción si ocurre un error.
  Future<List<PokemonCard>> getCards({int page = 1});
}
