import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/bloc/pokemon_card_bloc.dart';
import 'package:pokecard_dex/pokemon_cards/widgets/widgets.dart';

/// {@template cards_view}
/// Vista que muestra una lista infinita de cartas de Pokémon TCG.
/// {@endtemplate}
class CardsView extends StatefulWidget {
  /// {@macro cards_view}
  const CardsView({super.key});

  @override
  State<CardsView> createState() => _CardsViewState();
}

class _CardsViewState extends State<CardsView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  /// Detecta cuando el usuario llega al final del scroll
  /// y dispara el evento para cargar más cartas.
  void _onScroll() {
    if (_isBottom) {
      context.read<PokemonCardBloc>().add(const CardsFetched());
    }
  }

  /// Verifica si el scroll ha llegado al final.
  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pokémon TCG'),
        centerTitle: true,
      ),
      body: BlocBuilder<PokemonCardBloc, PokemonCardState>(
        builder: (context, state) {
          switch (state.status) {
            case PokemonCardStatus.initial:
              return const Center(
                child: CircularProgressIndicator(),
              );
            case PokemonCardStatus.loading:
              return const Center(
                child: CircularProgressIndicator(),
              );
            case PokemonCardStatus.failure:
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 64,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Error al cargar las cartas',
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        state.errorMessage ?? 'Error desconocido',
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<PokemonCardBloc>().add(
                            const CardsFetched(),
                          );
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reintentar'),
                      ),
                    ],
                  ),
                ),
              );
            case PokemonCardStatus.success:
              if (state.cards.isEmpty) {
                return const Center(
                  child: Text('No se encontraron cartas'),
                );
              }
              return ListView.builder(
                controller: _scrollController,
                itemCount: state.hasReachedMax
                    ? state.cards.length
                    : state.cards.length + 1,
                itemBuilder: (context, index) {
                  if (index >= state.cards.length) {
                    return const BottomLoader();
                  }
                  final card = state.cards[index];
                  return CardListItem(card: card);
                },
              );
          }
        },
      ),
    );
  }
}
