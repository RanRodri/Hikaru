abstract final class AppRoutes {
  static const String splash = '/';
  static const String sanctuary = '/sanctuary';
  static const String discovery = '/discovery';
  static const String ritual = '/ritual';
  static const String store = '/store';
  static const String login = '/login';

  /// Login after Cognito ended the session, with a note explaining why.
  static const String loginSessionExpired = '$login?expired=1';

  /// Login after register found an existing account (confirm or sign in).
  static const String loginAccountExists = '$login?account=1';

  static bool isSessionExpired(Map<String, String> query) =>
      query['expired'] == '1';

  static bool isAccountExists(Map<String, String> query) =>
      query['account'] == '1';
  static const String register = '/register';
  static const String confirmSignUp = '/confirm-sign-up';
  static const String resetPassword = '/reset-password';
  static const String listeningRoom = '/listening-room';
  static const String listeningRoomQuiz = '/listening-room/quiz';
  static const String ritualReady = '/listening-room/ritual-ready';
  static const String mirrorGarden = '/mirror-garden';
  static const String resonanceChamber = '/resonance-chamber';
  static const String crystalResonanceParam = 'crystal';
  static const String crystalResonance =
      '$resonanceChamber/:$crystalResonanceParam';

  static String crystalResonanceFor(String crystal) =>
      '$resonanceChamber/$crystal';

  /// The crystal's Library guide, opened on top of the crystal screen so
  /// Back returns to it.
  static String crystalLibraryFor(String crystal) =>
      '${crystalResonanceFor(crystal)}/library';
  static const String home = '/home';
  static const String fourTemples = '/home/four-temples';
  static const String profile = '/home/profile';
  static const String profileAccount = '$profile/account';
  static const String profilePrivacy = '$profile/privacy';
  static const String journey = '/home/journey';
  static const String library = '/home/library';
  static const String merkaba = '$home/merkaba';
  static const String cycleParam = 'cycle';

  /// Marks a ritual step as part of the full sanctuary cycle.
  static String cycle(String path) => '$path?$cycleParam=1';

  static bool isCycle(Map<String, String> query) => query[cycleParam] == '1';

  /// Screens that belong to a signed-in member. An ended session cannot stay
  /// on any of them.
  static bool requiresSession(String path) {
    return path == home ||
        path.startsWith('$home/') ||
        path == listeningRoom ||
        path.startsWith('$listeningRoom/') ||
        path == mirrorGarden ||
        path == resonanceChamber ||
        path.startsWith('$resonanceChamber/');
  }

  static const String ritualFace = '$home/ritual-face';
  static const String ritualBody = '$home/ritual-body';
  static const String libraryTopicParam = 'topic';
  static const String libraryTopic = '$library/:$libraryTopicParam';

  static String libraryTopicFor(String topic) => '$library/$topic';
}
