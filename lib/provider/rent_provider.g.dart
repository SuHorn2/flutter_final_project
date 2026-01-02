// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rent_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(rent)
const rentProvider = RentProvider._();

final class RentProvider
    extends $FunctionalProvider<List<Rent>, List<Rent>, List<Rent>>
    with $Provider<List<Rent>> {
  const RentProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'rentProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$rentHash();

  @$internal
  @override
  $ProviderElement<List<Rent>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Rent> create(Ref ref) {
    return rent(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Rent> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Rent>>(value),
    );
  }
}

String _$rentHash() => r'a99b75863362f6dd92bd333106d507c8f3d84d22';

@ProviderFor(userPost)
const userPostProvider = UserPostProvider._();

final class UserPostProvider
    extends $FunctionalProvider<List<Rent>, List<Rent>, List<Rent>>
    with $Provider<List<Rent>> {
  const UserPostProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userPostProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userPostHash();

  @$internal
  @override
  $ProviderElement<List<Rent>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  List<Rent> create(Ref ref) {
    return userPost(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(List<Rent> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<List<Rent>>(value),
    );
  }
}

String _$userPostHash() => r'1f4d6efad78275d416ab36a6f8ef338f5758d87e';
