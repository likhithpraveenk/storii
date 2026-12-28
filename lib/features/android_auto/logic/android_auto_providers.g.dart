// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'android_auto_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(androidAutoContentStyle)
final androidAutoContentStyleProvider = AndroidAutoContentStyleProvider._();

final class AndroidAutoContentStyleProvider
    extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  AndroidAutoContentStyleProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'androidAutoContentStyleProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$androidAutoContentStyleHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return androidAutoContentStyle(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$androidAutoContentStyleHash() =>
    r'1c9d2b33c6a768bce1e8c64725132d301eaba68c';

@ProviderFor(androidAutoTopLevelNodes)
final androidAutoTopLevelNodesProvider = AndroidAutoTopLevelNodesProvider._();

final class AndroidAutoTopLevelNodesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<AndroidAutoNode>>,
          List<AndroidAutoNode>,
          FutureOr<List<AndroidAutoNode>>
        >
    with
        $FutureModifier<List<AndroidAutoNode>>,
        $FutureProvider<List<AndroidAutoNode>> {
  AndroidAutoTopLevelNodesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'androidAutoTopLevelNodesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$androidAutoTopLevelNodesHash();

  @$internal
  @override
  $FutureProviderElement<List<AndroidAutoNode>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<AndroidAutoNode>> create(Ref ref) {
    return androidAutoTopLevelNodes(ref);
  }
}

String _$androidAutoTopLevelNodesHash() =>
    r'eaea419ec3b020e3ffed5d36b7fb937f8e27e3be';
