part of 'pokemon_card_bloc.dart';

/// {@template pokemon_card_status}
/// Enum que representa el estado de la carga de cartas.
/// {@endtemplate}
enum PokemonCardStatus {
  /// Estado inicial, sin datos cargados.
  initial,

  /// Cargando datos.
  loading,

  /// Datos cargados exitosamente.
  success,

  /// Error al cargar datos.
  failure,
}

/// {@template pokemon_card_state}
/// Estado del BLoC de cartas de Pokémon.
/// {@endtemplate}
final class PokemonCardState extends Equatable {
  /// {@macro pokemon_card_state}
  const PokemonCardState({
    this.status = PokemonCardStatus.initial,
    this.cards = const [],
    this.hasReachedMax = false,
    this.errorMessage,
  });

  /// Estado actual de la carga.
  final PokemonCardStatus status;

  /// Lista de cartas de Pokémon.
  final List<PokemonCard> cards;

  /// Indica si se han cargado todas las cartas disponibles.
  final bool hasReachedMax;

  /// Mensaje de error (si existe).
  final String? errorMessage;

  /// Crea una copia del estado con los valores actualizados.
  PokemonCardState copyWith({
    PokemonCardStatus? status,
    List<PokemonCard>? cards,
    bool? hasReachedMax,
    String? errorMessage,
  }) {
    return PokemonCardState(
      status: status ?? this.status,
      cards: cards ?? this.cards,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, cards, hasReachedMax, errorMessage];
}
