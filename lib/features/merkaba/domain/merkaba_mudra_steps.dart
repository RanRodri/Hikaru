import 'merkaba_session.dart';

/// How to form a mudra, in the words supplied for that language.
///
/// Temple Library uses Gyan, Apana, Prana, Dhyana and Anjali.
/// The Merkaba Room uses Gyan, Vayu, Lotus, Akash and Anjali.
/// Both lists are official. The text is copied as given.
String? merkabaMudraHowTo(String languageCode, String id) {
  final table = switch (languageCode) {
    'es' => _es,
    'ru' => _ru,
    _ => _en,
  };
  return table[id];
}

/// How-to for the mudra of a session scene. Empty when that scene has none.
List<String> merkabaSessionMudraSteps(String languageCode, MerkabaScene scene) {
  final id = switch (scene.mudra) {
    'Gyan Mudra' => 'gyan',
    'Vayu Mudra' => 'vayu',
    'Lotus Mudra' => 'lotus',
    'Akash Mudra' => 'akash',
    'Anjali' => 'anjali',
    _ => null,
  };
  if (id == null) return const [];
  final text = merkabaMudraHowTo(languageCode, id);
  if (text == null || text.isEmpty) return const [];
  return [text];
}

const String gyanHowToEn =
    'Touch the tip of the index finger to the tip of the thumb, forming a circle. Keep the other three fingers (middle, ring, and pinky) extended and relaxed.';
const String gyanHowToEs =
    'Junta la yema del dedo índice con la yema del pulgar formando un círculo. Mantén los otros tres dedos (medio, anular y meñique) extendidos y relajados.';
const String gyanHowToRu =
    'Соедините подушечку указательного пальца с подушечкой большого пальца, образуя круг. Остальные три пальца (средний, безымянный и мизинец) держите выпрямленными и расслабленными.';

const String vayuHowToEn =
    'Bend the index finger so its tip touches the base of the thumb. Gently press the thumb over the second phalanx of the index finger. Keep the remaining fingers straight.';
const String vayuHowToEs =
    'Dobla el dedo índice de modo que su yema toque la base del pulgar. Presiona suavemente la segunda falange del índice con el pulgar. Mantén los demás dedos extendidos.';
const String vayuHowToRu =
    'Согните указательный палец так, чтобы его кончик касался основания большого пальца. Слегка прижмите большой палец поверх второй фаланги указательного. Остальные пальцы держите прямыми.';

const String lotusHowToEn =
    'Bring the heels of your palms together at heart level. Touch the tips of your thumbs together and the tips of your pinky fingers together, fanning the index, middle, and ring fingers outward like lotus petals.';
const String lotusHowToEs =
    'Junta la base de las palmas a la altura del pecho. Toca las yemas de los pulgares entre sí y las yemas de los meñiques entre sí, abriendo los dedos índice, medio y anular hacia afuera como los pétalos de una flor.';
const String lotusHowToRu =
    'Соедините основания ладоней на уровне сердца. Соприкоснитесь подушечками больших пальцев и мизинцев, раскрывая указательные, средние и безымянные пальцы наружу, словно лепестки лотоса.';

const String akashHowToEn =
    'Touch the tip of the middle finger to the tip of the thumb. Keep the index, ring, and pinky fingers extended and relaxed.';
const String akashHowToEs =
    'Junta la yema del dedo medio con la yema del pulgar. Mantén los dedos índice, anular y meñique extendidos y relajados.';
const String akashHowToRu =
    'Соедините подушечку среднего пальца с подушечкой большого пальца. Указательный, безымянный пальцы и мизинец держите выпрямленными.';

const String anjaliHowToEn =
    'Press both palms together flat in front of the heart center, with fingers pointing upward and thumbs resting gently against the sternum.';
const String anjaliHowToEs =
    'Une ambas palmas centro con centro a la altura del pecho (chakra Anahata), con los dedos apuntando hacia arriba y apoyando suavemente los pulgares contra el esternón.';
const String anjaliHowToRu =
    'Соедините ладони вместе перед центром груди (сердечной чакрой), пальцы направлены вверх, а большие пальцы слегка касаются грудины.';

const String apanaHowToEn =
    'Touch the tips of the middle and ring fingers to the tip of the thumb. Keep the index and pinky fingers extended.';
const String apanaHowToEs =
    'Junta las yemas de los dedos medio y anular con la yema del pulgar. Mantén los dedos índice y meñique extendidos.';
const String apanaHowToRu =
    'Соедините подушечки среднего и безымянного пальцев с подушечкой большого пальца. Указательный палец и мизинец держите выпрямленными.';

const String pranaHowToEn =
    'Touch the tips of the ring finger and pinky finger to the tip of the thumb. Keep the index and middle fingers straight and extended.';
const String pranaHowToEs =
    'Junta las yemas del dedo anular y del meñique con la yema del pulgar. Mantén los dedos índice y medio extendidos y rectos.';
const String pranaHowToRu =
    'Соедините подушечки безымянного пальца и мизинца с подушечкой большого пальца. Указательный и средний пальцы держите прямыми.';

const String dhyanaHowToEn =
    'Place your right hand resting on top of the left palm (both palms facing up) in your lap. Gently touch the tips of both thumbs together to form a triangle.';
const String dhyanaHowToEs =
    'Coloca la mano derecha descansando sobre la palma de la mano izquierda (ambas mirando hacia arriba) en el regazo. Junta suavemente las yemas de ambos pulgares formando un triángulo.';
const String dhyanaHowToRu =
    'Положите правую руку поверх левой ладони (обе ладони смотрят вверх) на коленях. Слегка соприкоснитесь подушечками больших пальцев, образуя треугольник.';

const Map<String, String> _en = {
  'gyan': gyanHowToEn,
  'vayu': vayuHowToEn,
  'lotus': lotusHowToEn,
  'akash': akashHowToEn,
  'anjali': anjaliHowToEn,
  'apana': apanaHowToEn,
  'prana': pranaHowToEn,
  'dhyana': dhyanaHowToEn,
};

const Map<String, String> _es = {
  'gyan': gyanHowToEs,
  'vayu': vayuHowToEs,
  'lotus': lotusHowToEs,
  'akash': akashHowToEs,
  'anjali': anjaliHowToEs,
  'apana': apanaHowToEs,
  'prana': pranaHowToEs,
  'dhyana': dhyanaHowToEs,
};

const Map<String, String> _ru = {
  'gyan': gyanHowToRu,
  'vayu': vayuHowToRu,
  'lotus': lotusHowToRu,
  'akash': akashHowToRu,
  'anjali': anjaliHowToRu,
  'apana': apanaHowToRu,
  'prana': pranaHowToRu,
  'dhyana': dhyanaHowToRu,
};
