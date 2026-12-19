// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nav_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(effectiveNavTargets)
final effectiveNavTargetsProvider = EffectiveNavTargetsProvider._();

final class EffectiveNavTargetsProvider
    extends
        $FunctionalProvider<List<NavTarget>, List<NavTarget>, List<NavTarget>>
    with $Provider<List<NavTarget>> {
  EffectiveNavTargetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'effectiveNavTargetsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$effectiveNavTargetsHash();

  @$internal
  @override
  $ProviderElement<List<NavTarget>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<NavTarget> create(Ref ref) {
    return effectiveNavTargets(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<NavTarget> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<NavTarget>>(value),
    );
  }
}

String _$effectiveNavTargetsHash() =>
    r'df1ba5978e50f9e23a209818e6da8d840e4a40e8';

@ProviderFor(remainingNavTargets)
final remainingNavTargetsProvider = RemainingNavTargetsProvider._();

final class RemainingNavTargetsProvider
    extends
        $FunctionalProvider<List<NavTarget>, List<NavTarget>, List<NavTarget>>
    with $Provider<List<NavTarget>> {
  RemainingNavTargetsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'remainingNavTargetsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$remainingNavTargetsHash();

  @$internal
  @override
  $ProviderElement<List<NavTarget>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<NavTarget> create(Ref ref) {
    return remainingNavTargets(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<NavTarget> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<NavTarget>>(value),
    );
  }
}

String _$remainingNavTargetsHash() =>
    r'e8b3e1859260e63c1cc7bfe4f3f939a6cb1531db';

@ProviderFor(startupRoute)
final startupRouteProvider = StartupRouteProvider._();

final class StartupRouteProvider
    extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  StartupRouteProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'startupRouteProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$startupRouteHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return startupRoute(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$startupRouteHash() => r'd84495fb07bd1cab99b657859bceb579f07d3f31';

@ProviderFor(ScrollControllersNotifier)
final scrollControllersProvider = ScrollControllersNotifierProvider._();

final class ScrollControllersNotifierProvider
    extends
        $NotifierProvider<
          ScrollControllersNotifier,
          Map<NavTarget, ScrollController>
        > {
  ScrollControllersNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scrollControllersProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scrollControllersNotifierHash();

  @$internal
  @override
  ScrollControllersNotifier create() => ScrollControllersNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Map<NavTarget, ScrollController> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Map<NavTarget, ScrollController>>(
        value,
      ),
    );
  }
}

String _$scrollControllersNotifierHash() =>
    r'570d512db0e89ae0bf2e8acfd48f05a99bfac9af';

abstract class _$ScrollControllersNotifier
    extends $Notifier<Map<NavTarget, ScrollController>> {
  Map<NavTarget, ScrollController> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              Map<NavTarget, ScrollController>,
              Map<NavTarget, ScrollController>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                Map<NavTarget, ScrollController>,
                Map<NavTarget, ScrollController>
              >,
              Map<NavTarget, ScrollController>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
