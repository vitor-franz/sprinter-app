// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get internalServerError =>
      'Algo salió mal de nuestro lado. Por favor, inténtalo de nuevo más tarde o contacta al soporte si el problema persiste.';

  @override
  String get badRequestError =>
      'La solicitud está mal formada o contiene datos inválidos. Por favor, verifica tu entrada e inténtalo de nuevo.';

  @override
  String get notFoundError =>
      'El recurso solicitado no pudo encontrarse. Puede que haya sido eliminado o que nunca haya existido.';

  @override
  String get noConnectionError =>
      'Sin conexión a internet. Verifica tu conexión e inténtalo de nuevo.';

  @override
  String get invalidCredentialsError =>
      'El correo electrónico o la contraseña que ingresaste son incorrectos. Verifícalos e inténtalo de nuevo.';

  @override
  String get nameIsTooShortError =>
      'El nombre ingresado es muy corto. Por favor, usa al menos el número mínimo de caracteres requeridos.';

  @override
  String get nameIsTooLongError =>
      'El nombre ingresado supera la longitud máxima permitida. Por favor, acórtalo e inténtalo de nuevo.';

  @override
  String get biographyIsTooLongError =>
      'La biografía ingresada supera la longitud máxima permitida. Por favor, acórtala e inténtalo de nuevo.';

  @override
  String get invalidEmailError =>
      'La dirección de correo ingresada no es válida. Por favor, ingresa un correo con formato correcto (ej. usuario@ejemplo.com).';

  @override
  String get weakPasswordError =>
      'Tu contraseña debe tener de 8 a 32 caracteres, con al menos un número y un símbolo (cualquier carácter que no sea letra, número o espacio, p. ej. ! o _), y no puede empezar ni terminar con un espacio.';

  @override
  String get userAlreadyExistsError =>
      'Ya existe una cuenta con este correo electrónico. Intenta iniciar sesión en su lugar o usa un correo diferente para registrarte.';

  @override
  String get accountCreatedLoginRequiredError =>
      'Tu cuenta fue creada. Inicia sesión para continuar.';

  @override
  String get outOfStockError =>
      'Este producto actualmente está agotado. Por favor, revisa más tarde o elige un producto diferente.';

  @override
  String get unauthorizedError =>
      'No tienes permiso para realizar esta acción. Por favor, inicia sesión con la cuenta correcta.';

  @override
  String get loginTitle => 'Cada paso cuenta.';

  @override
  String get stepRedeem => 'Canjea';

  @override
  String get stepCollect => 'Acumula';

  @override
  String get stepMove => 'Muévete';

  @override
  String get registerAction => 'Crear cuenta';

  @override
  String get loginRewardsHint =>
      'Cada km al aire libre se convierte en hojas para canjear por premios.';

  @override
  String get registerTitle => 'Empieza tu sendero.';

  @override
  String get emailHint => 'tu@email.com';

  @override
  String get loginPasswordHint => 'Tu contraseña';

  @override
  String get nameHint => '¿Cómo te llamamos?';

  @override
  String get registerPasswordHint => 'Crea una contraseña';

  @override
  String get loginSubtitle =>
      'Inicia sesión para seguir registrando tus actividades al aire libre.';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get name => 'Nombre';

  @override
  String get loginAction => 'Acceso';

  @override
  String get noAccountQuestion => '¿No tienes cuenta?';

  @override
  String get hasAccountQuestion => '¿Ya tienes cuenta?';

  @override
  String get signUp => 'Registrarse';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get defaultErrorMessage => 'Se ha producido un error.';

  @override
  String get dismiss => 'Descartar';

  @override
  String get registerSubtitle =>
      'Muévete al aire libre y convierte cada actividad en premios.';

  @override
  String get navHome => 'Inicio';

  @override
  String get navActivities => 'Actividades';

  @override
  String get navStore => 'Tienda';

  @override
  String get navProfile => 'Perfil';

  @override
  String get greetingMorning => 'Buenos días';

  @override
  String get greetingAfternoon => 'Buenas tardes';

  @override
  String get greetingEvening => 'Buenas noches';

  @override
  String leavesBalance(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hojas',
      one: '1 hoja',
    );
    return '$_temp0';
  }

  @override
  String get co2CardTitle => 'CO₂ evitado esta semana';

  @override
  String co2CarDistance(String km) {
    return '≈ $km km que no hiciste en coche';
  }

  @override
  String co2Goal(String goal) {
    return 'meta $goal kg';
  }

  @override
  String co2GoalProgress(int percent) {
    return '$percent% de la meta semanal';
  }

  @override
  String get startActivity => 'Iniciar actividad';

  @override
  String get newActivityTitle => 'Nueva actividad';

  @override
  String get storeGoalLabel => 'Tu meta';

  @override
  String get storeGoalSeeStore => 'Ver tienda';

  @override
  String storeGoalRemaining(String leaves, String price) {
    return 'Faltan $leaves de $price';
  }

  @override
  String get storeGoalReached =>
      '¡Ya tienes suficientes hojas, canjéalo en la tienda!';

  @override
  String get storeGoalEmptyTitle => 'Elige un producto como meta';

  @override
  String get storeGoalEmptyBody =>
      'Elige un producto en la tienda y sigue cuántas hojas te faltan para él.';

  @override
  String get recentTitle => 'Recientes';

  @override
  String get recentHistory => 'Historial';

  @override
  String get recentEmpty =>
      'Tus actividades aparecen aquí. ¿Qué tal empezar la primera?';

  @override
  String get activityWalking => 'Caminata';

  @override
  String get activityRunning => 'Carrera';

  @override
  String get activityCycling => 'Paseo en bici';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';
}
