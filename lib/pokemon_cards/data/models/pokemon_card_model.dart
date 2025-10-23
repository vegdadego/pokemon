import 'package:json_annotation/json_annotation.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';

part 'pokemon_card_model.g.dart';

/// {@template pokemon_card_model}
/// Modelo de datos que representa una carta de Pokémon TCG.
/// Se utiliza para deserializar desde JSON y convertir a entidad de dominio.
/// {@endtemplate}
@JsonSerializable(createToJson: false)
class PokemonCardModel {
  /// {@macro pokemon_card_model}
  const PokemonCardModel({
    required this.id,
    required this.name,
    required this.images,
    this.hp,
    this.supertype,
  });

  /// Crea una instancia de [PokemonCardModel] desde un JSON.
  factory PokemonCardModel.fromJson(Map<String, dynamic> json) =>
      _$PokemonCardModelFromJson(json);

  /// Identificador único de la carta.
  final String id;

  /// Nombre del Pokémon.
  final String name;

  /// Objeto que contiene las URLs de las imágenes.
  final PokemonCardImages images;

  /// Puntos de salud del Pokémon (opcional).
  final String? hp;

  /// Supertipo de la carta (ej: Pokémon, Trainer, Energy).
  final String? supertype;

  /// Convierte el modelo a una entidad de dominio [PokemonCard].
  PokemonCard toEntity() {
    return PokemonCard(
      id: id,
      name: name,
      imageUrl: images.small,
      hp: hp,
      supertype: supertype,
    );
  }
}

/// {@template pokemon_card_images}
/// Modelo que representa las imágenes de una carta de Pokémon.
/// {@endtemplate}
@JsonSerializable(createToJson: false)
class PokemonCardImages {
  /// {@macro pokemon_card_images}
  const PokemonCardImages({
    required this.small,
    required this.large,
  });

  /// Crea una instancia de [PokemonCardImages] desde un JSON.
  factory PokemonCardImages.fromJson(Map<String, dynamic> json) =>
      _$PokemonCardImagesFromJson(json);

  /// URL de la imagen pequeña.
  final String small;

  /// URL de la imagen grande.
  final String large;
}
