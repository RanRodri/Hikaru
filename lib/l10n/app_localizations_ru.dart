// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get languageName => 'Русский';

  @override
  String get sanctuaryWelcome => 'Добро пожаловать в';

  @override
  String get sanctuaryTitle => 'HIKARU SANCTUARY';

  @override
  String get sanctuaryTagline => 'Где красота встречается с частотой.';

  @override
  String get sanctuaryEnter => 'ВОЙТИ В СВЯТИЛИЩЕ';

  @override
  String get discoveryRoomEyebrow => 'КОМНАТА ОТКРЫТИЙ';

  @override
  String get discoveryHeadline => 'Ваше путешествие\nначинается с вас';

  @override
  String get discoveryStepKnowYouTitle => 'ЗНАКОМСТВО С ВАМИ';

  @override
  String get discoveryStepKnowYouBody =>
      'Несколько деталей, чтобы сделать ваш опыт с Hikaru по-настоящему личным.';

  @override
  String get discoveryStepSkinTitle => 'ПУТЬ ВАШЕЙ КОЖИ';

  @override
  String get discoveryStepSkinBody =>
      'Необязательные фото, чтобы вы могли наблюдать свой прогресс со временем.';

  @override
  String get discoveryStepPrivacyTitle => 'ВАША КОНФИДЕНЦИАЛЬНОСТЬ';

  @override
  String get discoveryStepPrivacyBody =>
      'Ваши данные принадлежат вам. Ваше доверие — наш главный приоритет.';

  @override
  String get discoveryStepChoiceTitle => 'ВСЕГДА ВАШ ВЫБОР';

  @override
  String get discoveryStepChoiceBody =>
      'Вы сами решаете, чем делиться и как персонализировать свой опыт.';

  @override
  String get discoveryBegin => 'НАЧАТЬ ОТКРЫТИЕ';

  @override
  String get discoveryFooter => 'КРАСОТА ВСТРЕЧАЕТ ЧАСТОТУ';

  @override
  String get ritualHeadline => 'Ваше святилище\nждёт вас';

  @override
  String get ritualSubtitle =>
      'Откройте новый ритуал, где красота, намерение и долголетие объединяются.';

  @override
  String get ritualChoosePath => 'ВЫБЕРИТЕ СВОЙ ПУТЬ';

  @override
  String get ritualPathNoHikaruTitle => 'У МЕНЯ ЕЩЁ НЕТ\nМОЕГО HIKARU';

  @override
  String get ritualPathNoHikaruAction => 'УЗНАТЬ О HIKARU';

  @override
  String get ritualPathHaveHikaruTitle => 'МОЙ HIKARU\nУЖЕ У МЕНЯ';

  @override
  String get ritualPathHaveHikaruAction => 'НАЧАТЬ МОЙ РИТУАЛ';

  @override
  String get ritualFooter =>
      'КАЖДЫЙ РИТУАЛ НАЧИНАЕТСЯ С НАМЕРЕНИЯ.\nВЫ ДОСТОЙНЫ ЭТОГО МОМЕНТА.';

  @override
  String get storeTitle => 'МАГАЗИН HIKARU';

  @override
  String get storeClose => 'Закрыть магазин';

  @override
  String get storeLoadError =>
      'Не удалось подключиться к магазину. Проверьте соединение и попробуйте снова.';

  @override
  String get storeRetry => 'ПОВТОРИТЬ';

  @override
  String get authEmailLabel => 'Эл. почта';

  @override
  String get authEmailHint => 'Введите свою почту';

  @override
  String get authEmailHintExample => 'you@domain.com';

  @override
  String get authPasswordLabel => 'Пароль';

  @override
  String get authPasswordHint => 'Введите пароль';

  @override
  String get authErrorEmailRequired => 'Введите свою почту';

  @override
  String get authErrorEmailInvalid => 'Введите корректный адрес почты';

  @override
  String get authErrorPasswordRequired => 'Введите пароль';

  @override
  String get authErrorPasswordPolicy =>
      'Используйте 8 символов: заглавную и строчную буквы, цифру и символ';

  @override
  String get authIdentityLabel => 'Почта или имя пользователя';

  @override
  String get authIdentityHint => 'имя пользователя или you@domain.com';

  @override
  String get authErrorIdentityRequired => 'Введите почту или имя пользователя';

  @override
  String get registerUsernameLabel => 'Имя пользователя';

  @override
  String get registerUsernameHint => 'Не ваша почта';

  @override
  String get registerErrorUsernameRequired => 'Выберите имя пользователя';

  @override
  String get registerErrorUsernameInvalid =>
      'Используйте буквы и цифры, а не адрес почты';

  @override
  String get confirmSignUpTitle => 'Подтвердите почту';

  @override
  String get confirmSignUpSubtitle => 'Введите код, который мы вам отправили.';

  @override
  String get confirmSignUpCodeLabel => 'Код подтверждения';

  @override
  String get confirmSignUpCodeHint => '123456';

  @override
  String get confirmSignUpAction => 'ПОДТВЕРДИТЬ';

  @override
  String get confirmSignUpErrorCode => 'Введите код';

  @override
  String get confirmSignUpResend => 'ОТПРАВИТЬ КОД СНОВА';

  @override
  String confirmSignUpResendIn(String time) {
    return 'Отправить код снова через $time';
  }

  @override
  String get confirmSignUpResent => 'Мы отправили вам новый код.';

  @override
  String get confirmSignUpTooMany =>
      'Слишком много попыток. Подождите несколько минут и попробуйте снова.';

  @override
  String get authShowPassword => 'Показать пароль';

  @override
  String get authHidePassword => 'Скрыть пароль';

  @override
  String get loginTitle => 'Добро пожаловать домой';

  @override
  String get loginSubtitle => 'ВАШ ПУТЬ К СИЯЮЩЕЙ КОЖЕ';

  @override
  String get loginForgotPassword => 'Забыли пароль?';

  @override
  String get loginSignIn => 'ВОЙТИ';

  @override
  String get loginSessionExpired =>
      'Ваш сеанс завершён. Войдите снова, чтобы продолжить; ваш прогресс на этом телефоне сохранён.';

  @override
  String get loginAccountExists =>
      'Такой аккаунт уже существует. Войдите, используя имя пользователя и пароль. Если вы ещё не подтвердили почту, мы перенаправим вас к вводу кода подтверждения.';

  @override
  String get loginOr => 'или';

  @override
  String get loginCreateAccount => 'СОЗДАТЬ АККАУНТ';

  @override
  String get registerTitle => 'Создайте своё\nсвятилище';

  @override
  String get registerSubtitle =>
      'Здесь начинается ваш путь к красоте, балансу и долголетию.';

  @override
  String get registerFullNameLabel => 'Полное имя';

  @override
  String get registerFullNameHint => 'Ваше полное имя';

  @override
  String get registerBirthdayLabel => 'Дата рождения';

  @override
  String get registerBirthdayHint => 'ДД / ММ / ГГГГ';

  @override
  String get registerBirthdayFormat => 'dd / MM / yyyy';

  @override
  String get registerErrorNameRequired => 'Введите своё полное имя';

  @override
  String get registerErrorBirthdayRequired => 'Выберите дату рождения';

  @override
  String get registerContinue => 'НАЧАТЬ ПУТЬ';

  @override
  String get registerHaveAccount => 'Уже есть аккаунт? ';

  @override
  String get registerLogIn => 'Войти';

  @override
  String get resetTitle => 'Сброс\nпароля';

  @override
  String get resetSubtitle =>
      'Мы поможем вам вернуть доступ\nк вашему святилищу.';

  @override
  String get resetNewPasswordLabel => 'Новый пароль';

  @override
  String get resetNewPasswordHint => 'Введите новый пароль';

  @override
  String get resetConfirmLabel => 'Подтвердите пароль';

  @override
  String get resetConfirmHint => 'Повторите пароль';

  @override
  String get resetErrorNewPasswordRequired => 'Введите новый пароль';

  @override
  String get resetErrorConfirmRequired => 'Повторите пароль';

  @override
  String get resetErrorMismatch => 'Пароли не совпадают';

  @override
  String get resetButton => 'СБРОСИТЬ ПАРОЛЬ';

  @override
  String get resetSendCode => 'ОТПРАВИТЬ КОД';

  @override
  String get resetResend => 'ОТПРАВИТЬ КОД СНОВА';

  @override
  String get resetCodeLabel => 'Код подтверждения';

  @override
  String get resetCodeHint => '123456';

  @override
  String get resetCodeSent => 'Мы отправили код на вашу почту.';

  @override
  String get resetErrorCode => 'Введите код';

  @override
  String get resetErrorUnconfirmed =>
      'Подтвердите почту, прежде чем сбрасывать пароль. Войдите, используя имя пользователя и выбранный вами пароль, чтобы ввести код подтверждения.';

  @override
  String get resetRemember => 'Вспомнили пароль? ';

  @override
  String get resetSignIn => 'Войти';

  @override
  String get resetNoAccount => 'Нет аккаунта? ';

  @override
  String get resetCreateAccount => 'Создать аккаунт';

  @override
  String get commonBack => 'НАЗАД';

  @override
  String get commonNext => 'ДАЛЕЕ';

  @override
  String get radiantFooter => 'БОЛЕЕ  СИЯЮЩАЯ  ВЫ  ЖДЁТ  ВАС';

  @override
  String get crystalDisclaimer =>
      'Рекомендация кристалла носит символический характер и не является медицинским диагнозом или научно доказанным способом лечения заболеваний кожи.';

  @override
  String get listeningRoomTitle => 'Комната\nслушания';

  @override
  String get listeningRoomTagline => 'ПРОСТРАНСТВО  ДЛЯ  ВНУТРЕННЕГО  СЛУШАНИЯ';

  @override
  String get listeningRoomDescription =>
      'Уделите минуту, чтобы соединиться с собой.\nРасскажите о своих потребностях и намерениях,\nчтобы мы помогли создать персональный ритуал\nдля вашей кожи, тела и энергии.';

  @override
  String get listeningRoomBegin => 'НАЧАТЬ';

  @override
  String get listeningRoomFooter =>
      'СЛУШАЙТЕ   ·   ГАРМОНИЗИРУЙТЕСЬ   ·   ПРИНИМАЙТЕ';

  @override
  String get quizHeader => 'КОМНАТА СЛУШАНИЯ';

  @override
  String get quizTagline => 'ПРОСТРАНСТВО,  ГДЕ  ВАС  УСЛЫШАТ';

  @override
  String quizProgressSemantics(int number, int total) {
    return 'Вопрос $number из $total';
  }

  @override
  String get quizSelectOption => 'Выберите вариант.';

  @override
  String get ritualReadyTitle => 'Ваш\nритуал готов';

  @override
  String get ritualReadyBody =>
      'Вдохновлённый вашими уникальными потребностями и намерениями, ваш ритуал Hikaru Lift объединяет осознанное прикосновение, энергию кристаллов и частоты, чтобы вести вас к красоте, балансу и внутренней гармонии.';

  @override
  String get ritualReadyEnter => 'ВОЙТИ В СВОЙ РИТУАЛ';

  @override
  String get quizQ1Prompt => 'Что вы хотели бы увидеть сегодня в зеркале?';

  @override
  String get quizQ1Instruction => 'Выберите всё, что вам откликается';

  @override
  String get quizQ2Prompt => 'Как сегодня ощущается ваша кожа?';

  @override
  String get quizQ2Instruction => 'Прислушайтесь к тому, что говорит ваша кожа';

  @override
  String get quizQ3Prompt => 'Где вашей коже нужен дополнительный уход?';

  @override
  String get quizQ4Prompt => 'Где вы чувствуете наибольшее напряжение в лице?';

  @override
  String get quizQ4Instruction =>
      'Выберите область, которую чувствуете сильнее всего';

  @override
  String get quizQ5Prompt => 'На какой области вы хотели бы сосредоточиться?';

  @override
  String get quizQ6Prompt => 'Как сегодня реагирует ваша кожа?';

  @override
  String get quizQ7Prompt =>
      'Что вы хотите чувствовать в конце сегодняшнего ритуала?';

  @override
  String get quizQ8Prompt =>
      'Какое намерение вы хотите задать для сегодняшнего ритуала?';

  @override
  String get quizQ9Prompt => 'Что вы хотели бы взрастить в ближайшие 20 дней?';

  @override
  String get quizQ10Prompt =>
      'Насколько вы знакомы с ритуалами скульптурирования лица?';

  @override
  String get quizOptionQ1ReducePuffiness => 'Уменьшить отёчность';

  @override
  String get quizOptionQ1DefineContours => 'Подчеркнуть контуры лица';

  @override
  String get quizOptionQ1SmoothFineLines => 'Разгладить мелкие морщинки';

  @override
  String get quizOptionQ1RestoreGlow => 'Вернуть сияние';

  @override
  String get quizOptionQ1DeeplyHydrate => 'Глубоко увлажнить';

  @override
  String get quizOptionQ2ComfortableBalanced => 'Комфортная и сбалансированная';

  @override
  String get quizOptionQ2Tight => 'Стянутая';

  @override
  String get quizOptionQ2Dry => 'Сухая';

  @override
  String get quizOptionQ2Oily => 'Жирная';

  @override
  String get quizOptionQ2Sensitive => 'Чувствительная';

  @override
  String get quizOptionQ3Morning => 'По утрам';

  @override
  String get quizOptionQ3AfterTravel => 'После поездок';

  @override
  String get quizOptionQ3LongWorkdays => 'После долгих рабочих дней';

  @override
  String get quizOptionQ3HormonalChanges => 'При гормональных изменениях';

  @override
  String get quizOptionQ3RestlessNight => 'После беспокойной ночи';

  @override
  String get quizOptionQ4Jaw => 'Челюсть';

  @override
  String get quizOptionQ4Cheeks => 'Щёки';

  @override
  String get quizOptionQ4BetweenEyebrows => 'Между бровями';

  @override
  String get quizOptionQ4Forehead => 'Лоб';

  @override
  String get quizOptionQ4Neck => 'Шея';

  @override
  String get quizOptionQ5Jawline => 'Линия челюсти';

  @override
  String get quizOptionQ5Cheekbones => 'Скулы';

  @override
  String get quizOptionQ5Neck => 'Шея';

  @override
  String get quizOptionQ5EyeArea => 'Область вокруг глаз';

  @override
  String get quizOptionQ5OverallHarmony => 'Общая гармония лица';

  @override
  String get quizOptionQ6CalmBalanced => 'Спокойная и сбалансированная';

  @override
  String get quizOptionQ6SlightlySensitive => 'Слегка чувствительная';

  @override
  String get quizOptionQ6RedIrritated => 'Покрасневшая или раздражённая';

  @override
  String get quizOptionQ6ActiveBreakout => 'Сейчас есть активные высыпания';

  @override
  String get quizOptionQ6RecoveringTreatment =>
      'Восстанавливается после косметической процедуры';

  @override
  String get quizOptionQ7MoreSculpted => 'Более подтянутой';

  @override
  String get quizOptionQ7MoreRadiant => 'Более сияющей';

  @override
  String get quizOptionQ7Refreshed => 'Освежённой';

  @override
  String get quizOptionQ7DeeplyRelaxed => 'Глубоко расслабленной';

  @override
  String get quizOptionQ7Grounded => 'Устойчивой';

  @override
  String get quizOptionQ8Clarity => 'Ясность';

  @override
  String get quizOptionQ8Harmony => 'Гармония';

  @override
  String get quizOptionQ8Grounding => 'Заземление';

  @override
  String get quizOptionQ8Protection => 'Защита';

  @override
  String get quizOptionQ8Vitality => 'Жизненная сила';

  @override
  String get quizOptionQ9ClarityRenewal => 'Ясность и обновление';

  @override
  String get quizOptionQ9BalanceHarmony => 'Баланс и гармония';

  @override
  String get quizOptionQ9GroundingProtection => 'Заземление и защита';

  @override
  String get quizOptionQ9VitalityConfidence => 'Жизненная сила и уверенность';

  @override
  String get quizOptionQ10FirstRitual => 'Сегодня мой самый первый ритуал';

  @override
  String get quizOptionQ10ExploredFewTimes => 'Я пробовал(а) несколько раз';

  @override
  String get quizOptionQ10Routine => 'Это часть моей регулярной практики';

  @override
  String get commonContinue => 'ПРОДОЛЖИТЬ';

  @override
  String get commonPlay => 'Воспроизвести';

  @override
  String get commonPause => 'Пауза';

  @override
  String get commonExit => 'Выйти';

  @override
  String get mirrorGardenEyebrow => 'САД ЗЕРКАЛ';

  @override
  String get mirrorGardenTitle => 'Запечатлейте своё начало.';

  @override
  String get mirrorGardenSkip => 'ПРОПУСТИТЬ';

  @override
  String get mirrorGardenUpload => 'ЗАГРУЗИТЬ ФОТО';

  @override
  String get mirrorGardenOptional => '(Необязательно)';

  @override
  String get mirrorGardenHint =>
      'Сделайте фото, чтобы вести личную запись своего 30-дневного пути с Hikaru и наблюдать, как меняется ваша кожа.\nВаше фото предназначено только для личных размышлений.';

  @override
  String get mirrorTakePhoto => 'СДЕЛАТЬ ФОТО';

  @override
  String get mirrorTakePhotoSemantics => 'Сделать фото';

  @override
  String get mirrorPhotoPreviewSemantics => 'Предпросмотр фото вашего лица';

  @override
  String get mirrorPhotoError =>
      'Не удалось открыть камеру или фото. Проверьте разрешения и попробуйте снова.';

  @override
  String get mirrorCameraHint => 'ПРОВЕДИТЕ ВВЕРХ, ЧТОБЫ СДЕЛАТЬ ФОТО';

  @override
  String get mirrorCameraFrame => 'Расположите лицо по центру';

  @override
  String get mirrorCameraCaptureSemantics => 'Сделать фото';

  @override
  String get mirrorCameraCloseSemantics => 'Закрыть камеру';

  @override
  String get resonanceChamberTitle => 'КАМЕРА РЕЗОНАНСА';

  @override
  String get resonanceRevealTitle => 'Ваш путь с Hikaru';

  @override
  String get resonanceRevealSubtitle => 'раскрыт';

  @override
  String get resonanceMissingCrystal =>
      'Пройдите Сад слушания, чтобы получить свой кристалл и персональный протокол.';

  @override
  String get resonanceYourCrystal => 'ВАШ КРИСТАЛЛ';

  @override
  String resonanceAssignedCrystalSemantics(String crystal) {
    return 'Назначенный кристалл: $crystal';
  }

  @override
  String get resonanceRecommendedProtocol => 'ВАШ РЕКОМЕНДОВАННЫЙ ПРОТОКОЛ';

  @override
  String get resonanceProtocolCrystal => 'Кристалл';

  @override
  String get resonanceProtocolIntention => 'Намерение';

  @override
  String get resonanceProtocolSkinFocus => 'Фокус ухода за кожей';

  @override
  String get resonanceProtocolFacialRitual => 'Рекомендуемый ритуал для лица';

  @override
  String get resonanceProtocolDuration => 'Длительность';

  @override
  String get resonanceProtocolTemple => 'Храм';

  @override
  String get resonanceProtocolHeadline =>
      'Это ваш протокол\nна ближайшие 30 дней';

  @override
  String get resonanceCrystalTouchHint =>
      'Коснитесь кристалла, чтобы почувствовать его свет';

  @override
  String get resonanceDailyRitual => 'Ваш ежедневный ритуал';

  @override
  String get resonanceStepMerkaba => 'Меркаба';

  @override
  String get resonanceStepMerkabaDetail => '5 мин';

  @override
  String get resonanceStepFacial => 'Ритуал для лица';

  @override
  String get resonanceStepBody => 'Ритуал для тела';

  @override
  String get resonanceStepCrystal => 'Кристалл и киматика';

  @override
  String get resonanceStepCrystalDetail => 'Кристаллический роллер';

  @override
  String get resonanceEnterSanctuary => 'ВОЙТИ В МОЁ СВЯТИЛИЩЕ HIKARU';

  @override
  String get resonanceYourFrequency => 'ВАША ЧАСТОТА';

  @override
  String get resonanceYourCymaticSignature => 'ВАША КИМАТИЧЕСКАЯ\nСИГНАТУРА';

  @override
  String get resonanceCymaticSignatureSemantics =>
      'Ваша киматическая сигнатура';

  @override
  String get resonanceYourRitual => 'ВАШ РИТУАЛ';

  @override
  String get resonanceStepRegulationName => 'Регуляция';

  @override
  String get resonanceStepRegulationSubtitle => 'Комната Меркабы';

  @override
  String get resonanceStepGuaShaName => 'Гуаша';

  @override
  String get resonanceStepGuaShaSubtitle => 'Физический массаж';

  @override
  String get resonanceStepIntegrationName => 'Интеграция частоты и киматики';

  @override
  String get resonanceStepIntegrationSubtitle => 'Завершающая интеграция';

  @override
  String get crystalSceneSemanticsDefault => 'Ваш кристалл в саду';

  @override
  String crystalSceneSemantics(String crystal) {
    return 'Кристалл: $crystal';
  }

  @override
  String get cymaticSemantics => 'Киматика';

  @override
  String get crystalChoose => 'ВЫБРАТЬ ЭТОТ КРИСТАЛЛ';

  @override
  String get crystalIsYours => 'ВАШ КРИСТАЛЛ';

  @override
  String crystalIsYoursSemantics(String crystal) {
    return '$crystal — ваш кристалл';
  }

  @override
  String crystalChosenSnackbar(String crystal) {
    return '$crystal теперь ваш кристалл.';
  }

  @override
  String crystalTextName(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'БЕЛЫЙ КВАРЦ',
      'jade': 'НЕФРИТ',
      'obsidian': 'ОБСИДИАН',
      'redJasper': 'КРАСНАЯ ЯШМА',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextTemple(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Храм Просветления',
      'jade': 'Храм Гармонии',
      'obsidian': 'Храм Преображения',
      'redJasper': 'Храм Жизненной силы',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextProtocol(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Протокол просветления белым кварцем',
      'jade': 'Протокол гармонии нефритом',
      'obsidian': 'Протокол преображения обсидианом',
      'redJasper': 'Протокол жизненной силы красной яшмой',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextFrequency(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Частота клеточной когерентности • 528 Гц',
      'jade': '528 Гц',
      'obsidian': '528 Гц',
      'redJasper': 'Частота жизненной силы и сосудистого потока • 639 Гц',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextFrequencyDetail(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Усиление энергии и клеточная когерентность',
      'jade': 'Когерентность сердца, любовь и баланс',
      'obsidian': 'Преображение, восстановление, глубокое исцеление и защита',
      'redJasper': 'Активирует обмен веществ и сосудистый поток',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextFrequencyTagline(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Клеточная когерентность • Просветление • Расширение',
      'jade': 'Когерентность сердца • Любовь • Баланс',
      'obsidian': 'Глубокий детокс • Преображение • Защита',
      'redJasper': 'Обменный поток • Жизненная сила • Заземление',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextPurpose(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz':
          'Клеточный биохакинг, долголетие, ясность ума и расширение сознания.',
      'jade':
          'Регуляция нервной системы, эмоциональный баланс, восстановление и глубокое спокойствие.',
      'obsidian':
          'Освобождение от застоявшихся эмоций (гнева, стресса, вины), защита и детоксикация.',
      'redJasper':
          'Жизненная сила, физическая мощь, обменный поток и заземление.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextSkinBenefit(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz':
          'Усиливает клеточную энергию, повышая сияние и ваш естественный внутренний свет.',
      'jade': 'Успокаивает раздражение и поддерживает баланс и здоровье кожи.',
      'obsidian':
          'Поддерживает интенсивное скульптурирование, дренаж и обновление кожи.',
      'redJasper':
          'Пробуждает кровообращение, силу и устойчивость тканей лица и тела.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextMeridians(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Почки · Управляющий сосуд',
      'jade': 'Сердце · Перикард · Лёгкие',
      'obsidian': 'Печень · Жёлчный пузырь · Сердце',
      'redJasper': 'Селезёнка · Желудок',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextEnvironment(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz':
          'Кристаллический храм белого света, священной геометрии и активации ДНК.',
      'jade':
          'Изумрудный храм среди природы, зеркальных вод и зелёных потоков энергии.',
      'obsidian':
          'Вулканические пейзажи, храмы из чёрного кристалла и священный огонь.',
      'redJasper': 'Стихии земли и огня с золотисто-красными потоками энергии.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextSymbolicTitle(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Свет ясности',
      'jade': 'Сад гармонии',
      'obsidian': 'Зеркало незримого',
      'redJasper': 'Земля жизненной силы',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextRevelation(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz':
          'Ваши ответы указывают на ясность и обновление. Белый кварц приглашает вас очистить ум от шума, принять просветление и вернуть естественное сияние.',
      'jade':
          'Ваши ответы говорят о потребности в мягкости и балансе. Нефрит приглашает вас смягчиться, вернуться к гармонии и заботиться о коже с осознанным присутствием.',
      'obsidian':
          'Ваши ответы говорят о том, что сейчас может быть время для более глубокого размышления. Обсидиан приглашает заглянуть за поверхность, услышать себя и создать пространство для понимания.',
      'redJasper':
          'Ваши ответы говорят о заземлении и обретении новой силы. Красная яшма приглашает вас вновь соединиться с телом, отпустить тяжесть и вернуть жизненную силу.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextBenefitTitle(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'whiteQuartz0': 'Клеточный биохакинг',
      'whiteQuartz1': 'Ясность ума',
      'whiteQuartz2': 'Сияние и свечение',
      'whiteQuartz3': 'Энергетическое выравнивание',
      'whiteQuartz4': 'Ритм ежедневной привычки',
      'jade0': 'Регуляция нервной системы',
      'jade1': 'Когерентность сердца и ума',
      'jade2': 'Лимфатический баланс',
      'jade3': 'Естественное сияние',
      'jade4': 'Ритм ежедневной привычки',
      'obsidian0': 'Эмоциональное освобождение',
      'obsidian1': 'Глубокое скульптурирование и детокс',
      'obsidian2': 'Клеточное обновление',
      'obsidian3': 'Энергетическая защита',
      'obsidian4': 'Ритм ежедневной привычки',
      'redJasper0': 'Обменный и сосудистый поток',
      'redJasper1': 'Физическое заземление',
      'redJasper2': 'Устойчивость тканей',
      'redJasper3': 'Активация жизненной энергии',
      'redJasper4': 'Ритм ежедневной привычки',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String crystalTextBenefitDetail(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'whiteQuartz0': 'Поддерживает регенерацию и здоровое клеточное старение',
      'whiteQuartz1': 'Расширяет сознание и повышает концентрацию',
      'whiteQuartz2': 'Усиливает энергию кожи и внутреннее сияние',
      'whiteQuartz3': 'Гармонизирует меридианы почек и управляющего сосуда',
      'whiteQuartz4': 'Выстраивает преображающий 30-дневный ритм ритуала',
      'jade0': 'Снимает стресс и возвращает глубокий внутренний баланс',
      'jade1': 'Способствует эмоциональной гармонии и связи с сердцем',
      'jade2': 'Успокаивает воспаление и поддерживает здоровый тон кожи',
      'jade3': 'Усиливает естественное сияние и общее состояние кожи',
      'jade4': 'Укрепляет постоянство и долгосрочную жизненную силу',
      'obsidian0': 'Преображает стресс, вину и застоявшиеся эмоции',
      'obsidian1': 'Способствует интенсивному лимфодренажу',
      'obsidian2':
          'Высвобождает застоявшуюся энергию и приглашает к восстановлению',
      'obsidian3': 'Защищает и гармонизирует каналы печени и жёлчного пузыря',
      'obsidian4': 'Закрепляет глубокую 30-дневную практику преображения',
      'redJasper0': 'Пробуждает кровообращение и приток крови к лицу',
      'redJasper1': 'Заземляет энергию и возвращает физическую выносливость',
      'redJasper2': 'Повышает упругость кожи и тонус мышц',
      'redJasper3': 'Стимулирует энергетические каналы селезёнки и желудка',
      'redJasper4': 'Поддерживает ежедневную силу и долгосрочную устойчивость',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get recIntentionSelfAwareness => 'Осознанность и размышление';

  @override
  String get recIntentionMentalClarity => 'Ясность ума и сияние';

  @override
  String get recIntentionCalmComfort =>
      'Спокойствие, комфорт и осознанный уход за кожей';

  @override
  String get recIntentionVitality => 'Жизненная сила и возвращение к телу';

  @override
  String get recIntentionInnerIllumination => 'Ясность и внутренний свет';

  @override
  String get recIntentionHarmony => 'Гармония и мягкий баланс';

  @override
  String get recIntentionGrounding => 'Заземление и внутренняя сила';

  @override
  String get recSkinFocusSoothing => 'Успокаивающий комфорт и уход за лицом';

  @override
  String get recSkinFocusHydration => 'Увлажнение и бережный уход за лицом';

  @override
  String get recSkinFocusLift => 'Лифтинг, упругость и уменьшение отёчности';

  @override
  String get recSkinFocusRadiance => 'Сияние и обновлённая жизненная сила';

  @override
  String get recRitualSoothing => 'Успокаивающий протокол';

  @override
  String get recRitualHydration => 'Протокол увлажнения';

  @override
  String get recRitualLift => 'Протокол лифтинга и скульптурирования';

  @override
  String get recRitualRadiance => 'Протокол сияния';

  @override
  String recDuration(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes минуты',
      many: '$minutes минут',
      few: '$minutes минуты',
      one: '$minutes минута',
    );
    return '$_temp0';
  }

  @override
  String get navHome => 'Главная';

  @override
  String get navJourney => 'Путь';

  @override
  String get navLibrary => 'Библиотека';

  @override
  String get navSettings => 'Настройки';

  @override
  String get navSanctuary => 'Святилище';

  @override
  String get homeGardenTitle => 'САД ГАРМОНИИ';

  @override
  String get homeGardenSubtitle => 'Ваш путь начинается внутри';

  @override
  String get ritualStepMerkaba => 'Меркаба';

  @override
  String get ritualStepFacial => 'Ритуал для лица';

  @override
  String get ritualStepBody => 'Ритуал для тела';

  @override
  String get ritualStepCrystal => 'Кристалл и киматика';

  @override
  String homeProgressCongrats(int day) {
    return 'Поздравляем, вы достигли дня $day!';
  }

  @override
  String homeProgressDay(int day, int total) {
    return 'День $day из $total';
  }

  @override
  String get homeProgressPending => 'Сегодня вас ещё ждут:';

  @override
  String homeProgressPendingStepSemantics(String step) {
    return 'Осталось сегодня: $step';
  }

  @override
  String get celebrationStepTitle => 'Отлично';

  @override
  String celebrationStepBody(String step) {
    return 'Выполнено сегодня: $step.';
  }

  @override
  String celebrationNextStep(String step) {
    return 'Далее: $step';
  }

  @override
  String get celebrationDayTitle => 'Сегодняшний ритуал завершён';

  @override
  String celebrationDayBody(int day, int total) {
    return 'Поздравляем, вы завершили день $day из $total. Ваш свет становится ярче с каждым днём.';
  }

  @override
  String get celebrationContinue => 'ПРОДОЛЖИТЬ';

  @override
  String get celebrationLibraryEyebrow => 'ИЗ БИБЛИОТЕКИ';

  @override
  String get celebrationLibraryMerkaba => 'Узнайте значение Меркабы';

  @override
  String get celebrationLibraryFacial =>
      'Узнайте, какая наука стоит за вашим ритуалом для лица';

  @override
  String get celebrationLibraryBody =>
      'Узнайте, как работает ваш ритуал для тела';

  @override
  String get celebrationLibraryCrystal => 'Узнайте значение вашего кристалла';

  @override
  String get homeProgressDone => 'Сегодняшний ритуал завершён.';

  @override
  String homeProgressStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня подряд',
      many: '$count дней подряд',
      few: '$count дня подряд',
      one: '$count день подряд',
    );
    return '$_temp0';
  }

  @override
  String get homeProgressSeeHistory => 'ПОСМОТРЕТЬ ИСТОРИЮ';

  @override
  String get homeThanks1 => 'Спасибо, что сегодня вы позаботились о себе.';

  @override
  String get homeThanks2 =>
      'Ваш свет сегодня стал немного ярче. Хорошо отдохните.';

  @override
  String get homeThanks3 =>
      'Каждый ритуал — это акт любви к себе. Отличная работа.';

  @override
  String get homeThanks4 =>
      'Ваша кожа и ваша энергия благодарны вам. До завтра.';

  @override
  String get homeThanks5 => 'Постоянство — ваше сияние. Продолжайте светить.';

  @override
  String get homeThanksWeekOne =>
      'Неделя ритуалов. Ваша новая привычка пускает корни.';

  @override
  String get homeThanksWeekTwo =>
      'Две недели заботы. Ваше сияние становится заметным.';

  @override
  String get homeThanksWeekThree =>
      'Три недели. Этот ритуал теперь стал частью вас.';

  @override
  String get homeThanksCycleComplete =>
      'Вы завершили свой 30-дневный путь. Спасибо, что доверились процессу.';

  @override
  String homeProgressTodayCount(int count) {
    return '$count/4 СЕГОДНЯ';
  }

  @override
  String get homeProgressShortMerkaba => 'Меркаба';

  @override
  String get homeProgressShortFace => 'Лицо';

  @override
  String get homeProgressShortBody => 'Тело';

  @override
  String get homeProgressShortCrystal => 'Кристалл';

  @override
  String homeProgressCompletedStepSemantics(String step) {
    return 'Выполнено сегодня: $step';
  }

  @override
  String get homeProgressYesterdayComplete =>
      'Вчерашний ритуал был выполнен полностью';

  @override
  String homeProgressYesterdayMissing(String steps) {
    return 'Вчера не хватало: $steps';
  }

  @override
  String get historyTitle => 'ИСТОРИЯ ВАШИХ РИТУАЛОВ';

  @override
  String get historySubtitle =>
      'Нажмите на день, чтобы увидеть, что вы выполнили.';

  @override
  String get historyLegendComplete => 'Выполнено';

  @override
  String get historyLegendPartial => 'Частично';

  @override
  String get historyLegendNone => 'Не выполнено';

  @override
  String historyDayTitle(int day) {
    return 'День $day';
  }

  @override
  String get historyUpcoming => 'Этот день ещё не наступил.';

  @override
  String get historyStepDone => 'Готово';

  @override
  String get historyStepPending => 'Ожидает';

  @override
  String historyCompletedDays(int count, int total) {
    return 'Выполнено дней: $count из $total';
  }

  @override
  String get historyNoCycle => 'Ваша история появится после первого ритуала.';

  @override
  String get cycleEndTitle => 'Вы завершили свой\n30-дневный путь';

  @override
  String cycleEndSummary(int count, int total) {
    return 'Дней с полным ритуалом: $count из $total. Как вы хотите продолжить?';
  }

  @override
  String get cycleEndRepeatTest => 'ПРОЙТИ ТЕСТ СНОВА';

  @override
  String get cycleEndChooseCrystal => 'ВЫБРАТЬ НОВЫЙ КРИСТАЛЛ';

  @override
  String get cycleEndLater => 'Решить позже';

  @override
  String get homeYourCrystal => 'ВАШ КРИСТАЛЛ';

  @override
  String get homeYourCrystalSemantics => 'Ваш кристалл';

  @override
  String homeYourCrystalNamedSemantics(String crystal) {
    return 'Ваш кристалл: $crystal';
  }

  @override
  String get homeLibrary => 'БИБЛИОТЕКА';

  @override
  String get homeLibrarySemantics => 'Библиотека';

  @override
  String get homeRitualBody => 'РИТУАЛ HIKARU\nТЕЛО';

  @override
  String get homeRitualBodySemantics => 'Ритуал Hikaru для тела';

  @override
  String get homeRitualFace => 'РИТУАЛ HIKARU\nЛИЦО';

  @override
  String get homeRitualFaceSemantics => 'Ритуал Hikaru для лица';

  @override
  String get templesTitle => 'ЧЕТЫРЕ ХРАМА';

  @override
  String get templesSubtitle => 'Четыре пути. Одно преображение.';

  @override
  String get templesChoose => 'ВЫБЕРИТЕ СВОЙ ХРАМ';

  @override
  String get templesRecommended => 'РЕКОМЕНДУЕТСЯ';

  @override
  String get templesSelected => 'ВЫБРАНО';

  @override
  String get templesSemanticsRecommended => 'рекомендуется вам';

  @override
  String get templesSemanticsSelected => 'выбрано сейчас';

  @override
  String commonDayOfTotal(int day, int total) {
    return 'День $day из $total';
  }

  @override
  String get journeyTitle => 'ПУТЬ';

  @override
  String get journeySubtitle => 'Ваша 30-дневная эволюция';

  @override
  String get journeyCaption =>
      'Маленькие ежедневные ритуалы. Глубокое преображение.';

  @override
  String get journeyChooseCrystal => 'Выберите свой кристалл';

  @override
  String journeyActiveCrystalSemantics(String crystal) {
    return 'Ваш активный кристалл: $crystal';
  }

  @override
  String get journeyActiveCrystalLabel => 'ВАШ АКТИВНЫЙ КРИСТАЛЛ';

  @override
  String get journeyChooseTemple => 'Выберите свой храм';

  @override
  String get journeyChooseTempleHint =>
      'Выберите кристалл, чтобы начать 30-дневный резонанс.';

  @override
  String get journeyStreakTitle => 'СЕРИЯ ДНЕЙ';

  @override
  String get journeyStreakDaysInARow => 'Дней подряд';

  @override
  String get journeyPhotosTitle => 'ФОТО ПРОГРЕССА';

  @override
  String get journeyPhotosViewAll => 'Смотреть все';

  @override
  String get journeyPhotosViewAllSemantics => 'Смотреть все фото прогресса';

  @override
  String get journeyPhotosSubtitle => 'Наблюдайте свою эволюцию со временем';

  @override
  String journeyPhotoDay(int day) {
    return 'ДЕНЬ $day';
  }

  @override
  String get journeyPhotoBefore => 'До';

  @override
  String get journeyPhotoCurrent => 'Сейчас';

  @override
  String journeyPhotoBeforeSemantics(String day) {
    return 'Фото до, $day';
  }

  @override
  String journeyPhotoCurrentSemantics(String day) {
    return 'Текущее фото, $day';
  }

  @override
  String get journeyPhotoCaptureSemantics =>
      'Сделать сегодняшнее фото прогресса';

  @override
  String get journeyPhotosEmpty =>
      'Ваши фото появятся здесь по мере прохождения цикла.';

  @override
  String journeyPhotoGallerySemantics(String day) {
    return 'Фото прогресса, $day';
  }

  @override
  String get journeyContinuesTitle => 'ВАШ ПУТЬ ПРОДОЛЖАЕТСЯ';

  @override
  String journeyContinuesSemantics(String title) {
    return 'Ваш путь продолжается, $title';
  }

  @override
  String get journeyContinuesSubtitle =>
      'Частота · Киматическая сигнатура · Ежедневный ритуал';

  @override
  String get profileTitle => 'ПРОФИЛЬ СВЯТИЛИЩА';

  @override
  String get profileSubtitle =>
      'Личные данные, напоминания о ежедневных ритуалах и конфиденциальность прогресса';

  @override
  String profileMemberSemantics(String name, int day, int total) {
    return '$name, участник святилища, день $day из $total';
  }

  @override
  String profileMemberLabel(int day, int total) {
    return 'УЧАСТНИК СВЯТИЛИЩА — ДЕНЬ $day ИЗ $total';
  }

  @override
  String get profileAccountEdit => 'ИЗМЕНИТЬ';

  @override
  String get profileAccountTitle => 'ВАШИ ДАННЫЕ';

  @override
  String get profileAccountSubtitle => 'Фото и имя для вашего святилища.';

  @override
  String get profileAccountName => 'ИМЯ';

  @override
  String get profileAccountNameHint => 'Ваше имя';

  @override
  String get profileAccountSave => 'СОХРАНИТЬ';

  @override
  String get profileAccountClose => 'ЗАКРЫТЬ';

  @override
  String get profileAccountPhotoSemantics => 'Ваше фото профиля';

  @override
  String get profileRecommendationTitle => 'ВАША РЕКОМЕНДАЦИЯ HIKARU';

  @override
  String get profileRecommendationFacialRitual => 'Ритуал для лица';

  @override
  String get profileRemindersTitle => 'БУДИЛЬНИКИ И НАПОМИНАНИЯ О РИТУАЛАХ';

  @override
  String get profileReminderMorningTitle => 'Утренний священный ритуал';

  @override
  String get profileReminderMorningDetail => 'Медитация и массаж лица';

  @override
  String get profileReminderEveningTitle => 'Вечернее размышление и дыхание';

  @override
  String get profileReminderEveningDetail => 'Осознанное дыхание перед сном';

  @override
  String get notificationMorningTitle => 'Ваш утренний ритуал ждёт вас';

  @override
  String get notificationMorningBody =>
      'Меркаба, ритуал для лица и тела и ваш кристалл. Несколько минут только для вас.';

  @override
  String get notificationEveningTitle => 'Вечернее размышление';

  @override
  String get notificationEveningBody =>
      'Дышите медленно и завершите день в спокойствии.';

  @override
  String profileReminderTimeSemantics(String title, String time) {
    return '$title, время $time. Нажмите дважды, чтобы изменить';
  }

  @override
  String get profileDefaultAvatarSemantics => 'Фото профиля не задано';

  @override
  String profileReminderSemantics(String title) {
    return 'Напоминание: $title';
  }

  @override
  String get profilePrivacyTitle => 'ВАШИ ДАННЫЕ — С ТРЕПЕТНЫМ ОТНОШЕНИЕМ';

  @override
  String get profilePrivacyBody =>
      'Фото вашего лица и личные данные остаются в вашем аккаунте. Откройте «Конфиденциальность», чтобы узнать, что хранится.';

  @override
  String get profilePrivacyOpenSemantics =>
      'Открыть настройки конфиденциальности';

  @override
  String get profilePrivacy => 'Конфиденциальность';

  @override
  String get privacyScreenTitle => 'КОНФИДЕНЦИАЛЬНОСТЬ';

  @override
  String get privacyScreenSubtitle => 'Что хранит Hikaru и зачем.';

  @override
  String get privacyPhotoTitle => 'Фото вашего лица';

  @override
  String get privacyPhotoBody =>
      'Используется для персонализации ритуала для лица и вашего фото профиля. Вы можете заменить его в любой момент в своих данных.';

  @override
  String get privacyProfileTitle => 'Ваше имя и профиль';

  @override
  String get privacyProfileBody =>
      'Отображаются только внутри вашего святилища, чтобы приветствовать вас.';

  @override
  String get privacyJourneyTitle => 'Ваш путь';

  @override
  String get privacyJourneyBody =>
      'Ваш кристалл, протокол и ежедневный прогресс, чтобы ваш 30-дневный цикл ждал вас, когда вы вернётесь.';

  @override
  String get privacyRemindersTitle => 'Ваши напоминания';

  @override
  String get privacyRemindersBody =>
      'Время напоминаний используется только для того, чтобы уведомлять вас о ритуалах.';

  @override
  String get profileCycleTitle => '30-ДНЕВНЫЙ ЦИКЛ';

  @override
  String get profileCycleInProgress => 'Ваш путь продолжается';

  @override
  String get profileCycleComplete => 'Завершите свой цикл';

  @override
  String profileCycleUnlock(int total) {
    return 'На дне $total вы получите новый диагноз и перенастроите свой кристалл, частоту и киматическую сигнатуру.';
  }

  @override
  String get profileCycleEnd => 'ЗАВЕРШИТЬ ЦИКЛ';

  @override
  String get profileSignOut => 'ВЫЙТИ';

  @override
  String get profileSignOutTitle => 'Выйти из аккаунта?';

  @override
  String get profileSignOutBody =>
      'Ваш прогресс сохранён в аккаунте и будет ждать вас, когда вы войдёте снова.';

  @override
  String get profileSignOutCancel => 'ОСТАТЬСЯ';

  @override
  String get profileSignOutConfirm => 'ВЫЙТИ';

  @override
  String get profileSignOutError =>
      'Не удалось выйти из аккаунта. Проверьте соединение и попробуйте снова.';

  @override
  String get libraryTitle => 'БИБЛИОТЕКА';

  @override
  String get librarySubtitle => 'Священные знания для вашего пути';

  @override
  String get libraryBackSemantics => 'Назад в библиотеку';

  @override
  String libraryChapterCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count главы',
      many: '$count глав',
      few: '$count главы',
      one: '$count глава',
    );
    return '$_temp0';
  }

  @override
  String libraryReadingTime(int minutes) {
    return '$minutes мин чтения';
  }

  @override
  String get libraryFilterAll => 'ВСЕ';

  @override
  String get libraryFilterAllSemantics => 'Показать все главы';

  @override
  String libraryFilterChapterSemantics(int number, String heading) {
    return 'Перейти к главе $number, $heading';
  }

  @override
  String libraryChapterLabel(String number) {
    return 'ГЛАВА $number';
  }

  @override
  String libraryOpenChapterSemantics(int number, String heading) {
    return 'Открыть главу $number, $heading';
  }

  @override
  String get libraryNextLabel => 'СЛЕДУЮЩЕЕ В БИБЛИОТЕКЕ';

  @override
  String libraryNextSemantics(String label) {
    return 'Следующее в библиотеке: $label';
  }

  @override
  String get libraryRead => 'ЧИТАТЬ';

  @override
  String get libraryReadMore => 'ЧИТАТЬ ДАЛЕЕ';

  @override
  String get libraryReadLess => 'СВЕРНУТЬ';

  @override
  String libraryTextCollectionName(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'merkaba': 'МЕРКАБА',
      'rituals': 'РИТУАЛЫ HIKARU',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String libraryTextCollectionDetail(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'merkaba': 'Геометрия и энергия',
      'rituals': 'Лицо и тело',
      'jade': 'Баланс\nи гармония',
      'whiteQuartz': 'Ясность\nи обновление',
      'redJasper': 'Жизненная сила\nи заземление',
      'obsidian': 'Защита\nи преображение',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String libraryTextCollectionCategory(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'merkaba': 'СВЯЩЕННАЯ ГЕОМЕТРИЯ',
      'rituals': 'ПУТЕВОДИТЕЛЬ ПО РИТУАЛАМ',
      'other': 'ПУТЕВОДИТЕЛЬ ПО КРИСТАЛЛАМ',
    });
    return '$_temp0';
  }

  @override
  String get libraryCrystalHeadingTemple => 'Храм';

  @override
  String get libraryCrystalHeadingPurpose => 'Назначение';

  @override
  String get libraryCrystalHeadingSkin => 'Кожа';

  @override
  String get libraryCrystalHeadingMeridians => 'Меридианы';

  @override
  String get libraryCrystalHeadingFrequency => 'Частота';

  @override
  String get libraryCrystalHeadingEnvironment => 'Окружение';

  @override
  String get libraryCrystalHeadingIntention => 'Намерение';

  @override
  String libraryCrystalIntention(String crystal) {
    String _temp0 = intl.Intl.selectLogic(crystal, {
      'whiteQuartz': 'Ясность, расширение, сияние',
      'jade': 'Гармония, любовь к себе, обновление',
      'obsidian': 'Защита, обновление, преображение',
      'redJasper': 'Жизненная сила, заземление',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get libraryMerkabaHeadingDuration => 'Длительность';

  @override
  String get libraryMerkabaHeadingBreath => 'Дыхание';

  @override
  String get libraryMerkabaHeadingScenes => 'Сцены';

  @override
  String get libraryMerkabaHeadingCues => 'Подсказки';

  @override
  String get libraryMerkabaBreath =>
      'Вдох 4 секунды. Задержка 4 секунды. Выдох 6 секунд.\nКаждый вдох создаёт. Каждая задержка упорядочивает. Каждый выдох раскрывает.\nДыхание — невидимый архитектор. Воздух — среда. Свет — материал. Геометрия — результат.';

  @override
  String get libraryMerkabaScene1 =>
      '0:00–0:40 Человеческий чертёж. Фигура из света с пульсирующим сердцем прочерчивает пятиконечную звезду. Гьян-мудра. Присутствие и осознанность.';

  @override
  String get libraryMerkabaScene2 =>
      '0:40–1:30 Воздух становится средством. Звезда растворяется в лентах воздуха, закручивающихся в такт дыханию. Вайю-мудра. Воздух, движение и дыхание.';

  @override
  String get libraryMerkabaScene3 =>
      '1:30–3:40 Дыхание строит Меркабу. Два переплетённых тетраэдра прорисовываются грань за гранью вокруг тела. Мудра лотоса. Принятие и расширение.';

  @override
  String get libraryMerkabaScene4 =>
      '3:40–4:30 Расширение через когерентность. Треугольники вращаются навстречу друг другу, и поле расширяется вместе с когерентностью сердца. Акаш-мудра. Простор и сознание.';

  @override
  String get libraryMerkabaScene5 =>
      '4:30–5:00 Сердце расцветает. Меркаба замедляется, её линии смягчаются и раскрываются в мандалу сердца Анахата. Анджали. Интеграция и благодарность.';

  @override
  String get libraryMerkabaCues =>
      'Мягкое дыхание и золотой круг света подсказывают Вдох (4 секунды). Свет замирает и мерцает на Задержке (4 секунды). Круг плавно уменьшается на Выдохе (6 секунд).';

  @override
  String get libraryRitualsHeadingSequence => 'Последовательность';

  @override
  String get libraryRitualsSequence =>
      '01 Комната Меркабы. Дыхание 4·4·6: вдох 4 секунды, задержка 4 секунды, выдох 6 секунд. Мудры.\n02 Массажный опыт Hikaru. Гуаша для лица. Массаж прорабатывает меридианы, лимфодренаж, фасции и 54 мышцы лица.\n03 Массажный опыт Hikaru. Гуаша для тела. Таймер. Нажим: лёгкий, средний, сильный.\n04 Частота и киматика. 528 Гц, маэстро Хорхе Альфано. Недоступно, пока не завершены медитация Меркабы и массаж гуаша.';

  @override
  String libraryTextRitualTab(String id) {
    String _temp0 = intl.Intl.selectLogic(id, {
      'rituals': 'РИТУАЛ',
      'gua_sha': 'ГУАША',
      'meridians': 'МЕРИДИАНЫ',
      'lymphatic': 'ЛИМФА',
      'fascia': 'ФАСЦИИ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get merkabaPlay => 'ВОСПРОИЗВЕСТИ';

  @override
  String get merkabaPause => 'ПАУЗА';

  @override
  String get merkabaRepeat => 'ПОВТОРИТЬ';

  @override
  String merkabaSceneOf(int number, int total) {
    return 'СЦЕНА $number ИЗ $total';
  }

  @override
  String get merkabaBreaths => 'ДЫХАНИЙ';

  @override
  String get merkabaRemaining => 'ОСТАЛОСЬ';

  @override
  String merkabaCycle(int percent) {
    return 'Цикл $percent%';
  }

  @override
  String merkabaBreathsSemantics(int done, int total, int percent) {
    return 'Дыханий: $done из $total. Цикл: $percent процентов';
  }

  @override
  String get merkabaSessionProgress => 'Прогресс сеанса';

  @override
  String merkabaPercentValue(int percent) {
    return '$percent процентов';
  }

  @override
  String get merkabaSilence => 'Тишина.';

  @override
  String get merkabaWomanSemantics => 'Сидящая женщина в медитации';

  @override
  String merkabaTimeRemaining(String time) {
    return 'Осталось $time';
  }

  @override
  String get merkabaSessionLength => 'ВРЕМЯ В КОМНАТЕ';

  @override
  String get merkabaPreparing => 'Подготовка комнаты';

  @override
  String get merkabaSaving => 'Сохранение сегодняшнего прогресса';

  @override
  String get merkabaSaved => 'Сегодняшняя Меркаба сохранена';

  @override
  String get merkabaSavedOnDevice => 'Сохранено на этом устройстве';

  @override
  String merkabaCycleDay(int day, int total) {
    return 'День $day из $total';
  }

  @override
  String merkabaDaysPracticed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня Меркабы',
      many: '$count дней Меркабы',
      few: '$count дня Меркабы',
      one: '$count день Меркабы',
    );
    return '$_temp0';
  }

  @override
  String get merkabaPhaseInhale => 'Вдох';

  @override
  String get merkabaPhaseHold => 'Задержка';

  @override
  String get merkabaPhaseExhale => 'Выдох';

  @override
  String get merkabaScene1Title => 'Человеческий чертёж';

  @override
  String get merkabaScene1Purpose => 'Присутствие и осознанность';

  @override
  String get merkabaScene2Title => 'Воздух становится средством';

  @override
  String get merkabaScene2Purpose => 'Воздух, движение и дыхание';

  @override
  String get merkabaScene3Title => 'Дыхание строит Меркабу';

  @override
  String get merkabaScene3Purpose => 'Принятие и расширение';

  @override
  String get merkabaScene4Title => 'Расширение через когерентность';

  @override
  String get merkabaScene4Purpose => 'Простор и сознание';

  @override
  String get merkabaScene5Title => 'Сердце расцветает';

  @override
  String get merkabaScene5Purpose => 'Интеграция и благодарность';

  @override
  String get merkabaMudra1Name => 'Гьян-мудра';

  @override
  String get merkabaMudra2Name => 'Вайю-мудра';

  @override
  String get merkabaMudra3Name => 'Мудра лотоса';

  @override
  String get merkabaMudra4Name => 'Акаш-мудра';

  @override
  String get merkabaMudra5Name => 'Анджали';

  @override
  String get massageTutorialTemple => 'УРОК О КРИСТАЛЛЕ';

  @override
  String get massageTutorialSubtitle => 'РИТУАЛ HIKARU LIFT · УРОК';

  @override
  String get massageZoneTutorial => 'Урок';

  @override
  String get massageInstructionTutorial =>
      'Посмотрите, как скользить кристаллом, прежде чем начать свою частоту.';

  @override
  String get massageFaceTemple => 'ХРАМ ЛИЦА';

  @override
  String get massageBodyTemple => 'ХРАМ ТЕЛА';

  @override
  String get massageFaceSubtitle => 'РИТУАЛ HIKARU LIFT · ЛИЦО';

  @override
  String get massageBodySubtitle => 'РИТУАЛ HIKARU LIFT · ТЕЛО';

  @override
  String get massageVideoPlaySemantics => 'Воспроизвести видео ритуала';

  @override
  String get massageVideoPauseSemantics => 'Приостановить видео ритуала';

  @override
  String get massageBackSemantics => 'Назад';

  @override
  String get massageSound => 'Звук';

  @override
  String get massageMoreOptions => 'Дополнительные параметры';

  @override
  String get massageRitualSheet => 'Карта ритуала';

  @override
  String get massageBreathe => 'ДЫШИТЕ';

  @override
  String get massageDuration => 'ДЛИТЕЛЬНОСТЬ';

  @override
  String get massageInhale => 'ВДОХ';

  @override
  String get massageExhale => 'ВЫДОХ';

  @override
  String get massagePreviousZone => 'Предыдущая зона';

  @override
  String get massageNextZone => 'Следующая зона';

  @override
  String get massageRestart => 'НАЧАТЬ ЗАНОВО';

  @override
  String get massageRestartSemantics => 'Начать ритуал заново';

  @override
  String get massageSessionLength => 'ДЛИТЕЛЬНОСТЬ СЕАНСА';

  @override
  String massageMinutesChip(int minutes) {
    return '$minutes МИН';
  }

  @override
  String get ritualVideoPlaceholder => 'ВИДЕО РИТУАЛА';

  @override
  String get ritualVideoSemantics => 'Видео ритуала';

  @override
  String get massageZoneJawline => 'Линия челюсти';

  @override
  String get massageZoneNeck => 'Шея';

  @override
  String get massageZoneCheeks => 'Щёки';

  @override
  String get massageZoneNasolabial => 'Носогубные складки';

  @override
  String get massageZoneForehead => 'Лоб';

  @override
  String get massageZoneBody => 'Тело';

  @override
  String get massageZoneLegs => 'Ноги';

  @override
  String get massageZoneAbdomen => 'Живот';

  @override
  String get massageZoneChest => 'Грудь';

  @override
  String get massageInstructionJawline =>
      'Приложите Hikaru под ухом, затем проведите вверх вдоль линии челюсти.';

  @override
  String get massageInstructionNeck =>
      'Проведите Hikaru вниз по бокам шеи, от челюсти к ключице.';

  @override
  String get massageInstructionCheeks =>
      'Проведите Hikaru от крыла носа наружу по скулам.';

  @override
  String get massageInstructionNasolabial =>
      'Проведите Hikaru от уголка рта вверх к виску.';

  @override
  String get massageInstructionForehead =>
      'Проведите Hikaru от бровей вверх к линии роста волос, затем к вискам.';

  @override
  String get massageInstructionBody =>
      'Проведите Hikaru вверх вдоль рук и бёдер, по одной стороне за раз.';

  @override
  String get massageInstructionLegs =>
      'Проведите Hikaru вверх от лодыжек к коленям и бёдрам.';

  @override
  String get massageInstructionAbdomen =>
      'Выполните медленные круговые движения по часовой стрелке вокруг пупка.';

  @override
  String get massageInstructionChest =>
      'Проведите Hikaru от грудины наружу к подмышкам.';

  @override
  String get authFaceIdSemantics => 'Войти с помощью Face ID';

  @override
  String get biometricFaceId => 'Face ID';

  @override
  String get biometricTouchId => 'Touch ID';

  @override
  String get biometricFingerprint => 'Отпечаток пальца';

  @override
  String biometricOfferTitle(String method) {
    return 'Включить: $method';
  }

  @override
  String biometricOfferBody(String method) {
    return 'В следующий раз открывайте Hikaru с помощью: $method. Ваш пароль остаётся на этом телефоне.';
  }

  @override
  String biometricOfferAccept(String method) {
    return 'Включить: $method';
  }

  @override
  String get biometricOfferDecline => 'НЕ СЕЙЧАС';

  @override
  String get biometricSignInReason => 'Подтвердите вход в Hikaru';

  @override
  String biometricEnableReason(String method) {
    return 'Подтвердите, чтобы включить: $method';
  }

  @override
  String get profileLanguageCardTitle => 'ЯЗЫК';

  @override
  String get profileLanguageCardSubtitle => 'Выберите язык приложения.';

  @override
  String get languageMenuTooltip => 'Изменить язык';

  @override
  String get headphonesDialogSemanticsLabel => 'Рекомендуются наушники';

  @override
  String get headphonesDialogEyebrow => 'ПРОБУДИТЕ СВОИ ЧУВСТВА';

  @override
  String get headphonesDialogBody =>
      'Наденьте наушники и позвольте частоте окутать вас.';

  @override
  String get headphonesDialogReady => 'АКТИВИРОВАТЬ МОЮ ЧАСТОТУ';

  @override
  String get headphonesDialogContinueWithout => 'ПРОДОЛЖИТЬ БЕЗ НАУШНИКОВ';

  @override
  String get crystalTutorialButton => 'ВИДЕОУРОК';

  @override
  String get crystalStartFrequencyButton => 'НАЧАТЬ СВОЮ ЧАСТОТУ';

  @override
  String get crystalYourCrystalLibraryButton => 'ВАШ КРИСТАЛЛ';

  @override
  String get crystalTutorialPendingNote => 'Видеоурок скоро появится';

  @override
  String get crystalTutorialReadyTitle =>
      'Ваш ритуал с кристаллом готов. Теперь войдите в частоту.';

  @override
  String get crystalContinueToResonance => 'ПЕРЕЙТИ К РЕЗОНАНСУ';

  @override
  String get crystalTutorialReminderBody =>
      'Вы посмотрели видеоурок? В нём показано, как использовать роллер во время резонанса.';

  @override
  String get crystalWatchTutorial => 'СМОТРЕТЬ УРОК';

  @override
  String get tutorialPause => 'Пауза';

  @override
  String get tutorialResume => 'Продолжить';

  @override
  String get tutorialReplay => 'Повторить';

  @override
  String get tutorialClose => 'Закрыть';

  @override
  String get cymaticRewind => 'Назад на 10 секунд';

  @override
  String get cymaticProgress => 'Прогресс частоты';

  @override
  String cymaticProgressValue(String elapsed, String total) {
    return '$elapsed из $total';
  }

  @override
  String get cymaticStop => 'Остановить';

  @override
  String get resonanceReturnTitle => 'ВОЗВРАЩЕНИЕ К КОГЕРЕНТНОСТИ';

  @override
  String get resonanceReturnSubtitle => 'Унесите этот момент гармонии с собой';

  @override
  String get resonanceCompleteRitual => 'ЗАВЕРШИТЬ МОЙ РИТУАЛ';

  @override
  String get resonanceExploreMeaning => 'Узнайте значение кристаллов';

  @override
  String get templesChangeTitle => 'Сменить кристалл?';

  @override
  String templesChangeBody(String from, String to) {
    return 'Ваш ритуал перейдёт с кристалла «$from» на «$to».';
  }

  @override
  String get templesChangeConfirm => 'СМЕНИТЬ КРИСТАЛЛ';

  @override
  String templesChangeCancel(String current) {
    return 'Оставить: $current';
  }

  @override
  String get resonanceExploreAnotherTemple => 'ИЗУЧИТЬ ДРУГОЙ ХРАМ';

  @override
  String get libraryCrystalHeadingWhyRecommended =>
      'Почему мы рекомендовали этот кристалл';

  @override
  String get resonanceDiscoverInLibraryLink =>
      'Узнайте об этом кристалле в библиотеке';

  @override
  String crystalTrackDurationSemantics(String duration) {
    return 'Длительность трека: $duration';
  }
}
