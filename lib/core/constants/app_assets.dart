/// Typed references to bundled asset paths — no stringly-typed paths at call sites.
abstract final class AppAssets {
  static const String _organs = 'assets/images/organs';

  static const String healthDataJson = 'assets/data/health_data.json';

  /// Optional anatomy artwork for the Phenotype hero. Drop a PNG named
  /// `anatomy.png` into `assets/images/body/` and it is used automatically;
  /// while it is absent the procedural [HumanBodyPainter] is shown instead.
  static const String bodyHero = '$_body/anatomy.png';
  static const String _body = 'assets/images/body';

  static const String heartHero = '$_organs/heart.png';

  /// Small organ icons keyed by the organ `id` used in [health_data.json].
  static const Map<String, String> organIcons = <String, String>{
    'heart': '$_organs/heart_icon.png',
    'lungs': '$_organs/lungs.png',
    'kidneys': '$_organs/kidneys.png',
    'brain': '$_organs/brain.png',
    'bones': '$_organs/bones.png',
    'stomach': '$_organs/stomach.png',
    'intestine': '$_organs/intestine.png',
  };

  /// Large hero art keyed by organ `id`. Falls back to the icon when absent.
  static const Map<String, String> organHeroes = <String, String>{
    'heart': heartHero,
  };

  static String iconFor(String organId) => organIcons[organId] ?? '$_organs/heart_icon.png';
  static String heroFor(String organId) => organHeroes[organId] ?? iconFor(organId);
}

/// Animation durations & curves used across the app, in one place for consistency.
abstract final class Motion {
  static const Duration fast = Duration(milliseconds: 220);
  static const Duration medium = Duration(milliseconds: 420);
  static const Duration slow = Duration(milliseconds: 900);
  static const Duration gaugeSweep = Duration(milliseconds: 1400);
  static const Duration portalSpin = Duration(seconds: 14);
}
