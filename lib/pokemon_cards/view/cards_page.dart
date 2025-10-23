import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/data/repositories/pokemon_card_repository_impl.dart';
import 'package:pokecard_dex/pokemon_cards/view/cards_view.dart';

/// {@template cards_page}
/// Página que provee el BLoC de cartas de Pokémon y muestra la vista.
/// {@endtemplate}
class CardsPage extends StatelessWidget {
  /// {@macro cards_page}
  const CardsPage({super.key});

  /// Ruta de navegación para esta página.
  static const String route = '/cards';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final dio = Dio();
        final repository = PokemonCardRepositoryImpl(dio: dio);
        return PokemonCardBloc(repository: repository)
          ..add(const CardsFetched());
      },
      child: const CardsView(),
    );
  }
}
