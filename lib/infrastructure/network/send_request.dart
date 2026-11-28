import 'dart:async';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:sprinter/domain/entities/entity_result.dart';
import 'package:sprinter/logger.dart';

/// Why a request got no response.
enum RequestError {
  /// No network, the server couldn't be reached, or the request timed out.
  noConnection,

  /// Any other failure, including TLS errors.
  unexpected,
}

/// Sends [request] with a 15 s timeout and maps transport failures to a
/// [RequestError]. Any HTTP status, including errors, is a [Success].
Future<Result<http.Response, RequestError>> sendRequest(
  Future<http.Response> Function() request,
) async {
  try {
    return .success(await request().timeout(const Duration(seconds: 15)));
  } on TlsException catch (e, stackTrace) {
    logger.e('failed to send request', error: e, stackTrace: stackTrace);
    return .failure(.unexpected);
  } on SocketException catch (e) {
    logger.w('request failed: no connection', error: e);
    return .failure(.noConnection);
  } on http.ClientException catch (e) {
    logger.w('request failed: no connection', error: e);
    return .failure(.noConnection);
  } on TimeoutException {
    logger.w('request timed out after 15 s');
    return .failure(.noConnection);
  } catch (e, stackTrace) {
    logger.e('failed to send request', error: e, stackTrace: stackTrace);
    return .failure(.unexpected);
  }
}
