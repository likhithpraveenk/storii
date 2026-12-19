// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player_theme.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(playerDominantColor)
final playerDominantColorProvider = PlayerDominantColorProvider._();

final class PlayerDominantColorProvider
    extends $FunctionalProvider<Color?, Color?, Color?>
    with $Provider<Color?> {
  PlayerDominantColorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playerDominantColorProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playerDominantColorHash();

  @$internal
  @override
  $ProviderElement<Color?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Color? create(Ref ref) {
    return playerDominantColor(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Color? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Color?>(value),
    );
  }
}

String _$playerDominantColorHash() =>
    r'fd06c9331bb2be1673f19b9be29886147c7b26dc';

@ProviderFor(playerTheme)
final playerThemeProvider = PlayerThemeFamily._();

final class PlayerThemeProvider
    extends $FunctionalProvider<ThemeData?, ThemeData?, ThemeData?>
    with $Provider<ThemeData?> {
  PlayerThemeProvider._({
    required PlayerThemeFamily super.from,
    required Brightness super.argument,
  }) : super(
         retry: null,
         name: r'playerThemeProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$playerThemeHash();

  @override
  String toString() {
    return r'playerThemeProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<ThemeData?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ThemeData? create(Ref ref) {
    final argument = this.argument as Brightness;
    return playerTheme(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ThemeData? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ThemeData?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is PlayerThemeProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$playerThemeHash() => r'646727412e98c6556cb7c13a58ce794f7a311429';

final class PlayerThemeFamily extends $Family
    with $FunctionalFamilyOverride<ThemeData?, Brightness> {
  PlayerThemeFamily._()
    : super(
        retry: null,
        name: r'playerThemeProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PlayerThemeProvider call(Brightness brightness) =>
      PlayerThemeProvider._(argument: brightness, from: this);

  @override
  String toString() => r'playerThemeProvider';
}

@ProviderFor(playerThemeActive)
final playerThemeActiveProvider = PlayerThemeActiveProvider._();

final class PlayerThemeActiveProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  PlayerThemeActiveProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playerThemeActiveProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playerThemeActiveHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return playerThemeActive(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$playerThemeActiveHash() => r'643708905165196c3647713fbe8eee68d1fdb96e';
