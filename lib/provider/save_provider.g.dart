// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaveNotifier)
const saveProvider = SaveNotifierProvider._();

final class SaveNotifierProvider
    extends $NotifierProvider<SaveNotifier, Set<String>> {
  const SaveNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveNotifierHash();

  @$internal
  @override
  SaveNotifier create() => SaveNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$saveNotifierHash() => r'd457915bdba83ba32df020ca9bfcdd1a58feadab';

abstract class _$SaveNotifier extends $Notifier<Set<String>> {
  Set<String> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<Set<String>, Set<String>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<Set<String>, Set<String>>,
              Set<String>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
