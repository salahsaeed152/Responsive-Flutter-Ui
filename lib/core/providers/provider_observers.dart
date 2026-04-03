import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:logging/logging.dart';
import 'package:reckit_flutter_task/core/infrastructure/error/app_exception.dart';

import '../services/logger.dart';

const _riverpodEmoji = '🏞️ ';

final class ProviderLogger extends ProviderObserver {
  ProviderLogger() : _logger = Logger('Riverpod') {
    _logger.level = Level
        .FINER; //Turn off logging for messages whose level is under this level.
    _logger.onRecord.listen(loggerOnDataCallback(prefix: _riverpodEmoji));
  }

  final Logger _logger;

  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    if (value is AsyncError) return;
    if (value.skipProviderLog) return;

    _logger.fine(
      '➕ DidAddProvider: ${context.providerName}\n'
      '=> value: $value',
    );
  }

  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    if (newValue is AsyncError) return;
    if (newValue.skipProviderLog) return;

    _logger.finer(
      '🔄 DidUpdateProvider: ${context.providerName}\n'
      '=> oldValue: $previousValue\n'
      '=> newValue: $newValue',
    );
  }

  @override
  void didDisposeProvider(ProviderObserverContext context) {
    _logger.fine('🗑️ DidDisposeProvider: ${context.providerName}');
  }
}

final class ProviderCrashlytics extends ProviderObserver {
  ProviderCrashlytics() : _logger = Logger('Riverpod-Crashlytics') {
    _logger.level = Level.SEVERE;
    _logger.onRecord.listen(
      loggerOnDataCallback(prefix: _riverpodEmoji, logColor: LogColor.red),
    );
  }

  final Logger _logger;

  //This handles when a `FutureOr` provider emits AsyncError initially.
  @override
  void didAddProvider(ProviderObserverContext context, Object? value) {
    if (value is! AsyncError) return;
    if (value.skipProviderLog) return;

    _logger.severe(
      '🔄 DidAddProvider: ${context.providerName}\n'
      '=> error: ${value.error}\n'
      '=> stackTrace: ${value.stackTrace}',
    );
  }

  //This is temporary until https://github.com/rrousselGit/riverpod/issues/1580 is fixed.
  @override
  void didUpdateProvider(
    ProviderObserverContext context,
    Object? previousValue,
    Object? newValue,
  ) {
    if (newValue is! AsyncError) return;
    if (newValue.skipProviderLog) return;

    _logger.severe(
      '⛔️ ProviderDidUpdate: ${context.providerName}\n'
      '=> oldValue: $previousValue\n'
      '=> error: ${newValue.error}\n'
      '=> stackTrace: ${newValue.stackTrace}',
    );
  }

  @override
  void providerDidFail(
    ProviderObserverContext context,
    Object error,
    StackTrace stackTrace,
  ) {
    if (error.skipProviderLog) return;

    _logger.severe(
      '⛔️ ProviderDidFail: ${context.providerName}\n'
      '=> error: $error\n'
      '=> stackTrace: $stackTrace',
    );
  }
}

extension _ProviderBaseX on ProviderObserverContext {
  String get providerName => (provider.name ?? runtimeType).toString();
}

extension _SkipProviderLogX on Object? {
  bool get skipProviderLog {
    final value = this;
    if (value is! AsyncError) return false;

    final error = value.error;
    return switch (error) {
      final CacheException err when err.type == CacheExceptionType.notFound =>
        true,
      final ServerException err
          when err.type == ServerExceptionType.unauthorized =>
        true,
      _ => false,
    };
  }
}
