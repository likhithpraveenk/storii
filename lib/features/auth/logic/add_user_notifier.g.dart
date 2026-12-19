// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_user_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AddUserNotifier)
final addUserProvider = AddUserNotifierProvider._();

final class AddUserNotifierProvider
    extends $NotifierProvider<AddUserNotifier, UserState> {
  AddUserNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addUserProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addUserNotifierHash();

  @$internal
  @override
  AddUserNotifier create() => AddUserNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserState>(value),
    );
  }
}

String _$addUserNotifierHash() => r'3fb2b54ab578792ad75eef087d4c41a1e3cf04be';

abstract class _$AddUserNotifier extends $Notifier<UserState> {
  UserState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<UserState, UserState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<UserState, UserState>,
              UserState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
