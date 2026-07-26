// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Notas Seguras';

  @override
  String get notes => 'Notas';

  @override
  String get addNote => 'Añadir Nota';

  @override
  String get editNote => 'Editar Nota';

  @override
  String get title => 'Título';

  @override
  String get description => 'Descripción';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteAll => 'Eliminar Todo';

  @override
  String get titleRequired => 'El título es obligatorio';

  @override
  String get descriptionRequired => 'La descripción es obligatoria';

  @override
  String get noNotes => 'Aún no hay notas. Toca + para añadir una.';

  @override
  String get authenticateTitle => 'Autenticación Requerida';

  @override
  String get authenticateReason =>
      'Por favor, autentícate para acceder a tus notas seguras.';

  @override
  String get authenticateError =>
      'La autenticación falló o no está disponible.';

  @override
  String get deleteAllConfirm =>
      '¿Estás seguro de que deseas eliminar todas las notas?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';
}
