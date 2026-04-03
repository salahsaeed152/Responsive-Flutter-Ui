// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(HomeProvider)
const homeProviderProvider = HomeProviderProvider._();

final class HomeProviderProvider
    extends
        $AsyncNotifierProvider<
          HomeProvider,
          Option<ResponseData<List<TripEntity>>>
        > {
  const HomeProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeProviderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeProviderHash();

  @$internal
  @override
  HomeProvider create() => HomeProvider();
}

String _$homeProviderHash() => r'76d617f67676d2718cd22ec48b55df89f7e8c7e8';

abstract class _$HomeProvider
    extends $AsyncNotifier<Option<ResponseData<List<TripEntity>>>> {
  FutureOr<Option<ResponseData<List<TripEntity>>>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<Option<ResponseData<List<TripEntity>>>>,
              Option<ResponseData<List<TripEntity>>>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<Option<ResponseData<List<TripEntity>>>>,
                Option<ResponseData<List<TripEntity>>>
              >,
              AsyncValue<Option<ResponseData<List<TripEntity>>>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
