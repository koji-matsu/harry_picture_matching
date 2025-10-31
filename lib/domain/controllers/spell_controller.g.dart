// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spell_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SpellController)
const spellControllerProvider = SpellControllerProvider._();

final class SpellControllerProvider
    extends $AsyncNotifierProvider<SpellController, List<Spell>> {
  const SpellControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'spellControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$spellControllerHash();

  @$internal
  @override
  SpellController create() => SpellController();
}

String _$spellControllerHash() => r'63deff661d4de48730a27a83c4b67e0f1b4664c5';

abstract class _$SpellController extends $AsyncNotifier<List<Spell>> {
  FutureOr<List<Spell>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Spell>>, List<Spell>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Spell>>, List<Spell>>,
              AsyncValue<List<Spell>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
