// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_card_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PokemonCardModel _$PokemonCardModelFromJson(Map<String, dynamic> json) =>
    PokemonCardModel(
      id: json['id'] as String,
      name: json['name'] as String,
      images: PokemonCardImages.fromJson(
        json['images'] as Map<String, dynamic>,
      ),
      hp: json['hp'] as String?,
      supertype: json['supertype'] as String?,
    );

PokemonCardImages _$PokemonCardImagesFromJson(Map<String, dynamic> json) =>
    PokemonCardImages(
      small: json['small'] as String,
      large: json['large'] as String,
    );
