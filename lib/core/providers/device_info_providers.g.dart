// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_info_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(androidDeviceInfo)
const androidDeviceInfoProvider = AndroidDeviceInfoProvider._();

final class AndroidDeviceInfoProvider
    extends
        $FunctionalProvider<
          AsyncValue<Option<AndroidDeviceInfo>>,
          Option<AndroidDeviceInfo>,
          FutureOr<Option<AndroidDeviceInfo>>
        >
    with
        $FutureModifier<Option<AndroidDeviceInfo>>,
        $FutureProvider<Option<AndroidDeviceInfo>> {
  const AndroidDeviceInfoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'androidDeviceInfoProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$androidDeviceInfoHash();

  @$internal
  @override
  $FutureProviderElement<Option<AndroidDeviceInfo>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Option<AndroidDeviceInfo>> create(Ref ref) {
    return androidDeviceInfo(ref);
  }
}

String _$androidDeviceInfoHash() => r'52246c6d9e2750022df42ec1d4e96bbfcd61dd42';
