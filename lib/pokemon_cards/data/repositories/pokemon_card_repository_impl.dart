import 'package:dio/dio.dart';
import 'package:pokecard_dex/pokemon_cards/data/models/pokemon_card_model.dart';
import 'package:pokecard_dex/pokemon_cards/domain/entities/pokemon_card.dart';
import 'package:pokecard_dex/pokemon_cards/domain/repositories/pokemon_card_repository.dart';

/// {@template pokemon_card_repository_impl}
/// Implementación del repositorio de cartas de Pokémon TCG.
/// Utiliza la API de Pokémon TCG para obtener los datos.
/// {@endtemplate}
class PokemonCardRepositoryImpl implements PokemonCardRepository {
  /// {@macro pokemon_card_repository_impl}
  PokemonCardRepositoryImpl({
    required Dio dio,
  }) : _dio = dio;

  final Dio _dio;

  /// URL base de la API de Pokémon TCG.
  static const String _baseUrl = 'https://api.pokemontcg.io/v2/cards';

  @override
  Future<List<PokemonCard>> getCards({int page = 1}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        _baseUrl,
        queryParameters: {
          'page': page,
          'pageSize': 20,
        },
      );

      if (response.data == null) {
        throw Exception('No se recibieron datos de la API');
      }

      final data = response.data!['data'] as List<dynamic>?;

      if (data == null) {
        return [];
      }

      return data
          .map(
            (json) => PokemonCardModel.fromJson(json as Map<String, dynamic>),
          )
          .map((model) => model.toEntity())
          .toList();
    } on DioException catch (e) {
      throw _handleDioException(e);
    } catch (e) {
      throw Exception('Error inesperado al obtener las cartas: $e');
    }
  }

  /// Maneja las excepciones de Dio y las convierte en mensajes apropiados.
  Exception _handleDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Error de conexión: Tiempo de espera agotado');
      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode;
        return Exception(
          'Error del servidor: ${statusCode ?? "desconocido"}',
        );
      case DioExceptionType.cancel:
        return Exception('Solicitud cancelada');
      case DioExceptionType.connectionError:
        return Exception(
          'Error de conexión: Verifica tu conexión a internet',
        );
      case DioExceptionType.badCertificate:
        return Exception('Error de certificado SSL');
      case DioExceptionType.unknown:
        return Exception('Error desconocido: ${e.message}');
    }
  }
}
