part of 'pokemon_card_bloc.dart';

/// {@template pokemon_card_event}
/// Eventos del BLoC de cartas de Pokémon.
/// {@endtemplate}
sealed class PokemonCardEvent extends Equatable {
  const PokemonCardEvent();

  @override
  List<Object> get props => [];
}

/// {@template cards_fetched}
/// Evento que se dispara cuando se necesita obtener más cartas.
/// {@endtemplate}
final class CardsFetched extends PokemonCardEvent {
  /// {@macro cards_fetched}
  const CardsFetched();
}
