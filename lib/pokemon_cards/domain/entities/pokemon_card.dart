import 'package:equatable/equatable.dart';

/// {@template pokemon_card}
/// Entidad de dominio que representa una carta de Pokémon TCG.
/// {@endtemplate}
class PokemonCard extends Equatable {
  /// {@macro pokemon_card}
  const PokemonCard({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.hp,
    this.supertype,
  });

  /// Identificador único de la carta.
  final String id;

  /// Nombre del Pokémon.
  final String name;

  /// URL de la imagen de la carta.
  final String imageUrl;

  /// Puntos de salud del Pokémon (opcional).
  final String? hp;

  /// Supertipo de la carta (ej: Pokémon, Trainer, Energy).
  final String? supertype;

  @override
  List<Object?> get props => [id, name, imageUrl, hp, supertype];
}
