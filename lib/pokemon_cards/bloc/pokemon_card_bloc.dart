import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';
import 'package:stream_transform/stream_transform.dart';

part 'pokemon_card_event.dart';
part 'pokemon_card_state.dart';

/// Duración del throttle para las peticiones de cartas.
const _throttleDuration = Duration(milliseconds: 100);

/// Transformador de eventos con throttle.
EventTransformer<E> _throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

/// {@template pokemon_card_bloc}
/// BLoC que maneja la obtención paginada de cartas de Pokémon TCG.
/// {@endtemplate}
class PokemonCardBloc extends Bloc<PokemonCardEvent, PokemonCardState> {
  /// {@macro pokemon_card_bloc}
  PokemonCardBloc({
    required PokemonCardRepository repository,
  }) : _repository = repository,
       super(const PokemonCardState()) {
    on<CardsFetched>(
      _onCardsFetched,
      transformer: _throttleDroppable(_throttleDuration),
    );
  }

  final PokemonCardRepository _repository;
  int _currentPage = 1;

  /// Maneja el evento [CardsFetched] para obtener más cartas.
  Future<void> _onCardsFetched(
    CardsFetched event,
    Emitter<PokemonCardState> emit,
  ) async {
    // Si ya se alcanzó el máximo, no hacer nada
    if (state.hasReachedMax) return;

    try {
      // Si es la primera carga
      if (state.status == PokemonCardStatus.initial) {
        emit(state.copyWith(status: PokemonCardStatus.loading));
        final cards = await _repository.getCards(page: _currentPage);
        _currentPage++;
        return emit(
          state.copyWith(
            status: PokemonCardStatus.success,
            cards: cards,
            hasReachedMax: cards.isEmpty,
          ),
        );
      }

      // Cargar más cartas (scroll infinito)
      final cards = await _repository.getCards(page: _currentPage);

      // Si no hay más cartas, marcar como alcanzado el máximo
      if (cards.isEmpty) {
        return emit(state.copyWith(hasReachedMax: true));
      }

      _currentPage++;
      emit(
        state.copyWith(
          status: PokemonCardStatus.success,
          cards: List.of(state.cards)..addAll(cards),
          hasReachedMax: false,
        ),
      );
    } on Exception catch (error) {
      emit(
        state.copyWith(
          status: PokemonCardStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
