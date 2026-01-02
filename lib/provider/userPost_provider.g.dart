// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'userPost_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(UserpostNotifier)
const userpostProvider = UserpostNotifierProvider._();

final class UserpostNotifierProvider
    extends $NotifierProvider<UserpostNotifier, List<Rent>> {
  const UserpostNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userpostProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userpostNotifierHash();

  @$internal
  @override
  UserpostNotifier create() => UserpostNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Rent> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Rent>>(value),
    );
  }
}

String _$userpostNotifierHash() => r'8c529ca6bc4f2d891d71d34a9fec94cadf8281cb';

abstract class _$UserpostNotifier extends $Notifier<List<Rent>> {
  List<Rent> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<List<Rent>, List<Rent>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<List<Rent>, List<Rent>>,
              List<Rent>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
