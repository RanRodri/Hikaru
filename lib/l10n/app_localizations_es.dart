// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get languageName => 'Español';

  @override
  String get sanctuaryWelcome => 'Bienvenido a';

  @override
  String get sanctuaryTitle => 'SANTUARIO HIKARU';

  @override
  String get sanctuaryTagline =>
      'Donde la belleza se encuentra con la frecuencia.';

  @override
  String get sanctuaryEnter => 'ENTRAR AL SANTUARIO';

  @override
  String get discoveryRoomEyebrow => 'LA SALA DEL DESCUBRIMIENTO';

  @override
  String get discoveryHeadline => 'Tu viaje\ncomienza contigo';

  @override
  String get discoveryStepKnowYouTitle => 'CONOCIÉNDOTE';

  @override
  String get discoveryStepKnowYouBody =>
      'Unos pocos detalles para que tu experiencia Hikaru sea únicamente tuya.';

  @override
  String get discoveryStepSkinTitle => 'EL VIAJE DE TU PIEL';

  @override
  String get discoveryStepSkinBody =>
      'Fotos opcionales para ayudarte a observar tu progreso con el tiempo.';

  @override
  String get discoveryStepPrivacyTitle => 'TU PRIVACIDAD';

  @override
  String get discoveryStepPrivacyBody =>
      'Tu información es tuya. Tu confianza es nuestra prioridad.';

  @override
  String get discoveryStepChoiceTitle => 'SIEMPRE TÚ ELIGES';

  @override
  String get discoveryStepChoiceBody =>
      'Tú decides qué compartir y cómo personalizar tu experiencia.';

  @override
  String get discoveryBegin => 'COMENZAR MI DESCUBRIMIENTO';

  @override
  String get discoveryFooter => 'LA BELLEZA ENCUENTRA LA FRECUENCIA';

  @override
  String get ritualHeadline => 'Tu santuario\nte espera';

  @override
  String get ritualSubtitle =>
      'Descubre un ritual nuevo; donde la belleza, la intención y la longevidad se encuentran.';

  @override
  String get ritualChoosePath => 'ELIGE TU CAMINO';

  @override
  String get ritualPathNoHikaruTitle => 'AÚN NO TENGO\nMI HIKARU';

  @override
  String get ritualPathNoHikaruAction => 'DESCUBRIR HIKARU';

  @override
  String get ritualPathHaveHikaruTitle => 'YA TENGO\nMI HIKARU';

  @override
  String get ritualPathHaveHikaruAction => 'COMENZAR MI RITUAL';

  @override
  String get ritualFooter =>
      'TODO RITUAL COMIENZA CON INTENCIÓN.\nMERECES ESTE MOMENTO.';

  @override
  String get storeTitle => 'TIENDA HIKARU';

  @override
  String get storeClose => 'Cerrar tienda';

  @override
  String get storeLoadError =>
      'No pudimos abrir la tienda. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get storeRetry => 'REINTENTAR';

  @override
  String get authEmailLabel => 'Correo electrónico';

  @override
  String get authEmailHint => 'Ingresa tu correo electrónico';

  @override
  String get authEmailHintExample => 'tu@dominio.com';

  @override
  String get authPasswordLabel => 'Contraseña';

  @override
  String get authPasswordHint => 'Ingresa tu contraseña';

  @override
  String get authErrorEmailRequired => 'Ingresa tu correo electrónico';

  @override
  String get authErrorEmailInvalid => 'Ingresa un correo electrónico válido';

  @override
  String get authErrorPasswordRequired => 'Ingresa tu contraseña';

  @override
  String get authErrorPasswordPolicy =>
      'Usa 8 caracteres con mayúscula, minúscula, número y símbolo';

  @override
  String get authIdentityLabel => 'Correo o usuario';

  @override
  String get authIdentityHint => 'usuario o tu@correo.com';

  @override
  String get authErrorIdentityRequired => 'Ingresa tu usuario o correo';

  @override
  String get registerUsernameLabel => 'Usuario';

  @override
  String get registerUsernameHint => 'No uses tu correo';

  @override
  String get registerErrorUsernameRequired => 'Elige un usuario';

  @override
  String get registerErrorUsernameInvalid =>
      'Usa letras y números, sin que sea un correo';

  @override
  String get confirmSignUpTitle => 'Confirma tu correo';

  @override
  String get confirmSignUpSubtitle => 'Escribe el código que te enviamos.';

  @override
  String get confirmSignUpCodeLabel => 'Código de verificación';

  @override
  String get confirmSignUpCodeHint => '123456';

  @override
  String get confirmSignUpAction => 'CONFIRMAR';

  @override
  String get confirmSignUpErrorCode => 'Ingresa el código';

  @override
  String get confirmSignUpResend => 'REENVIAR CÓDIGO';

  @override
  String confirmSignUpResendIn(String time) {
    return 'Reenviar código en $time';
  }

  @override
  String get confirmSignUpResent => 'Te enviamos un código nuevo.';

  @override
  String get confirmSignUpTooMany =>
      'Demasiados intentos. Espera unos minutos e inténtalo de nuevo.';

  @override
  String get authShowPassword => 'Mostrar contraseña';

  @override
  String get authHidePassword => 'Ocultar contraseña';

  @override
  String get loginTitle => 'Bienvenido a casa';

  @override
  String get loginSubtitle => 'TU CAMINO HACIA UNA PIEL RADIANTE';

  @override
  String get loginForgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get loginSignIn => 'INICIAR SESIÓN';

  @override
  String get loginSessionExpired =>
      'Tu sesión terminó. Vuelve a iniciar sesión para continuar; tu progreso en este teléfono se conserva.';

  @override
  String get loginAccountExists =>
      'Esta cuenta ya existe. Inicia sesión con tu usuario y contraseña. Si aún no confirmaste el correo, te llevaremos al código de verificación.';

  @override
  String get loginOr => 'o';

  @override
  String get loginCreateAccount => 'CREAR CUENTA';

  @override
  String get registerTitle => 'Crea tu\nsantuario';

  @override
  String get registerSubtitle =>
      'Tu camino hacia la belleza, el equilibrio y la longevidad empieza aquí.';

  @override
  String get registerFullNameLabel => 'Nombre completo';

  @override
  String get registerFullNameHint => 'Tu nombre completo';

  @override
  String get registerBirthdayLabel => 'Fecha de nacimiento';

  @override
  String get registerBirthdayHint => 'DD / MM / AAAA';

  @override
  String get registerBirthdayFormat => 'dd / MM / yyyy';

  @override
  String get registerErrorNameRequired => 'Ingresa tu nombre completo';

  @override
  String get registerErrorBirthdayRequired =>
      'Selecciona tu fecha de nacimiento';

  @override
  String get registerContinue => 'COMIENZA TU VIAJE';

  @override
  String get registerHaveAccount => '¿Ya tienes una cuenta? ';

  @override
  String get registerLogIn => 'Inicia sesión';

  @override
  String get resetTitle => 'Restablece tu\ncontraseña';

  @override
  String get resetSubtitle =>
      'Te ayudaremos a recuperar el acceso\na tu santuario.';

  @override
  String get resetNewPasswordLabel => 'Nueva contraseña';

  @override
  String get resetNewPasswordHint => 'Ingresa tu nueva contraseña';

  @override
  String get resetConfirmLabel => 'Confirmar contraseña';

  @override
  String get resetConfirmHint => 'Confirma tu contraseña';

  @override
  String get resetErrorNewPasswordRequired => 'Ingresa tu nueva contraseña';

  @override
  String get resetErrorConfirmRequired => 'Confirma tu contraseña';

  @override
  String get resetErrorMismatch => 'Las contraseñas no coinciden';

  @override
  String get resetButton => 'RESTABLECER CONTRASEÑA';

  @override
  String get resetSendCode => 'ENVIAR CÓDIGO';

  @override
  String get resetResend => 'REENVIAR CÓDIGO';

  @override
  String get resetCodeLabel => 'Código de verificación';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeSent => 'Te enviamos un código a tu correo.';

  @override
  String get resetErrorCode => 'Ingresa el código';

  @override
  String get resetErrorUnconfirmed =>
      'Confirma tu correo antes de restablecer la contraseña. Inicia sesión con tu usuario y la contraseña que elegiste para ingresar el código de verificación.';

  @override
  String get resetRemember => '¿Recuerdas tu contraseña? ';

  @override
  String get resetSignIn => 'Inicia sesión';

  @override
  String get resetNoAccount => '¿No tienes una cuenta? ';

  @override
  String get resetCreateAccount => 'Crear cuenta';

  @override
  String get commonBack => 'ATRÁS';

  @override
  String get commonNext => 'SIGUIENTE';

  @override
  String get radiantFooter => 'TE  ESPERA  UNA  VERSIÓN  MÁS  RADIANTE';

  @override
  String get crystalDisclaimer =>
      'Tu recomendación de cristal es simbólica y no constituye un diagnóstico médico ni un tratamiento con eficacia científica comprobada para afecciones de la piel.';

  @override
  String get listeningRoomTitle => 'La Sala\nde la Escucha';

  @override
  String get listeningRoomTagline => 'UN  ESPACIO  PARA  ESCUCHARTE';

  @override
  String get listeningRoomDescription =>
      'Tómate un momento para conectar contigo.\nComparte tus necesidades e intenciones\npara que podamos ayudarte a crear\nun ritual personalizado para tu piel, cuerpo y energía.';

  @override
  String get listeningRoomBegin => 'COMENZAR';

  @override
  String get listeningRoomFooter => 'ESCUCHA   ·   ALINEA   ·   RECIBE';

  @override
  String get quizHeader => 'LA SALA DE LA ESCUCHA';

  @override
  String get quizTagline => 'UN  ESPACIO  QUE  TE  ESCUCHA';

  @override
  String quizProgressSemantics(int number, int total) {
    return 'Pregunta $number de $total';
  }

  @override
  String get quizSelectOption => 'Selecciona una opción.';

  @override
  String get ritualReadyTitle => 'Tu ritual\nestá listo';

  @override
  String get ritualReadyBody =>
      'Inspirado en tus necesidades e intenciones, tu ritual Hikaru Lift reúne el toque consciente, la energía del cristal y las frecuencias para guiarte hacia la belleza, el equilibrio y la armonía interior.';

  @override
  String get ritualReadyEnter => 'ENTRA A TU RITUAL';

  @override
  String get quizQ1Prompt => '¿Qué te gustaría ver reflejado en el espejo hoy?';

  @override
  String get quizQ1Instruction => 'Selecciona todo lo que resuene contigo';

  @override
  String get quizQ2Prompt => '¿Cómo se siente tu piel hoy?';

  @override
  String get quizQ2Instruction => 'Escucha lo que tu piel te está diciendo';

  @override
  String get quizQ3Prompt => '¿Dónde necesita tu piel un cuidado extra?';

  @override
  String get quizQ4Prompt => '¿Dónde notas más tensión facial?';

  @override
  String get quizQ4Instruction => 'Selecciona la zona que más notas';

  @override
  String get quizQ5Prompt => '¿En qué zona te gustaría enfocarte?';

  @override
  String get quizQ6Prompt => '¿Cómo está respondiendo tu piel hoy?';

  @override
  String get quizQ7Prompt =>
      '¿Cómo te gustaría sentirte al final del ritual de hoy?';

  @override
  String get quizQ8Prompt =>
      '¿Qué intención te gustaría establecer para el ritual de hoy?';

  @override
  String get quizQ9Prompt =>
      '¿Qué te gustaría cultivar durante los próximos 20 días?';

  @override
  String get quizQ10Prompt =>
      '¿Qué tan familiarizada estás con los rituales de esculpido facial?';

  @override
  String get quizOptionQ1ReducePuffiness => 'Reducir la hinchazón';

  @override
  String get quizOptionQ1DefineContours => 'Definir los contornos del rostro';

  @override
  String get quizOptionQ1SmoothFineLines => 'Suavizar las líneas finas';

  @override
  String get quizOptionQ1RestoreGlow => 'Recuperar el brillo y la luminosidad';

  @override
  String get quizOptionQ1DeeplyHydrate => 'Hidratar en profundidad';

  @override
  String get quizOptionQ2ComfortableBalanced => 'Cómoda y equilibrada';

  @override
  String get quizOptionQ2Tight => 'Tirante';

  @override
  String get quizOptionQ2Dry => 'Seca';

  @override
  String get quizOptionQ2Oily => 'Grasa';

  @override
  String get quizOptionQ2Sensitive => 'Sensible';

  @override
  String get quizOptionQ3Morning => 'Por la mañana';

  @override
  String get quizOptionQ3AfterTravel => 'Después de viajar';

  @override
  String get quizOptionQ3LongWorkdays =>
      'Después de largas jornadas de trabajo';

  @override
  String get quizOptionQ3HormonalChanges => 'Durante cambios hormonales';

  @override
  String get quizOptionQ3RestlessNight => 'Después de una noche inquieta';

  @override
  String get quizOptionQ4Jaw => 'Mandíbula';

  @override
  String get quizOptionQ4Cheeks => 'Mejillas';

  @override
  String get quizOptionQ4BetweenEyebrows => 'Entre las cejas';

  @override
  String get quizOptionQ4Forehead => 'Frente';

  @override
  String get quizOptionQ4Neck => 'Cuello';

  @override
  String get quizOptionQ5Jawline => 'Línea de la mandíbula';

  @override
  String get quizOptionQ5Cheekbones => 'Pómulos';

  @override
  String get quizOptionQ5Neck => 'Cuello';

  @override
  String get quizOptionQ5EyeArea => 'Zona de los ojos';

  @override
  String get quizOptionQ5OverallHarmony => 'Armonía facial general';

  @override
  String get quizOptionQ6CalmBalanced => 'En calma y equilibrio';

  @override
  String get quizOptionQ6SlightlySensitive => 'Ligeramente sensible';

  @override
  String get quizOptionQ6RedIrritated => 'Enrojecida o irritada';

  @override
  String get quizOptionQ6ActiveBreakout => 'Con un brote activo';

  @override
  String get quizOptionQ6RecoveringTreatment =>
      'Recuperándose de un tratamiento cosmético';

  @override
  String get quizOptionQ7MoreSculpted => 'Más esculpida';

  @override
  String get quizOptionQ7MoreRadiant => 'Más radiante';

  @override
  String get quizOptionQ7Refreshed => 'Renovada';

  @override
  String get quizOptionQ7DeeplyRelaxed => 'Profundamente relajada';

  @override
  String get quizOptionQ7Grounded => 'Con los pies en la tierra';

  @override
  String get quizOptionQ8Clarity => 'Claridad';

  @override
  String get quizOptionQ8Harmony => 'Armonía';

  @override
  String get quizOptionQ8Grounding => 'Enraizamiento';

  @override
  String get quizOptionQ8Protection => 'Protección';

  @override
  String get quizOptionQ8Vitality => 'Vitalidad';

  @override
  String get quizOptionQ9ClarityRenewal => 'Claridad y renovación';

  @override
  String get quizOptionQ9BalanceHarmony => 'Equilibrio y armonía';

  @override
  String get quizOptionQ9GroundingProtection => 'Enraizamiento y protección';

  @override
  String get quizOptionQ9VitalityConfidence => 'Vitalidad y confianza';

  @override
  String get quizOptionQ10FirstRitual => 'Hoy es mi primer ritual';

  @override
  String get quizOptionQ10ExploredFewTimes => 'Lo he explorado algunas veces';

  @override
  String get quizOptionQ10Routine => 'Es parte de mi rutina habitual';

  @override
  String get commonContinue => 'CONTINUAR';

  @override
  String get commonPlay => 'Reproducir';

  @override
  String get commonPause => 'Pausar';

  @override
  String get commonExit => 'Salir';

  @override
  String get mirrorGardenEyebrow => 'EL JARDÍN DEL ESPEJO';

  @override
  String get mirrorGardenTitle => 'Captura tu comienzo.';

  @override
  String get mirrorGardenSkip => 'OMITIR POR AHORA';

  @override
  String get mirrorGardenUpload => 'SUBIR UNA FOTO';

  @override
  String get mirrorGardenOptional => '(Opcional)';

  @override
  String get mirrorGardenHint =>
      'Toma una foto para crear un registro personal de tu viaje Hikaru de 30 días y observar la evolución de tu piel con el tiempo.\nTu foto es para tu reflexión personal.';

  @override
  String get mirrorTakePhoto => 'TOMAR UNA FOTO';

  @override
  String get mirrorTakePhotoSemantics => 'Tomar una foto';

  @override
  String get mirrorPhotoPreviewSemantics => 'Vista previa de tu foto';

  @override
  String get mirrorPhotoError =>
      'No se pudo abrir la cámara o las fotos. Revisa los permisos e inténtalo de nuevo.';

  @override
  String get mirrorCameraHint => 'DESLIZA HACIA ARRIBA PARA TOMAR LA FOTO';

  @override
  String get mirrorCameraFrame => 'Centra tu rostro';

  @override
  String get mirrorCameraCaptureSemantics => 'Tomar foto';

  @override
  String get mirrorCameraCloseSemantics => 'Cerrar la cámara';

  @override
  String get resonanceChamberTitle => 'LA CÁMARA DE RESONANCIA';

  @override
  String get resonanceRevealTitle => 'TU VIAJE HIKARU';

  @override
  String get resonanceRevealSubtitle => 'HA SIDO REVELADO';

  @override
  String get resonanceMissingCrystal =>
      'Completa el Jardín de la Escucha para recibir tu cristal y tu protocolo personalizado.';

  @override
  String get resonanceYourCrystal => 'TU CRISTAL';

  @override
  String resonanceAssignedCrystalSemantics(String crystal) {
    return 'Cristal asignado $crystal';
  }

  @override
  String get resonanceRecommendedProtocol => 'TU PROTOCOLO RECOMENDADO';

  @override
  String get resonanceProtocolCrystal => 'Cristal';

  @override
  String get resonanceProtocolIntention => 'Intención';

  @override
  String get resonanceProtocolSkinFocus => 'Enfoque de cuidado de la piel';

  @override
  String get resonanceProtocolFacialRitual => 'Ritual facial recomendado';

  @override
  String get resonanceProtocolDuration => 'Duración';

  @override
  String get resonanceProtocolTemple => 'Templo';

  @override
  String get resonanceProtocolHeadline =>
      'Este es tu protocolo\npara los próximos 30 días';

  @override
  String get resonanceCrystalTouchHint => 'Toca el cristal para sentir su luz';

  @override
  String get resonanceDailyRitual => 'Tu ritual diario';

  @override
  String get resonanceStepMerkaba => 'Merkaba';

  @override
  String get resonanceStepMerkabaDetail => '5 min';

  @override
  String get resonanceStepFacial => 'Ritual facial';

  @override
  String get resonanceStepBody => 'Ritual corporal';

  @override
  String get resonanceStepCrystal => 'Cristal y cymatics';

  @override
  String get resonanceStepCrystalDetail => 'Crystal Roller';

  @override
  String get resonanceEnterSanctuary => 'ENTRAR A MI SANTUARIO HIKARU';

  @override
  String get resonanceYourFrequency => 'TU FRECUENCIA';

  @override
  String get resonanceYourCymaticSignature => 'TU FIRMA\nCIMÁTICA';

  @override
  String get resonanceCymaticSignatureSemantics => 'Tu firma cimática';

  @override
  String get resonanceYourRitual => 'TU RITUAL';

  @override
  String get resonanceStepRegulationName => 'Regulación';

  @override
  String get resonanceStepRegulationSubtitle => 'La Sala Merkaba';

  @override
  String get resonanceStepGuaShaName => 'Gua Sha';

  @override
  String get resonanceStepGuaShaSubtitle => 'Masaje físico';

  @override
  String get resonanceStepIntegrationName =>
      'Integración de frecuencia y cimática';

  @override
  String get resonanceStepIntegrationSubtitle => 'Integración final';

  @override
  String get crystalSceneSemanticsDefault => 'Tu cristal en el jardín';

  @override
  String crystalSceneSemantics(String crystal) {
    return 'Cristal $crystal';
  }

  @override
  String get cymaticSemantics => 'Cimática';

  @override
  String get crystalChoose => 'ELEGIR ESTE CRISTAL';

  @override
  String get crystalIsYours => 'TU CRISTAL';

  @override
  String crystalIsYoursSemantics(String crystal) {
    return '$crystal es tu cristal';
  }

  @override
  String crystalChosenSnackbar(String crystal) {
    return '$crystal es ahora tu cristal.';
  }

  @override
  String crystalTextName(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'CUARZO BLANCO',
      'jade': 'JADE',
      'obsidian': 'OBSIDIANA',
      'redJasper': 'JASPE ROJO',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextTemple(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Templo de la Iluminación',
      'jade': 'Templo de la Armonía',
      'obsidian': 'Templo de la Transformación',
      'redJasper': 'Templo de la Vitalidad',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextProtocol(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Protocolo de Iluminación del Cuarzo',
      'jade': 'Protocolo de Armonía del Jade',
      'obsidian': 'Protocolo de Transformación de la Obsidiana',
      'redJasper': 'Protocolo de Vitalidad del Jaspe',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextFrequency(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Frecuencia de Coherencia Celular • 528 Hz',
      'jade': '528 Hz',
      'obsidian': '528 Hz',
      'redJasper': 'Frecuencia de Vitalidad y Flujo Vascular • 639 Hz',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextFrequencyDetail(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Amplificación de energía y coherencia celular',
      'jade': 'Coherencia del corazón, amor y equilibrio',
      'obsidian': 'Transformación, reparación, sanación profunda y protección',
      'redJasper': 'Activa el flujo metabólico y vascular',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextFrequencyTagline(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Coherencia celular • Iluminación • Expansión',
      'jade': 'Coherencia del corazón • Amor • Equilibrio',
      'obsidian': 'Detox profundo • Transformación • Protección',
      'redJasper': 'Flujo metabólico • Vitalidad • Enraizamiento',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextPurpose(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz':
          'Biohacking celular, longevidad, claridad mental y expansión de la conciencia.',
      'jade':
          'Regulación del sistema nervioso, equilibrio emocional, recuperación y calma profunda.',
      'obsidian':
          'Liberación de emociones estancadas (ira, estrés, culpa), protección y desintoxicación.',
      'redJasper':
          'Vitalidad, fuerza física, flujo metabólico y enraizamiento.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextSkinBenefit(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz':
          'Amplifica la energía celular y realza la luminosidad y tu resplandor interior natural.',
      'jade':
          'Calma la irritación y favorece el equilibrio y la salud de la piel.',
      'obsidian':
          'Apoya el esculpido intensivo, el drenaje y la renovación de la piel.',
      'redJasper':
          'Despierta la circulación, la fuerza y la resiliencia de los tejidos faciales y corporales.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextMeridians(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Riñón · Vaso Gobernador',
      'jade': 'Corazón · Pericardio · Pulmón',
      'obsidian': 'Hígado · Vesícula biliar · Corazón',
      'redJasper': 'Bazo · Estómago',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextEnvironment(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz':
          'Un templo cristalino de luz blanca, geometría sagrada y activación del ADN.',
      'jade':
          'Un templo esmeralda rodeado de naturaleza, agua reflectante y corrientes de energía verde.',
      'obsidian':
          'Paisajes volcánicos, templos de cristal negro y fuego sagrado.',
      'redJasper':
          'Elementos de tierra y fuego con corrientes de energía rojo dorado.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextSymbolicTitle(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'La Luz de la Claridad',
      'jade': 'El Jardín de la Armonía',
      'obsidian': 'El Espejo de lo Invisible',
      'redJasper': 'La Tierra de la Vitalidad',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextRevelation(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz':
          'Tus respuestas apuntan hacia la claridad y la renovación. El Cuarzo Blanco te invita a despejar el ruido mental, recibir la iluminación y restaurar tu luminosidad natural.',
      'jade':
          'Tus respuestas sugieren una necesidad de delicadeza y equilibrio. El Jade te invita a suavizarte, volver a la armonía y cuidar tu piel con presencia consciente.',
      'obsidian':
          'Tus respuestas sugieren que este puede ser un momento para una reflexión más profunda. La Obsidiana te invita a mirar más allá de la superficie, escucharte y crear espacio para comprender.',
      'redJasper':
          'Tus respuestas hablan de enraizamiento y fuerza renovada. El Jaspe Rojo te invita a reconectar con tu cuerpo, soltar la pesadez y restaurar la vitalidad.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextBenefitTitle(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'whiteQuartz0': 'Biohacking celular',
      'whiteQuartz1': 'Claridad mental',
      'whiteQuartz2': 'Luminosidad y brillo',
      'whiteQuartz3': 'Alineación energética',
      'whiteQuartz4': 'Ritmo de hábito diario',
      'jade0': 'Regulación del sistema nervioso',
      'jade1': 'Coherencia corazón-mente',
      'jade2': 'Equilibrio linfático',
      'jade3': 'Radiancia natural',
      'jade4': 'Ritmo de hábito diario',
      'obsidian0': 'Liberación emocional',
      'obsidian1': 'Esculpido profundo y detox',
      'obsidian2': 'Renovación celular',
      'obsidian3': 'Protección energética',
      'obsidian4': 'Ritmo de hábito diario',
      'redJasper0': 'Flujo metabólico y vascular',
      'redJasper1': 'Enraizamiento físico',
      'redJasper2': 'Resiliencia de los tejidos',
      'redJasper3': 'Activación de la energía vital',
      'redJasper4': 'Ritmo de hábito diario',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextBenefitDetail(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'whiteQuartz0':
          'Apoya la regeneración y un envejecimiento celular saludable',
      'whiteQuartz1': 'Expande la conciencia y eleva el enfoque',
      'whiteQuartz2': 'Amplifica la energía de la piel y la radiancia interior',
      'whiteQuartz3': 'Armoniza los meridianos del riñón y del vaso gobernador',
      'whiteQuartz4': 'Construye un ritmo de ritual transformador de 30 días',
      'jade0': 'Calma el estrés y restaura el equilibrio interior profundo',
      'jade1': 'Promueve la armonía emocional y la conexión con el corazón',
      'jade2': 'Calma la inflamación y favorece un tono de piel saludable',
      'jade3': 'Realza el brillo natural y el bienestar general de la piel',
      'jade4': 'Profundiza la constancia y la vitalidad a largo plazo',
      'obsidian0': 'Transforma el estrés, la culpa y las emociones estancadas',
      'obsidian1': 'Promueve un intenso drenaje del líquido linfático',
      'obsidian2': 'Libera la energía estancada e invita a la restauración',
      'obsidian3':
          'Protege y armoniza las vías del hígado y la vesícula biliar',
      'obsidian4': 'Ancla una profunda práctica de transformación de 30 días',
      'redJasper0': 'Despierta la circulación y el flujo sanguíneo facial',
      'redJasper1': 'Ancla la energía y restaura la resistencia física',
      'redJasper2': 'Mejora la firmeza de la piel y el tono muscular',
      'redJasper3': 'Estimula los canales de energía del bazo y el estómago',
      'redJasper4': 'Sostiene la fuerza diaria y la resiliencia a largo plazo',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get recIntentionSelfAwareness => 'Autoconciencia y reflexión';

  @override
  String get recIntentionMentalClarity => 'Claridad mental y luminosidad';

  @override
  String get recIntentionCalmComfort =>
      'Calma, confort y cuidado consciente de la piel';

  @override
  String get recIntentionVitality => 'Vitalidad y reconexión con el cuerpo';

  @override
  String get recIntentionInnerIllumination => 'Claridad e iluminación interior';

  @override
  String get recIntentionHarmony => 'Armonía y equilibrio suave';

  @override
  String get recIntentionGrounding => 'Enraizamiento y fuerza interior';

  @override
  String get recSkinFocusSoothing =>
      'Confort calmante y cuidado facial suavizante';

  @override
  String get recSkinFocusHydration => 'Hidratación y cuidado facial delicado';

  @override
  String get recSkinFocusLift =>
      'Efecto lifting, firmeza y apoyo antihinchazón';

  @override
  String get recSkinFocusRadiance => 'Luminosidad y vitalidad renovada';

  @override
  String get recRitualSoothing => 'Protocolo de Confort Calmante';

  @override
  String get recRitualHydration => 'Protocolo de Hidratación';

  @override
  String get recRitualLift => 'Protocolo Lift y Esculpido';

  @override
  String get recRitualRadiance => 'Protocolo de Luminosidad';

  @override
  String recDuration(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutos',
      one: '1 minuto',
    );
    return '$_temp0';
  }

  @override
  String get navHome => 'Inicio';

  @override
  String get navJourney => 'Viaje';

  @override
  String get navLibrary => 'Biblioteca';

  @override
  String get navSettings => 'Ajustes';

  @override
  String get navSanctuary => 'Santuario';

  @override
  String get homeGardenTitle => 'EL JARDÍN DE LA ARMONÍA';

  @override
  String get homeGardenSubtitle => 'Tu viaje comienza en tu interior';

  @override
  String get ritualStepMerkaba => 'Merkaba';

  @override
  String get ritualStepFacial => 'Ritual facial';

  @override
  String get ritualStepBody => 'Ritual corporal';

  @override
  String get ritualStepCrystal => 'Cristal y cymatics';

  @override
  String homeProgressCongrats(int day) {
    return '¡Felicitaciones, llegaste al día $day!';
  }

  @override
  String homeProgressDay(int day, int total) {
    return 'Día $day de $total';
  }

  @override
  String get homeProgressPending => 'Hoy aún te espera:';

  @override
  String homeProgressPendingStepSemantics(String step) {
    return 'Pendiente hoy: $step';
  }

  @override
  String get celebrationStepTitle => '¡Bien hecho!';

  @override
  String celebrationStepBody(String step) {
    return 'Completaste hoy: $step.';
  }

  @override
  String celebrationNextStep(String step) {
    return 'Sigue: $step';
  }

  @override
  String get celebrationDayTitle => '¡Completaste tu ritual de hoy!';

  @override
  String celebrationDayBody(int day, int total) {
    return 'Felicitaciones, completaste el día $day de $total. Tu luz crece un poco más cada día.';
  }

  @override
  String get celebrationContinue => 'CONTINUAR';

  @override
  String get celebrationLibraryEyebrow => 'DE LA BIBLIOTECA';

  @override
  String get celebrationLibraryMerkaba => 'Descubre el significado del Merkaba';

  @override
  String get celebrationLibraryFacial =>
      'Descubre la ciencia detrás de tu ritual facial';

  @override
  String get celebrationLibraryBody =>
      'Descubre cómo funciona tu ritual corporal';

  @override
  String get celebrationLibraryCrystal =>
      'Explora el significado de tu cristal';

  @override
  String get homeProgressDone => 'El ritual de hoy está completo.';

  @override
  String homeProgressStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días seguidos',
      one: '1 día seguido',
    );
    return '$_temp0';
  }

  @override
  String get homeProgressSeeHistory => 'VER HISTORIAL';

  @override
  String get homeThanks1 => 'Gracias por regalarte este momento hoy.';

  @override
  String get homeThanks2 => 'Hoy tu luz creció un poco más. Descansa bien.';

  @override
  String get homeThanks3 =>
      'Cada ritual es un acto de amor propio. Bien hecho.';

  @override
  String get homeThanks4 =>
      'Tu piel y tu energía te lo agradecen. Nos vemos mañana.';

  @override
  String get homeThanks5 => 'La constancia es tu brillo. Sigue brillando.';

  @override
  String get homeThanksWeekOne =>
      'Una semana de rituales. Tu nuevo hábito está echando raíces.';

  @override
  String get homeThanksWeekTwo =>
      'Dos semanas de cuidado. Tu brillo ya se nota.';

  @override
  String get homeThanksWeekThree =>
      'Tres semanas. Este ritual ya es parte de ti.';

  @override
  String get homeThanksCycleComplete =>
      'Completaste tu viaje de 30 días. Gracias por confiar en el proceso.';

  @override
  String homeProgressTodayCount(int count) {
    return '$count/4 HOY';
  }

  @override
  String get homeProgressShortMerkaba => 'Merkaba';

  @override
  String get homeProgressShortFace => 'Facial';

  @override
  String get homeProgressShortBody => 'Cuerpo';

  @override
  String get homeProgressShortCrystal => 'Cristal';

  @override
  String homeProgressCompletedStepSemantics(String step) {
    return 'Completado hoy: $step';
  }

  @override
  String get homeProgressYesterdayComplete => 'Ayer completaste todo el ritual';

  @override
  String homeProgressYesterdayMissing(String steps) {
    return 'Ayer faltó: $steps';
  }

  @override
  String get historyTitle => 'TU HISTORIAL DE RITUALES';

  @override
  String get historySubtitle => 'Toca un día para ver qué completaste.';

  @override
  String get historyLegendComplete => 'Completo';

  @override
  String get historyLegendPartial => 'Parcial';

  @override
  String get historyLegendNone => 'Sin hacer';

  @override
  String historyDayTitle(int day) {
    return 'Día $day';
  }

  @override
  String get historyUpcoming => 'Este día aún no ha llegado.';

  @override
  String get historyStepDone => 'Hecho';

  @override
  String get historyStepPending => 'Pendiente';

  @override
  String historyCompletedDays(int count, int total) {
    return '$count de $total días completos';
  }

  @override
  String get historyNoCycle =>
      'Tu historial aparece cuando haces tu primer ritual.';

  @override
  String get cycleEndTitle => 'Completaste tu\nviaje de 30 días';

  @override
  String cycleEndSummary(int count, int total) {
    return '$count de $total días con tu ritual completo. ¿Cómo quieres continuar?';
  }

  @override
  String get cycleEndRepeatTest => 'REPETIR EL TEST';

  @override
  String get cycleEndChooseCrystal => 'ELEGIR UN NUEVO CRISTAL';

  @override
  String get cycleEndLater => 'Decidir después';

  @override
  String get homeYourCrystal => 'TU CRISTAL';

  @override
  String get homeYourCrystalSemantics => 'Tu cristal';

  @override
  String homeYourCrystalNamedSemantics(String crystal) {
    return 'Tu cristal $crystal';
  }

  @override
  String get homeLibrary => 'BIBLIOTECA';

  @override
  String get homeLibrarySemantics => 'Biblioteca';

  @override
  String get homeRitualBody => 'RITUAL HIKARU\nCUERPO';

  @override
  String get homeRitualBodySemantics => 'Ritual Hikaru Cuerpo';

  @override
  String get homeRitualFace => 'RITUAL HIKARU\nROSTRO';

  @override
  String get homeRitualFaceSemantics => 'Ritual Hikaru Rostro';

  @override
  String get templesTitle => 'LOS CUATRO TEMPLOS';

  @override
  String get templesSubtitle => 'Cuatro caminos. Una transformación.';

  @override
  String get templesChoose => 'ELIGE TU TEMPLO';

  @override
  String get templesRecommended => 'RECOMENDADO';

  @override
  String get templesSelected => 'SELECCIONADO';

  @override
  String get templesSemanticsRecommended => 'recomendado para ti';

  @override
  String get templesSemanticsSelected => 'seleccionado actualmente';

  @override
  String commonDayOfTotal(int day, int total) {
    return 'Día $day de $total';
  }

  @override
  String get journeyTitle => 'VIAJE';

  @override
  String get journeySubtitle => 'Tu evolución de 30 días';

  @override
  String get journeyCaption =>
      'Pequeños rituales diarios. Una transformación profunda.';

  @override
  String get journeyChooseCrystal => 'Elige tu cristal';

  @override
  String journeyActiveCrystalSemantics(String crystal) {
    return 'Tu cristal activo, $crystal';
  }

  @override
  String get journeyActiveCrystalLabel => 'TU CRISTAL ACTIVO';

  @override
  String get journeyChooseTemple => 'Elige tu templo';

  @override
  String get journeyChooseTempleHint =>
      'Selecciona un cristal para comenzar tu resonancia de 30 días.';

  @override
  String get journeyStreakTitle => 'RACHA DIARIA';

  @override
  String get journeyStreakDaysInARow => 'Días seguidos';

  @override
  String get journeyPhotosTitle => 'FOTOS DE PROGRESO';

  @override
  String get journeyPhotosViewAll => 'Ver todo';

  @override
  String get journeyPhotosViewAllSemantics => 'Ver todas las fotos de progreso';

  @override
  String get journeyPhotosSubtitle => 'Mira tu evolución con el tiempo';

  @override
  String journeyPhotoDay(int day) {
    return 'DÍA $day';
  }

  @override
  String get journeyPhotoBefore => 'Antes';

  @override
  String get journeyPhotoCurrent => 'Actual';

  @override
  String journeyPhotoBeforeSemantics(String day) {
    return 'Foto de antes, $day';
  }

  @override
  String journeyPhotoCurrentSemantics(String day) {
    return 'Foto actual, $day';
  }

  @override
  String get journeyPhotoCaptureSemantics => 'Tomar la foto de progreso de hoy';

  @override
  String get journeyPhotosEmpty =>
      'Tus fotos aparecerán aquí a lo largo del ciclo.';

  @override
  String journeyPhotoGallerySemantics(String day) {
    return 'Foto de progreso, $day';
  }

  @override
  String get journeyContinuesTitle => 'TU VIAJE CONTINÚA';

  @override
  String journeyContinuesSemantics(String title) {
    return 'Tu viaje continúa, $title';
  }

  @override
  String get journeyContinuesSubtitle =>
      'Frecuencia · Firma cimática · Ritual diario';

  @override
  String get profileTitle => 'PERFIL DEL SANTUARIO';

  @override
  String get profileSubtitle =>
      'Datos personales, recordatorios de rituales diarios y privacidad de tu progreso';

  @override
  String profileMemberSemantics(String name, int day, int total) {
    return '$name, miembro del santuario, día $day de $total';
  }

  @override
  String profileMemberLabel(int day, int total) {
    return 'MIEMBRO DEL SANTUARIO — DÍA $day DE $total';
  }

  @override
  String get profileAccountEdit => 'EDITAR';

  @override
  String get profileAccountTitle => 'TUS DATOS';

  @override
  String get profileAccountSubtitle => 'Foto y nombre de tu santuario.';

  @override
  String get profileAccountName => 'NOMBRE';

  @override
  String get profileAccountNameHint => 'Tu nombre';

  @override
  String get profileAccountSave => 'GUARDAR';

  @override
  String get profileAccountClose => 'CERRAR';

  @override
  String get profileAccountPhotoSemantics => 'Tu foto de perfil';

  @override
  String get profileRecommendationTitle => 'TU RECOMENDACIÓN HIKARU';

  @override
  String get profileRecommendationFacialRitual => 'Ritual facial';

  @override
  String get profileRemindersTitle => 'ALARMAS Y RECORDATORIOS DE RITUALES';

  @override
  String get profileReminderMorningTitle => 'Ritual sagrado de la mañana';

  @override
  String get profileReminderMorningDetail => 'Meditación y masaje facial';

  @override
  String get profileReminderEveningTitle =>
      'Reflexión y respiración de la noche';

  @override
  String get profileReminderEveningDetail =>
      'Respiración consciente antes de dormir';

  @override
  String get notificationMorningTitle => 'Tu ritual de la mañana te espera';

  @override
  String get notificationMorningBody =>
      'Merkaba, ritual facial y corporal, y tu cristal. Unos minutos solo para ti.';

  @override
  String get notificationEveningTitle => 'Reflexión de la noche';

  @override
  String get notificationEveningBody =>
      'Respira despacio y cierra tu día con calma.';

  @override
  String profileReminderTimeSemantics(String title, String time) {
    return 'Hora de $title, $time. Toca dos veces para cambiarla';
  }

  @override
  String get profileDefaultAvatarSemantics => 'Foto de perfil sin configurar';

  @override
  String profileReminderSemantics(String title) {
    return 'Recordatorio: $title';
  }

  @override
  String get profilePrivacyTitle => 'TUS DATOS, TRATADOS CON REVERENCIA';

  @override
  String get profilePrivacyBody =>
      'Tus fotos faciales y tu información personal permanecen en tu cuenta. Abre Privacidad para revisar qué se conserva.';

  @override
  String get profilePrivacyOpenSemantics => 'Abrir ajustes de privacidad';

  @override
  String get profilePrivacy => 'Privacidad';

  @override
  String get privacyScreenTitle => 'PRIVACIDAD';

  @override
  String get privacyScreenSubtitle => 'Qué conserva Hikaru y por qué.';

  @override
  String get privacyPhotoTitle => 'Tu foto facial';

  @override
  String get privacyPhotoBody =>
      'Se usa para personalizar tu ritual facial y tu foto de perfil. Puedes cambiarla cuando quieras desde tus datos.';

  @override
  String get privacyProfileTitle => 'Tu nombre y perfil';

  @override
  String get privacyProfileBody =>
      'Solo se muestran dentro de tu santuario para saludarte.';

  @override
  String get privacyJourneyTitle => 'Tu viaje';

  @override
  String get privacyJourneyBody =>
      'Tu cristal, protocolo y progreso diario, para que tu ciclo de 30 días esté aquí cuando vuelvas.';

  @override
  String get privacyRemindersTitle => 'Tus recordatorios';

  @override
  String get privacyRemindersBody =>
      'Los horarios se usan solo para avisarte de tus rituales.';

  @override
  String get profileCycleTitle => 'CICLO DE 30 DÍAS';

  @override
  String get profileCycleInProgress => 'Tu viaje está en curso';

  @override
  String get profileCycleComplete => 'Completa tu ciclo';

  @override
  String profileCycleUnlock(int total) {
    return 'El día $total, desbloquearás tu nuevo diagnóstico y recalibrarás tu cristal, tu frecuencia y tu firma cimática.';
  }

  @override
  String get profileCycleEnd => 'FINALIZAR CICLO';

  @override
  String get profileSignOut => 'CERRAR SESIÓN';

  @override
  String get profileSignOutTitle => '¿Cerrar sesión?';

  @override
  String get profileSignOutBody =>
      'Tu progreso está guardado en tu cuenta y estará aquí cuando vuelvas a entrar.';

  @override
  String get profileSignOutCancel => 'QUEDARME';

  @override
  String get profileSignOutConfirm => 'CERRAR SESIÓN';

  @override
  String get profileSignOutError =>
      'No pudimos cerrar tu sesión. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get libraryTitle => 'BIBLIOTECA';

  @override
  String get librarySubtitle => 'Conocimiento sagrado para tu viaje';

  @override
  String get libraryBackSemantics => 'Volver a la biblioteca';

  @override
  String libraryChapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count capítulos',
      one: '1 capítulo',
    );
    return '$_temp0';
  }

  @override
  String libraryReadingTime(int minutes) {
    return '$minutes min de lectura';
  }

  @override
  String get libraryFilterAll => 'TODO';

  @override
  String get libraryFilterAllSemantics => 'Mostrar todos los capítulos';

  @override
  String libraryFilterChapterSemantics(int number, String heading) {
    return 'Ir al capítulo $number, $heading';
  }

  @override
  String libraryChapterLabel(String number) {
    return 'CAPÍTULO $number';
  }

  @override
  String libraryOpenChapterSemantics(int number, String heading) {
    return 'Abrir capítulo $number, $heading';
  }

  @override
  String get libraryNextLabel => 'SIGUIENTE EN LA BIBLIOTECA';

  @override
  String libraryNextSemantics(String label) {
    return 'Siguiente en la biblioteca, $label';
  }

  @override
  String get libraryRead => 'LEER';

  @override
  String get libraryReadMore => 'LEER MÁS';

  @override
  String get libraryReadLess => 'LEER MENOS';

  @override
  String libraryTextCollectionName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'merkaba': 'MERKABA',
      'rituals': 'RITUALES HIKARU',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String libraryTextCollectionDetail(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'merkaba': 'Geometría y Energía',
      'rituals': 'Rostro y Cuerpo',
      'jade': 'Equilibrio\ny Armonía',
      'whiteQuartz': 'Claridad\ny Renovación',
      'redJasper': 'Vitalidad\ny Enraizamiento',
      'obsidian': 'Protección\ny Transformación',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String libraryTextCollectionCategory(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'merkaba': 'GEOMETRÍA SAGRADA',
      'rituals': 'GUÍA DE RITUALES',
      'other': 'GUÍA DE CRISTALES',
    });
    return '$_temp0';
  }

  @override
  String get libraryCrystalHeadingTemple => 'Templo';

  @override
  String get libraryCrystalHeadingPurpose => 'Propósito';

  @override
  String get libraryCrystalHeadingSkin => 'Piel';

  @override
  String get libraryCrystalHeadingMeridians => 'Meridianos';

  @override
  String get libraryCrystalHeadingFrequency => 'Frecuencia';

  @override
  String get libraryCrystalHeadingEnvironment => 'Entorno';

  @override
  String get libraryCrystalHeadingIntention => 'Intención';

  @override
  String libraryCrystalIntention(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Claridad, Expansión, Resplandor',
      'jade': 'Armonía, Amor propio, Renovación',
      'obsidian': 'Protección, Renovación, Transformación',
      'redJasper': 'Vitalidad, Enraizamiento',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get libraryMerkabaHeadingDuration => 'Duración';

  @override
  String get libraryMerkabaHeadingBreath => 'Respiración';

  @override
  String get libraryMerkabaHeadingScenes => 'Escenas';

  @override
  String get libraryMerkabaHeadingCues => 'Señales';

  @override
  String get libraryMerkabaBreath =>
      'Inhala 4 segundos. Sostén 4 segundos. Exhala 6 segundos.\nCada inhalación crea. Cada pausa organiza. Cada exhalación revela.\nLa respiración es el arquitecto invisible. El aire es el medio. La luz es el material. La geometría es el resultado.';

  @override
  String get libraryMerkabaScene1 =>
      '0:00–0:40 El Plano Humano. Una figura de luz con un corazón que late traza la estrella de cinco puntas. Gyan Mudra. Presencia y conciencia.';

  @override
  String get libraryMerkabaScene2 =>
      '0:40–1:30 El Aire Se Vuelve el Vehículo. La estrella se disuelve en cintas de aire que giran en espiral con la respiración. Vayu Mudra. Aire, movimiento y respiración.';

  @override
  String get libraryMerkabaScene3 =>
      '1:30–3:40 La Respiración Construye el Merkaba. Los dos tetraedros entrelazados se dibujan arista por arista alrededor del cuerpo. Lotus Mudra. Recibir y expandirse.';

  @override
  String get libraryMerkabaScene4 =>
      '3:40–4:30 Expansión a Través de la Coherencia. Los triángulos giran en sentidos opuestos y el campo se expande con la coherencia del corazón. Akash Mudra. Amplitud y conciencia.';

  @override
  String get libraryMerkabaScene5 =>
      '4:30–5:00 El Corazón Florece. El Merkaba se ralentiza, sus líneas se suavizan y florecen en el mandala del corazón Anahata. Anjali. Integración y gratitud.';

  @override
  String get libraryMerkabaCues =>
      'Una respiración suave y un círculo de luz dorada marcan la inhalación (4 segundos). La luz se sostiene y brilla en la pausa (4 segundos). El círculo se encoge con suavidad en la exhalación (6 segundos).';

  @override
  String get libraryRitualsHeadingSequence => 'Secuencia';

  @override
  String get libraryRitualsSequence =>
      '01 La Sala Merkaba. Respiración 4·4·6: inhala 4 segundos, sostén 4 segundos, exhala 6 segundos. Mudras.\n02 Experiencia de Masaje Hikaru. Gua Sha facial. El masaje recorre meridianos, drenaje linfático, fascia y los 54 músculos faciales.\n03 Experiencia de Masaje Hikaru. Gua Sha corporal. Temporizador. Presión: Ligera, Moderada, Firme.\n04 Frecuencia y cimática. 528 Hz, Maestro Jorge Alfano. Bloqueada hasta completar la meditación Merkaba y el masaje de Gua Sha.';

  @override
  String libraryTextRitualTab(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'rituals': 'EL RITUAL',
      'gua_sha': 'GUA SHA',
      'meridians': 'MERIDIANOS',
      'lymphatic': 'LINFÁTICO',
      'fascia': 'FASCIA',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get merkabaPlay => 'REPRODUCIR';

  @override
  String get merkabaPause => 'PAUSAR';

  @override
  String get merkabaRepeat => 'REPETIR';

  @override
  String merkabaSceneOf(int number, int total) {
    return 'ESCENA $number DE $total';
  }

  @override
  String get merkabaBreaths => 'RESPIRACIONES';

  @override
  String get merkabaRemaining => 'RESTANTE';

  @override
  String merkabaCycle(int percent) {
    return 'Ciclo $percent%';
  }

  @override
  String merkabaBreathsSemantics(int done, int total, int percent) {
    return '$done de $total respiraciones. Ciclo $percent por ciento';
  }

  @override
  String get merkabaSessionProgress => 'Progreso de la sesión';

  @override
  String merkabaPercentValue(int percent) {
    return '$percent por ciento';
  }

  @override
  String get merkabaSilence => 'Silencio.';

  @override
  String get merkabaWomanSemantics => 'Mujer sentada en meditación';

  @override
  String merkabaTimeRemaining(String time) {
    return 'Quedan $time';
  }

  @override
  String get merkabaSessionLength => 'TIEMPO EN LA SALA';

  @override
  String get merkabaPreparing => 'Preparando la sala';

  @override
  String get merkabaSaving => 'Guardando el progreso de hoy';

  @override
  String get merkabaSaved => 'El Merkaba de hoy quedó guardado';

  @override
  String get merkabaSavedOnDevice => 'Guardado en este dispositivo';

  @override
  String merkabaCycleDay(int day, int total) {
    return 'Día $day de $total';
  }

  @override
  String merkabaDaysPracticed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días de Merkaba',
      one: '1 día de Merkaba',
    );
    return '$_temp0';
  }

  @override
  String get merkabaPhaseInhale => 'Inhala';

  @override
  String get merkabaPhaseHold => 'Sostén';

  @override
  String get merkabaPhaseExhale => 'Exhala';

  @override
  String get merkabaScene1Title => 'El Plano Humano';

  @override
  String get merkabaScene1Purpose => 'Presencia y conciencia';

  @override
  String get merkabaScene2Title => 'El Aire Se Vuelve el Vehículo';

  @override
  String get merkabaScene2Purpose => 'Aire, movimiento y respiración';

  @override
  String get merkabaScene3Title => 'La Respiración Construye el Merkaba';

  @override
  String get merkabaScene3Purpose => 'Recibir y expandirse';

  @override
  String get merkabaScene4Title => 'Expansión a Través de la Coherencia';

  @override
  String get merkabaScene4Purpose => 'Amplitud y conciencia';

  @override
  String get merkabaScene5Title => 'El Corazón Florece';

  @override
  String get merkabaScene5Purpose => 'Integración y gratitud';

  @override
  String get merkabaMudra1Name => 'Gyan Mudra';

  @override
  String get merkabaMudra2Name => 'Vayu Mudra';

  @override
  String get merkabaMudra3Name => 'Lotus Mudra';

  @override
  String get merkabaMudra4Name => 'Akash Mudra';

  @override
  String get merkabaMudra5Name => 'Anjali';

  @override
  String get massageTutorialTemple => 'EL TUTORIAL DEL CRISTAL';

  @override
  String get massageTutorialSubtitle => 'RITUAL HIKARU LIFT · TUTORIAL';

  @override
  String get massageZoneTutorial => 'Tutorial';

  @override
  String get massageInstructionTutorial =>
      'Mira cómo deslizar el cristal antes de iniciar tu frecuencia.';

  @override
  String get massageFaceTemple => 'EL TEMPLO DEL ROSTRO';

  @override
  String get massageBodyTemple => 'EL TEMPLO DEL CUERPO';

  @override
  String get massageFaceSubtitle => 'RITUAL HIKARU LIFT · ROSTRO';

  @override
  String get massageBodySubtitle => 'RITUAL HIKARU LIFT · CUERPO';

  @override
  String get massageVideoPlaySemantics => 'Reproducir video del ritual';

  @override
  String get massageVideoPauseSemantics => 'Pausar video del ritual';

  @override
  String get massageBackSemantics => 'Atrás';

  @override
  String get massageSound => 'Sonido';

  @override
  String get massageMoreOptions => 'Más opciones';

  @override
  String get massageRitualSheet => 'Panel del ritual';

  @override
  String get massageBreathe => 'RESPIRA';

  @override
  String get massageDuration => 'DURACIÓN';

  @override
  String get massageInhale => 'INHALA';

  @override
  String get massageExhale => 'EXHALA';

  @override
  String get massagePreviousZone => 'Zona anterior';

  @override
  String get massageNextZone => 'Zona siguiente';

  @override
  String get massageRestart => 'REINICIAR';

  @override
  String get massageRestartSemantics => 'Reiniciar ritual';

  @override
  String get massageSessionLength => 'DURACIÓN DE LA SESIÓN';

  @override
  String massageMinutesChip(int minutes) {
    return '$minutes MIN';
  }

  @override
  String get ritualVideoPlaceholder => 'VIDEO DEL RITUAL';

  @override
  String get ritualVideoSemantics => 'Video del ritual';

  @override
  String get massageZoneJawline => 'Mandíbula';

  @override
  String get massageZoneNeck => 'Cuello';

  @override
  String get massageZoneCheeks => 'Mejillas';

  @override
  String get massageZoneNasolabial => 'Nasolabial';

  @override
  String get massageZoneForehead => 'Frente';

  @override
  String get massageZoneBody => 'Cuerpo';

  @override
  String get massageZoneLegs => 'Piernas';

  @override
  String get massageZoneAbdomen => 'Abdomen';

  @override
  String get massageZoneChest => 'Pecho';

  @override
  String get massageInstructionJawline =>
      'Coloca Hikaru bajo la oreja y deslízalo hacia arriba a lo largo de la mandíbula.';

  @override
  String get massageInstructionNeck =>
      'Desliza Hikaru por los lados del cuello, desde la mandíbula hasta la clavícula.';

  @override
  String get massageInstructionCheeks =>
      'Barre con Hikaru desde un lado de la nariz hacia afuera, sobre los pómulos.';

  @override
  String get massageInstructionNasolabial =>
      'Desliza Hikaru desde la comisura de la boca hacia arriba, en dirección a la sien.';

  @override
  String get massageInstructionForehead =>
      'Desliza Hikaru desde las cejas hacia arriba hasta la línea del cabello y luego hacia las sienes.';

  @override
  String get massageInstructionBody =>
      'Barre con Hikaru hacia arriba por los brazos y las caderas, un lado a la vez.';

  @override
  String get massageInstructionLegs =>
      'Desliza Hikaru hacia arriba desde los tobillos hacia las rodillas y los muslos.';

  @override
  String get massageInstructionAbdomen =>
      'Traza círculos lentos en sentido horario alrededor del ombligo.';

  @override
  String get massageInstructionChest =>
      'Desliza Hikaru desde el esternón hacia afuera, en dirección a las axilas.';

  @override
  String get authFaceIdSemantics => 'Iniciar sesión con Face ID';

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'Huella';

  @override
  String biometricOfferTitle(String method) {
    return 'Activa $method';
  }

  @override
  String biometricOfferBody(String method) {
    return 'Abre Hikaru la próxima vez con $method. La contraseña se queda en este teléfono.';
  }

  @override
  String biometricOfferAccept(String method) {
    return 'Activar $method';
  }

  @override
  String get biometricOfferDecline => 'AHORA NO';

  @override
  String get biometricSignInReason => 'Confirma para entrar a Hikaru';

  @override
  String biometricEnableReason(String method) {
    return 'Confirma para activar $method';
  }

  @override
  String get profileLanguageCardTitle => 'IDIOMA';

  @override
  String get profileLanguageCardSubtitle => 'Elige el idioma de la aplicación.';

  @override
  String get languageMenuTooltip => 'Cambiar idioma';

  @override
  String get headphonesDialogSemanticsLabel => 'Auriculares recomendados';

  @override
  String get headphonesDialogEyebrow => 'DESPIERTA TUS SENTIDOS';

  @override
  String get headphonesDialogBody =>
      'Ponte tus audífonos y deja que la frecuencia te envuelva.';

  @override
  String get headphonesDialogReady => 'ACTIVAR MI FRECUENCIA';

  @override
  String get headphonesDialogContinueWithout => 'CONTINUAR SIN AUDÍFONOS';

  @override
  String get crystalTutorialButton => 'VIDEO TUTORIAL';

  @override
  String get crystalStartFrequencyButton => 'INICIA TU FRECUENCIA';

  @override
  String get crystalYourCrystalLibraryButton => 'TU CRISTAL';

  @override
  String get crystalTutorialPendingNote => 'El video tutorial llegará pronto';

  @override
  String get crystalTutorialReadyTitle =>
      'Tu ritual de cristal está listo. Ahora entra en la frecuencia.';

  @override
  String get crystalContinueToResonance => 'CONTINUAR A LA RESONANCIA';

  @override
  String get crystalTutorialReminderBody =>
      '¿Ya viste el video tutorial? Te muestra cómo usar tu roller durante la resonancia.';

  @override
  String get crystalWatchTutorial => 'VER TUTORIAL';

  @override
  String get tutorialPause => 'Pausar';

  @override
  String get tutorialResume => 'Reanudar';

  @override
  String get tutorialReplay => 'Repetir';

  @override
  String get tutorialClose => 'Cerrar';

  @override
  String get cymaticRewind => 'Atrás 10 segundos';

  @override
  String get cymaticProgress => 'Progreso de la frecuencia';

  @override
  String cymaticProgressValue(String elapsed, String total) {
    return '$elapsed de $total';
  }

  @override
  String get cymaticStop => 'Detener';

  @override
  String get resonanceReturnTitle => 'REGRESA A LA COHERENCIA';

  @override
  String get resonanceReturnSubtitle => 'Lleva contigo este momento de armonía';

  @override
  String get resonanceCompleteRitual => 'COMPLETAR MI RITUAL';

  @override
  String get resonanceExploreMeaning =>
      'Explora el significado de los cristales';

  @override
  String get templesChangeTitle => '¿Cambiar tu cristal?';

  @override
  String templesChangeBody(String from, String to) {
    return 'Tu ritual pasará de $from a $to.';
  }

  @override
  String get templesChangeConfirm => 'CAMBIAR CRISTAL';

  @override
  String templesChangeCancel(String current) {
    return 'Mantener $current';
  }

  @override
  String get resonanceExploreAnotherTemple => 'EXPLORAR OTRO TEMPLO';

  @override
  String get libraryCrystalHeadingWhyRecommended =>
      'Por qué te recomendamos este cristal';

  @override
  String get resonanceDiscoverInLibraryLink =>
      'Descubre este cristal en la Biblioteca';

  @override
  String crystalTrackDurationSemantics(String duration) {
    return 'Duración de la pista $duration';
  }
}
