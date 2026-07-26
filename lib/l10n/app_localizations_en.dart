// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Secure Notes';

  @override
  String get notes => 'Notes';

  @override
  String get addNote => 'Add Note';

  @override
  String get editNote => 'Edit Note';

  @override
  String get title => 'Title';

  @override
  String get description => 'Description';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get deleteAll => 'Delete All';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get descriptionRequired => 'Description is required';

  @override
  String get noNotes => 'No notes yet. Tap + to add one.';

  @override
  String get authenticateTitle => 'Authentication Required';

  @override
  String get authenticateReason =>
      'Please authenticate to access your secure notes.';

  @override
  String get authenticateError => 'Authentication failed or not available.';

  @override
  String get deleteAllConfirm => 'Are you sure you want to delete all notes?';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';
}
