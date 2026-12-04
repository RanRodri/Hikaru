import '../../../l10n/app_localizations.dart';
import '../domain/merkaba_session.dart';

/// Localized copy for the Merkaba meditation.
///
/// The domain keeps the English scene text as a reference and as the key for
/// artwork (see [MerkabaScene.mudraAsset]). The on-screen mudra title uses
/// the name already written in each locale's scene copy.
extension MerkabaTexts on AppLocalizations {
  String merkabaPhaseLabel(BreathPhase phase) => switch (phase) {
    BreathPhase.inhale => merkabaPhaseInhale,
    BreathPhase.hold => merkabaPhaseHold,
    BreathPhase.exhale => merkabaPhaseExhale,
  };

  String merkabaMudraName(MerkabaScene scene) =>
      switch (merkabaScenes.indexOf(scene)) {
        0 => merkabaMudra1Name,
        1 => merkabaMudra2Name,
        2 => merkabaMudra3Name,
        3 => merkabaMudra4Name,
        4 => merkabaMudra5Name,
        _ => scene.mudra,
      };

  String merkabaSceneTitle(MerkabaScene scene) =>
      switch (merkabaScenes.indexOf(scene)) {
        0 => merkabaScene1Title,
        1 => merkabaScene2Title,
        2 => merkabaScene3Title,
        3 => merkabaScene4Title,
        4 => merkabaScene5Title,
        _ => scene.title,
      };

  String merkabaScenePurpose(MerkabaScene scene) =>
      switch (merkabaScenes.indexOf(scene)) {
        0 => merkabaScene1Purpose,
        1 => merkabaScene2Purpose,
        2 => merkabaScene3Purpose,
        3 => merkabaScene4Purpose,
        4 => merkabaScene5Purpose,
        _ => scene.mudraPurpose,
      };
}
