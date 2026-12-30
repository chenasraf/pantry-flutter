// GENERATED FILE, do not edit!
// ignore_for_file: annotate_overrides, non_constant_identifier_names, prefer_single_quotes, unused_element, unused_field, unnecessary_string_interpolations, unnecessary_brace_in_string_interps
import 'package:i18n/i18n.dart' as i18n;
import 'messages.i18n.dart';

String get _languageCode => 'de';
String _plural(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.plural(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);
String _ordinal(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.ordinal(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);
String _cardinal(
  int count, {
  String? zero,
  String? one,
  String? two,
  String? few,
  String? many,
  String? other,
}) => i18n.cardinal(
  count,
  _languageCode,
  zero: zero,
  one: one,
  two: two,
  few: few,
  many: many,
  other: other,
);

class MessagesDe extends Messages {
  const MessagesDe();
  String get locale => "de";
  String get languageCode => "de";
  CommonMessagesDe get common => CommonMessagesDe(this);
  LoginMessagesDe get login => LoginMessagesDe(this);
  HomeMessagesDe get home => HomeMessagesDe(this);
  NavMessagesDe get nav => NavMessagesDe(this);
  WidgetMessagesDe get widget => WidgetMessagesDe(this);
  OnboardingMessagesDe get onboarding => OnboardingMessagesDe(this);
  NotificationsIntroMessagesDe get notificationsIntro =>
      NotificationsIntroMessagesDe(this);
  AboutMessagesDe get about => AboutMessagesDe(this);
  SettingsMessagesDe get settings => SettingsMessagesDe(this);
  NotificationsMessagesDe get notifications => NotificationsMessagesDe(this);
  CategoriesMessagesDe get categories => CategoriesMessagesDe(this);
  CustomFieldsMessagesDe get customFields => CustomFieldsMessagesDe(this);
  StoresMessagesDe get stores => StoresMessagesDe(this);
  LabelsMessagesDe get labels => LabelsMessagesDe(this);
  ChecklistsMessagesDe get checklists => ChecklistsMessagesDe(this);
  ListKindsMessagesDe get listKinds => ListKindsMessagesDe(this);
  TemplatesMessagesDe get templates => TemplatesMessagesDe(this);
  StockMessagesDe get stock => StockMessagesDe(this);
  NotesWallMessagesDe get notesWall => NotesWallMessagesDe(this);
  PhotoBoardMessagesDe get photoBoard => PhotoBoardMessagesDe(this);
  ShoppingMessagesDe get shopping => ShoppingMessagesDe(this);
  ShareMessagesDe get share => ShareMessagesDe(this);
  RecurrenceMessagesDe get recurrence => RecurrenceMessagesDe(this);
  SyncMessagesDe get sync => SyncMessagesDe(this);
  MarkdownEditorMessagesDe get markdownEditor => MarkdownEditorMessagesDe(this);
  WearMessagesDe get wear => WearMessagesDe(this);
  WatchMessagesDe get watch => WatchMessagesDe(this);
  WatchTipsMessagesDe get watchTips => WatchTipsMessagesDe(this);
  TourMessagesDe get tour => TourMessagesDe(this);
  ImageActionsMessagesDe get imageActions => ImageActionsMessagesDe(this);
  SharingMessagesDe get sharing => SharingMessagesDe(this);
}

class CommonMessagesDe extends CommonMessages {
  final MessagesDe _parent;
  const CommonMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Anzeigen"
  /// ```
  String get scopeFilter => """Anzeigen""";

  /// ```dart
  /// "Alles"
  /// ```
  String get scopeEverything => """Alles""";

  /// ```dart
  /// "Nur global"
  /// ```
  String get scopeGlobalOnly => """Nur global""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get appTitle => """Pantry""";

  /// ```dart
  /// "Hinzufügen"
  /// ```
  String get add => """Hinzufügen""";

  /// ```dart
  /// "Abbrechen"
  /// ```
  String get cancel => """Abbrechen""";

  /// ```dart
  /// "Löschen"
  /// ```
  String get delete => """Löschen""";

  /// ```dart
  /// "Speichern"
  /// ```
  String get save => """Speichern""";

  /// ```dart
  /// "Erneut versuchen"
  /// ```
  String get retry => """Erneut versuchen""";

  /// ```dart
  /// "Aktualisieren"
  /// ```
  String get refresh => """Aktualisieren""";

  /// ```dart
  /// "Abmelden"
  /// ```
  String get logout => """Abmelden""";

  /// ```dart
  /// "Laden..."
  /// ```
  String get loading => """Laden...""";

  /// ```dart
  /// "Fehler"
  /// ```
  String get error => """Fehler""";

  /// ```dart
  /// "Kopieren"
  /// ```
  String get copy => """Kopieren""";

  /// ```dart
  /// "Kopiert"
  /// ```
  String get copied => """Kopiert""";

  /// ```dart
  /// "Fertig"
  /// ```
  String get closeDialog => """Fertig""";

  /// ```dart
  /// "Ausblenden"
  /// ```
  String get dismiss => """Ausblenden""";

  /// ```dart
  /// "Entfernen"
  /// ```
  String get remove => """Entfernen""";

  /// ```dart
  /// "Nichts passt zu deiner Suche."
  /// ```
  String get noSearchResults => """Nichts passt zu deiner Suche.""";

  /// ```dart
  /// "Alle auswählen"
  /// ```
  String get selectAll => """Alle auswählen""";

  /// ```dart
  /// "Auswahl aufheben"
  /// ```
  String get clearSelection => """Auswahl aufheben""";

  /// ```dart
  /// "Auswählen"
  /// ```
  String get select => """Auswählen""";

  /// ```dart
  /// "${_plural(count, one: '1 ausgewählt', many: '$count ausgewählt')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 ausgewählt', many: '$count ausgewählt')}""";

  /// ```dart
  /// "Suchen"
  /// ```
  String get search => """Suchen""";

  /// ```dart
  /// "Leeren"
  /// ```
  String get clear => """Leeren""";

  /// ```dart
  /// "Mehr"
  /// ```
  String get more => """Mehr""";

  /// ```dart
  /// "Sortieren"
  /// ```
  String get sort => """Sortieren""";

  /// ```dart
  /// "Dazu hast du keine Berechtigung"
  /// ```
  String get permissionDenied => """Dazu hast du keine Berechtigung""";

  /// ```dart
  /// "Kein Zugriff"
  /// ```
  String get noAccessTitle => """Kein Zugriff""";

  /// ```dart
  /// "Du hast noch keinen Zugriff auf Inhalte in diesem Haushalt. Eine Administratorin oder ein Administrator kann dir in der Pantry-Web-App Berechtigungen erteilen."
  /// ```
  String get noAccessBody =>
      """Du hast noch keinen Zugriff auf Inhalte in diesem Haushalt. Eine Administratorin oder ein Administrator kann dir in der Pantry-Web-App Berechtigungen erteilen.""";

  /// ```dart
  /// "Anmeldung abgelaufen"
  /// ```
  String get sessionExpiredTitle => """Anmeldung abgelaufen""";

  /// ```dart
  /// "Der Server akzeptiert deine Anmeldung nicht mehr. Deine Daten sind weiterhin vorhanden, und alle Änderungen warten, bis du dich erneut anmeldest."
  /// ```
  String get sessionExpiredBody =>
      """Der Server akzeptiert deine Anmeldung nicht mehr. Deine Daten sind weiterhin vorhanden, und alle Änderungen warten, bis du dich erneut anmeldest.""";

  /// ```dart
  /// "Erneut anmelden"
  /// ```
  String get signInAgain => """Erneut anmelden""";

  /// ```dart
  /// "Serveradresse hat sich geändert"
  /// ```
  String get serverMovedTitle => """Serveradresse hat sich geändert""";

  /// ```dart
  /// "Dein Server antwortet jetzt unter ${address}. Deine Änderungen warten hier, bis die App die neue Adresse verwendet."
  /// ```
  String serverMovedBody(String address) =>
      """Dein Server antwortet jetzt unter ${address}. Deine Änderungen warten hier, bis die App die neue Adresse verwendet.""";

  /// ```dart
  /// "Dein Server leitet Änderungen an eine andere Adresse weiter, daher können sie nicht gespeichert werden. Sie warten hier, bis du dich mit der aktuellen Serveradresse erneut anmeldest."
  /// ```
  String get serverMovedUnknownBody =>
      """Dein Server leitet Änderungen an eine andere Adresse weiter, daher können sie nicht gespeichert werden. Sie warten hier, bis du dich mit der aktuellen Serveradresse erneut anmeldest.""";

  /// ```dart
  /// "Neue Adresse verwenden"
  /// ```
  String get useNewAddress => """Neue Adresse verwenden""";
}

class LoginMessagesDe extends LoginMessages {
  final MessagesDe _parent;
  const LoginMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Mit deiner Nextcloud-Instanz verbinden"
  /// ```
  String get connectToNextcloud => """Mit deiner Nextcloud-Instanz verbinden""";

  /// ```dart
  /// "Server-URL"
  /// ```
  String get serverUrl => """Server-URL""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get serverUrlHint => """cloud.example.com""";

  /// ```dart
  /// "Verbinden"
  /// ```
  String get connect => """Verbinden""";

  /// ```dart
  /// """
  /// Warte auf Authentifizierung...
  /// Bitte melde dich in deinem Browser an.
  /// """
  /// ```
  String get waitingForAuth => """Warte auf Authentifizierung...
Bitte melde dich in deinem Browser an.""";

  /// ```dart
  /// "Verbindung zum Server fehlgeschlagen. Bitte überprüfe die URL."
  /// ```
  String get couldNotConnect =>
      """Verbindung zum Server fehlgeschlagen. Bitte überprüfe die URL.""";

  /// ```dart
  /// "Anmeldung fehlgeschlagen. Bitte versuche es erneut."
  /// ```
  String get loginFailed =>
      """Anmeldung fehlgeschlagen. Bitte versuche es erneut.""";

  /// ```dart
  /// "Details anzeigen"
  /// ```
  String get seeDetails => """Details anzeigen""";

  /// ```dart
  /// "Fehlerdetails"
  /// ```
  String get errorDetailsTitle => """Fehlerdetails""";

  /// ```dart
  /// "Nicht vertrauenswürdiges Zertifikat"
  /// ```
  String get untrustedCertTitle => """Nicht vertrauenswürdiges Zertifikat""";

  /// ```dart
  /// "${host} verwendet ein Zertifikat, dem dein Gerät nicht vertraut — meist weil es selbst signiert ist. Vergleiche den Fingerabdruck mit dem, den dir dein Server-Admin gegeben hat, bevor du ihm vertraust."
  /// ```
  String untrustedCertBody(String host) =>
      """${host} verwendet ein Zertifikat, dem dein Gerät nicht vertraut — meist weil es selbst signiert ist. Vergleiche den Fingerabdruck mit dem, den dir dein Server-Admin gegeben hat, bevor du ihm vertraust.""";

  /// ```dart
  /// "Vertraue diesem Zertifikat nur, wenn du den Fingerabdruck wiedererkennst. Einem unerwarteten Zertifikat zu vertrauen kann es einem Angreifer ermöglichen, deinen Datenverkehr mitzulesen."
  /// ```
  String get untrustedCertWarning =>
      """Vertraue diesem Zertifikat nur, wenn du den Fingerabdruck wiedererkennst. Einem unerwarteten Zertifikat zu vertrauen kann es einem Angreifer ermöglichen, deinen Datenverkehr mitzulesen.""";

  /// ```dart
  /// "Zertifikat vertrauen"
  /// ```
  String get trustCertificate => """Zertifikat vertrauen""";

  /// ```dart
  /// "SHA-256-Fingerabdruck"
  /// ```
  String get certFingerprint => """SHA-256-Fingerabdruck""";

  /// ```dart
  /// "Inhaber"
  /// ```
  String get certSubject => """Inhaber""";

  /// ```dart
  /// "Aussteller"
  /// ```
  String get certIssuer => """Aussteller""";

  /// ```dart
  /// "Gültig"
  /// ```
  String get certValidity => """Gültig""";

  /// ```dart
  /// "Stattdessen mit App-Passwort anmelden"
  /// ```
  String get useAppPassword => """Stattdessen mit App-Passwort anmelden""";

  /// ```dart
  /// "Stattdessen im Browser anmelden"
  /// ```
  String get useBrowserLogin => """Stattdessen im Browser anmelden""";

  /// ```dart
  /// "Benutzername"
  /// ```
  String get username => """Benutzername""";

  /// ```dart
  /// "App-Passwort"
  /// ```
  String get appPassword => """App-Passwort""";

  /// ```dart
  /// "Erstelle ein App-Passwort in Nextcloud unter Einstellungen → Sicherheit → Geräte & Sitzungen. Nutze dies, wenn die Browser-Anmeldung nicht startet oder dein Server ein selbstsigniertes Zertifikat verwendet."
  /// ```
  String get appPasswordHelp =>
      """Erstelle ein App-Passwort in Nextcloud unter Einstellungen → Sicherheit → Geräte & Sitzungen. Nutze dies, wenn die Browser-Anmeldung nicht startet oder dein Server ein selbstsigniertes Zertifikat verwendet.""";

  /// ```dart
  /// "Bitte gib deinen Benutzernamen und dein App-Passwort ein."
  /// ```
  String get appPasswordMissing =>
      """Bitte gib deinen Benutzernamen und dein App-Passwort ein.""";

  /// ```dart
  /// "Anmelden"
  /// ```
  String get signIn => """Anmelden""";

  /// ```dart
  /// "Server nicht erreichbar. Prüfe die Adresse sowie deine Netzwerk- oder VPN-Verbindung."
  /// ```
  String get couldNotReachServer =>
      """Server nicht erreichbar. Prüfe die Adresse sowie deine Netzwerk- oder VPN-Verbindung.""";

  /// ```dart
  /// "Der Server hat zu lange nicht geantwortet. Prüfe deine Netzwerk- oder VPN-Verbindung und versuche es erneut."
  /// ```
  String get connectionTimeout =>
      """Der Server hat zu lange nicht geantwortet. Prüfe deine Netzwerk- oder VPN-Verbindung und versuche es erneut.""";

  /// ```dart
  /// "Angemeldet, aber dieses Gerät konnte deine Anmeldung nicht speichern. Lösche den Speicher von Pantry in den Geräteeinstellungen und melde dich erneut an."
  /// ```
  String get couldNotSaveSignIn =>
      """Angemeldet, aber dieses Gerät konnte deine Anmeldung nicht speichern. Lösche den Speicher von Pantry in den Geräteeinstellungen und melde dich erneut an.""";

  /// ```dart
  /// "Das Zertifikat des Servers konnte nicht zur Überprüfung gelesen werden. Die Verbindung ist möglicherweise instabil oder der Server nicht erreichbar."
  /// ```
  String get certProbeFailed =>
      """Das Zertifikat des Servers konnte nicht zur Überprüfung gelesen werden. Die Verbindung ist möglicherweise instabil oder der Server nicht erreichbar.""";
}

class HomeMessagesDe extends HomeMessages {
  final MessagesDe _parent;
  const HomeMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Noch keine Häuser."
  /// ```
  String get noHouses => """Noch keine Häuser.""";

  /// ```dart
  /// "Häuser sind gemeinsame Bereiche für deinen Haushalt. Erstelle dein erstes Haus, um Listen, Fotos und Notizen hinzuzufügen."
  /// ```
  String get noHousesBody =>
      """Häuser sind gemeinsame Bereiche für deinen Haushalt. Erstelle dein erstes Haus, um Listen, Fotos und Notizen hinzuzufügen.""";

  /// ```dart
  /// "Haus erstellen"
  /// ```
  String get createHouse => """Haus erstellen""";

  /// ```dart
  /// "Hausname"
  /// ```
  String get houseName => """Hausname""";

  /// ```dart
  /// "Beschreibung (optional)"
  /// ```
  String get houseDescription => """Beschreibung (optional)""";

  /// ```dart
  /// "Haus konnte nicht erstellt werden."
  /// ```
  String get createHouseFailed => """Haus konnte nicht erstellt werden.""";

  /// ```dart
  /// "Häuser konnten nicht geladen werden."
  /// ```
  String get failedToLoadHouses => """Häuser konnten nicht geladen werden.""";

  /// ```dart
  /// "Pantry ist nicht installiert"
  /// ```
  String get serverAppMissingTitle => """Pantry ist nicht installiert""";

  /// ```dart
  /// "Diese App ist ein Client für die Pantry-App auf Nextcloud. Es scheint, dass Pantry noch nicht auf deinem Server installiert ist. Bitte deinen Administrator, es aus dem Nextcloud App Store zu installieren, oder installiere es selbst, wenn du Administratorzugang hast."
  /// ```
  String get serverAppMissingBody =>
      """Diese App ist ein Client für die Pantry-App auf Nextcloud. Es scheint, dass Pantry noch nicht auf deinem Server installiert ist. Bitte deinen Administrator, es aus dem Nextcloud App Store zu installieren, oder installiere es selbst, wenn du Administratorzugang hast.""";

  /// ```dart
  /// "Nextcloud-Apps öffnen"
  /// ```
  String get openAppStore => """Nextcloud-Apps öffnen""";

  /// ```dart
  /// "Mehr erfahren"
  /// ```
  String get learnMore => """Mehr erfahren""";
}

class NavMessagesDe extends NavMessages {
  final MessagesDe _parent;
  const NavMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Checklisten"
  /// ```
  String get checklists => """Checklisten""";

  /// ```dart
  /// "Checkliste"
  /// ```
  String get checklist => """Checkliste""";

  /// ```dart
  /// "Listen"
  /// ```
  String get lists => """Listen""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Fotowand"
  /// ```
  String get photoBoard => """Fotowand""";

  /// ```dart
  /// "Notizwand"
  /// ```
  String get notesWall => """Notizwand""";
}

class WidgetMessagesDe extends WidgetMessages {
  final MessagesDe _parent;
  const WidgetMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Listen auswählen"
  /// ```
  String get chooseListsTitle => """Listen auswählen""";

  /// ```dart
  /// "Wähle, welche Listen dieses Widget zeigt."
  /// ```
  String get chooseListsSubtitle =>
      """Wähle, welche Listen dieses Widget zeigt.""";

  /// ```dart
  /// "Liste auswählen"
  /// ```
  String get chooseListTitle => """Liste auswählen""";

  /// ```dart
  /// "Wähle die Liste, die dieses Widget zeigt."
  /// ```
  String get chooseListSubtitle =>
      """Wähle die Liste, die dieses Widget zeigt.""";

  /// ```dart
  /// "Keine Listen verfügbar."
  /// ```
  String get noLists => """Keine Listen verfügbar.""";

  /// ```dart
  /// "Kontrollkästchen ausblenden"
  /// ```
  String get hideCheckbox => """Kontrollkästchen ausblenden""";

  /// ```dart
  /// "Tippe auf einen Eintrag, um ihn abzuhaken. Tippe dort, wo das Kontrollkästchen war, um den Eintrag zu öffnen."
  /// ```
  String get hideCheckboxBody =>
      """Tippe auf einen Eintrag, um ihn abzuhaken. Tippe dort, wo das Kontrollkästchen war, um den Eintrag zu öffnen.""";
}

class OnboardingMessagesDe extends OnboardingMessages {
  final MessagesDe _parent;
  const OnboardingMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Weiter"
  /// ```
  String get next => """Weiter""";

  /// ```dart
  /// "Zurück"
  /// ```
  String get back => """Zurück""";

  /// ```dart
  /// "Überspringen"
  /// ```
  String get skip => """Überspringen""";

  /// ```dart
  /// "Loslegen"
  /// ```
  String get done => """Loslegen""";

  /// ```dart
  /// "Schritt ${current} von ${total}"
  /// ```
  String stepLabel(int current, int total) =>
      """Schritt ${current} von ${total}""";

  /// ```dart
  /// "Was ist neu"
  /// ```
  String get welcomeUpdateTitle => """Was ist neu""";

  /// ```dart
  /// "Checklisten im neuen Look"
  /// ```
  String get checklistsRedesignTitle => """Checklisten im neuen Look""";

  /// ```dart
  /// "Die Checklisten-Seite wurde von Grund auf neu gebaut — übersichtlicheres Layout, schnelleres Hinzufügen und Schnellaktionen für jede Zeile. Die nächsten Seiten zeigen dir, was neu ist."
  /// ```
  String get checklistsRedesignBody =>
      """Die Checklisten-Seite wurde von Grund auf neu gebaut — übersichtlicheres Layout, schnelleres Hinzufügen und Schnellaktionen für jede Zeile. Die nächsten Seiten zeigen dir, was neu ist.""";

  /// ```dart
  /// "Listen oben wechseln"
  /// ```
  String get checklistSelectorTitle => """Listen oben wechseln""";

  /// ```dart
  /// "Tippe auf den Listennamen oder das Symbol oben, um zwischen Listen zu wechseln oder eine neue zu erstellen."
  /// ```
  String get checklistSelectorBody =>
      """Tippe auf den Listennamen oder das Symbol oben, um zwischen Listen zu wechseln oder eine neue zu erstellen.""";

  /// ```dart
  /// "Tippen zum Wechseln"
  /// ```
  String get checklistSelectorHint => """Tippen zum Wechseln""";

  /// ```dart
  /// "Lebensmittel"
  /// ```
  String get mockListGroceries => """Lebensmittel""";

  /// ```dart
  /// "Baumarkt"
  /// ```
  String get mockListHardware => """Baumarkt""";

  /// ```dart
  /// "Wochenendtrip"
  /// ```
  String get mockListWeekend => """Wochenendtrip""";

  /// ```dart
  /// "${count} Einträge"
  /// ```
  String mockItemCountSummary(int count) => """${count} Einträge""";

  /// ```dart
  /// "Neue Liste"
  /// ```
  String get newListLabel => """Neue Liste""";

  /// ```dart
  /// "Wischen für schnelle Aktionen"
  /// ```
  String get swipeActionsTitle => """Wischen für schnelle Aktionen""";

  /// ```dart
  /// "Wische einen Eintrag nach rechts, um ihn abzuhaken, oder nach links, um ihn zu entfernen oder zu archivieren. Wische ganz durch, um es sofort zu erledigen – mit „Rückgängig“ gleich zur Hand, falls es ein Versehen war."
  /// ```
  String get swipeActionsBody =>
      """Wische einen Eintrag nach rechts, um ihn abzuhaken, oder nach links, um ihn zu entfernen oder zu archivieren. Wische ganz durch, um es sofort zu erledigen – mit „Rückgängig“ gleich zur Hand, falls es ein Versehen war.""";

  /// ```dart
  /// "Nach links wischen"
  /// ```
  String get swipeActionsHint => """Nach links wischen""";

  /// ```dart
  /// "Nach rechts wischen"
  /// ```
  String get swipeActionsHintBack => """Nach rechts wischen""";

  /// ```dart
  /// "Ganz durchwischen"
  /// ```
  String get swipeActionsHintFull => """Ganz durchwischen""";

  /// ```dart
  /// "Alles in einem Menü"
  /// ```
  String get contextMenuTitle => """Alles in einem Menü""";

  /// ```dart
  /// "Halte einen Eintrag, eine Liste, eine Notiz oder ein Foto gedrückt, um alles zu sehen, was du damit tun kannst. Mit der Maus geht das per Rechtsklick."
  /// ```
  String get contextMenuBody =>
      """Halte einen Eintrag, eine Liste, eine Notiz oder ein Foto gedrückt, um alles zu sehen, was du damit tun kannst. Mit der Maus geht das per Rechtsklick.""";

  /// ```dart
  /// "Gedrückt halten"
  /// ```
  String get contextMenuHintTouch => """Gedrückt halten""";

  /// ```dart
  /// "Einträge schneller hinzufügen"
  /// ```
  String get addItemsTitle => """Einträge schneller hinzufügen""";

  /// ```dart
  /// "Tippe auf das Feld unten, um einen neuen Eintrag einzugeben, und versieh ihn dann über die Chips darüber mit Kategorie, Menge, Wiederholung oder Foto."
  /// ```
  String get addItemsBody =>
      """Tippe auf das Feld unten, um einen neuen Eintrag einzugeben, und versieh ihn dann über die Chips darüber mit Kategorie, Menge, Wiederholung oder Foto.""";

  /// ```dart
  /// "Lebensmittel"
  /// ```
  String get mockComposeListName => """Lebensmittel""";

  /// ```dart
  /// "Fortschrittskarte ausblenden"
  /// ```
  String get progressHeroTitle => """Fortschrittskarte ausblenden""";

  /// ```dart
  /// "Brauchst du den Fortschrittsring oben nicht? Wisch ihn einfach weg."
  /// ```
  String get progressHeroBody =>
      """Brauchst du den Fortschrittsring oben nicht? Wisch ihn einfach weg.""";

  /// ```dart
  /// "Du holst sie jederzeit über das Listenmenü → ${toggle} zurück."
  /// ```
  String progressHeroBringBack(String toggle) =>
      """Du holst sie jederzeit über das Listenmenü → ${toggle} zurück.""";

  /// ```dart
  /// "Zum Ausblenden wischen"
  /// ```
  String get progressHeroHint => """Zum Ausblenden wischen""";

  /// ```dart
  /// "Fortschrittskarte ausblenden"
  /// ```
  String get progressHeroDismissTitle => """Fortschrittskarte ausblenden""";

  /// ```dart
  /// "Brauchst du den Fortschrittsring oben nicht? Klicke auf das X auf der Karte, um sie auszublenden."
  /// ```
  String get progressHeroDismissBody =>
      """Brauchst du den Fortschrittsring oben nicht? Klicke auf das X auf der Karte, um sie auszublenden.""";

  /// ```dart
  /// "Listen für dein Widget auswählen"
  /// ```
  String get widgetListsTitle => """Listen für dein Widget auswählen""";

  /// ```dart
  /// "Füge das Pantry-Widget zu deinem Startbildschirm hinzu, um auf einen Blick zu sehen, wie viele Einträge auf jeder Liste noch offen sind — ohne die App zu öffnen."
  /// ```
  String get widgetListsBody =>
      """Füge das Pantry-Widget zu deinem Startbildschirm hinzu, um auf einen Blick zu sehen, wie viele Einträge auf jeder Liste noch offen sind — ohne die App zu öffnen.""";

  /// ```dart
  /// "Beim Hinzufügen eines Widgets wählst du direkt seine Listen. Tippe später auf ${action}, um sie zu ändern, und füge beliebig viele Widgets hinzu — jedes mit eigenen Listen."
  /// ```
  String widgetListsHow(String action) =>
      """Beim Hinzufügen eines Widgets wählst du direkt seine Listen. Tippe später auf ${action}, um sie zu ändern, und füge beliebig viele Widgets hinzu — jedes mit eigenen Listen.""";

  /// ```dart
  /// "Listen auswählen"
  /// ```
  String get widgetListsActionLabel => """Listen auswählen""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get widgetListsWidgetTitle => """Pantry""";

  /// ```dart
  /// "${_plural(count, one: '1 offen', many: '${count} offen')}"
  /// ```
  String widgetListsWidgetItemsLeft(int count) =>
      """${_plural(count, one: '1 offen', many: '${count} offen')}""";

  /// ```dart
  /// "Alles erledigt"
  /// ```
  String get widgetListsWidgetEmpty => """Alles erledigt""";

  /// ```dart
  /// "Wichtige Notizen oben halten"
  /// ```
  String get pinnedNotesTitle => """Wichtige Notizen oben halten""";

  /// ```dart
  /// "Hefte eine Notiz über ihr Menü an – halte sie gedrückt oder klicke sie mit rechts –, damit sie oben an deiner Notizwand bleibt, über neueren Notizen."
  /// ```
  String get pinnedNotesBody =>
      """Hefte eine Notiz über ihr Menü an – halte sie gedrückt oder klicke sie mit rechts –, damit sie oben an deiner Notizwand bleibt, über neueren Notizen.""";

  /// ```dart
  /// "WLAN-Passwort"
  /// ```
  String get mockPinnedNoteTitle => """WLAN-Passwort""";

  /// ```dart
  /// """
  /// Netzwerk: Zuhause
  /// Passwort: pantry-rocks
  /// """
  /// ```
  String get mockPinnedNoteContent => """Netzwerk: Zuhause
Passwort: pantry-rocks""";

  /// ```dart
  /// "Tomaten"
  /// ```
  String get mockItemName => """Tomaten""";

  /// ```dart
  /// "x2"
  /// ```
  String get mockItemQuantity => """x2""";

  /// ```dart
  /// "Gemüse"
  /// ```
  String get mockItemCategory => """Gemüse""";

  /// ```dart
  /// "Glühbirnen"
  /// ```
  String get mockHardwareItemName => """Glühbirnen""";

  /// ```dart
  /// "Milch"
  /// ```
  String get mockBulkItemThird => """Milch""";

  /// ```dart
  /// "Brot"
  /// ```
  String get mockBulkItemFourth => """Brot""";

  /// ```dart
  /// "Alles in einer Ansicht"
  /// ```
  String get allListsTitle => """Alles in einer Ansicht""";

  /// ```dart
  /// "Öffne die Ansicht Alle Listen über den Listenwechsler, um Einträge aus allen Listen gemeinsam zu sehen. Wenn du dort einen Eintrag hinzufügst, fragt das Formular über den Listen-Chip, in welche Liste er gehören soll."
  /// ```
  String get allListsBody =>
      """Öffne die Ansicht Alle Listen über den Listenwechsler, um Einträge aus allen Listen gemeinsam zu sehen. Wenn du dort einen Eintrag hinzufügst, fragt das Formular über den Listen-Chip, in welche Liste er gehören soll.""";

  /// ```dart
  /// "Viele Einträge auf einmal hinzufügen"
  /// ```
  String get bulkAddTitle => """Viele Einträge auf einmal hinzufügen""";

  /// ```dart
  /// "Aktiviere den Mehrfach-Schalter, und das Eingabefeld wird zu einem mehrzeiligen Feld — jede Zeile wird zu einem eigenen Eintrag. Praktisch, wenn du eine Liste einfügst oder einen ganzen Einkauf auf einmal notierst."
  /// ```
  String get bulkAddBody =>
      """Aktiviere den Mehrfach-Schalter, und das Eingabefeld wird zu einem mehrzeiligen Feld — jede Zeile wird zu einem eigenen Eintrag. Praktisch, wenn du eine Liste einfügst oder einen ganzen Einkauf auf einmal notierst.""";

  /// ```dart
  /// "Mehrere Einträge auf einmal bearbeiten"
  /// ```
  String get bulkSelectTitle => """Mehrere Einträge auf einmal bearbeiten""";

  /// ```dart
  /// "Wähle im Menü eines Eintrags „Auswählen“ – oder „Einträge auswählen“ im Listenmenü –, um mit der Auswahl zu beginnen, und verschiebe, kopiere, kategorisiere oder lösche dann alles Ausgewählte auf einmal."
  /// ```
  String get bulkSelectBody =>
      """Wähle im Menü eines Eintrags „Auswählen“ – oder „Einträge auswählen“ im Listenmenü –, um mit der Auswahl zu beginnen, und verschiebe, kopiere, kategorisiere oder lösche dann alles Ausgewählte auf einmal.""";

  /// ```dart
  /// "Barcode scannen, um Einträge hinzuzufügen"
  /// ```
  String get barcodeScanTitle =>
      """Barcode scannen, um Einträge hinzuzufügen""";

  /// ```dart
  /// "Tippe in der Eingabeleiste auf die Scan-Schaltfläche und richte die Kamera auf den Barcode eines Produkts. Pantry sucht Name, Kategorie und Foto heraus und füllt sie für dich aus – oder gib die Nummer von Hand ein. Der erste Scan eines Produkts führt die Suche durch; danach ist es für alle in deinem Haushalt sofort da."
  /// ```
  String get barcodeScanBody =>
      """Tippe in der Eingabeleiste auf die Scan-Schaltfläche und richte die Kamera auf den Barcode eines Produkts. Pantry sucht Name, Kategorie und Foto heraus und füllt sie für dich aus – oder gib die Nummer von Hand ein. Der erste Scan eines Produkts führt die Suche durch; danach ist es für alle in deinem Haushalt sofort da.""";

  /// ```dart
  /// "Coca-Cola Zero"
  /// ```
  String get barcodeScanMockName => """Coca-Cola Zero""";

  /// ```dart
  /// "Getränke"
  /// ```
  String get barcodeScanMockCategory => """Getränke""";

  /// ```dart
  /// "Preise zu Artikeln hinzufügen"
  /// ```
  String get priceTitle => """Preise zu Artikeln hinzufügen""";

  /// ```dart
  /// "Geben Sie einem Artikel einen Preis – einen einzelnen Betrag oder eine Spanne – in der Währung Ihrer Wahl. Er erscheint als Chip am Artikel, und Sie können Ihre Liste nach Preis filtern, um im Budget zu bleiben."
  /// ```
  String get priceBody =>
      """Geben Sie einem Artikel einen Preis – einen einzelnen Betrag oder eine Spanne – in der Währung Ihrer Wahl. Er erscheint als Chip am Artikel, und Sie können Ihre Liste nach Preis filtern, um im Budget zu bleiben.""";

  /// ```dart
  /// "Olivenöl"
  /// ```
  String get priceMockName => """Olivenöl""";

  /// ```dart
  /// "Geschäft für Geschäft einkaufen"
  /// ```
  String get shoppingIntroTitle => """Geschäft für Geschäft einkaufen""";

  /// ```dart
  /// "Starte einen Einkauf über deine Listen, gehe die Geschäfte der Reihe nach ab und hake Artikel unterwegs ab — mit laufender Preissumme."
  /// ```
  String get shoppingIntroBody =>
      """Starte einen Einkauf über deine Listen, gehe die Geschäfte der Reihe nach ab und hake Artikel unterwegs ab — mit laufender Preissumme.""";

  /// ```dart
  /// "Supermarkt"
  /// ```
  String get shoppingMockStoreActive => """Supermarkt""";

  /// ```dart
  /// "Apotheke"
  /// ```
  String get shoppingMockStoreNext => """Apotheke""";

  /// ```dart
  /// "Kategorien pro Liste"
  /// ```
  String get categoryScopeTitle => """Kategorien pro Liste""";

  /// ```dart
  /// "Behalte eine Kategorie auf einer einzigen Liste oder mache sie global, damit sie auf jeder Liste erscheint. Neue Kategorien bleiben global, sofern du keine Liste wählst."
  /// ```
  String get categoryScopeBody =>
      """Behalte eine Kategorie auf einer einzigen Liste oder mache sie global, damit sie auf jeder Liste erscheint. Neue Kategorien bleiben global, sofern du keine Liste wählst.""";

  /// ```dart
  /// "Erscheint auf allen Listen"
  /// ```
  String get categoryScopeGlobalCaption => """Erscheint auf allen Listen""";

  /// ```dart
  /// "Erscheint nur auf dieser Liste"
  /// ```
  String get categoryScopeScopedCaption => """Erscheint nur auf dieser Liste""";

  /// ```dart
  /// "Eigene Felder"
  /// ```
  String get customFieldsTitle => """Eigene Felder""";

  /// ```dart
  /// "Erfasse die Details, die dir wichtig sind — ein Ablaufdatum, einen Gang, eine Größe. Lege ein Feld einmal für den ganzen Haushalt oder für eine einzelne Liste an, und es erscheint bei jedem Eintrag."
  /// ```
  String get customFieldsBody =>
      """Erfasse die Details, die dir wichtig sind — ein Ablaufdatum, einen Gang, eine Größe. Lege ein Feld einmal für den ganzen Haushalt oder für eine einzelne Liste an, und es erscheint bei jedem Eintrag.""";

  /// ```dart
  /// "Ablauf"
  /// ```
  String get customFieldsMockExpiry => """Ablauf""";

  /// ```dart
  /// "12. Sep."
  /// ```
  String get customFieldsMockExpiryValue => """12. Sep.""";

  /// ```dart
  /// "Gang"
  /// ```
  String get customFieldsMockAisle => """Gang""";

  /// ```dart
  /// "Milchprodukte"
  /// ```
  String get customFieldsMockAisleValue => """Milchprodukte""";

  /// ```dart
  /// "Wähle den Typ, der zu deinen Angaben passt."
  /// ```
  String get customFieldsTypesCaption =>
      """Wähle den Typ, der zu deinen Angaben passt.""";

  /// ```dart
  /// "* Erfordert Pantry für Nextcloud v${version}+"
  /// ```
  String serverRequirementNote(String version) =>
      """* Erfordert Pantry für Nextcloud v${version}+""";

  /// ```dart
  /// "Pantry am Handgelenk"
  /// ```
  String get watchTitle => """Pantry am Handgelenk""";

  /// ```dart
  /// "Es gibt eine Wear-OS-App. Deine Listen, Notizen und die Fotowand auf der Uhr, ganz ohne Empfang — und Einkäufe, die du mit dem Telefon in der Tasche gehen kannst."
  /// ```
  String get watchBody =>
      """Es gibt eine Wear-OS-App. Deine Listen, Notizen und die Fotowand auf der Uhr, ganz ohne Empfang — und Einkäufe, die du mit dem Telefon in der Tasche gehen kannst.""";

  /// ```dart
  /// "Öffne Pantry auf deiner Uhr, und sie meldet sich über dieses Telefon an. Tipps zur Bedienung findest du unter ${settings} → ${watch}."
  /// ```
  String watchHowTo(String settings, String watch) =>
      """Öffne Pantry auf deiner Uhr, und sie meldet sich über dieses Telefon an. Tipps zur Bedienung findest du unter ${settings} → ${watch}.""";

  /// ```dart
  /// "Gemeinsam einkaufen"
  /// ```
  String get joinTripTitle => """Gemeinsam einkaufen""";

  /// ```dart
  /// "Wenn jemand in deinem Haushalt gerade einkauft, bietet dir ein Banner dessen Einkauf an, statt eines zweiten eigenen. Ihr geht ihn gemeinsam durch — was eine:r von euch abhakt, ist auch für die anderen weg."
  /// ```
  String get joinTripBody =>
      """Wenn jemand in deinem Haushalt gerade einkauft, bietet dir ein Banner dessen Einkauf an, statt eines zweiten eigenen. Ihr geht ihn gemeinsam durch — was eine:r von euch abhakt, ist auch für die anderen weg.""";

  /// ```dart
  /// "Dana"
  /// ```
  String get joinTripMockHousemate => """Dana""";

  /// ```dart
  /// "Schon unterwegs? Beim Beitreten wird dein eigener Einkauf zuerst in deinem Verlauf gespeichert. Steigst du aus einem Einkauf aus, dem du beigetreten bist, läuft er für alle anderen weiter."
  /// ```
  String get joinTripHow =>
      """Schon unterwegs? Beim Beitreten wird dein eigener Einkauf zuerst in deinem Verlauf gespeichert. Steigst du aus einem Einkauf aus, dem du beigetreten bist, läuft er für alle anderen weiter.""";

  /// ```dart
  /// "Wissen, was im Schrank ist"
  /// ```
  String get inventoryTitle => """Wissen, was im Schrank ist""";

  /// ```dart
  /// "Vorräte halten fest, wie viel du von allem hast und wann es abläuft. Zähl Mengen herunter, während du sie verbrauchst, und Pantry markiert, was knapp wird oder bald abläuft."
  /// ```
  String get inventoryBody =>
      """Vorräte halten fest, wie viel du von allem hast und wann es abläuft. Zähl Mengen herunter, während du sie verbrauchst, und Pantry markiert, was knapp wird oder bald abläuft.""";

  /// ```dart
  /// "Gib einem Vorrat in seinen Einstellungen eine Nachkauf-Liste, und alles, was knapp wird oder abläuft, landet von selbst darauf. Hak es im Laden ab, und der Vorrat füllt sich wieder auf."
  /// ```
  String get inventoryHow =>
      """Gib einem Vorrat in seinen Einstellungen eine Nachkauf-Liste, und alles, was knapp wird oder abläuft, landet von selbst darauf. Hak es im Laden ab, und der Vorrat füllt sich wieder auf.""";

  /// ```dart
  /// "Eier"
  /// ```
  String get inventoryMockEggs => """Eier""";

  /// ```dart
  /// "Milch"
  /// ```
  String get inventoryMockMilk => """Milch""";

  /// ```dart
  /// "Mehl"
  /// ```
  String get inventoryMockFlour => """Mehl""";

  /// ```dart
  /// "Vorlagen für das, was du immer kaufst"
  /// ```
  String get templateTitle => """Vorlagen für das, was du immer kaufst""";

  /// ```dart
  /// "Leg Artikel, die du immer wieder hinzufügst, in einer Vorlage ab. Häng sie an eine Liste, und beim Tippen dort werden ihre Artikel samt Details vorgeschlagen."
  /// ```
  String get templateBody =>
      """Leg Artikel, die du immer wieder hinzufügst, in einer Vorlage ab. Häng sie an eine Liste, und beim Tippen dort werden ihre Artikel samt Details vorgeschlagen.""";

  /// ```dart
  /// "Um eine ganze Vorlage auf einmal zu übernehmen, öffne ihr Menü in der Listenauswahl und wähle ${apply}."
  /// ```
  String templateHow(String apply) =>
      """Um eine ganze Vorlage auf einmal zu übernehmen, öffne ihr Menü in der Listenauswahl und wähle ${apply}.""";

  /// ```dart
  /// "Wocheneinkauf"
  /// ```
  String get templateMockName => """Wocheneinkauf""";

  /// ```dart
  /// "Mi"
  /// ```
  String get templateMockTyped => """Mi""";

  /// ```dart
  /// "Milch"
  /// ```
  String get templateMockFirst => """Milch""";

  /// ```dart
  /// "Mineralwasser"
  /// ```
  String get templateMockSecond => """Mineralwasser""";

  /// ```dart
  /// "Schreib es, wie du es sagst"
  /// ```
  String get smartInputTitle => """Schreib es, wie du es sagst""";

  /// ```dart
  /// "Schreib „2 L Milch“, und Pantry trägt die Menge ein und schlägt eine Kategorie vor – nach dem, was dein Haushalt zuvor für diesen Artikel gewählt hat. Was du selbst eingibst oder auswählst, hat immer Vorrang."
  /// ```
  String get smartInputBody =>
      """Schreib „2 L Milch“, und Pantry trägt die Menge ein und schlägt eine Kategorie vor – nach dem, was dein Haushalt zuvor für diesen Artikel gewählt hat. Was du selbst eingibst oder auswählst, hat immer Vorrang.""";

  /// ```dart
  /// "Einen Vorschlag, den du nicht willst, entfernst du mit seinem ✕. Um gar keine Vorschläge mehr zu bekommen, schalte ${toggle} unter ${settings} → ${section} → ${page} aus."
  /// ```
  String smartInputHow(
    String settings,
    String section,
    String page,
    String toggle,
  ) =>
      """Einen Vorschlag, den du nicht willst, entfernst du mit seinem ✕. Um gar keine Vorschläge mehr zu bekommen, schalte ${toggle} unter ${settings} → ${section} → ${page} aus.""";

  /// ```dart
  /// "2 L Milch"
  /// ```
  String get smartInputMockTyped => """2 L Milch""";

  /// ```dart
  /// "Milch"
  /// ```
  String get smartInputMockName => """Milch""";

  /// ```dart
  /// "2 L"
  /// ```
  String get smartInputMockAmount => """2 L""";

  /// ```dart
  /// "Milchprodukte"
  /// ```
  String get smartInputMockCategory => """Milchprodukte""";

  /// ```dart
  /// "* Kategorievorschläge erfordern Pantry für Nextcloud v${version}+"
  /// ```
  String smartInputMemoryNote(String version) =>
      """* Kategorievorschläge erfordern Pantry für Nextcloud v${version}+""";
  DevOnboardingMessagesDe get dev => DevOnboardingMessagesDe(this);
}

class DevOnboardingMessagesDe extends DevOnboardingMessages {
  final OnboardingMessagesDe _parent;
  const DevOnboardingMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Onboarding anzeigen"
  /// ```
  String get showOnboarding => """Onboarding anzeigen""";

  /// ```dart
  /// "Neuigkeiten ansehen"
  /// ```
  String get pickLastSeenTitle => """Neuigkeiten ansehen""";

  /// ```dart
  /// "Wähle eine Plattform und die Version: Du siehst die Neuigkeiten und Touren, die jemand beim Update darauf dort bekommt."
  /// ```
  String get pickLastSeenBody =>
      """Wähle eine Plattform und die Version: Du siehst die Neuigkeiten und Touren, die jemand beim Update darauf dort bekommt.""";

  /// ```dart
  /// "Noch nie gesehen (neuer Benutzer)"
  /// ```
  String get neverSeen => """Noch nie gesehen (neuer Benutzer)""";

  /// ```dart
  /// "Android"
  /// ```
  String get platformAndroid => """Android""";

  /// ```dart
  /// "iPhone"
  /// ```
  String get platformIphone => """iPhone""";

  /// ```dart
  /// "Desktop"
  /// ```
  String get platformDesktop => """Desktop""";

  /// ```dart
  /// "Die ganze Tour"
  /// ```
  String get previewNewUser => """Die ganze Tour""";

  /// ```dart
  /// "Keine Neuigkeiten"
  /// ```
  String get previewNoPages => """Keine Neuigkeiten""";

  /// ```dart
  /// "${_plural(count, one: '1 Neuigkeiten-Seite', many: '$count Neuigkeiten-Seiten')}"
  /// ```
  String previewPages(int count) =>
      """${_plural(count, one: '1 Neuigkeiten-Seite', many: '$count Neuigkeiten-Seiten')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Tour', many: '$count Touren')}"
  /// ```
  String previewTours(int count) =>
      """${_plural(count, one: '1 Tour', many: '$count Touren')}""";

  /// ```dart
  /// "Alle Funktionen erzwingen"
  /// ```
  String get forceAllFeatures => """Alle Funktionen erzwingen""";

  /// ```dart
  /// "Testbenachrichtigung senden"
  /// ```
  String get sendTestNotification => """Testbenachrichtigung senden""";

  /// ```dart
  /// "Touch-Bedienung vortäuschen"
  /// ```
  String get pretendTouch => """Touch-Bedienung vortäuschen""";
}

class NotificationsIntroMessagesDe extends NotificationsIntroMessages {
  final MessagesDe _parent;
  const NotificationsIntroMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Bleib auf dem Laufenden"
  /// ```
  String get title => """Bleib auf dem Laufenden""";

  /// ```dart
  /// "Pantry kann dich benachrichtigen, wenn Haushaltsmitglieder Einträge zu Listen hinzufügen, Fotos hochladen oder Notizen hinterlassen. Benachrichtigungen werden direkt von deinem Nextcloud-Server abgerufen — nichts geht über Google oder Drittanbieter."
  /// ```
  String get body =>
      """Pantry kann dich benachrichtigen, wenn Haushaltsmitglieder Einträge zu Listen hinzufügen, Fotos hochladen oder Notizen hinterlassen. Benachrichtigungen werden direkt von deinem Nextcloud-Server abgerufen — nichts geht über Google oder Drittanbieter.""";

  /// ```dart
  /// "Benachrichtigungen über Haushaltsaktivitäten"
  /// ```
  String get bullet1 => """Benachrichtigungen über Haushaltsaktivitäten""";

  /// ```dart
  /// "Direkt von deinem Server abgerufen"
  /// ```
  String get bullet2 => """Direkt von deinem Server abgerufen""";

  /// ```dart
  /// "Funktioniert auch bei geschlossener App"
  /// ```
  String get bullet3 => """Funktioniert auch bei geschlossener App""";

  /// ```dart
  /// "Benachrichtigungen aktivieren"
  /// ```
  String get enableButton => """Benachrichtigungen aktivieren""";

  /// ```dart
  /// "Nicht jetzt"
  /// ```
  String get skipButton => """Nicht jetzt""";

  /// ```dart
  /// "Berechtigung verweigert"
  /// ```
  String get permissionDeniedTitle => """Berechtigung verweigert""";

  /// ```dart
  /// "Du kannst Benachrichtigungen später in den App-Einstellungen aktivieren. Wenn dein Gerät sie blockiert, musst du sie zuerst in den Systemeinstellungen erlauben."
  /// ```
  String get permissionDeniedBody =>
      """Du kannst Benachrichtigungen später in den App-Einstellungen aktivieren. Wenn dein Gerät sie blockiert, musst du sie zuerst in den Systemeinstellungen erlauben.""";

  /// ```dart
  /// "OK"
  /// ```
  String get ok => """OK""";
}

class AboutMessagesDe extends AboutMessages {
  final MessagesDe _parent;
  const AboutMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Über"
  /// ```
  String get title => """Über""";

  /// ```dart
  /// "Entwickler"
  /// ```
  String get developer => """Entwickler""";

  /// ```dart
  /// "Dokumentation"
  /// ```
  String get documentation => """Dokumentation""";

  /// ```dart
  /// "Tour starten"
  /// ```
  String get tour => """Tour starten""";

  /// ```dart
  /// "Das bringt dich zurück zu deinen Listen und startet dort die Tour. Die anderen Tipps, etwa für Vorräte und Einkäufe, erscheinen wieder, sobald du darauf stößt."
  /// ```
  String get tourConfirmBody =>
      """Das bringt dich zurück zu deinen Listen und startet dort die Tour. Die anderen Tipps, etwa für Vorräte und Einkäufe, erscheinen wieder, sobald du darauf stößt.""";

  /// ```dart
  /// "Tour starten"
  /// ```
  String get tourConfirmStart => """Tour starten""";

  /// ```dart
  /// "Was ist neu"
  /// ```
  String get whatsNew => """Was ist neu""";

  /// ```dart
  /// "Quellcode"
  /// ```
  String get repository => """Quellcode""";

  /// ```dart
  /// "Nextcloud-App"
  /// ```
  String get nextcloudApp => """Nextcloud-App""";

  /// ```dart
  /// "Datenschutzerklärung"
  /// ```
  String get privacyPolicy => """Datenschutzerklärung""";

  /// ```dart
  /// "Feedback & Probleme"
  /// ```
  String get feedback => """Feedback & Probleme""";

  /// ```dart
  /// "Nextcloud-Server"
  /// ```
  String get serverVersion => """Nextcloud-Server""";

  /// ```dart
  /// "Pantry auf Server"
  /// ```
  String get pantryServerVersion => """Pantry auf Server""";

  /// ```dart
  /// "Unbekannt"
  /// ```
  String get versionUnknown => """Unbekannt""";

  /// ```dart
  /// "Spendier mir einen Kaffee"
  /// ```
  String get buyMeACoffee => """Spendier mir einen Kaffee""";
}

class SettingsMessagesDe extends SettingsMessages {
  final MessagesDe _parent;
  const SettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "App-Einstellungen"
  /// ```
  String get title => """App-Einstellungen""";

  /// ```dart
  /// "Einstellungen durchsuchen"
  /// ```
  String get searchHint => """Einstellungen durchsuchen""";

  /// ```dart
  /// "Keine Einstellung passt zu deiner Suche."
  /// ```
  String get searchEmpty => """Keine Einstellung passt zu deiner Suche.""";

  /// ```dart
  /// "Allgemein"
  /// ```
  String get generalSection => """Allgemein""";

  /// ```dart
  /// "Sprache, Design und Farben"
  /// ```
  String get generalSectionBody => """Sprache, Design und Farben""";

  /// ```dart
  /// "Oberfläche"
  /// ```
  String get interfaceSection => """Oberfläche""";

  /// ```dart
  /// "Navigation, Listen, Notizen und Fotos"
  /// ```
  String get interfaceSectionBody =>
      """Navigation, Listen, Notizen und Fotos""";

  /// ```dart
  /// "Haushalt"
  /// ```
  String get houseSection => """Haushalt""";

  /// ```dart
  /// "Name, Zeiten, Papierkorb, Kategorien, Geschäfte und mehr"
  /// ```
  String get houseSectionBody =>
      """Name, Zeiten, Papierkorb, Kategorien, Geschäfte und mehr""";

  /// ```dart
  /// "Gilt für alle in ${house}."
  /// ```
  String houseBody(String house) => """Gilt für alle in ${house}.""";

  /// ```dart
  /// "Kategorien"
  /// ```
  String get houseCategories => """Kategorien""";

  /// ```dart
  /// "Einträge gruppieren und die Einkaufsreihenfolge festlegen"
  /// ```
  String get houseCategoriesBody =>
      """Einträge gruppieren und die Einkaufsreihenfolge festlegen""";

  /// ```dart
  /// "Etiketten"
  /// ```
  String get houseLabels => """Etiketten""";

  /// ```dart
  /// "Einträge listenübergreifend markieren"
  /// ```
  String get houseLabelsBody => """Einträge listenübergreifend markieren""";

  /// ```dart
  /// "Benutzerdefinierte Felder"
  /// ```
  String get houseCustomFields => """Benutzerdefinierte Felder""";

  /// ```dart
  /// "Zusätzliche Angaben zu Einträgen"
  /// ```
  String get houseCustomFieldsBody => """Zusätzliche Angaben zu Einträgen""";

  /// ```dart
  /// "Geschäfte"
  /// ```
  String get houseStores => """Geschäfte""";

  /// ```dart
  /// "Wo du einkaufst und was du dort kaufst"
  /// ```
  String get houseStoresBody => """Wo du einkaufst und was du dort kaufst""";

  /// ```dart
  /// "Einkaufserinnerungen"
  /// ```
  String get houseReminders => """Einkaufserinnerungen""";

  /// ```dart
  /// "Woran du beim Start eines Einkaufs denken willst"
  /// ```
  String get houseRemindersBody =>
      """Woran du beim Start eines Einkaufs denken willst""";

  /// ```dart
  /// "Allgemein"
  /// ```
  String get houseGeneral => """Allgemein""";

  /// ```dart
  /// "Nur die Admins des Hauses können das ändern."
  /// ```
  String get houseAdminOnly =>
      """Nur die Admins des Hauses können das ändern.""";

  /// ```dart
  /// "Beschreibung"
  /// ```
  String get houseDescriptionTitle => """Beschreibung""";

  /// ```dart
  /// "Keine Beschreibung"
  /// ```
  String get houseNoDescription => """Keine Beschreibung""";

  /// ```dart
  /// "Zeiten"
  /// ```
  String get houseTimes => """Zeiten""";

  /// ```dart
  /// "Zeitzone"
  /// ```
  String get houseTimezone => """Zeitzone""";

  /// ```dart
  /// "Die Zeiten zum Wiedereröffnen und Erinnern sowie der Tagesbeginn richten sich nach dieser Zeitzone."
  /// ```
  String get houseTimezoneBody =>
      """Die Zeiten zum Wiedereröffnen und Erinnern sowie der Tagesbeginn richten sich nach dieser Zeitzone.""";

  /// ```dart
  /// "Zeitzonen durchsuchen"
  /// ```
  String get houseTimezoneSearch => """Zeitzonen durchsuchen""";

  /// ```dart
  /// "Wiederkehrende Einträge öffnen"
  /// ```
  String get houseRecurrenceTime => """Wiederkehrende Einträge öffnen""";

  /// ```dart
  /// "Wiederkehrende Einträge werden um diese Zeit wieder fällig, in der Zeitzone des Hauses."
  /// ```
  String get houseRecurrenceTimeBody =>
      """Wiederkehrende Einträge werden um diese Zeit wieder fällig, in der Zeitzone des Hauses.""";

  /// ```dart
  /// "Wiederkehrende Einträge werden um diese Zeit wieder fällig, in der Zeitzone des Servers."
  /// ```
  String get houseRecurrenceTimeBodyServer =>
      """Wiederkehrende Einträge werden um diese Zeit wieder fällig, in der Zeitzone des Servers.""";

  /// ```dart
  /// "Datumserinnerungen"
  /// ```
  String get houseFieldReminderTime => """Datumserinnerungen""";

  /// ```dart
  /// "Erinnerungen für Datumsfelder werden um diese Zeit verschickt, in der Zeitzone des Hauses."
  /// ```
  String get houseFieldReminderTimeBody =>
      """Erinnerungen für Datumsfelder werden um diese Zeit verschickt, in der Zeitzone des Hauses.""";

  /// ```dart
  /// "Erinnerungen für Datumsfelder werden um diese Zeit verschickt, in der Zeitzone des Servers."
  /// ```
  String get houseFieldReminderTimeBodyServer =>
      """Erinnerungen für Datumsfelder werden um diese Zeit verschickt, in der Zeitzone des Servers.""";

  /// ```dart
  /// "Papierkorb"
  /// ```
  String get houseTrash => """Papierkorb""";

  /// ```dart
  /// "Im Papierkorb behalten"
  /// ```
  String get houseTrashRetention => """Im Papierkorb behalten""";

  /// ```dart
  /// "Wie lange gelöschte Listen, Einträge, Notizen und Fotos im Papierkorb bleiben, bevor sie endgültig weg sind."
  /// ```
  String get houseTrashRetentionBody =>
      """Wie lange gelöschte Listen, Einträge, Notizen und Fotos im Papierkorb bleiben, bevor sie endgültig weg sind.""";

  /// ```dart
  /// "${_plural(count, one: '1 Tag', many: '$count Tage')}"
  /// ```
  String houseTrashRetentionDays(int count) =>
      """${_plural(count, one: '1 Tag', many: '$count Tage')}""";

  /// ```dart
  /// "Bis zum Entfernen"
  /// ```
  String get houseTrashRetentionForever => """Bis zum Entfernen""";

  /// ```dart
  /// "Tage"
  /// ```
  String get houseTrashRetentionLabel => """Tage""";

  /// ```dart
  /// "Bei 0 bleiben sie, bis du sie entfernst."
  /// ```
  String get houseTrashRetentionHint =>
      """Bei 0 bleiben sie, bis du sie entfernst.""";

  /// ```dart
  /// "Gib eine ganze Zahl von 0 bis 3650 ein."
  /// ```
  String get houseTrashRetentionInvalid =>
      """Gib eine ganze Zahl von 0 bis 3650 ein.""";

  /// ```dart
  /// "Die Hauseinstellungen konnten nicht gespeichert werden."
  /// ```
  String get houseSaveFailed =>
      """Die Hauseinstellungen konnten nicht gespeichert werden.""";

  /// ```dart
  /// "Navigation"
  /// ```
  String get interfaceNavigationSection => """Navigation""";

  /// ```dart
  /// "Listen"
  /// ```
  String get interfaceListsSection => """Listen""";

  /// ```dart
  /// "Eintragsaktionen"
  /// ```
  String get interfaceItemActionsSection => """Eintragsaktionen""";

  /// ```dart
  /// "Einträge hinzufügen"
  /// ```
  String get interfaceAddingSection => """Einträge hinzufügen""";

  /// ```dart
  /// "Notizen"
  /// ```
  String get interfaceNotesSection => """Notizen""";

  /// ```dart
  /// "Fotos"
  /// ```
  String get interfacePhotosSection => """Fotos""";

  /// ```dart
  /// "Navigation & Menüs"
  /// ```
  String get interfaceNavigationPage => """Navigation & Menüs""";

  /// ```dart
  /// "Reihenfolge der Tabs, untere Schaltflächen und Menüstil"
  /// ```
  String get interfaceNavigationPageBody =>
      """Reihenfolge der Tabs, untere Schaltflächen und Menüstil""";

  /// ```dart
  /// "Eintragszeilen, Tippen, Wischen und Hinzufügen"
  /// ```
  String get interfaceListsPageBody =>
      """Eintragszeilen, Tippen, Wischen und Hinzufügen""";

  /// ```dart
  /// "Reihenfolge, Tippen und langes Drücken"
  /// ```
  String get interfaceNotesPageBody =>
      """Reihenfolge, Tippen und langes Drücken""";

  /// ```dart
  /// "Tippen und langes Drücken"
  /// ```
  String get interfacePhotosPageBody => """Tippen und langes Drücken""";

  /// ```dart
  /// "Gerät"
  /// ```
  String get interfaceDevicePage => """Gerät""";

  /// ```dart
  /// "Bildschirm eingeschaltet lassen"
  /// ```
  String get interfaceDevicePageBody => """Bildschirm eingeschaltet lassen""";

  /// ```dart
  /// "Darstellung"
  /// ```
  String get interfaceDisplaySection => """Darstellung""";

  /// ```dart
  /// "Tippen auf eine Notiz"
  /// ```
  String get noteTapAction => """Tippen auf eine Notiz""";

  /// ```dart
  /// "Was passiert, wenn du eine Notiz antippst."
  /// ```
  String get noteTapActionBody =>
      """Was passiert, wenn du eine Notiz antippst.""";

  /// ```dart
  /// "Langes Drücken auf eine Notiz"
  /// ```
  String get noteLongPressAction => """Langes Drücken auf eine Notiz""";

  /// ```dart
  /// "Was passiert, wenn du eine Notiz lange drückst, ohne sie zu ziehen."
  /// ```
  String get noteLongPressActionBody =>
      """Was passiert, wenn du eine Notiz lange drückst, ohne sie zu ziehen.""";

  /// ```dart
  /// "Tippen auf ein Foto"
  /// ```
  String get photoTapAction => """Tippen auf ein Foto""";

  /// ```dart
  /// "Was passiert, wenn du ein Foto antippst."
  /// ```
  String get photoTapActionBody =>
      """Was passiert, wenn du ein Foto antippst.""";

  /// ```dart
  /// "Langes Drücken auf ein Foto"
  /// ```
  String get photoLongPressAction => """Langes Drücken auf ein Foto""";

  /// ```dart
  /// "Was passiert, wenn du ein Foto lange drückst, ohne es zu ziehen."
  /// ```
  String get photoLongPressActionBody =>
      """Was passiert, wenn du ein Foto lange drückst, ohne es zu ziehen.""";
  GestureActionNamesSettingsMessagesDe get gestureActionNames =>
      GestureActionNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Haupttaste"
  /// ```
  String get mainButton => """Haupttaste""";

  /// ```dart
  /// "Die große Taste unten am Bildschirm."
  /// ```
  String get mainButtonBody => """Die große Taste unten am Bildschirm.""";

  /// ```dart
  /// "Seitentaste"
  /// ```
  String get sideButton => """Seitentaste""";

  /// ```dart
  /// "Die kleine Taste darüber, gut mit dem Daumen erreichbar."
  /// ```
  String get sideButtonBody =>
      """Die kleine Taste darüber, gut mit dem Daumen erreichbar.""";
  NavButtonNamesSettingsMessagesDe get navButtonNames =>
      NavButtonNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Barcode-Scan"
  /// ```
  String get interfaceBarcodeSection => """Barcode-Scan""";

  /// ```dart
  /// "Filter"
  /// ```
  String get interfaceFiltersSection => """Filter""";

  /// ```dart
  /// "Filter merken"
  /// ```
  String get listFilters => """Filter merken""";

  /// ```dart
  /// "Ob Checklisten und Bestandslisten ihre eigenen Filter behalten."
  /// ```
  String get listFiltersBody =>
      """Ob Checklisten und Bestandslisten ihre eigenen Filter behalten.""";

  /// ```dart
  /// "Getrennt für Checklisten und Bestandslisten"
  /// ```
  String get listFiltersSeparate =>
      """Getrennt für Checklisten und Bestandslisten""";

  /// ```dart
  /// "Jede Art von Liste behält die Filter, die du darauf wählst."
  /// ```
  String get listFiltersSeparateHint =>
      """Jede Art von Liste behält die Filter, die du darauf wählst.""";

  /// ```dart
  /// "Für alle Listen gemeinsam"
  /// ```
  String get listFiltersShared => """Für alle Listen gemeinsam""";

  /// ```dart
  /// "Ein gewählter Filter gilt für jede Liste."
  /// ```
  String get listFiltersSharedHint =>
      """Ein gewählter Filter gilt für jede Liste.""";

  /// ```dart
  /// "Standardaktion beim Tippen"
  /// ```
  String get defaultItemTapAction => """Standardaktion beim Tippen""";

  /// ```dart
  /// "Was passiert, wenn du eine Eintragszeile antippst."
  /// ```
  String get defaultItemTapActionBody =>
      """Was passiert, wenn du eine Eintragszeile antippst.""";
  ItemTapActionNamesSettingsMessagesDe get itemTapActionNames =>
      ItemTapActionNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Standardaktion beim langen Drücken"
  /// ```
  String get defaultItemLongPressAction =>
      """Standardaktion beim langen Drücken""";

  /// ```dart
  /// "Was passiert, wenn du eine Eintragszeile lange gedrückt hältst."
  /// ```
  String get defaultItemLongPressActionBody =>
      """Was passiert, wenn du eine Eintragszeile lange gedrückt hältst.""";
  ItemLongPressActionHintsSettingsMessagesDe get itemLongPressActionHints =>
      ItemLongPressActionHintsSettingsMessagesDe(this);
  ItemLongPressActionNamesSettingsMessagesDe get itemLongPressActionNames =>
      ItemLongPressActionNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Position des Kontrollkästchens"
  /// ```
  String get checkboxPosition => """Position des Kontrollkästchens""";

  /// ```dart
  /// "Auf welcher Seite der Zeile das Kontrollkästchen erscheint."
  /// ```
  String get checkboxPositionBody =>
      """Auf welcher Seite der Zeile das Kontrollkästchen erscheint.""";
  CheckboxPositionNamesSettingsMessagesDe get checkboxPositionNames =>
      CheckboxPositionNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Position der Eingabeleiste"
  /// ```
  String get composeBarPosition => """Position der Eingabeleiste""";

  /// ```dart
  /// "An welcher Kante der Liste die Leiste zum Hinzufügen von Einträgen sitzt."
  /// ```
  String get composeBarPositionBody =>
      """An welcher Kante der Liste die Leiste zum Hinzufügen von Einträgen sitzt.""";
  ComposeBarPositionNamesSettingsMessagesDe get composeBarPositionNames =>
      ComposeBarPositionNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Ansicht der Einträge"
  /// ```
  String get itemView => """Ansicht der Einträge""";

  /// ```dart
  /// "Einträge als Zeilen oder als Raster aus Karten anzeigen."
  /// ```
  String get itemViewBody =>
      """Einträge als Zeilen oder als Raster aus Karten anzeigen.""";
  ItemViewNamesSettingsMessagesDe get itemViewNames =>
      ItemViewNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Listendichte"
  /// ```
  String get density => """Listendichte""";

  /// ```dart
  /// "Wie viel Platz jeder Eintrag in deinen Listen einnimmt."
  /// ```
  String get densityBody =>
      """Wie viel Platz jeder Eintrag in deinen Listen einnimmt.""";
  DensityHintsSettingsMessagesDe get densityHints =>
      DensityHintsSettingsMessagesDe(this);
  DensityNamesSettingsMessagesDe get densityNames =>
      DensityNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Wischgesten"
  /// ```
  String get swipeActions => """Wischgesten""";

  /// ```dart
  /// "Wische Einträge in eine der beiden Richtungen, um Schnellaktionen anzuzeigen. Wenn aus, wandern die Aktionen in ein Menü an jedem Eintrag."
  /// ```
  String get swipeActionsBody =>
      """Wische Einträge in eine der beiden Richtungen, um Schnellaktionen anzuzeigen. Wenn aus, wandern die Aktionen in ein Menü an jedem Eintrag.""";

  /// ```dart
  /// "Nach rechts wischen (Checkliste)"
  /// ```
  String get swipeChecklistRight => """Nach rechts wischen (Checkliste)""";

  /// ```dart
  /// "Nach links wischen (Checkliste)"
  /// ```
  String get swipeChecklistLeft => """Nach links wischen (Checkliste)""";

  /// ```dart
  /// "Nach rechts wischen (Vorrat)"
  /// ```
  String get swipeInventoryRight => """Nach rechts wischen (Vorrat)""";

  /// ```dart
  /// "Nach links wischen (Vorrat)"
  /// ```
  String get swipeInventoryLeft => """Nach links wischen (Vorrat)""";

  /// ```dart
  /// "Beim Einkaufen nach rechts wischen"
  /// ```
  String get swipeShoppingRight => """Beim Einkaufen nach rechts wischen""";

  /// ```dart
  /// "Ganz durchgewischt wird es sofort ausgeführt."
  /// ```
  String get swipeSideBody =>
      """Ganz durchgewischt wird es sofort ausgeführt.""";
  SwipeActionNamesSettingsMessagesDe get swipeActionNames =>
      SwipeActionNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Eintragsaktionen"
  /// ```
  String get itemActions => """Eintragsaktionen""";

  /// ```dart
  /// "Schnellaktionen anzeigen, wenn du auf einen Eintrag zeigst. Wenn aus, erscheinen die Aktionen über eine Menütaste an jedem Eintrag."
  /// ```
  String get itemActionsBody =>
      """Schnellaktionen anzeigen, wenn du auf einen Eintrag zeigst. Wenn aus, erscheinen die Aktionen über eine Menütaste an jedem Eintrag.""";

  /// ```dart
  /// "Stil des Listenmenüs"
  /// ```
  String get listMenuStyle => """Stil des Listenmenüs""";

  /// ```dart
  /// "Wie das Listenmenü seine Aktionen zeigt: als Karten nach Kategorie oder als eine Liste mit allen Aktionen."
  /// ```
  String get listMenuStyleBody =>
      """Wie das Listenmenü seine Aktionen zeigt: als Karten nach Kategorie oder als eine Liste mit allen Aktionen.""";
  ListMenuStyleHintsSettingsMessagesDe get listMenuStyleHints =>
      ListMenuStyleHintsSettingsMessagesDe(this);
  ListMenuStyleNamesSettingsMessagesDe get listMenuStyleNames =>
      ListMenuStyleNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Lange Eintragsnamen kürzen"
  /// ```
  String get truncateItemNames => """Lange Eintragsnamen kürzen""";

  /// ```dart
  /// "Jeden Eintragsnamen einzeilig halten und mit Auslassungspunkten kürzen. Wenn aus, werden lange Namen auf mehrere Zeilen umgebrochen."
  /// ```
  String get truncateItemNamesBody =>
      """Jeden Eintragsnamen einzeilig halten und mit Auslassungspunkten kürzen. Wenn aus, werden lange Namen auf mehrere Zeilen umgebrochen.""";

  /// ```dart
  /// "Erledigte Einträge nach unten verschieben"
  /// ```
  String get notesCheckedToBottom =>
      """Erledigte Einträge nach unten verschieben""";

  /// ```dart
  /// "Wenn du einen Checklisteneintrag in einer Notiz abhakst, wird er unter die offenen Einträge verschoben. Beim Zurücksetzen wandert er wieder nach oben."
  /// ```
  String get notesCheckedToBottomBody =>
      """Wenn du einen Checklisteneintrag in einer Notiz abhakst, wird er unter die offenen Einträge verschoben. Beim Zurücksetzen wandert er wieder nach oben.""";

  /// ```dart
  /// "Bildschirm beim Einkaufen anlassen"
  /// ```
  String get keepScreenOnWhileShopping =>
      """Bildschirm beim Einkaufen anlassen""";

  /// ```dart
  /// "Der Bildschirm schaltet sich während eines Einkaufs nicht von selbst aus. Mit der Ein-/Aus-Taste kannst du ihn weiterhin ausschalten."
  /// ```
  String get keepScreenOnWhileShoppingBody =>
      """Der Bildschirm schaltet sich während eines Einkaufs nicht von selbst aus. Mit der Ein-/Aus-Taste kannst du ihn weiterhin ausschalten.""";

  /// ```dart
  /// "Beschreibung bei Einträgen"
  /// ```
  String get itemDescription => """Beschreibung bei Einträgen""";

  /// ```dart
  /// "Wo die Beschreibung eines Eintrags in seiner Zeile erscheint. Eine zu lange Beschreibung endet in beiden Fällen mit Auslassungspunkten."
  /// ```
  String get itemDescriptionBody =>
      """Wo die Beschreibung eines Eintrags in seiner Zeile erscheint. Eine zu lange Beschreibung endet in beiden Fällen mit Auslassungspunkten.""";
  ItemDescriptionHintsSettingsMessagesDe get itemDescriptionHints =>
      ItemDescriptionHintsSettingsMessagesDe(this);
  ItemDescriptionNamesSettingsMessagesDe get itemDescriptionNames =>
      ItemDescriptionNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Vorhandene Einträge beim Hinzufügen wiederverwenden"
  /// ```
  String get reuseExistingItems =>
      """Vorhandene Einträge beim Hinzufügen wiederverwenden""";

  /// ```dart
  /// "Wenn du einen Eintrag hinzufügst, der bereits in der Liste vorhanden ist, wird dieser Eintrag wiederverwendet."
  /// ```
  String get reuseExistingItemsBody =>
      """Wenn du einen Eintrag hinzufügst, der bereits in der Liste vorhanden ist, wird dieser Eintrag wiederverwendet.""";
  ReuseExistingItemsHintsSettingsMessagesDe get reuseExistingItemsHints =>
      ReuseExistingItemsHintsSettingsMessagesDe(this);
  ReuseExistingItemsNamesSettingsMessagesDe get reuseExistingItemsNames =>
      ReuseExistingItemsNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Archivierte Einträge vorschlagen"
  /// ```
  String get suggestArchivedItems => """Archivierte Einträge vorschlagen""";

  /// ```dart
  /// "Beim Hinzufügen eines Eintrags auch archivierte Einträge für Wiederverwendungsvorschläge durchsuchen. Das Wiederverwenden eines archivierten Eintrags hebt die Archivierung auf."
  /// ```
  String get suggestArchivedItemsBody =>
      """Beim Hinzufügen eines Eintrags auch archivierte Einträge für Wiederverwendungsvorschläge durchsuchen. Das Wiederverwenden eines archivierten Eintrags hebt die Archivierung auf.""";

  /// ```dart
  /// "Intelligente Eingabe"
  /// ```
  String get smartItemInput => """Intelligente Eingabe""";

  /// ```dart
  /// "Mengen wie „2 L Milch“ beim Tippen erkennen und die zuvor verwendete Kategorie und Menge vorschlagen."
  /// ```
  String get smartItemInputBody =>
      """Mengen wie „2 L Milch“ beim Tippen erkennen und die zuvor verwendete Kategorie und Menge vorschlagen.""";

  /// ```dart
  /// "Namen ausfüllen"
  /// ```
  String get barcodeFillName => """Namen ausfüllen""";

  /// ```dart
  /// "Den Produktnamen eines gescannten Barcodes als Namen des Eintrags verwenden."
  /// ```
  String get barcodeFillNameBody =>
      """Den Produktnamen eines gescannten Barcodes als Namen des Eintrags verwenden.""";

  /// ```dart
  /// "Kategorie ausfüllen"
  /// ```
  String get barcodeFillCategory => """Kategorie ausfüllen""";

  /// ```dart
  /// "Die am besten passende Kategorie für ein gescanntes Produkt auswählen."
  /// ```
  String get barcodeFillCategoryBody =>
      """Die am besten passende Kategorie für ein gescanntes Produkt auswählen.""";

  /// ```dart
  /// "Bild ausfüllen"
  /// ```
  String get barcodeFillImage => """Bild ausfüllen""";

  /// ```dart
  /// "Das Produktfoto eines gescannten Barcodes an den Eintrag anhängen."
  /// ```
  String get barcodeFillImageBody =>
      """Das Produktfoto eines gescannten Barcodes an den Eintrag anhängen.""";

  /// ```dart
  /// "Navigationsreihenfolge"
  /// ```
  String get navOrderTitle => """Navigationsreihenfolge""";

  /// ```dart
  /// "Reihenfolge der Navigationsleiste anpassen. Der erste Eintrag wird beim Start geöffnet."
  /// ```
  String get navOrderSubtitle =>
      """Reihenfolge der Navigationsleiste anpassen. Der erste Eintrag wird beim Start geöffnet.""";

  /// ```dart
  /// "Zum Neuanordnen ziehen. Der erste sichtbare Bereich wird beim Start der App geöffnet. Schalte nicht genutzte Bereiche aus, um ihren Tab auszublenden – mindestens einer muss aktiviert bleiben."
  /// ```
  String get navOrderBody =>
      """Zum Neuanordnen ziehen. Der erste sichtbare Bereich wird beim Start der App geöffnet. Schalte nicht genutzte Bereiche aus, um ihren Tab auszublenden – mindestens einer muss aktiviert bleiben.""";

  /// ```dart
  /// "Öffnet sich beim Start"
  /// ```
  String get navOrderDefaultHint => """Öffnet sich beim Start""";

  /// ```dart
  /// "Zurücksetzen"
  /// ```
  String get navOrderReset => """Zurücksetzen""";

  /// ```dart
  /// "Artikeldetails"
  /// ```
  String get visibleChipsTitle => """Artikeldetails""";

  /// ```dart
  /// "Wählen Sie, welche Details bei jedem Artikel angezeigt werden."
  /// ```
  String get visibleChipsSubtitle =>
      """Wählen Sie, welche Details bei jedem Artikel angezeigt werden.""";

  /// ```dart
  /// "Deaktivieren Sie alle Details, die nicht als Chip in den Artikelzeilen erscheinen sollen."
  /// ```
  String get visibleChipsBody =>
      """Deaktivieren Sie alle Details, die nicht als Chip in den Artikelzeilen erscheinen sollen.""";

  /// ```dart
  /// "Zurücksetzen"
  /// ```
  String get visibleChipsReset => """Zurücksetzen""";
  ChipNamesSettingsMessagesDe get chipNames =>
      ChipNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Sprache"
  /// ```
  String get language => """Sprache""";

  /// ```dart
  /// "Systemstandard"
  /// ```
  String get systemLanguage => """Systemstandard""";

  /// ```dart
  /// "Design"
  /// ```
  String get theme => """Design""";
  ThemeNamesSettingsMessagesDe get themeNames =>
      ThemeNamesSettingsMessagesDe(this);

  /// ```dart
  /// "Nextcloud-Designfarbe verwenden"
  /// ```
  String get useServerThemeColor => """Nextcloud-Designfarbe verwenden""";

  /// ```dart
  /// "Färbt die App mit der Designfarbe deines Nextcloud-Benutzers. Ausschalten, um die eigenen Farben der App zu verwenden."
  /// ```
  String get useServerThemeColorBody =>
      """Färbt die App mit der Designfarbe deines Nextcloud-Benutzers. Ausschalten, um die eigenen Farben der App zu verwenden.""";

  /// ```dart
  /// "Geöffnetes Haus synchronisieren"
  /// ```
  String get syncLastHouse => """Geöffnetes Haus synchronisieren""";

  /// ```dart
  /// "Öffnet das Haus, das du zuletzt auf einem beliebigen Gerät genutzt hast, und lässt die Web-App und deine anderen Geräte diesem hier folgen. Ausschalten, um hier ein eigenes Haus zu behalten."
  /// ```
  String get syncLastHouseBody =>
      """Öffnet das Haus, das du zuletzt auf einem beliebigen Gerät genutzt hast, und lässt die Web-App und deine anderen Geräte diesem hier folgen. Ausschalten, um hier ein eigenes Haus zu behalten.""";

  /// ```dart
  /// "Benachrichtigungen"
  /// ```
  String get notificationsSection => """Benachrichtigungen""";

  /// ```dart
  /// "Hinweise und wie oft nach Aktivität gesucht wird"
  /// ```
  String get notificationsSectionBody =>
      """Hinweise und wie oft nach Aktivität gesucht wird""";

  /// ```dart
  /// "Benachrichtigungen aktivieren"
  /// ```
  String get enableNotifications => """Benachrichtigungen aktivieren""";

  /// ```dart
  /// "Zeige Benachrichtigungen, wenn Haushaltsmitglieder Inhalte hinzufugen oder aktualisieren."
  /// ```
  String get enableNotificationsBody =>
      """Zeige Benachrichtigungen, wenn Haushaltsmitglieder Inhalte hinzufugen oder aktualisieren.""";

  /// ```dart
  /// "Auf neue Aktivität prüfen"
  /// ```
  String get pollInterval => """Auf neue Aktivität prüfen""";

  /// ```dart
  /// "Alle 15 Minuten"
  /// ```
  String get pollInterval15m => """Alle 15 Minuten""";

  /// ```dart
  /// "Alle 30 Minuten"
  /// ```
  String get pollInterval30m => """Alle 30 Minuten""";

  /// ```dart
  /// "Stündlich"
  /// ```
  String get pollInterval1h => """Stündlich""";

  /// ```dart
  /// "Alle 2 Stunden"
  /// ```
  String get pollInterval2h => """Alle 2 Stunden""";

  /// ```dart
  /// "Alle 6 Stunden"
  /// ```
  String get pollInterval6h => """Alle 6 Stunden""";

  /// ```dart
  /// "Benachrichtigungsberechtigung wurde verweigert. Aktiviere sie in den Systemeinstellungen."
  /// ```
  String get permissionDenied =>
      """Benachrichtigungsberechtigung wurde verweigert. Aktiviere sie in den Systemeinstellungen.""";

  /// ```dart
  /// "Zustellung"
  /// ```
  String get delivery => """Zustellung""";

  /// ```dart
  /// "Regelmäßige Abfrage"
  /// ```
  String get deliveryPolling => """Regelmäßige Abfrage""";

  /// ```dart
  /// "UnifiedPush"
  /// ```
  String get deliveryUnifiedPush => """UnifiedPush""";

  /// ```dart
  /// "Pantry fragt deinen Server regelmäßig nach neuen Aktivitäten ab."
  /// ```
  String get deliveryPollingBody =>
      """Pantry fragt deinen Server regelmäßig nach neuen Aktivitäten ab.""";

  /// ```dart
  /// "Verbindung über ${distributor} wird hergestellt…"
  /// ```
  String deliveryConnecting(String distributor) =>
      """Verbindung über ${distributor} wird hergestellt…""";

  /// ```dart
  /// "Benachrichtigungen kommen sofort über ${distributor} an."
  /// ```
  String deliveryActive(String distributor) =>
      """Benachrichtigungen kommen sofort über ${distributor} an.""";

  /// ```dart
  /// "Kein UnifiedPush-Distributor verfügbar. Pantry fragt regelmäßig ab, bis einer eingerichtet ist."
  /// ```
  String get deliveryNoDistributor =>
      """Kein UnifiedPush-Distributor verfügbar. Pantry fragt regelmäßig ab, bis einer eingerichtet ist.""";

  /// ```dart
  /// "Dein Server unterstützt kein Web Push. Pantry fragt stattdessen regelmäßig ab."
  /// ```
  String get deliveryServerUnsupported =>
      """Dein Server unterstützt kein Web Push. Pantry fragt stattdessen regelmäßig ab.""";

  /// ```dart
  /// "Push-Benachrichtigungen konnten nicht abonniert werden. Pantry fragt stattdessen regelmäßig ab."
  /// ```
  String get deliveryFailed =>
      """Push-Benachrichtigungen konnten nicht abonniert werden. Pantry fragt stattdessen regelmäßig ab.""";

  /// ```dart
  /// "Distributor installieren"
  /// ```
  String get noDistributorTitle => """Distributor installieren""";

  /// ```dart
  /// "UnifiedPush stellt Benachrichtigungen über eine separate Distributor-App zu, etwa ntfy, NextPush oder Sunup. Installiere eine davon und wähle dann erneut UnifiedPush."
  /// ```
  String get noDistributorBody =>
      """UnifiedPush stellt Benachrichtigungen über eine separate Distributor-App zu, etwa ntfy, NextPush oder Sunup. Installiere eine davon und wähle dann erneut UnifiedPush.""";

  /// ```dart
  /// "Distributor auswählen"
  /// ```
  String get chooseDistributor => """Distributor auswählen""";

  /// ```dart
  /// "Mehr erfahren"
  /// ```
  String get learnMore => """Mehr erfahren""";

  /// ```dart
  /// "Dein Server unterstützt kein Web Push. Dafür ist Nextcloud 34 oder neuer nötig, mit erlaubtem Web Push unter Verwaltungseinstellungen → Benachrichtigungen."
  /// ```
  String get serverNoWebPush =>
      """Dein Server unterstützt kein Web Push. Dafür ist Nextcloud 34 oder neuer nötig, mit erlaubtem Web Push unter Verwaltungseinstellungen → Benachrichtigungen.""";

  /// ```dart
  /// "Das dauert länger als üblich. Prüfe, ob ${distributor} läuft und mit seinem Server verbunden ist."
  /// ```
  String connectingSlow(String distributor) =>
      """Das dauert länger als üblich. Prüfe, ob ${distributor} läuft und mit seinem Server verbunden ist.""";

  /// ```dart
  /// "Sofortige Benachrichtigungen sind aktiv."
  /// ```
  String get deliveryEnabled => """Sofortige Benachrichtigungen sind aktiv.""";

  /// ```dart
  /// "UnifiedPush einrichten"
  /// ```
  String get pushSetup => """UnifiedPush einrichten""";

  /// ```dart
  /// "Was sofortige Benachrichtigungen brauchen"
  /// ```
  String get pushSetupSubtitle =>
      """Was sofortige Benachrichtigungen brauchen""";

  /// ```dart
  /// "Installiere eine UnifiedPush-Distributor-App, etwa ntfy, NextPush oder Sunup."
  /// ```
  String get pushSetupStep1 =>
      """Installiere eine UnifiedPush-Distributor-App, etwa ntfy, NextPush oder Sunup.""";

  /// ```dart
  /// "Dein Server braucht Nextcloud 34 oder neuer, mit Web Push, das eine Administratorin oder ein Administrator unter Verwaltungseinstellungen → Benachrichtigungen erlaubt hat."
  /// ```
  String get pushSetupStep2 =>
      """Dein Server braucht Nextcloud 34 oder neuer, mit Web Push, das eine Administratorin oder ein Administrator unter Verwaltungseinstellungen → Benachrichtigungen erlaubt hat.""";

  /// ```dart
  /// "Wähle unter Zustellung UnifiedPush und dann deinen Distributor."
  /// ```
  String get pushSetupStep3 =>
      """Wähle unter Zustellung UnifiedPush und dann deinen Distributor.""";

  /// ```dart
  /// "Bis dein Server das Abonnement bestätigt, prüft Pantry weiterhin nach Zeitplan."
  /// ```
  String get pushSetupNote =>
      """Bis dein Server das Abonnement bestätigt, prüft Pantry weiterhin nach Zeitplan.""";

  /// ```dart
  /// "Automatische Aktualisierung"
  /// ```
  String get refreshSection => """Automatische Aktualisierung""";

  /// ```dart
  /// "Wie oft jeder Bildschirm den Server auf Änderungen prüft, während du ihn ansiehst. Zum manuellen Aktualisieren kannst du jederzeit nach unten ziehen."
  /// ```
  String get refreshSectionBody =>
      """Wie oft jeder Bildschirm den Server auf Änderungen prüft, während du ihn ansiehst. Zum manuellen Aktualisieren kannst du jederzeit nach unten ziehen.""";

  /// ```dart
  /// "Wie oft jeder Bildschirm nach Änderungen sucht"
  /// ```
  String get refreshSectionSubtitle =>
      """Wie oft jeder Bildschirm nach Änderungen sucht""";

  /// ```dart
  /// "Listen"
  /// ```
  String get checklistRefresh => """Listen""";

  /// ```dart
  /// "Notizen"
  /// ```
  String get notesRefresh => """Notizen""";

  /// ```dart
  /// "Fotos"
  /// ```
  String get photosRefresh => """Fotos""";

  /// ```dart
  /// "Einkaufsmodus"
  /// ```
  String get shoppingRefresh => """Einkaufsmodus""";

  /// ```dart
  /// "Aus"
  /// ```
  String get refreshOff => """Aus""";

  /// ```dart
  /// "Wie Listen"
  /// ```
  String get refreshInherit => """Wie Listen""";

  /// ```dart
  /// "Alle 15 Sekunden"
  /// ```
  String get refresh15s => """Alle 15 Sekunden""";

  /// ```dart
  /// "Alle 30 Sekunden"
  /// ```
  String get refresh30s => """Alle 30 Sekunden""";

  /// ```dart
  /// "Jede Minute"
  /// ```
  String get refresh1m => """Jede Minute""";

  /// ```dart
  /// "Alle 2 Minuten"
  /// ```
  String get refresh2m => """Alle 2 Minuten""";

  /// ```dart
  /// "Alle 5 Minuten"
  /// ```
  String get refresh5m => """Alle 5 Minuten""";

  /// ```dart
  /// "Uhr"
  /// ```
  String get watchSection => """Uhr""";

  /// ```dart
  /// "Eine Wear OS Uhr koppeln und anmelden"
  /// ```
  String get watchSubtitle => """Eine Wear OS Uhr koppeln und anmelden""";
  DiagnosticsSettingsMessagesDe get diagnostics =>
      DiagnosticsSettingsMessagesDe(this);
}

class GestureActionNamesSettingsMessagesDe
    extends GestureActionNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const GestureActionNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Öffnen"
  /// ```
  String get open => """Öffnen""";

  /// ```dart
  /// "Bearbeiten"
  /// ```
  String get edit => """Bearbeiten""";

  /// ```dart
  /// "Aktionen anzeigen"
  /// ```
  String get menu => """Aktionen anzeigen""";

  /// ```dart
  /// "Auswählen"
  /// ```
  String get select => """Auswählen""";

  /// ```dart
  /// "Nichts"
  /// ```
  String get none => """Nichts""";
}

class NavButtonNamesSettingsMessagesDe extends NavButtonNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const NavButtonNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Suchen"
  /// ```
  String get search => """Suchen""";

  /// ```dart
  /// "Nichts"
  /// ```
  String get none => """Nichts""";

  /// ```dart
  /// "Neue Notiz"
  /// ```
  String get addNote => """Neue Notiz""";

  /// ```dart
  /// "Foto hinzufügen"
  /// ```
  String get addPhoto => """Foto hinzufügen""";
}

class ItemTapActionNamesSettingsMessagesDe
    extends ItemTapActionNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ItemTapActionNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Als erledigt markieren"
  /// ```
  String get done => """Als erledigt markieren""";

  /// ```dart
  /// "Anzeigen"
  /// ```
  String get view => """Anzeigen""";

  /// ```dart
  /// "Bearbeiten"
  /// ```
  String get edit => """Bearbeiten""";

  /// ```dart
  /// "Keine"
  /// ```
  String get none => """Keine""";
}

class ItemLongPressActionHintsSettingsMessagesDe
    extends ItemLongPressActionHintsSettingsMessages {
  final SettingsMessagesDe _parent;
  const ItemLongPressActionHintsSettingsMessagesDe(this._parent)
    : super(_parent);

  /// ```dart
  /// "Öffnet die Aktionen des Eintrags. Halten und ziehen zum Umsortieren."
  /// ```
  String get menu =>
      """Öffnet die Aktionen des Eintrags. Halten und ziehen zum Umsortieren.""";

  /// ```dart
  /// "Startet die Auswahl von Einträgen. Halten und ziehen zum Umsortieren."
  /// ```
  String get multiselect =>
      """Startet die Auswahl von Einträgen. Halten und ziehen zum Umsortieren.""";
}

class ItemLongPressActionNamesSettingsMessagesDe
    extends ItemLongPressActionNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ItemLongPressActionNamesSettingsMessagesDe(this._parent)
    : super(_parent);

  /// ```dart
  /// "Aktionen anzeigen/Neu anordnen"
  /// ```
  String get menu => """Aktionen anzeigen/Neu anordnen""";

  /// ```dart
  /// "Mehrfachauswahl/Neu anordnen"
  /// ```
  String get multiselect => """Mehrfachauswahl/Neu anordnen""";

  /// ```dart
  /// "Als erledigt markieren"
  /// ```
  String get done => """Als erledigt markieren""";

  /// ```dart
  /// "Anzeigen"
  /// ```
  String get view => """Anzeigen""";

  /// ```dart
  /// "Bearbeiten"
  /// ```
  String get edit => """Bearbeiten""";

  /// ```dart
  /// "Keine"
  /// ```
  String get none => """Keine""";
}

class CheckboxPositionNamesSettingsMessagesDe
    extends CheckboxPositionNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const CheckboxPositionNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Anfang"
  /// ```
  String get start => """Anfang""";

  /// ```dart
  /// "Ende"
  /// ```
  String get end => """Ende""";
}

class ComposeBarPositionNamesSettingsMessagesDe
    extends ComposeBarPositionNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ComposeBarPositionNamesSettingsMessagesDe(this._parent)
    : super(_parent);

  /// ```dart
  /// "Unten"
  /// ```
  String get bottom => """Unten""";

  /// ```dart
  /// "Oben"
  /// ```
  String get top => """Oben""";
}

class ItemViewNamesSettingsMessagesDe extends ItemViewNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ItemViewNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Karten"
  /// ```
  String get cards => """Karten""";
}

class DensityHintsSettingsMessagesDe extends DensityHintsSettingsMessages {
  final SettingsMessagesDe _parent;
  const DensityHintsSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Großzügige Zeilen, leicht anzutippen."
  /// ```
  String get normal => """Großzügige Zeilen, leicht anzutippen.""";

  /// ```dart
  /// "Engere Zeilen, damit mehr auf den Bildschirm passen."
  /// ```
  String get dense =>
      """Engere Zeilen, damit mehr auf den Bildschirm passen.""";

  /// ```dart
  /// "Die meisten Zeilen auf dem Bildschirm, mit kleineren Tippflächen."
  /// ```
  String get compact =>
      """Die meisten Zeilen auf dem Bildschirm, mit kleineren Tippflächen.""";
}

class DensityNamesSettingsMessagesDe extends DensityNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const DensityNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Normal"
  /// ```
  String get normal => """Normal""";

  /// ```dart
  /// "Kompakt"
  /// ```
  String get dense => """Kompakt""";

  /// ```dart
  /// "Sehr kompakt"
  /// ```
  String get compact => """Sehr kompakt""";
}

class SwipeActionNamesSettingsMessagesDe
    extends SwipeActionNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const SwipeActionNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Abhaken"
  /// ```
  String get done => """Abhaken""";

  /// ```dart
  /// "Erneuern"
  /// ```
  String get renew => """Erneuern""";

  /// ```dart
  /// "Anzeigen"
  /// ```
  String get view => """Anzeigen""";

  /// ```dart
  /// "Bearbeiten"
  /// ```
  String get edit => """Bearbeiten""";

  /// ```dart
  /// "Verschieben"
  /// ```
  String get move => """Verschieben""";

  /// ```dart
  /// "Kopieren"
  /// ```
  String get copy => """Kopieren""";

  /// ```dart
  /// "Archivieren"
  /// ```
  String get archive => """Archivieren""";

  /// ```dart
  /// "Entfernen"
  /// ```
  String get delete => """Entfernen""";

  /// ```dart
  /// "Nichts"
  /// ```
  String get none => """Nichts""";
}

class ListMenuStyleHintsSettingsMessagesDe
    extends ListMenuStyleHintsSettingsMessages {
  final SettingsMessagesDe _parent;
  const ListMenuStyleHintsSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Aktionen nach Zweck in Karten gruppiert."
  /// ```
  String get grid => """Aktionen nach Zweck in Karten gruppiert.""";

  /// ```dart
  /// "Alle Aktionen in einer scrollbaren Liste."
  /// ```
  String get list => """Alle Aktionen in einer scrollbaren Liste.""";
}

class ListMenuStyleNamesSettingsMessagesDe
    extends ListMenuStyleNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ListMenuStyleNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Karten"
  /// ```
  String get grid => """Karten""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";
}

class ItemDescriptionHintsSettingsMessagesDe
    extends ItemDescriptionHintsSettingsMessages {
  final SettingsMessagesDe _parent;
  const ItemDescriptionHintsSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Ein kleines Symbol zeigt, dass ein Eintrag eine Beschreibung hat. Öffne den Eintrag, um sie zu lesen."
  /// ```
  String get off =>
      """Ein kleines Symbol zeigt, dass ein Eintrag eine Beschreibung hat. Öffne den Eintrag, um sie zu lesen.""";

  /// ```dart
  /// "Die Beschreibung steht unter dem Namen des Eintrags."
  /// ```
  String get line => """Die Beschreibung steht unter dem Namen des Eintrags.""";

  /// ```dart
  /// "Die Beschreibung steht im Notiz-Chip bei den Details des Eintrags."
  /// ```
  String get chip =>
      """Die Beschreibung steht im Notiz-Chip bei den Details des Eintrags.""";
}

class ItemDescriptionNamesSettingsMessagesDe
    extends ItemDescriptionNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ItemDescriptionNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Nur Notizsymbol"
  /// ```
  String get off => """Nur Notizsymbol""";

  /// ```dart
  /// "In einer eigenen Zeile"
  /// ```
  String get line => """In einer eigenen Zeile""";

  /// ```dart
  /// "Im Notiz-Chip"
  /// ```
  String get chip => """Im Notiz-Chip""";
}

class ReuseExistingItemsHintsSettingsMessagesDe
    extends ReuseExistingItemsHintsSettingsMessages {
  final SettingsMessagesDe _parent;
  const ReuseExistingItemsHintsSettingsMessagesDe(this._parent)
    : super(_parent);

  /// ```dart
  /// "Fragt, ob der vorhandene Eintrag verwendet oder ein neuer hinzugefügt werden soll."
  /// ```
  String get ask =>
      """Fragt, ob der vorhandene Eintrag verwendet oder ein neuer hinzugefügt werden soll.""";

  /// ```dart
  /// "Verwendet den vorhandenen Eintrag ohne Nachfrage."
  /// ```
  String get reuse => """Verwendet den vorhandenen Eintrag ohne Nachfrage.""";

  /// ```dart
  /// "Fügt immer einen neuen Eintrag hinzu."
  /// ```
  String get never => """Fügt immer einen neuen Eintrag hinzu.""";
}

class ReuseExistingItemsNamesSettingsMessagesDe
    extends ReuseExistingItemsNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ReuseExistingItemsNamesSettingsMessagesDe(this._parent)
    : super(_parent);

  /// ```dart
  /// "Immer fragen"
  /// ```
  String get ask => """Immer fragen""";

  /// ```dart
  /// "Immer wiederverwenden"
  /// ```
  String get reuse => """Immer wiederverwenden""";

  /// ```dart
  /// "Nie wiederverwenden"
  /// ```
  String get never => """Nie wiederverwenden""";
}

class ChipNamesSettingsMessagesDe extends ChipNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ChipNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Kategorie"
  /// ```
  String get category => """Kategorie""";

  /// ```dart
  /// "Geschäft"
  /// ```
  String get store => """Geschäft""";

  /// ```dart
  /// "Etikett"
  /// ```
  String get label => """Etikett""";

  /// ```dart
  /// "Menge"
  /// ```
  String get quantity => """Menge""";

  /// ```dart
  /// "Preis"
  /// ```
  String get price => """Preis""";

  /// ```dart
  /// "Beschreibung"
  /// ```
  String get note => """Beschreibung""";

  /// ```dart
  /// "Einmalig"
  /// ```
  String get oneTime => """Einmalig""";

  /// ```dart
  /// "Wiederkehrend"
  /// ```
  String get recurring => """Wiederkehrend""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";
}

class ThemeNamesSettingsMessagesDe extends ThemeNamesSettingsMessages {
  final SettingsMessagesDe _parent;
  const ThemeNamesSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Systemstandard"
  /// ```
  String get system => """Systemstandard""";

  /// ```dart
  /// "Hell"
  /// ```
  String get light => """Hell""";

  /// ```dart
  /// "Dunkel"
  /// ```
  String get dark => """Dunkel""";
}

class DiagnosticsSettingsMessagesDe extends DiagnosticsSettingsMessages {
  final SettingsMessagesDe _parent;
  const DiagnosticsSettingsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Diagnoseprotokoll"
  /// ```
  String get title => """Diagnoseprotokoll""";

  /// ```dart
  /// "Ein anonymisiertes Protokoll für Fehlerberichte ansehen und teilen"
  /// ```
  String get subtitle =>
      """Ein anonymisiertes Protokoll für Fehlerberichte ansehen und teilen""";

  /// ```dart
  /// "Pantry führt auf diesem Gerät ein kurzes Protokoll seiner Anfragen, Synchronisierungen und Fehler. Serveradressen, Benutzernamen, Passwörter und Tokens werden maskiert, und der Inhalt deiner Listen, Einträge und Notizen wird nie aufgezeichnet. Teile es, wenn du ein Problem meldest."
  /// ```
  String get body =>
      """Pantry führt auf diesem Gerät ein kurzes Protokoll seiner Anfragen, Synchronisierungen und Fehler. Serveradressen, Benutzernamen, Passwörter und Tokens werden maskiert, und der Inhalt deiner Listen, Einträge und Notizen wird nie aufgezeichnet. Teile es, wenn du ein Problem meldest.""";

  /// ```dart
  /// "Dieses Gerät"
  /// ```
  String get thisDevice => """Dieses Gerät""";

  /// ```dart
  /// "Uhr"
  /// ```
  String get watch => """Uhr""";

  /// ```dart
  /// "Nur Probleme"
  /// ```
  String get problemsOnly => """Nur Probleme""";

  /// ```dart
  /// "Noch nichts protokolliert"
  /// ```
  String get empty => """Noch nichts protokolliert""";

  /// ```dart
  /// "Protokoll kopiert"
  /// ```
  String get copied => """Protokoll kopiert""";

  /// ```dart
  /// "Teilen"
  /// ```
  String get share => """Teilen""";

  /// ```dart
  /// "Protokoll konnte nicht geteilt werden"
  /// ```
  String get shareFailed => """Protokoll konnte nicht geteilt werden""";

  /// ```dart
  /// "Protokoll löschen?"
  /// ```
  String get clearTitle => """Protokoll löschen?""";

  /// ```dart
  /// "Dadurch wird alles gelöscht, was bisher auf diesem Gerät protokolliert wurde."
  /// ```
  String get clearBody =>
      """Dadurch wird alles gelöscht, was bisher auf diesem Gerät protokolliert wurde.""";

  /// ```dart
  /// "Uhr wird abgefragt…"
  /// ```
  String get watchLoading => """Uhr wird abgefragt…""";

  /// ```dart
  /// "Deine Uhr ist nicht erreichbar. Öffne Pantry auf der Uhr und versuche es erneut."
  /// ```
  String get watchUnavailable =>
      """Deine Uhr ist nicht erreichbar. Öffne Pantry auf der Uhr und versuche es erneut.""";
}

class NotificationsMessagesDe extends NotificationsMessages {
  final MessagesDe _parent;
  const NotificationsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Benachrichtigungen"
  /// ```
  String get title => """Benachrichtigungen""";

  /// ```dart
  /// "Keine neuen Benachrichtigungen."
  /// ```
  String get empty => """Keine neuen Benachrichtigungen.""";

  /// ```dart
  /// "Benachrichtigungen konnten nicht geladen werden."
  /// ```
  String get failedToLoad =>
      """Benachrichtigungen konnten nicht geladen werden.""";

  /// ```dart
  /// "Alle verwerfen"
  /// ```
  String get dismissAll => """Alle verwerfen""";

  /// ```dart
  /// "gerade eben"
  /// ```
  String get justNow => """gerade eben""";

  /// ```dart
  /// "Benachrichtigung verworfen"
  /// ```
  String get dismissed => """Benachrichtigung verworfen""";

  /// ```dart
  /// "vor ${count} Min."
  /// ```
  String minutesAgo(int count) => """vor ${count} Min.""";

  /// ```dart
  /// "vor ${count} Std."
  /// ```
  String hoursAgo(int count) => """vor ${count} Std.""";

  /// ```dart
  /// "vor ${count} T."
  /// ```
  String daysAgo(int count) => """vor ${count} T.""";
}

class CategoriesMessagesDe extends CategoriesMessages {
  final MessagesDe _parent;
  const CategoriesMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Kategorien verwalten"
  /// ```
  String get manageTitle => """Kategorien verwalten""";

  /// ```dart
  /// "Noch keine Kategorien."
  /// ```
  String get noCategories => """Noch keine Kategorien.""";

  /// ```dart
  /// "Kategorie bearbeiten"
  /// ```
  String get editTitle => """Kategorie bearbeiten""";

  /// ```dart
  /// "Neue Kategorie"
  /// ```
  String get addTitle => """Neue Kategorie""";

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "Symbol"
  /// ```
  String get icon => """Symbol""";

  /// ```dart
  /// "Farbe"
  /// ```
  String get color => """Farbe""";

  /// ```dart
  /// "Kategorie konnte nicht gespeichert werden."
  /// ```
  String get saveFailed => """Kategorie konnte nicht gespeichert werden.""";

  /// ```dart
  /// "Kategorie konnte nicht gelöscht werden."
  /// ```
  String get deleteFailed => """Kategorie konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Diese Kategorie löschen?"
  /// ```
  String get deleteConfirm => """Diese Kategorie löschen?""";

  /// ```dart
  /// "Einträge in dieser Kategorie werden unkategorisiert. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get deleteConfirmBody =>
      """Einträge in dieser Kategorie werden unkategorisiert. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Alle Listen (global)"
  /// ```
  String get globalList => """Alle Listen (global)""";

  /// ```dart
  /// "Eine Kategorie mit diesem Namen gibt es bereits"
  /// ```
  String get nameTaken => """Eine Kategorie mit diesem Namen gibt es bereits""";
  SortCategoriesMessagesDe get sort => SortCategoriesMessagesDe(this);
  StoreOrderCategoriesMessagesDe get storeOrder =>
      StoreOrderCategoriesMessagesDe(this);
}

class SortCategoriesMessagesDe extends SortCategoriesMessages {
  final CategoriesMessagesDe _parent;
  const SortCategoriesMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get nameAZ => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get nameZA => """Name Z–A""";

  /// ```dart
  /// "Benutzerdefiniert"
  /// ```
  String get custom => """Benutzerdefiniert""";
}

class StoreOrderCategoriesMessagesDe extends StoreOrderCategoriesMessages {
  final CategoriesMessagesDe _parent;
  const StoreOrderCategoriesMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Gangreihenfolge"
  /// ```
  String get title => """Gangreihenfolge""";

  /// ```dart
  /// "Ordne die Kategorien so an, wie du dieses Geschäft abläufst. Der Einkaufsmodus folgt dieser Reihenfolge, solange du dort bist."
  /// ```
  String get hint =>
      """Ordne die Kategorien so an, wie du dieses Geschäft abläufst. Der Einkaufsmodus folgt dieser Reihenfolge, solange du dort bist.""";

  /// ```dart
  /// "Geschäft"
  /// ```
  String get store => """Geschäft""";

  /// ```dart
  /// "Noch keine Geschäfte. Füge eines hinzu, um ihm eine eigene Reihenfolge zu geben."
  /// ```
  String get noStores =>
      """Noch keine Geschäfte. Füge eines hinzu, um ihm eine eigene Reihenfolge zu geben.""";

  /// ```dart
  /// "Zum Umsortieren ziehen"
  /// ```
  String get dragHandle => """Zum Umsortieren ziehen""";

  /// ```dart
  /// "Gemeinsame Reihenfolge verwenden"
  /// ```
  String get useSharedOrder => """Gemeinsame Reihenfolge verwenden""";

  /// ```dart
  /// "Reihenfolge für dieses Geschäft konnte nicht geladen werden."
  /// ```
  String get loadFailed =>
      """Reihenfolge für dieses Geschäft konnte nicht geladen werden.""";
}

class CustomFieldsMessagesDe extends CustomFieldsMessages {
  final MessagesDe _parent;
  const CustomFieldsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Benutzerdefinierte Felder"
  /// ```
  String get manageTitle => """Benutzerdefinierte Felder""";

  /// ```dart
  /// "Noch keine benutzerdefinierten Felder. Füge eines hinzu, um Einträgen zusätzliche Informationen anzuhängen."
  /// ```
  String get empty =>
      """Noch keine benutzerdefinierten Felder. Füge eines hinzu, um Einträgen zusätzliche Informationen anzuhängen.""";

  /// ```dart
  /// "Feld hinzufügen"
  /// ```
  String get addField => """Feld hinzufügen""";

  /// ```dart
  /// "Neues Feld"
  /// ```
  String get addTitle => """Neues Feld""";

  /// ```dart
  /// "Feld bearbeiten"
  /// ```
  String get editTitle => """Feld bearbeiten""";

  /// ```dart
  /// "Alle Listen"
  /// ```
  String get allLists => """Alle Listen""";

  /// ```dart
  /// "Feld löschen"
  /// ```
  String get deleteTitle => """Feld löschen""";

  /// ```dart
  /// "Dieses Feld löschen? Bereits gesetzte Werte bleiben erhalten, werden aber ausgeblendet."
  /// ```
  String get deleteConfirm =>
      """Dieses Feld löschen? Bereits gesetzte Werte bleiben erhalten, werden aber ausgeblendet.""";

  /// ```dart
  /// "Option konnte nicht entfernt werden."
  /// ```
  String get optionDeleteFailed => """Option konnte nicht entfernt werden.""";
  TypesCustomFieldsMessagesDe get types => TypesCustomFieldsMessagesDe(this);

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "z. B. Ablaufdatum, Gang"
  /// ```
  String get namePlaceholder => """z. B. Ablaufdatum, Gang""";

  /// ```dart
  /// "Typ"
  /// ```
  String get type => """Typ""";

  /// ```dart
  /// "Der Typ kann nach dem Erstellen des Felds nicht mehr geändert werden."
  /// ```
  String get typeLocked =>
      """Der Typ kann nach dem Erstellen des Felds nicht mehr geändert werden.""";

  /// ```dart
  /// "Geltungsbereich"
  /// ```
  String get scope => """Geltungsbereich""";

  /// ```dart
  /// "Hinweistext"
  /// ```
  String get hint => """Hinweistext""";

  /// ```dart
  /// "Wird als Platzhalter des Werts angezeigt"
  /// ```
  String get hintPlaceholder => """Wird als Platzhalter des Werts angezeigt""";

  /// ```dart
  /// "Mehrzeiliges Textfeld"
  /// ```
  String get multiline => """Mehrzeiliges Textfeld""";

  /// ```dart
  /// "Optionen"
  /// ```
  String get options => """Optionen""";

  /// ```dart
  /// "Optionsbezeichnung"
  /// ```
  String get optionPlaceholder => """Optionsbezeichnung""";

  /// ```dart
  /// "Option hinzufügen"
  /// ```
  String get addOption => """Option hinzufügen""";

  /// ```dart
  /// "Option entfernen"
  /// ```
  String get removeOption => """Option entfernen""";

  /// ```dart
  /// "Datumseingabe"
  /// ```
  String get entryMode => """Datumseingabe""";

  /// ```dart
  /// "Absolut"
  /// ```
  String get dateAbsolute => """Absolut""";

  /// ```dart
  /// "Relativ"
  /// ```
  String get dateRelative => """Relativ""";

  /// ```dart
  /// "Standard-Versatz (Tage)"
  /// ```
  String get defaultOffset => """Standard-Versatz (Tage)""";

  /// ```dart
  /// "z. B. 7"
  /// ```
  String get defaultOffsetPlaceholder => """z. B. 7""";

  /// ```dart
  /// "Standardmäßig erinnern"
  /// ```
  String get notifyDefault => """Standardmäßig erinnern""";

  /// ```dart
  /// "Erinnern"
  /// ```
  String get leadTime => """Erinnern""";

  /// ```dart
  /// "Am selben Tag"
  /// ```
  String get leadOnDay => """Am selben Tag""";

  /// ```dart
  /// "1 Tag vorher"
  /// ```
  String get leadDay1 => """1 Tag vorher""";

  /// ```dart
  /// "2 Tage vorher"
  /// ```
  String get leadDay2 => """2 Tage vorher""";

  /// ```dart
  /// "3 Tage vorher"
  /// ```
  String get leadDay3 => """3 Tage vorher""";

  /// ```dart
  /// "1 Woche vorher"
  /// ```
  String get leadWeek1 => """1 Woche vorher""";

  /// ```dart
  /// "Erinnerungs-Übersteuerung"
  /// ```
  String get overridePolicy => """Erinnerungs-Übersteuerung""";

  /// ```dart
  /// "Gleiche Erinnerung für jeden Eintrag"
  /// ```
  String get overrideFieldOnly => """Gleiche Erinnerung für jeden Eintrag""";

  /// ```dart
  /// "Jeder Eintrag legt seine eigene Erinnerung fest"
  /// ```
  String get overrideItem =>
      """Jeder Eintrag legt seine eigene Erinnerung fest""";

  /// ```dart
  /// "Nicht mehr erinnern, sobald der Eintrag erledigt ist"
  /// ```
  String get stopWhenDone =>
      """Nicht mehr erinnern, sobald der Eintrag erledigt ist""";

  /// ```dart
  /// "Standardwert"
  /// ```
  String get defaultValue => """Standardwert""";

  /// ```dart
  /// "Standardmäßig aktiviert"
  /// ```
  String get defaultChecked => """Standardmäßig aktiviert""";

  /// ```dart
  /// "Kein Standard"
  /// ```
  String get noDefault => """Kein Standard""";

  /// ```dart
  /// "Kein Wert"
  /// ```
  String get noValue => """Kein Wert""";

  /// ```dart
  /// "Tage ab heute"
  /// ```
  String get daysFromToday => """Tage ab heute""";

  /// ```dart
  /// "Fällig am ${date}"
  /// ```
  String due(String date) => """Fällig am ${date}""";

  /// ```dart
  /// "Datum neu verankern"
  /// ```
  String get reanchor => """Datum neu verankern""";

  /// ```dart
  /// "Mich erinnern"
  /// ```
  String get remindMe => """Mich erinnern""";

  /// ```dart
  /// "Eigene Erinnerung für diesen Eintrag"
  /// ```
  String get customReminder => """Eigene Erinnerung für diesen Eintrag""";

  /// ```dart
  /// "Feldstandard verwenden"
  /// ```
  String get useFieldDefault => """Feldstandard verwenden""";

  /// ```dart
  /// "Fertig"
  /// ```
  String get done => """Fertig""";

  /// ```dart
  /// "Option in Verwendung"
  /// ```
  String get remapTitle => """Option in Verwendung""";

  /// ```dart
  /// "Aus diesen Einträgen entfernen"
  /// ```
  String get remapClear => """Aus diesen Einträgen entfernen""";

  /// ```dart
  /// "Zu ${label} verschieben"
  /// ```
  String remapMoveTo(String label) => """Zu ${label} verschieben""";

  /// ```dart
  /// "${_plural(count, one: '${label} wird von 1 Eintrag verwendet. Was soll damit geschehen?', many: '${label} wird von ${count} Einträgen verwendet. Was soll damit geschehen?')}"
  /// ```
  String remapPrompt(int count, String label) =>
      """${_plural(count, one: '${label} wird von 1 Eintrag verwendet. Was soll damit geschehen?', many: '${label} wird von ${count} Einträgen verwendet. Was soll damit geschehen?')}""";
}

class TypesCustomFieldsMessagesDe extends TypesCustomFieldsMessages {
  final CustomFieldsMessagesDe _parent;
  const TypesCustomFieldsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Text"
  /// ```
  String get text => """Text""";

  /// ```dart
  /// "Zahl"
  /// ```
  String get number => """Zahl""";

  /// ```dart
  /// "Kontrollkästchen"
  /// ```
  String get checkbox => """Kontrollkästchen""";

  /// ```dart
  /// "Datum"
  /// ```
  String get date => """Datum""";

  /// ```dart
  /// "Auswahl"
  /// ```
  String get select => """Auswahl""";
}

class StoresMessagesDe extends StoresMessages {
  final MessagesDe _parent;
  const StoresMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Geschäfte verwalten"
  /// ```
  String get manageTitle => """Geschäfte verwalten""";

  /// ```dart
  /// "Noch keine Geschäfte."
  /// ```
  String get noStores => """Noch keine Geschäfte.""";

  /// ```dart
  /// "${_plural(count, one: '1 Geschäft', many: '$count Geschäfte')}"
  /// ```
  String count(int count) =>
      """${_plural(count, one: '1 Geschäft', many: '$count Geschäfte')}""";

  /// ```dart
  /// "Geschäfte"
  /// ```
  String get itemStoresTitle => """Geschäfte""";

  /// ```dart
  /// "Geschäft bearbeiten"
  /// ```
  String get editTitle => """Geschäft bearbeiten""";

  /// ```dart
  /// "Neues Geschäft"
  /// ```
  String get addTitle => """Neues Geschäft""";

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "Symbol"
  /// ```
  String get icon => """Symbol""";

  /// ```dart
  /// "Farbe"
  /// ```
  String get color => """Farbe""";

  /// ```dart
  /// "Geschäft konnte nicht gespeichert werden."
  /// ```
  String get saveFailed => """Geschäft konnte nicht gespeichert werden.""";

  /// ```dart
  /// "Geschäft konnte nicht gelöscht werden."
  /// ```
  String get deleteFailed => """Geschäft konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Dieses Geschäft löschen?"
  /// ```
  String get deleteConfirm => """Dieses Geschäft löschen?""";

  /// ```dart
  /// "Dieses Geschäft wird von allen Artikeln entfernt. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get deleteConfirmBody =>
      """Dieses Geschäft wird von allen Artikeln entfernt. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Marke/Kette"
  /// ```
  String get brand => """Marke/Kette""";

  /// ```dart
  /// "z. B. Walmart, IKEA"
  /// ```
  String get brandHint => """z. B. Walmart, IKEA""";

  /// ```dart
  /// "Standort"
  /// ```
  String get location => """Standort""";

  /// ```dart
  /// "z. B. Hauptstraße 12"
  /// ```
  String get locationHint => """z. B. Hauptstraße 12""";

  /// ```dart
  /// "Öffnungszeiten"
  /// ```
  String get openingHours => """Öffnungszeiten""";

  /// ```dart
  /// "Gangreihenfolge"
  /// ```
  String get aisleOrder => """Gangreihenfolge""";

  /// ```dart
  /// "Die Reihenfolge, in der du die Gänge dieses Geschäfts abläufst"
  /// ```
  String get aisleOrderBody =>
      """Die Reihenfolge, in der du die Gänge dieses Geschäfts abläufst""";

  /// ```dart
  /// "Öffnungszeiten hinzufügen"
  /// ```
  String get addOpeningHours => """Öffnungszeiten hinzufügen""";

  /// ```dart
  /// "Von"
  /// ```
  String get openingHoursStart => """Von""";

  /// ```dart
  /// "Bis"
  /// ```
  String get openingHoursEnd => """Bis""";

  /// ```dart
  /// "Hinzufügen"
  /// ```
  String get openingHoursAdd => """Hinzufügen""";

  /// ```dart
  /// "Kontakt"
  /// ```
  String get contact => """Kontakt""";

  /// ```dart
  /// "z. B. Telefon, Website, soziale Medien"
  /// ```
  String get contactHint => """z. B. Telefon, Website, soziale Medien""";

  /// ```dart
  /// "Verantwortlich"
  /// ```
  String get responsible => """Verantwortlich""";

  /// ```dart
  /// "z. B. Filialleitung"
  /// ```
  String get responsibleHint => """z. B. Filialleitung""";

  /// ```dart
  /// "Notizen"
  /// ```
  String get notes => """Notizen""";

  /// ```dart
  /// "Alles Weitere, was man sich merken sollte"
  /// ```
  String get notesHint => """Alles Weitere, was man sich merken sollte""";

  /// ```dart
  /// "Noch keine Angaben hinzugefügt."
  /// ```
  String get noDetails => """Noch keine Angaben hinzugefügt.""";

  /// ```dart
  /// "Bearbeiten"
  /// ```
  String get editAction => """Bearbeiten""";
  SortStoresMessagesDe get sort => SortStoresMessagesDe(this);
}

class SortStoresMessagesDe extends SortStoresMessages {
  final StoresMessagesDe _parent;
  const SortStoresMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get nameAZ => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get nameZA => """Name Z–A""";

  /// ```dart
  /// "Benutzerdefiniert"
  /// ```
  String get custom => """Benutzerdefiniert""";
}

class LabelsMessagesDe extends LabelsMessages {
  final MessagesDe _parent;
  const LabelsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Etiketten verwalten"
  /// ```
  String get manageTitle => """Etiketten verwalten""";

  /// ```dart
  /// "Noch keine Etiketten."
  /// ```
  String get noLabels => """Noch keine Etiketten.""";

  /// ```dart
  /// "Etikett bearbeiten"
  /// ```
  String get editTitle => """Etikett bearbeiten""";

  /// ```dart
  /// "Neues Etikett"
  /// ```
  String get addTitle => """Neues Etikett""";

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "Symbol"
  /// ```
  String get icon => """Symbol""";

  /// ```dart
  /// "Farbe"
  /// ```
  String get color => """Farbe""";

  /// ```dart
  /// "Etikett konnte nicht gespeichert werden."
  /// ```
  String get saveFailed => """Etikett konnte nicht gespeichert werden.""";

  /// ```dart
  /// "Etikett konnte nicht gelöscht werden."
  /// ```
  String get deleteFailed => """Etikett konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Dieses Etikett löschen?"
  /// ```
  String get deleteConfirm => """Dieses Etikett löschen?""";

  /// ```dart
  /// "Dieses Etikett wird von allen Artikeln entfernt. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get deleteConfirmBody =>
      """Dieses Etikett wird von allen Artikeln entfernt. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Alle Listen (global)"
  /// ```
  String get globalList => """Alle Listen (global)""";
  SortLabelsMessagesDe get sort => SortLabelsMessagesDe(this);
}

class SortLabelsMessagesDe extends SortLabelsMessages {
  final LabelsMessagesDe _parent;
  const SortLabelsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get nameAZ => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get nameZA => """Name Z–A""";

  /// ```dart
  /// "Benutzerdefiniert"
  /// ```
  String get custom => """Benutzerdefiniert""";
}

class ChecklistsMessagesDe extends ChecklistsMessages {
  final MessagesDe _parent;
  const ChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Kategorien"
  /// ```
  String get categories => """Kategorien""";

  /// ```dart
  /// "Noch keine Checklisten."
  /// ```
  String get noChecklists => """Noch keine Checklisten.""";

  /// ```dart
  /// "Keine Einträge in dieser Liste."
  /// ```
  String get noItems => """Keine Einträge in dieser Liste.""";

  /// ```dart
  /// "Keine Einträge entsprechen Ihrer Suche."
  /// ```
  String get noSearchResults => """Keine Einträge entsprechen Ihrer Suche.""";

  /// ```dart
  /// "Zum Filtern tippen..."
  /// ```
  String get searchHint => """Zum Filtern tippen...""";
  SearchChecklistsMessagesDe get search => SearchChecklistsMessagesDe(this);
  BarcodeChecklistsMessagesDe get barcode => BarcodeChecklistsMessagesDe(this);

  /// ```dart
  /// "Alle"
  /// ```
  String get allCategories => """Alle""";

  /// ```dart
  /// "Alle"
  /// ```
  String get allListsChip => """Alle""";

  /// ```dart
  /// "Nach Liste filtern"
  /// ```
  String get filterByList => """Nach Liste filtern""";

  /// ```dart
  /// "Nach Kategorie filtern"
  /// ```
  String get filterByCategory => """Nach Kategorie filtern""";
  FiltersChecklistsMessagesDe get filters => FiltersChecklistsMessagesDe(this);

  /// ```dart
  /// "Checklisten konnten nicht geladen werden."
  /// ```
  String get failedToLoad => """Checklisten konnten nicht geladen werden.""";

  /// ```dart
  /// "Einträge konnten nicht geladen werden."
  /// ```
  String get failedToLoadItems => """Einträge konnten nicht geladen werden.""";

  /// ```dart
  /// "Erledigt ($count)"
  /// ```
  String completedCount(int count) => """Erledigt ($count)""";

  /// ```dart
  /// "Eintrag bearbeiten"
  /// ```
  String get editItem => """Eintrag bearbeiten""";

  /// ```dart
  /// "Eintrag entfernen"
  /// ```
  String get removeItem => """Eintrag entfernen""";

  /// ```dart
  /// "In Liste verschieben"
  /// ```
  String get moveItem => """In Liste verschieben""";

  /// ```dart
  /// "Eintrag konnte nicht verschoben werden."
  /// ```
  String get moveFailed => """Eintrag konnte nicht verschoben werden.""";

  /// ```dart
  /// "In Liste kopieren"
  /// ```
  String get copyItem => """In Liste kopieren""";

  /// ```dart
  /// "Eintrag konnte nicht kopiert werden."
  /// ```
  String get copyFailed => """Eintrag konnte nicht kopiert werden.""";

  /// ```dart
  /// "Eintrag kopiert"
  /// ```
  String get itemCopied => """Eintrag kopiert""";

  /// ```dart
  /// "Eintrag als erledigt markiert"
  /// ```
  String get itemMarkedDone => """Eintrag als erledigt markiert""";

  /// ```dart
  /// "Eintrag entfernt"
  /// ```
  String get itemRemoved => """Eintrag entfernt""";

  /// ```dart
  /// "Rückgängig"
  /// ```
  String get undo => """Rückgängig""";

  /// ```dart
  /// "Auswählen"
  /// ```
  String get selectItems => """Auswählen""";
  TasksSyncChecklistsMessagesDe get tasksSync =>
      TasksSyncChecklistsMessagesDe(this);
  MenuChecklistsMessagesDe get menu => MenuChecklistsMessagesDe(this);
  BatchChecklistsMessagesDe get batch => BatchChecklistsMessagesDe(this);

  /// ```dart
  /// "Papierkorb anzeigen"
  /// ```
  String get viewTrash => """Papierkorb anzeigen""";

  /// ```dart
  /// "Papierkorb verlassen"
  /// ```
  String get exitTrash => """Papierkorb verlassen""";

  /// ```dart
  /// "Anzeigen, wer Einträge hinzugefügt hat"
  /// ```
  String get showAddedBy => """Anzeigen, wer Einträge hinzugefügt hat""";

  /// ```dart
  /// "Fortschrittskarte in dieser Liste anzeigen"
  /// ```
  String get showProgressHero =>
      """Fortschrittskarte in dieser Liste anzeigen""";

  /// ```dart
  /// "Hinzugefügt von $name"
  /// ```
  String addedBy(String name) => """Hinzugefügt von $name""";

  /// ```dart
  /// "Papierkorb"
  /// ```
  String get trashTitle => """Papierkorb""";

  /// ```dart
  /// "Der Papierkorb ist leer."
  /// ```
  String get noTrashedItems => """Der Papierkorb ist leer.""";

  /// ```dart
  /// "Papierkorb leeren"
  /// ```
  String get emptyTrash => """Papierkorb leeren""";

  /// ```dart
  /// "Papierkorb leeren?"
  /// ```
  String get emptyTrashConfirm => """Papierkorb leeren?""";

  /// ```dart
  /// "Alle Einträge im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get emptyTrashConfirmBody =>
      """Alle Einträge im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Papierkorb konnte nicht geleert werden."
  /// ```
  String get emptyTrashFailed => """Papierkorb konnte nicht geleert werden.""";

  /// ```dart
  /// "Wiederherstellen"
  /// ```
  String get restoreItem => """Wiederherstellen""";

  /// ```dart
  /// "Löschen"
  /// ```
  String get permanentlyDeleteItem => """Löschen""";

  /// ```dart
  /// "Diesen Eintrag endgültig löschen?"
  /// ```
  String get permanentlyDeleteConfirm =>
      """Diesen Eintrag endgültig löschen?""";

  /// ```dart
  /// "Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get permanentlyDeleteConfirmBody =>
      """Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Eintrag konnte nicht wiederhergestellt werden."
  /// ```
  String get restoreFailed =>
      """Eintrag konnte nicht wiederhergestellt werden.""";

  /// ```dart
  /// "Eintrag konnte nicht gelöscht werden."
  /// ```
  String get permanentlyDeleteFailed =>
      """Eintrag konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Eintrag wiederhergestellt"
  /// ```
  String get itemRestored => """Eintrag wiederhergestellt""";

  /// ```dart
  /// "Archiv anzeigen"
  /// ```
  String get viewArchive => """Archiv anzeigen""";

  /// ```dart
  /// "Archiv verlassen"
  /// ```
  String get exitArchive => """Archiv verlassen""";

  /// ```dart
  /// "Archiv"
  /// ```
  String get archiveTitle => """Archiv""";

  /// ```dart
  /// "Keine Kategorie"
  /// ```
  String get noCategory => """Keine Kategorie""";

  /// ```dart
  /// "Kein Geschäft"
  /// ```
  String get noStore => """Kein Geschäft""";

  /// ```dart
  /// "Das Archiv ist leer."
  /// ```
  String get noArchivedItems => """Das Archiv ist leer.""";

  /// ```dart
  /// "Archivieren"
  /// ```
  String get archiveItem => """Archivieren""";

  /// ```dart
  /// "Dearchivieren"
  /// ```
  String get unarchiveItem => """Dearchivieren""";

  /// ```dart
  /// "Eintrag konnte nicht archiviert werden."
  /// ```
  String get archiveFailed => """Eintrag konnte nicht archiviert werden.""";

  /// ```dart
  /// "Eintrag konnte nicht dearchiviert werden."
  /// ```
  String get unarchiveFailed => """Eintrag konnte nicht dearchiviert werden.""";

  /// ```dart
  /// "Eintrag archiviert"
  /// ```
  String get itemArchived => """Eintrag archiviert""";

  /// ```dart
  /// "Eintrag dearchiviert"
  /// ```
  String get itemUnarchived => """Eintrag dearchiviert""";

  /// ```dart
  /// "Archiv konnte nicht geladen werden."
  /// ```
  String get failedToLoadArchive => """Archiv konnte nicht geladen werden.""";

  /// ```dart
  /// "Gelöschte Listen"
  /// ```
  String get viewListsTrash => """Gelöschte Listen""";

  /// ```dart
  /// "Gelöschte Listen"
  /// ```
  String get listsTrashTitle => """Gelöschte Listen""";

  /// ```dart
  /// "Papierkorb konnte nicht geladen werden."
  /// ```
  String get failedToLoadTrash => """Papierkorb konnte nicht geladen werden.""";

  /// ```dart
  /// "Keine gelöschten Listen."
  /// ```
  String get listTrashEmpty => """Keine gelöschten Listen.""";

  /// ```dart
  /// "Link kopieren"
  /// ```
  String get copyLink => """Link kopieren""";

  /// ```dart
  /// "Zum Startbildschirm hinzufügen"
  /// ```
  String get addToHomeScreen => """Zum Startbildschirm hinzufügen""";

  /// ```dart
  /// "Verknüpfung konnte nicht hinzugefügt werden."
  /// ```
  String get addToHomeScreenFailed =>
      """Verknüpfung konnte nicht hinzugefügt werden.""";

  /// ```dart
  /// "Liste entfernen"
  /// ```
  String get removeList => """Liste entfernen""";

  /// ```dart
  /// "Liste bearbeiten"
  /// ```
  String get editList => """Liste bearbeiten""";

  /// ```dart
  /// "Liste bearbeiten"
  /// ```
  String get editListTitle => """Liste bearbeiten""";

  /// ```dart
  /// "Änderungen speichern"
  /// ```
  String get saveListButton => """Änderungen speichern""";

  /// ```dart
  /// "Liste konnte nicht aktualisiert werden."
  /// ```
  String get updateListFailed => """Liste konnte nicht aktualisiert werden.""";

  /// ```dart
  /// "Liste entfernen?"
  /// ```
  String get removeListConfirm => """Liste entfernen?""";

  /// ```dart
  /// "Liste "$name" entfernen? Du kannst sie aus dem Papierkorb wiederherstellen."
  /// ```
  String removeListConfirmBody(String name) =>
      """Liste "$name" entfernen? Du kannst sie aus dem Papierkorb wiederherstellen.""";

  /// ```dart
  /// "Liste konnte nicht entfernt werden."
  /// ```
  String get removeListFailed => """Liste konnte nicht entfernt werden.""";

  /// ```dart
  /// "Liste wiederherstellen"
  /// ```
  String get restoreList => """Liste wiederherstellen""";

  /// ```dart
  /// "Endgültig löschen"
  /// ```
  String get permanentlyDeleteList => """Endgültig löschen""";

  /// ```dart
  /// "${_plural(count, one: '1 Liste', many: '$count Listen')} endgültig löschen?"
  /// ```
  String permanentlyDeleteListsConfirm(int count) =>
      """${_plural(count, one: '1 Liste', many: '$count Listen')} endgültig löschen?""";

  /// ```dart
  /// "Liste entfernt"
  /// ```
  String get listRemoved => """Liste entfernt""";

  /// ```dart
  /// "Archivierte Checklisten"
  /// ```
  String get archivedLists => """Archivierte Checklisten""";

  /// ```dart
  /// "Archivierte Checklisten"
  /// ```
  String get archivedListsTitle => """Archivierte Checklisten""";

  /// ```dart
  /// "Archivierte Checklisten werden hier angezeigt."
  /// ```
  String get archivedListsEmpty =>
      """Archivierte Checklisten werden hier angezeigt.""";

  /// ```dart
  /// "Archivierte Checklisten konnten nicht geladen werden."
  /// ```
  String get failedToLoadArchivedLists =>
      """Archivierte Checklisten konnten nicht geladen werden.""";

  /// ```dart
  /// "Archivieren"
  /// ```
  String get archiveList => """Archivieren""";

  /// ```dart
  /// "Aus Archiv holen"
  /// ```
  String get unarchiveList => """Aus Archiv holen""";

  /// ```dart
  /// "Checkliste archiviert"
  /// ```
  String get listArchived => """Checkliste archiviert""";

  /// ```dart
  /// "Checkliste konnte nicht archiviert werden."
  /// ```
  String get archiveListFailed =>
      """Checkliste konnte nicht archiviert werden.""";

  /// ```dart
  /// "Checkliste konnte nicht aus dem Archiv geholt werden."
  /// ```
  String get unarchiveListFailed =>
      """Checkliste konnte nicht aus dem Archiv geholt werden.""";

  /// ```dart
  /// "Duplizieren"
  /// ```
  String get duplicateList => """Duplizieren""";

  /// ```dart
  /// "Liste duplizieren"
  /// ```
  String get duplicateListTitle => """Liste duplizieren""";

  /// ```dart
  /// "Kopie von $name"
  /// ```
  String duplicateListName(String name) => """Kopie von $name""";

  /// ```dart
  /// "Alle Einträge als unerledigt markieren"
  /// ```
  String get duplicateListResetDone =>
      """Alle Einträge als unerledigt markieren""";

  /// ```dart
  /// "Checkliste konnte nicht dupliziert werden."
  /// ```
  String get duplicateListFailed =>
      """Checkliste konnte nicht dupliziert werden.""";

  /// ```dart
  /// "Neue Liste"
  /// ```
  String get createList => """Neue Liste""";

  /// ```dart
  /// "Listenname"
  /// ```
  String get listName => """Listenname""";

  /// ```dart
  /// "Beschreibung (optional)"
  /// ```
  String get listDescription => """Beschreibung (optional)""";

  /// ```dart
  /// "Symbol"
  /// ```
  String get listIcon => """Symbol""";

  /// ```dart
  /// "Liste konnte nicht erstellt werden."
  /// ```
  String get createListFailed => """Liste konnte nicht erstellt werden.""";
  ViewItemChecklistsMessagesDe get viewItem =>
      ViewItemChecklistsMessagesDe(this);
  ItemFormChecklistsMessagesDe get itemForm =>
      ItemFormChecklistsMessagesDe(this);
  SortChecklistsMessagesDe get sort => SortChecklistsMessagesDe(this);

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag übrig', many: '$count Einträge übrig')}"
  /// ```
  String itemsLeft(int count) =>
      """${_plural(count, one: '1 Eintrag übrig', many: '$count Einträge übrig')}""";

  /// ```dart
  /// "Alles erledigt 🎉"
  /// ```
  String get allDone => """Alles erledigt 🎉""";

  /// ```dart
  /// "$done von $total erledigt"
  /// ```
  String listProgress(int done, int total) => """$done von $total erledigt""";

  /// ```dart
  /// "Erledigt · $when"
  /// ```
  String completedAt(String when) => """Erledigt · $when""";

  /// ```dart
  /// "Fortschrittskarte ausblenden"
  /// ```
  String get hideProgressHero => """Fortschrittskarte ausblenden""";

  /// ```dart
  /// "Sortieren"
  /// ```
  String get sortTooltip => """Sortieren""";

  /// ```dart
  /// "Erledigt · $count"
  /// ```
  String doneCount(int count) => """Erledigt · $count""";

  /// ```dart
  /// "Geschätzte Summe:"
  /// ```
  String get estimatedTotal => """Geschätzte Summe:""";

  /// ```dart
  /// "Alle Häkchen entfernen"
  /// ```
  String get uncheckAll => """Alle Häkchen entfernen""";

  /// ```dart
  /// "Bei allen Einträgen das Häkchen entfernen?"
  /// ```
  String get uncheckAllConfirm =>
      """Bei allen Einträgen das Häkchen entfernen?""";

  /// ```dart
  /// "Jeder abgehakte Eintrag in dieser Liste wird in die aktive Liste zurückgeholt."
  /// ```
  String get uncheckAllConfirmBody =>
      """Jeder abgehakte Eintrag in dieser Liste wird in die aktive Liste zurückgeholt.""";

  /// ```dart
  /// "${_plural(count, one: 'Häkchen bei 1 Eintrag entfernt', many: 'Häkchen bei $count Einträgen entfernt')}"
  /// ```
  String uncheckedCount(int count) =>
      """${_plural(count, one: 'Häkchen bei 1 Eintrag entfernt', many: 'Häkchen bei $count Einträgen entfernt')}""";

  /// ```dart
  /// "Alle entfernen"
  /// ```
  String get removeAll => """Alle entfernen""";

  /// ```dart
  /// "Alle erledigten Einträge entfernen?"
  /// ```
  String get removeAllConfirm => """Alle erledigten Einträge entfernen?""";

  /// ```dart
  /// "Jeder abgehakte Eintrag dieser Liste wird in den Papierkorb verschoben. Du kannst sie danach wiederherstellen."
  /// ```
  String get removeAllConfirmBody =>
      """Jeder abgehakte Eintrag dieser Liste wird in den Papierkorb verschoben. Du kannst sie danach wiederherstellen.""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag entfernt', many: '$count Einträge entfernt')}"
  /// ```
  String removedCount(int count) =>
      """${_plural(count, one: '1 Eintrag entfernt', many: '$count Einträge entfernt')}""";

  /// ```dart
  /// "Alle archivieren"
  /// ```
  String get archiveAll => """Alle archivieren""";

  /// ```dart
  /// "Alle erledigten Einträge archivieren?"
  /// ```
  String get archiveAllConfirm => """Alle erledigten Einträge archivieren?""";

  /// ```dart
  /// "Jeder abgehakte Eintrag dieser Liste wird ins Archiv verschoben. Du kannst sie danach dearchivieren."
  /// ```
  String get archiveAllConfirmBody =>
      """Jeder abgehakte Eintrag dieser Liste wird ins Archiv verschoben. Du kannst sie danach dearchivieren.""";
  ResetOrderChecklistsMessagesDe get resetOrder =>
      ResetOrderChecklistsMessagesDe(this);

  /// ```dart
  /// "Zu $name hinzufügen…"
  /// ```
  String addToList(String name) => """Zu $name hinzufügen…""";

  /// ```dart
  /// "Füge deinen ersten Eintrag hinzu…"
  /// ```
  String get addFirstItem => """Füge deinen ersten Eintrag hinzu…""";

  /// ```dart
  /// "Noch nichts auf dieser Liste"
  /// ```
  String get noItemsTitle => """Noch nichts auf dieser Liste""";

  /// ```dart
  /// "Füge deinen ersten Eintrag über die Leiste unten hinzu — setze Kategorie, Menge oder Zeitplan über die Chips."
  /// ```
  String get noItemsBody =>
      """Füge deinen ersten Eintrag über die Leiste unten hinzu — setze Kategorie, Menge oder Zeitplan über die Chips.""";

  /// ```dart
  /// "Noch keine Listen"
  /// ```
  String get noListsTitle => """Noch keine Listen""";

  /// ```dart
  /// "Erstelle deine erste Liste, um Einkäufe, Besorgungen, Aufgaben oder alles, was dein Haushalt im Blick behalten muss, zu verfolgen."
  /// ```
  String get noListsBody =>
      """Erstelle deine erste Liste, um Einkäufe, Besorgungen, Aufgaben oder alles, was dein Haushalt im Blick behalten muss, zu verfolgen.""";

  /// ```dart
  /// "Erste Liste erstellen"
  /// ```
  String get createFirstList => """Erste Liste erstellen""";

  /// ```dart
  /// "Deine Listen"
  /// ```
  String get yourChecklists => """Deine Listen""";

  /// ```dart
  /// "${_plural(count, one: '1 Liste', many: '$count Listen')}"
  /// ```
  String listsCount(int count) =>
      """${_plural(count, one: '1 Liste', many: '$count Listen')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag', many: '$count Einträge')}"
  /// ```
  String itemsSummary(int count) =>
      """${_plural(count, one: '1 Eintrag', many: '$count Einträge')}""";

  /// ```dart
  /// "Alles erledigt · 0 übrig"
  /// ```
  String get allDoneSummary => """Alles erledigt · 0 übrig""";

  /// ```dart
  /// "Alles erledigt · $when"
  /// ```
  String allDoneSummaryAt(String when) => """Alles erledigt · $when""";

  /// ```dart
  /// "Neue Liste"
  /// ```
  String get newChecklist => """Neue Liste""";

  /// ```dart
  /// "Liste erstellen"
  /// ```
  String get createListButton => """Liste erstellen""";

  /// ```dart
  /// "Anzeigen"
  /// ```
  String get view => """Anzeigen""";

  /// ```dart
  /// "Anzeigen"
  /// ```
  String get swipeView => """Anzeigen""";

  /// ```dart
  /// "Bearbeiten"
  /// ```
  String get swipeEdit => """Bearbeiten""";

  /// ```dart
  /// "Verschieben"
  /// ```
  String get swipeMove => """Verschieben""";

  /// ```dart
  /// "Kopieren"
  /// ```
  String get swipeCopy => """Kopieren""";

  /// ```dart
  /// "Entfernen"
  /// ```
  String get swipeDelete => """Entfernen""";

  /// ```dart
  /// "Archivieren"
  /// ```
  String get swipeArchive => """Archivieren""";

  /// ```dart
  /// "Abhaken"
  /// ```
  String get swipeCheck => """Abhaken""";

  /// ```dart
  /// "Haken entfernen"
  /// ```
  String get swipeUncheck => """Haken entfernen""";

  /// ```dart
  /// "Fortschrittskarte ausgeblendet"
  /// ```
  String get progressHeroHidden => """Fortschrittskarte ausgeblendet""";

  /// ```dart
  /// "Weitere Aktionen"
  /// ```
  String get moreActions => """Weitere Aktionen""";

  /// ```dart
  /// "Farbe"
  /// ```
  String get listColor => """Farbe""";
  ListRecurrenceChecklistsMessagesDe get listRecurrence =>
      ListRecurrenceChecklistsMessagesDe(this);

  /// ```dart
  /// "Listeneinstellungen"
  /// ```
  String get listSettingsTitle => """Listeneinstellungen""";

  /// ```dart
  /// "Die Einstellungen dieser Liste und die Werte, mit denen neue Einträge beginnen"
  /// ```
  String get listSettingsBody =>
      """Die Einstellungen dieser Liste und die Werte, mit denen neue Einträge beginnen""";
  PrivacyChecklistsMessagesDe get privacy => PrivacyChecklistsMessagesDe(this);
  ItemDefaultsChecklistsMessagesDe get itemDefaults =>
      ItemDefaultsChecklistsMessagesDe(this);
  ItemTypesChecklistsMessagesDe get itemTypes =>
      ItemTypesChecklistsMessagesDe(this);
  ComposeChecklistsMessagesDe get compose => ComposeChecklistsMessagesDe(this);
  PriceChecklistsMessagesDe get price => PriceChecklistsMessagesDe(this);
  ReuseChecklistsMessagesDe get reuse => ReuseChecklistsMessagesDe(this);

  /// ```dart
  /// "Alle Listen"
  /// ```
  String get allLists => """Alle Listen""";

  /// ```dart
  /// "Einträge aus allen Listen"
  /// ```
  String get allListsSubtitle => """Einträge aus allen Listen""";

  /// ```dart
  /// "Eintrag hinzufügen…"
  /// ```
  String get addToAnyList => """Eintrag hinzufügen…""";

  /// ```dart
  /// "Zu welcher Liste hinzufügen?"
  /// ```
  String get pickListTitle => """Zu welcher Liste hinzufügen?""";
  MarkdownChecklistsMessagesDe get markdown =>
      MarkdownChecklistsMessagesDe(this);
}

class SearchChecklistsMessagesDe extends SearchChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const SearchChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Suche leeren"
  /// ```
  String get clear => """Suche leeren""";

  /// ```dart
  /// "Suchoptionen"
  /// ```
  String get options => """Suchoptionen""";

  /// ```dart
  /// "Archivierte einbeziehen"
  /// ```
  String get includeArchived => """Archivierte einbeziehen""";

  /// ```dart
  /// "Alle Listen durchsuchen"
  /// ```
  String get allLists => """Alle Listen durchsuchen""";

  /// ```dart
  /// "Alle Bestandslisten durchsuchen"
  /// ```
  String get allInventories => """Alle Bestandslisten durchsuchen""";

  /// ```dart
  /// "Archiviert"
  /// ```
  String get archived => """Archiviert""";

  /// ```dart
  /// "Kein Treffer für ${operator}"
  /// ```
  String noMatch(String operator) => """Kein Treffer für ${operator}""";
  OperatorsSearchChecklistsMessagesDe get operators =>
      OperatorsSearchChecklistsMessagesDe(this);
}

class OperatorsSearchChecklistsMessagesDe
    extends OperatorsSearchChecklistsMessages {
  final SearchChecklistsMessagesDe _parent;
  const OperatorsSearchChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "kat"
  /// ```
  String get category => """kat""";

  /// ```dart
  /// "etikett"
  /// ```
  String get label => """etikett""";

  /// ```dart
  /// "laden"
  /// ```
  String get store => """laden""";

  /// ```dart
  /// "liste"
  /// ```
  String get list => """liste""";

  /// ```dart
  /// "ist"
  /// ```
  String get isKeyword => """ist""";

  /// ```dart
  /// "archiviert"
  /// ```
  String get archived => """archiviert""";

  /// ```dart
  /// "ja"
  /// ```
  String get yes => """ja""";

  /// ```dart
  /// "nein"
  /// ```
  String get no => """nein""";
}

class BarcodeChecklistsMessagesDe extends BarcodeChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const BarcodeChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Barcode scannen"
  /// ```
  String get scan => """Barcode scannen""";

  /// ```dart
  /// "Barcode scannen"
  /// ```
  String get scanTitle => """Barcode scannen""";

  /// ```dart
  /// "Richte die Kamera auf einen Produkt-Barcode"
  /// ```
  String get scanInstructions =>
      """Richte die Kamera auf einen Produkt-Barcode""";

  /// ```dart
  /// "Blitz umschalten"
  /// ```
  String get torch => """Blitz umschalten""";

  /// ```dart
  /// "Manuell eingeben"
  /// ```
  String get enterManually => """Manuell eingeben""";

  /// ```dart
  /// "Barcode eingeben"
  /// ```
  String get manualTitle => """Barcode eingeben""";

  /// ```dart
  /// "Barcode-Nummer"
  /// ```
  String get manualHint => """Barcode-Nummer""";

  /// ```dart
  /// "Das sieht nicht nach einem gültigen Barcode aus"
  /// ```
  String get invalidBarcode =>
      """Das sieht nicht nach einem gültigen Barcode aus""";

  /// ```dart
  /// "Für diesen Barcode wurden keine Produktinfos gefunden"
  /// ```
  String get notFound =>
      """Für diesen Barcode wurden keine Produktinfos gefunden""";

  /// ```dart
  /// "Produkte bereitgestellt von ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} und ${linkStart}Open Products Facts${linkEnd}, externen Community-Datenbanken, die Pantry nicht besitzt oder kontrolliert."
  /// ```
  String disclaimer(String linkStart, String linkEnd) =>
      """Produkte bereitgestellt von ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} und ${linkStart}Open Products Facts${linkEnd}, externen Community-Datenbanken, die Pantry nicht besitzt oder kontrolliert.""";
}

class FiltersChecklistsMessagesDe extends FiltersChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const FiltersChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Filter zurücksetzen"
  /// ```
  String get clear => """Filter zurücksetzen""";

  /// ```dart
  /// "Listen"
  /// ```
  String get lists => """Listen""";

  /// ```dart
  /// "Kategorien"
  /// ```
  String get categories => """Kategorien""";

  /// ```dart
  /// "Geschäfte"
  /// ```
  String get stores => """Geschäfte""";

  /// ```dart
  /// "Etiketten"
  /// ```
  String get labels => """Etiketten""";

  /// ```dart
  /// "Alle Listen"
  /// ```
  String get allLists => """Alle Listen""";

  /// ```dart
  /// "Alle Kategorien"
  /// ```
  String get allCategories => """Alle Kategorien""";

  /// ```dart
  /// "Alle Geschäfte"
  /// ```
  String get allStores => """Alle Geschäfte""";

  /// ```dart
  /// "Alle Etiketten"
  /// ```
  String get allLabels => """Alle Etiketten""";

  /// ```dart
  /// "Keine Kategorie"
  /// ```
  String get noCategory => """Keine Kategorie""";

  /// ```dart
  /// "Keine Geschäfte"
  /// ```
  String get noStores => """Keine Geschäfte""";

  /// ```dart
  /// "Kein Etikett"
  /// ```
  String get noLabels => """Kein Etikett""";

  /// ```dart
  /// "Preis"
  /// ```
  String get price => """Preis""";

  /// ```dart
  /// "Beliebige Währung"
  /// ```
  String get anyCurrency => """Beliebige Währung""";
}

class TasksSyncChecklistsMessagesDe extends TasksSyncChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const TasksSyncChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Mit Aufgaben synchronisieren …"
  /// ```
  String get menuAction => """Mit Aufgaben synchronisieren …""";

  /// ```dart
  /// "Mit Aufgaben synchronisieren"
  /// ```
  String get title => """Mit Aufgaben synchronisieren""";

  /// ```dart
  /// "Einträge dieser Liste erscheinen in Nextcloud Aufgaben und in jeder To-do-App, die mit deinem Konto verbunden ist. Nur du siehst sie; andere Mitglieder können das für sich selbst einschalten."
  /// ```
  String get hint =>
      """Einträge dieser Liste erscheinen in Nextcloud Aufgaben und in jeder To-do-App, die mit deinem Konto verbunden ist. Nur du siehst sie; andere Mitglieder können das für sich selbst einschalten.""";

  /// ```dart
  /// "Die Aufgabenliste, in die diese Liste synchronisiert wurde, ist weg oder kann nicht mehr geändert werden. Wähle eine andere."
  /// ```
  String get taskListGone =>
      """Die Aufgabenliste, in die diese Liste synchronisiert wurde, ist weg oder kann nicht mehr geändert werden. Wähle eine andere.""";

  /// ```dart
  /// "Aufgabenliste"
  /// ```
  String get taskList => """Aufgabenliste""";

  /// ```dart
  /// "Neue Aufgabenliste"
  /// ```
  String get newTaskList => """Neue Aufgabenliste""";

  /// ```dart
  /// "Name der neuen Aufgabenliste"
  /// ```
  String get newName => """Name der neuen Aufgabenliste""";

  /// ```dart
  /// "Zu synchronisierende Einträge"
  /// ```
  String get scope => """Zu synchronisierende Einträge""";

  /// ```dart
  /// "Alle Einträge"
  /// ```
  String get scopeAll => """Alle Einträge""";

  /// ```dart
  /// "Nur geplante Einträge"
  /// ```
  String get scopeScheduled => """Nur geplante Einträge""";

  /// ```dart
  /// "Einschalten"
  /// ```
  String get turnOn => """Einschalten""";

  /// ```dart
  /// "Speichern"
  /// ```
  String get save => """Speichern""";

  /// ```dart
  /// "Abbrechen"
  /// ```
  String get cancel => """Abbrechen""";

  /// ```dart
  /// "Ausschalten"
  /// ```
  String get turnOff => """Ausschalten""";

  /// ```dart
  /// "Zurück"
  /// ```
  String get back => """Zurück""";

  /// ```dart
  /// "Was soll mit den synchronisierten Aufgaben passieren?"
  /// ```
  String get offQuestion =>
      """Was soll mit den synchronisierten Aufgaben passieren?""";

  /// ```dart
  /// "Synchronisierte Aufgaben entfernen"
  /// ```
  String get removeTasks => """Synchronisierte Aufgaben entfernen""";

  /// ```dart
  /// "Als normale Aufgaben behalten"
  /// ```
  String get keepTasks => """Als normale Aufgaben behalten""";

  /// ```dart
  /// "Die Aufgaben werden aus Aufgaben entfernt. Eine von Pantry erstellte Aufgabenliste wird ebenfalls entfernt, sobald sie leer ist."
  /// ```
  String get removeTasksHint =>
      """Die Aufgaben werden aus Aufgaben entfernt. Eine von Pantry erstellte Aufgabenliste wird ebenfalls entfernt, sobald sie leer ist.""";

  /// ```dart
  /// "Die Aufgaben bleiben als deine eigenen in Aufgaben. Änderungen in Pantry erreichen sie nicht mehr, und Änderungen an ihnen erreichen Pantry nicht mehr."
  /// ```
  String get keepTasksHint =>
      """Die Aufgaben bleiben als deine eigenen in Aufgaben. Änderungen in Pantry erreichen sie nicht mehr, und Änderungen an ihnen erreichen Pantry nicht mehr.""";

  /// ```dart
  /// "Aufgaben-Synchronisierung ist an"
  /// ```
  String get turnedOn => """Aufgaben-Synchronisierung ist an""";

  /// ```dart
  /// "Aufgaben-Synchronisierung ist aus"
  /// ```
  String get turnedOff => """Aufgaben-Synchronisierung ist aus""";

  /// ```dart
  /// "Deine Aufgabenlisten konnten nicht geladen werden."
  /// ```
  String get loadFailed =>
      """Deine Aufgabenlisten konnten nicht geladen werden.""";

  /// ```dart
  /// "Die Aufgaben-Synchronisierung konnte nicht geändert werden."
  /// ```
  String get saveFailed =>
      """Die Aufgaben-Synchronisierung konnte nicht geändert werden.""";

  /// ```dart
  /// "Mit Aufgaben synchronisieren"
  /// ```
  String get syncToTasks => """Mit Aufgaben synchronisieren""";

  /// ```dart
  /// "Zu Aufgaben"
  /// ```
  String get swipeSyncToTasks => """Zu Aufgaben""";

  /// ```dart
  /// "„$name“ ist wieder in deinen Aufgaben"
  /// ```
  String relinked(String name) => """„$name“ ist wieder in deinen Aufgaben""";

  /// ```dart
  /// "Der Eintrag konnte nicht mit Aufgaben synchronisiert werden."
  /// ```
  String get relinkFailed =>
      """Der Eintrag konnte nicht mit Aufgaben synchronisiert werden.""";
}

class MenuChecklistsMessagesDe extends MenuChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const MenuChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Sortierung & Ansicht"
  /// ```
  String get sortAndView => """Sortierung & Ansicht""";

  /// ```dart
  /// "Weitere Anzeigeeinstellungen…"
  /// ```
  String get moreDisplaySettings => """Weitere Anzeigeeinstellungen…""";

  /// ```dart
  /// "Verwalten"
  /// ```
  String get manage => """Verwalten""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Einkaufen"
  /// ```
  String get shopping => """Einkaufen""";

  /// ```dart
  /// "Entwickler"
  /// ```
  String get developer => """Entwickler""";
}

class BatchChecklistsMessagesDe extends BatchChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const BatchChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "${_plural(count, one: '1 ausgewählt', many: '$count ausgewählt')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 ausgewählt', many: '$count ausgewählt')}""";

  /// ```dart
  /// "Einträge verschieben nach"
  /// ```
  String get moveTitle => """Einträge verschieben nach""";

  /// ```dart
  /// "Einträge kopieren nach"
  /// ```
  String get copyTitle => """Einträge kopieren nach""";

  /// ```dart
  /// "Kategorie festlegen"
  /// ```
  String get categoryTitle => """Kategorie festlegen""";

  /// ```dart
  /// "Geschäfte festlegen"
  /// ```
  String get storesTitle => """Geschäfte festlegen""";

  /// ```dart
  /// "Etiketten festlegen"
  /// ```
  String get labelsTitle => """Etiketten festlegen""";

  /// ```dart
  /// "Keine Kategorie"
  /// ```
  String get clearCategory => """Keine Kategorie""";

  /// ```dart
  /// "Die ausgewählten Einträge liegen in verschiedenen Listen, die keine gemeinsamen Kategorien haben."
  /// ```
  String get noSharedCategories =>
      """Die ausgewählten Einträge liegen in verschiedenen Listen, die keine gemeinsamen Kategorien haben.""";

  /// ```dart
  /// "Die ausgewählten Einträge liegen in verschiedenen Listen, die keine gemeinsamen Etiketten haben."
  /// ```
  String get noSharedLabels =>
      """Die ausgewählten Einträge liegen in verschiedenen Listen, die keine gemeinsamen Etiketten haben.""";

  /// ```dart
  /// "Verschieben"
  /// ```
  String get move => """Verschieben""";

  /// ```dart
  /// "Kopieren"
  /// ```
  String get copy => """Kopieren""";

  /// ```dart
  /// "Kategorie"
  /// ```
  String get category => """Kategorie""";

  /// ```dart
  /// "Geschäfte"
  /// ```
  String get stores => """Geschäfte""";

  /// ```dart
  /// "Etiketten"
  /// ```
  String get labels => """Etiketten""";

  /// ```dart
  /// "Löschen"
  /// ```
  String get delete => """Löschen""";

  /// ```dart
  /// "Archivieren"
  /// ```
  String get archive => """Archivieren""";

  /// ```dart
  /// "Dearchivieren"
  /// ```
  String get unarchive => """Dearchivieren""";

  /// ```dart
  /// "Einträge löschen?"
  /// ```
  String get deleteConfirmTitle => """Einträge löschen?""";

  /// ```dart
  /// "${_plural(count, one: '1 ausgewählten Eintrag löschen? Du kannst ihn aus dem Papierkorb wiederherstellen.', many: '$count ausgewählte Einträge löschen? Du kannst sie aus dem Papierkorb wiederherstellen.')}"
  /// ```
  String deleteConfirmBody(int count) =>
      """${_plural(count, one: '1 ausgewählten Eintrag löschen? Du kannst ihn aus dem Papierkorb wiederherstellen.', many: '$count ausgewählte Einträge löschen? Du kannst sie aus dem Papierkorb wiederherstellen.')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag verschoben', many: '$count Einträge verschoben')}"
  /// ```
  String moved(int count) =>
      """${_plural(count, one: '1 Eintrag verschoben', many: '$count Einträge verschoben')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag kopiert', many: '$count Einträge kopiert')}"
  /// ```
  String copied(int count) =>
      """${_plural(count, one: '1 Eintrag kopiert', many: '$count Einträge kopiert')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag gelöscht', many: '$count Einträge gelöscht')}"
  /// ```
  String deleted(int count) =>
      """${_plural(count, one: '1 Eintrag gelöscht', many: '$count Einträge gelöscht')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag wiederhergestellt', many: '$count Einträge wiederhergestellt')}"
  /// ```
  String restored(int count) =>
      """${_plural(count, one: '1 Eintrag wiederhergestellt', many: '$count Einträge wiederhergestellt')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag archiviert', many: '$count Einträge archiviert')}"
  /// ```
  String archived(int count) =>
      """${_plural(count, one: '1 Eintrag archiviert', many: '$count Einträge archiviert')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag dearchiviert', many: '$count Einträge dearchiviert')}"
  /// ```
  String unarchived(int count) =>
      """${_plural(count, one: '1 Eintrag dearchiviert', many: '$count Einträge dearchiviert')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag aktualisiert', many: '$count Einträge aktualisiert')}"
  /// ```
  String categorySet(int count) =>
      """${_plural(count, one: '1 Eintrag aktualisiert', many: '$count Einträge aktualisiert')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag aktualisiert', many: '$count Einträge aktualisiert')}"
  /// ```
  String storesSet(int count) =>
      """${_plural(count, one: '1 Eintrag aktualisiert', many: '$count Einträge aktualisiert')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag aktualisiert', many: '$count Einträge aktualisiert')}"
  /// ```
  String labelsSet(int count) =>
      """${_plural(count, one: '1 Eintrag aktualisiert', many: '$count Einträge aktualisiert')}""";

  /// ```dart
  /// "${_plural(count, one: '1 übersprungen', many: '$count übersprungen')}"
  /// ```
  String skipped(int count) =>
      """${_plural(count, one: '1 übersprungen', many: '$count übersprungen')}""";

  /// ```dart
  /// "Etwas ist schiefgelaufen. Bitte versuche es erneut."
  /// ```
  String get failed =>
      """Etwas ist schiefgelaufen. Bitte versuche es erneut.""";
}

class ViewItemChecklistsMessagesDe extends ViewItemChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const ViewItemChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Menge:"
  /// ```
  String get quantity => """Menge:""";

  /// ```dart
  /// "Kategorie:"
  /// ```
  String get category => """Kategorie:""";

  /// ```dart
  /// "Wiederholung:"
  /// ```
  String get recurrence => """Wiederholung:""";

  /// ```dart
  /// "Nächstes Fälligkeitsdatum:"
  /// ```
  String get nextDue => """Nächstes Fälligkeitsdatum:""";

  /// ```dart
  /// "Nächstes Fälligkeitsdatum (ab Erledigung):"
  /// ```
  String get nextDueFromCompletion =>
      """Nächstes Fälligkeitsdatum (ab Erledigung):""";

  /// ```dart
  /// "Überfällig"
  /// ```
  String get overdue => """Überfällig""";

  /// ```dart
  /// "Menge"
  /// ```
  String get quantityLabel => """Menge""";

  /// ```dart
  /// "Wiederholung"
  /// ```
  String get typeLabel => """Wiederholung""";

  /// ```dart
  /// "Preis"
  /// ```
  String get priceLabel => """Preis""";

  /// ```dart
  /// "Strichcode"
  /// ```
  String get barcodeLabel => """Strichcode""";

  /// ```dart
  /// "Beschreibung"
  /// ```
  String get descriptionLabel => """Beschreibung""";

  /// ```dart
  /// "Keine Beschreibung hinzugefügt."
  /// ```
  String get noDescription => """Keine Beschreibung hinzugefügt.""";

  /// ```dart
  /// "Hinzugefügt von $name · $time"
  /// ```
  String addedByMeta(String name, String time) =>
      """Hinzugefügt von $name · $time""";

  /// ```dart
  /// "Hinzugefügt von dir · $time"
  /// ```
  String addedByYouMeta(String time) => """Hinzugefügt von dir · $time""";

  /// ```dart
  /// "Hinzugefügt $time"
  /// ```
  String addedMeta(String time) => """Hinzugefügt $time""";

  /// ```dart
  /// "Erledigt von $name · $time"
  /// ```
  String doneByMeta(String name, String time) =>
      """Erledigt von $name · $time""";

  /// ```dart
  /// "Erledigt von dir · $time"
  /// ```
  String doneByYouMeta(String time) => """Erledigt von dir · $time""";

  /// ```dart
  /// "Erledigt $time"
  /// ```
  String doneMeta(String time) => """Erledigt $time""";

  /// ```dart
  /// "gerade eben"
  /// ```
  String get relJustNow => """gerade eben""";

  /// ```dart
  /// "heute"
  /// ```
  String get relToday => """heute""";

  /// ```dart
  /// "gestern"
  /// ```
  String get relYesterday => """gestern""";

  /// ```dart
  /// "vor $n Tagen"
  /// ```
  String relDaysAgo(int n) => """vor $n Tagen""";

  /// ```dart
  /// "${_plural(n, one: 'vor 1 Woche', many: 'vor $n Wochen')}"
  /// ```
  String relWeeksAgo(int n) =>
      """${_plural(n, one: 'vor 1 Woche', many: 'vor $n Wochen')}""";

  /// ```dart
  /// "${_plural(n, one: 'vor 1 Monat', many: 'vor $n Monaten')}"
  /// ```
  String relMonthsAgo(int n) =>
      """${_plural(n, one: 'vor 1 Monat', many: 'vor $n Monaten')}""";

  /// ```dart
  /// "${_plural(n, one: 'vor 1 Jahr', many: 'vor $n Jahren')}"
  /// ```
  String relYearsAgo(int n) =>
      """${_plural(n, one: 'vor 1 Jahr', many: 'vor $n Jahren')}""";
}

class ItemFormChecklistsMessagesDe extends ItemFormChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const ItemFormChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Eintrag hinzufügen"
  /// ```
  String get addTitle => """Eintrag hinzufügen""";

  /// ```dart
  /// "Details hinzufügen"
  /// ```
  String get addDetails => """Details hinzufügen""";

  /// ```dart
  /// "Eintrag bearbeiten"
  /// ```
  String get editTitle => """Eintrag bearbeiten""";

  /// ```dart
  /// "Eintragsname"
  /// ```
  String get name => """Eintragsname""";

  /// ```dart
  /// "Beschreibung"
  /// ```
  String get description => """Beschreibung""";

  /// ```dart
  /// "Menge"
  /// ```
  String get quantity => """Menge""";

  /// ```dart
  /// "Kategorie"
  /// ```
  String get category => """Kategorie""";

  /// ```dart
  /// "Keine"
  /// ```
  String get noCategory => """Keine""";

  /// ```dart
  /// "Keine Kategorien verfügbar."
  /// ```
  String get noCategories => """Keine Kategorien verfügbar.""";

  /// ```dart
  /// "Neue Kategorie"
  /// ```
  String get createCategory => """Neue Kategorie""";

  /// ```dart
  /// "Name"
  /// ```
  String get categoryName => """Name""";

  /// ```dart
  /// "Symbol"
  /// ```
  String get categoryIcon => """Symbol""";

  /// ```dart
  /// "Farbe"
  /// ```
  String get categoryColor => """Farbe""";

  /// ```dart
  /// "Kategorie erstellt."
  /// ```
  String get categoryCreated => """Kategorie erstellt.""";

  /// ```dart
  /// "Kategorie konnte nicht erstellt werden."
  /// ```
  String get categoryCreateFailed =>
      """Kategorie konnte nicht erstellt werden.""";

  /// ```dart
  /// "Geschäfte"
  /// ```
  String get stores => """Geschäfte""";

  /// ```dart
  /// "Keine"
  /// ```
  String get noStores => """Keine""";

  /// ```dart
  /// "Neues Geschäft"
  /// ```
  String get createStore => """Neues Geschäft""";

  /// ```dart
  /// "Ändern"
  /// ```
  String get storesChange => """Ändern""";

  /// ```dart
  /// "Auswählen"
  /// ```
  String get storesPick => """Auswählen""";

  /// ```dart
  /// "Etiketten"
  /// ```
  String get labels => """Etiketten""";

  /// ```dart
  /// "Keine"
  /// ```
  String get noLabels => """Keine""";

  /// ```dart
  /// "Neues Etikett"
  /// ```
  String get createLabel => """Neues Etikett""";

  /// ```dart
  /// "Ändern"
  /// ```
  String get labelsChange => """Ändern""";

  /// ```dart
  /// "Auswählen"
  /// ```
  String get labelsPick => """Auswählen""";

  /// ```dart
  /// "Wiederholen"
  /// ```
  String get repeat => """Wiederholen""";

  /// ```dart
  /// "Einmalig"
  /// ```
  String get once => """Einmalig""";

  /// ```dart
  /// "Diesen Eintrag löschen, sobald er als erledigt markiert ist."
  /// ```
  String get onceDescription =>
      """Diesen Eintrag löschen, sobald er als erledigt markiert ist.""";

  /// ```dart
  /// "Bild"
  /// ```
  String get image => """Bild""";

  /// ```dart
  /// "Strichcode"
  /// ```
  String get barcode => """Strichcode""";

  /// ```dart
  /// "z. B. 0062338016108"
  /// ```
  String get barcodeHint => """z. B. 0062338016108""";

  /// ```dart
  /// "Bild hinzufügen"
  /// ```
  String get addImage => """Bild hinzufügen""";

  /// ```dart
  /// "Foto aufnehmen"
  /// ```
  String get takePhoto => """Foto aufnehmen""";

  /// ```dart
  /// "Vom Gerät"
  /// ```
  String get fromDevice => """Vom Gerät""";

  /// ```dart
  /// "Vom Computer"
  /// ```
  String get fromComputer => """Vom Computer""";

  /// ```dart
  /// "Aus Nextcloud"
  /// ```
  String get fromNextcloud => """Aus Nextcloud""";

  /// ```dart
  /// "Ersetzen"
  /// ```
  String get replaceImage => """Ersetzen""";

  /// ```dart
  /// "Entfernen"
  /// ```
  String get removeImage => """Entfernen""";

  /// ```dart
  /// "Keine Verbindung — das Bild wird angehängt, sobald du wieder online bist."
  /// ```
  String get imageQueuedOffline =>
      """Keine Verbindung — das Bild wird angehängt, sobald du wieder online bist.""";

  /// ```dart
  /// "Eintrag konnte nicht gespeichert werden."
  /// ```
  String get saveFailed => """Eintrag konnte nicht gespeichert werden.""";

  /// ```dart
  /// "Eintrag konnte nicht gelöscht werden."
  /// ```
  String get deleteFailed => """Eintrag konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Diesen Eintrag löschen?"
  /// ```
  String get deleteConfirm => """Diesen Eintrag löschen?""";

  /// ```dart
  /// "Änderungen speichern"
  /// ```
  String get save => """Änderungen speichern""";

  /// ```dart
  /// "Beschreibung hinzufügen (optional)"
  /// ```
  String get descHint => """Beschreibung hinzufügen (optional)""";

  /// ```dart
  /// "Ändern"
  /// ```
  String get categoryChange => """Ändern""";

  /// ```dart
  /// "Auswählen"
  /// ```
  String get categoryPick => """Auswählen""";

  /// ```dart
  /// "Unbenannter Eintrag"
  /// ```
  String get untitledItem => """Unbenannter Eintrag""";

  /// ```dart
  /// "Standardeintrag"
  /// ```
  String get typeStaple => """Standardeintrag""";

  /// ```dart
  /// "Einmaliger Eintrag"
  /// ```
  String get typeOnce => """Einmaliger Eintrag""";

  /// ```dart
  /// "Wiederkehrend"
  /// ```
  String get typeRecurring => """Wiederkehrend""";
}

class SortChecklistsMessagesDe extends SortChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const SortChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Neueste zuerst"
  /// ```
  String get newestFirst => """Neueste zuerst""";

  /// ```dart
  /// "Älteste zuerst"
  /// ```
  String get oldestFirst => """Älteste zuerst""";

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get nameAZ => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get nameZA => """Name Z–A""";

  /// ```dart
  /// "Nach Kategorie"
  /// ```
  String get category => """Nach Kategorie""";

  /// ```dart
  /// "Nach Geschäft"
  /// ```
  String get store => """Nach Geschäft""";

  /// ```dart
  /// "Benutzerdefiniert"
  /// ```
  String get custom => """Benutzerdefiniert""";
}

class ResetOrderChecklistsMessagesDe extends ResetOrderChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const ResetOrderChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Eigene Reihenfolge zurücksetzen…"
  /// ```
  String get menuLabel => """Eigene Reihenfolge zurücksetzen…""";

  /// ```dart
  /// "Eigene Reihenfolge zurücksetzen auf…"
  /// ```
  String get pickTitle => """Eigene Reihenfolge zurücksetzen auf…""";

  /// ```dart
  /// "Eigene Reihenfolge zurücksetzen?"
  /// ```
  String get confirmTitle => """Eigene Reihenfolge zurücksetzen?""";

  /// ```dart
  /// "Dies überschreibt die aktuelle eigene Reihenfolge dieser Liste. Du kannst die Einträge danach neu anordnen."
  /// ```
  String get confirmBody =>
      """Dies überschreibt die aktuelle eigene Reihenfolge dieser Liste. Du kannst die Einträge danach neu anordnen.""";

  /// ```dart
  /// "Reihenfolge zurücksetzen"
  /// ```
  String get action => """Reihenfolge zurücksetzen""";

  /// ```dart
  /// "Eigene Reihenfolge zurückgesetzt"
  /// ```
  String get success => """Eigene Reihenfolge zurückgesetzt""";

  /// ```dart
  /// "Hinzugefügt am"
  /// ```
  String get basisDateAdded => """Hinzugefügt am""";

  /// ```dart
  /// "Name A–Z"
  /// ```
  String get basisNameAsc => """Name A–Z""";

  /// ```dart
  /// "Name Z–A"
  /// ```
  String get basisNameDesc => """Name Z–A""";
}

class ListRecurrenceChecklistsMessagesDe
    extends ListRecurrenceChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const ListRecurrenceChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Standard-Wiederholung"
  /// ```
  String get label => """Standard-Wiederholung""";

  /// ```dart
  /// "Letzte merken"
  /// ```
  String get remember => """Letzte merken""";

  /// ```dart
  /// "Neue Einträge starten mit derselben Wiederholung wie der zuletzt zu dieser Liste hinzugefügte Eintrag."
  /// ```
  String get rememberHint =>
      """Neue Einträge starten mit derselben Wiederholung wie der zuletzt zu dieser Liste hinzugefügte Eintrag.""";

  /// ```dart
  /// "Keine"
  /// ```
  String get none => """Keine""";

  /// ```dart
  /// "Neue Einträge bleiben auf der Liste, nachdem sie erledigt wurden."
  /// ```
  String get noneHint =>
      """Neue Einträge bleiben auf der Liste, nachdem sie erledigt wurden.""";

  /// ```dart
  /// "Einmalig"
  /// ```
  String get once => """Einmalig""";

  /// ```dart
  /// "Neue Einträge werden entfernt, sobald sie erledigt wurden."
  /// ```
  String get onceHint =>
      """Neue Einträge werden entfernt, sobald sie erledigt wurden.""";

  /// ```dart
  /// "Wiederkehrend"
  /// ```
  String get recurring => """Wiederkehrend""";

  /// ```dart
  /// "Neue Einträge kommen nach dem Zeitplan unten zurück."
  /// ```
  String get recurringHint =>
      """Neue Einträge kommen nach dem Zeitplan unten zurück.""";
}

class PrivacyChecklistsMessagesDe extends PrivacyChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const PrivacyChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Privat"
  /// ```
  String get label => """Privat""";

  /// ```dart
  /// "Nur du und die Personen, mit denen du sie teilst, können sie sehen. Auch Haus-Admins können sie nicht sehen."
  /// ```
  String get hint =>
      """Nur du und die Personen, mit denen du sie teilst, können sie sehen. Auch Haus-Admins können sie nicht sehen.""";

  /// ```dart
  /// "Die Liste gehört dann dir. Alle anderen verlieren den Zugriff, sofern du sie nicht mit ihnen teilst."
  /// ```
  String get takeoverHint =>
      """Die Liste gehört dann dir. Alle anderen verlieren den Zugriff, sofern du sie nicht mit ihnen teilst.""";

  /// ```dart
  /// "Privat: Nur die Besitzerin oder der Besitzer und die Personen, mit denen sie geteilt ist, können sie sehen"
  /// ```
  String get badge =>
      """Privat: Nur die Besitzerin oder der Besitzer und die Personen, mit denen sie geteilt ist, können sie sehen""";

  /// ```dart
  /// "Übergeben an"
  /// ```
  String get giveTo => """Übergeben an""";

  /// ```dart
  /// "Mitglied auswählen"
  /// ```
  String get giveToPlaceholder => """Mitglied auswählen""";

  /// ```dart
  /// "Diese Person wird Besitzer. Du verlierst den Zugriff, sofern sie die Liste nicht mit dir teilt."
  /// ```
  String get giveToPrivateHint =>
      """Diese Person wird Besitzer. Du verlierst den Zugriff, sofern sie die Liste nicht mit dir teilt.""";

  /// ```dart
  /// "Die Liste wird privat für diese Person. Alle anderen, auch du, verlieren den Zugriff, sofern sie sie nicht teilt."
  /// ```
  String get giveToHouseHint =>
      """Die Liste wird privat für diese Person. Alle anderen, auch du, verlieren den Zugriff, sofern sie sie nicht teilt.""";

  /// ```dart
  /// "Nicht übergeben"
  /// ```
  String get keepOwner => """Nicht übergeben""";

  /// ```dart
  /// "Konnte nicht ändern, wer diese Liste sehen kann"
  /// ```
  String get changeFailed =>
      """Konnte nicht ändern, wer diese Liste sehen kann""";

  /// ```dart
  /// "Konnte diese Liste nicht übergeben"
  /// ```
  String get giveFailed => """Konnte diese Liste nicht übergeben""";

  /// ```dart
  /// "${name} gehört jetzt diese Liste"
  /// ```
  String given(String name) => """${name} gehört jetzt diese Liste""";
}

class ItemDefaultsChecklistsMessagesDe extends ItemDefaultsChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const ItemDefaultsChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Eintragsvorgaben"
  /// ```
  String get title => """Eintragsvorgaben""";

  /// ```dart
  /// "Neue Einträge auf dieser Liste starten mit diesen Werten."
  /// ```
  String get intro =>
      """Neue Einträge auf dieser Liste starten mit diesen Werten.""";

  /// ```dart
  /// "Nur wer diese Liste bearbeiten darf, kann ihre Eintragsvorgaben ändern."
  /// ```
  String get readOnly =>
      """Nur wer diese Liste bearbeiten darf, kann ihre Eintragsvorgaben ändern.""";

  /// ```dart
  /// "Eintragsvorgaben bearbeiten"
  /// ```
  String get edit => """Eintragsvorgaben bearbeiten""";

  /// ```dart
  /// "Nicht gesetzt"
  /// ```
  String get modeNone => """Nicht gesetzt""";

  /// ```dart
  /// "Fest"
  /// ```
  String get modeFixed => """Fest""";

  /// ```dart
  /// "Letzte merken"
  /// ```
  String get modeRemember => """Letzte merken""";

  /// ```dart
  /// "Feldstandard"
  /// ```
  String get modeFieldDefault => """Feldstandard""";

  /// ```dart
  /// "Neue Einträge starten ohne Wert."
  /// ```
  String get noneHint => """Neue Einträge starten ohne Wert.""";

  /// ```dart
  /// "Neue Einträge starten immer mit dem Wert unten."
  /// ```
  String get fixedHint => """Neue Einträge starten immer mit dem Wert unten.""";

  /// ```dart
  /// "Neue Einträge starten mit dem Wert des zuletzt zu dieser Liste hinzugefügten Eintrags."
  /// ```
  String get rememberHint =>
      """Neue Einträge starten mit dem Wert des zuletzt zu dieser Liste hinzugefügten Eintrags.""";

  /// ```dart
  /// "${field}: zuletzt verwendet"
  /// ```
  String lastUsed(String field) => """${field}: zuletzt verwendet""";

  /// ```dart
  /// "Nutzt den Feldstandard: ${value}"
  /// ```
  String inheritValue(String value) => """Nutzt den Feldstandard: ${value}""";

  /// ```dart
  /// "Nutzt den Feldstandard, der leer ist."
  /// ```
  String get inheritEmpty => """Nutzt den Feldstandard, der leer ist.""";

  /// ```dart
  /// "${_plural(count, one: 'In 1 Tag', many: 'In ${count} Tagen')}"
  /// ```
  String inDays(int count) =>
      """${_plural(count, one: 'In 1 Tag', many: 'In ${count} Tagen')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Feld gesetzt', many: '${count} Felder gesetzt')}"
  /// ```
  String fieldsSet(int count) =>
      """${_plural(count, one: '1 Feld gesetzt', many: '${count} Felder gesetzt')}""";

  /// ```dart
  /// "Angehakt"
  /// ```
  String get checked => """Angehakt""";
}

class ItemTypesChecklistsMessagesDe extends ItemTypesChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const ItemTypesChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Wiederholung"
  /// ```
  String get label => """Wiederholung""";

  /// ```dart
  /// "Standard"
  /// ```
  String get staple => """Standard""";

  /// ```dart
  /// "Bleibt auf der Liste, nachdem du ihn erledigt hast"
  /// ```
  String get stapleBody =>
      """Bleibt auf der Liste, nachdem du ihn erledigt hast""";

  /// ```dart
  /// "Einmalig"
  /// ```
  String get onceTime => """Einmalig""";

  /// ```dart
  /// "Wird entfernt, sobald du ihn erledigt hast"
  /// ```
  String get onceTimeBody => """Wird entfernt, sobald du ihn erledigt hast""";

  /// ```dart
  /// "Wiederkehrend"
  /// ```
  String get recurring => """Wiederkehrend""";

  /// ```dart
  /// "Kommt nach Zeitplan zurück"
  /// ```
  String get recurringBody => """Kommt nach Zeitplan zurück""";

  /// ```dart
  /// "Wöchentlich"
  /// ```
  String get weekly => """Wöchentlich""";

  /// ```dart
  /// "Alle $n Wochen"
  /// ```
  String everyNWeeks(int n) => """Alle $n Wochen""";
}

class ComposeChecklistsMessagesDe extends ComposeChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const ComposeChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Vollständiges Formular öffnen"
  /// ```
  String get expand => """Vollständiges Formular öffnen""";

  /// ```dart
  /// "Kategorie"
  /// ```
  String get chipCategory => """Kategorie""";

  /// ```dart
  /// "Geschäfte"
  /// ```
  String get chipStore => """Geschäfte""";

  /// ```dart
  /// "Etiketten"
  /// ```
  String get chipLabel => """Etiketten""";

  /// ```dart
  /// "Menge"
  /// ```
  String get chipQuantity => """Menge""";

  /// ```dart
  /// "Wiederholung"
  /// ```
  String get chipType => """Wiederholung""";

  /// ```dart
  /// "Bild"
  /// ```
  String get chipImage => """Bild""";

  /// ```dart
  /// "Beschreibung"
  /// ```
  String get chipDescription => """Beschreibung""";

  /// ```dart
  /// "Notizen, Hinweise, Links…"
  /// ```
  String get descHint => """Notizen, Hinweise, Links…""";

  /// ```dart
  /// "z. B. 2 L, 500 g"
  /// ```
  String get qtyHint => """z. B. 2 L, 500 g""";

  /// ```dart
  /// "＋ / − ändern die Zahl und behalten die Einheit."
  /// ```
  String get qtyStepperHelp =>
      """＋ / − ändern die Zahl und behalten die Einheit.""";

  /// ```dart
  /// "Keine"
  /// ```
  String get none => """Keine""";

  /// ```dart
  /// "Alle"
  /// ```
  String get every => """Alle""";

  /// ```dart
  /// "Woche"
  /// ```
  String get week => """Woche""";

  /// ```dart
  /// "Wochen"
  /// ```
  String get weeks => """Wochen""";

  /// ```dart
  /// "Liste"
  /// ```
  String get chipTargetList => """Liste""";

  /// ```dart
  /// "Liste wählen"
  /// ```
  String get pickTargetList => """Liste wählen""";

  /// ```dart
  /// "Mehrere"
  /// ```
  String get multiple => """Mehrere""";

  /// ```dart
  /// "Einträge durch Zeilenumbrüche trennen"
  /// ```
  String get multipleHint => """Einträge durch Zeilenumbrüche trennen""";

  /// ```dart
  /// "Vorgeschlagen"
  /// ```
  String get suggested => """Vorgeschlagen""";

  /// ```dart
  /// "Vorschlag entfernen"
  /// ```
  String get dropSuggestion => """Vorschlag entfernen""";
}

class PriceChecklistsMessagesDe extends PriceChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const PriceChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Preis"
  /// ```
  String get label => """Preis""";

  /// ```dart
  /// "Fest"
  /// ```
  String get set => """Fest""";

  /// ```dart
  /// "Bereich"
  /// ```
  String get range => """Bereich""";

  /// ```dart
  /// "Betrag"
  /// ```
  String get amount => """Betrag""";

  /// ```dart
  /// "Min"
  /// ```
  String get min => """Min""";

  /// ```dart
  /// "Max"
  /// ```
  String get max => """Max""";

  /// ```dart
  /// "Währung"
  /// ```
  String get currency => """Währung""";

  /// ```dart
  /// "Preis entfernen"
  /// ```
  String get clear => """Preis entfernen""";

  /// ```dart
  /// "Beliebiger Laden"
  /// ```
  String get anyStore => """Beliebiger Laden""";

  /// ```dart
  /// "Laden"
  /// ```
  String get store => """Laden""";

  /// ```dart
  /// "Preis hinzufügen"
  /// ```
  String get addPrice => """Preis hinzufügen""";

  /// ```dart
  /// "Preis entfernen"
  /// ```
  String get removePrice => """Preis entfernen""";
}

class ReuseChecklistsMessagesDe extends ReuseChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const ReuseChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Eintrag existiert bereits"
  /// ```
  String get dialogTitle => """Eintrag existiert bereits""";

  /// ```dart
  /// "Ein Eintrag namens "$name" existiert bereits in dieser Liste. Wiederverwenden, statt einen neuen hinzuzufügen?"
  /// ```
  String dialogBody(String name) =>
      """Ein Eintrag namens "$name" existiert bereits in dieser Liste. Wiederverwenden, statt einen neuen hinzuzufügen?""";

  /// ```dart
  /// "Vorhandenen wiederverwenden"
  /// ```
  String get reuseExisting => """Vorhandenen wiederverwenden""";

  /// ```dart
  /// "Trotzdem hinzufügen"
  /// ```
  String get addAnyway => """Trotzdem hinzufügen""";

  /// ```dart
  /// "Vorhandener Eintrag "$name" wiederverwendet"
  /// ```
  String reusedSnack(String name) =>
      """Vorhandener Eintrag "$name" wiederverwendet""";

  /// ```dart
  /// "Bereits auf dieser Liste"
  /// ```
  String get suggestionsHeader => """Bereits auf dieser Liste""";

  /// ```dart
  /// "Archiviert"
  /// ```
  String get archivedBadge => """Archiviert""";

  /// ```dart
  /// "Ein archivierter Eintrag namens "$name" existiert bereits. Wiederverwenden, statt einen neuen hinzuzufügen? Die Archivierung wird aufgehoben."
  /// ```
  String archivedDialogBody(String name) =>
      """Ein archivierter Eintrag namens "$name" existiert bereits. Wiederverwenden, statt einen neuen hinzuzufügen? Die Archivierung wird aufgehoben.""";

  /// ```dart
  /// "Archivierter Eintrag "$name" wiederverwendet"
  /// ```
  String reusedArchivedSnack(String name) =>
      """Archivierter Eintrag "$name" wiederverwendet""";
}

class MarkdownChecklistsMessagesDe extends MarkdownChecklistsMessages {
  final ChecklistsMessagesDe _parent;
  const MarkdownChecklistsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Exportiert am $date"
  /// ```
  String exported(String date) => """Exportiert am $date""";

  /// ```dart
  /// "Ohne Kategorie"
  /// ```
  String get uncategorized => """Ohne Kategorie""";

  /// ```dart
  /// "Als Markdown exportieren"
  /// ```
  String get exportTitle => """Als Markdown exportieren""";

  /// ```dart
  /// "Aus Markdown importieren"
  /// ```
  String get importTitle => """Aus Markdown importieren""";

  /// ```dart
  /// "Importieren nach"
  /// ```
  String get importToLabel => """Importieren nach""";

  /// ```dart
  /// "Erledigte Einträge einschließen"
  /// ```
  String get includeCompleted => """Erledigte Einträge einschließen""";

  /// ```dart
  /// "Bearbeite den Text unten, um die exportierte Liste anzupassen"
  /// ```
  String get editHint =>
      """Bearbeite den Text unten, um die exportierte Liste anzupassen""";

  /// ```dart
  /// "Kopieren"
  /// ```
  String get copy => """Kopieren""";

  /// ```dart
  /// ".md herunterladen"
  /// ```
  String get download => """.md herunterladen""";

  /// ```dart
  /// "In die Zwischenablage kopiert"
  /// ```
  String get copied => """In die Zwischenablage kopiert""";

  /// ```dart
  /// "Konnte nicht in die Zwischenablage kopieren"
  /// ```
  String get copyFailed => """Konnte nicht in die Zwischenablage kopieren""";

  /// ```dart
  /// "Schließen"
  /// ```
  String get close => """Schließen""";

  /// ```dart
  /// "Datei konnte nicht exportiert werden"
  /// ```
  String get shareFailed => """Datei konnte nicht exportiert werden""";

  /// ```dart
  /// ".md-Datei hochladen"
  /// ```
  String get uploadFile => """.md-Datei hochladen""";

  /// ```dart
  /// "Markdown einfügen"
  /// ```
  String get pasteLabel => """Markdown einfügen""";

  /// ```dart
  /// "Füge hier eine Markdown-Liste ein…"
  /// ```
  String get pastePlaceholder => """Füge hier eine Markdown-Liste ein…""";

  /// ```dart
  /// "Keine Listeneinträge im Text gefunden."
  /// ```
  String get noneFound => """Keine Listeneinträge im Text gefunden.""";

  /// ```dart
  /// "Alle auswählen"
  /// ```
  String get selectAll => """Alle auswählen""";

  /// ```dart
  /// "Alle abwählen"
  /// ```
  String get deselectAll => """Alle abwählen""";

  /// ```dart
  /// "Vorhandene Einträge wiederverwenden statt Duplikate hinzuzufügen"
  /// ```
  String get reuseExisting =>
      """Vorhandene Einträge wiederverwenden statt Duplikate hinzuzufügen""";

  /// ```dart
  /// "Standardwerte für jeden importierten Eintrag"
  /// ```
  String get defaultFields =>
      """Standardwerte für jeden importierten Eintrag""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag gefunden', many: '$count Einträge gefunden')}"
  /// ```
  String itemsFound(int count) =>
      """${_plural(count, one: '1 Eintrag gefunden', many: '$count Einträge gefunden')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag hinzufügen', many: '$count Einträge hinzufügen')}"
  /// ```
  String addItems(int count) =>
      """${_plural(count, one: '1 Eintrag hinzufügen', many: '$count Einträge hinzufügen')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag importiert', many: '$count Einträge importiert')}"
  /// ```
  String imported(int count) =>
      """${_plural(count, one: '1 Eintrag importiert', many: '$count Einträge importiert')}""";
}

class ListKindsMessagesDe extends ListKindsMessages {
  final MessagesDe _parent;
  const ListKindsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Duplizieren als:"
  /// ```
  String get duplicateAs => """Duplizieren als:""";

  /// ```dart
  /// "${_plural(count, one: '1 Element wurde übersprungen, da du es nicht bearbeiten kannst.', many: '$count Elemente wurden übersprungen, da du sie nicht bearbeiten kannst.')}"
  /// ```
  String itemsSkippedNoEdit(int count) =>
      """${_plural(count, one: '1 Element wurde übersprungen, da du es nicht bearbeiten kannst.', many: '$count Elemente wurden übersprungen, da du sie nicht bearbeiten kannst.')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Element konnte nicht als unerledigt markiert werden.', many: '$count Elemente konnten nicht als unerledigt markiert werden.')}"
  /// ```
  String itemsSkippedUncheck(int count) =>
      """${_plural(count, one: '1 Element konnte nicht als unerledigt markiert werden.', many: '$count Elemente konnten nicht als unerledigt markiert werden.')}""";
  ChecklistListKindsMessagesDe get checklist =>
      ChecklistListKindsMessagesDe(this);
  InventoryListKindsMessagesDe get inventory =>
      InventoryListKindsMessagesDe(this);
  TemplateListKindsMessagesDe get template => TemplateListKindsMessagesDe(this);
}

class ChecklistListKindsMessagesDe extends ChecklistListKindsMessages {
  final ListKindsMessagesDe _parent;
  const ChecklistListKindsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Checklisten"
  /// ```
  String get title => """Checklisten""";

  /// ```dart
  /// "Checkliste"
  /// ```
  String get name => """Checkliste""";

  /// ```dart
  /// "Neue Checkliste"
  /// ```
  String get newList => """Neue Checkliste""";

  /// ```dart
  /// "Checkliste erstellen"
  /// ```
  String get createTitle => """Checkliste erstellen""";

  /// ```dart
  /// "Checkliste bearbeiten"
  /// ```
  String get editTitle => """Checkliste bearbeiten""";

  /// ```dart
  /// "Checkliste duplizieren"
  /// ```
  String get duplicateTitle => """Checkliste duplizieren""";

  /// ```dart
  /// "Die Checkliste konnte nicht dupliziert werden"
  /// ```
  String get duplicateFailed =>
      """Die Checkliste konnte nicht dupliziert werden""";

  /// ```dart
  /// "Checklisten-Aktionen"
  /// ```
  String get listMenu => """Checklisten-Aktionen""";

  /// ```dart
  /// "Checkliste entfernen"
  /// ```
  String get deleteDialogTitle => """Checkliste entfernen""";

  /// ```dart
  /// "Noch keine Checklisten"
  /// ```
  String get emptyTitle => """Noch keine Checklisten""";

  /// ```dart
  /// "Erstelle deine erste Checkliste, um mit dem Hinzufügen von Elementen zu beginnen."
  /// ```
  String get emptyBody =>
      """Erstelle deine erste Checkliste, um mit dem Hinzufügen von Elementen zu beginnen.""";

  /// ```dart
  /// "Checklisten-Papierkorb"
  /// ```
  String get trashTitle => """Checklisten-Papierkorb""";

  /// ```dart
  /// "Gelöschte Checklisten werden hier angezeigt."
  /// ```
  String get trashEmptyBody =>
      """Gelöschte Checklisten werden hier angezeigt.""";

  /// ```dart
  /// "Archivierte Checklisten"
  /// ```
  String get archiveTitle => """Archivierte Checklisten""";

  /// ```dart
  /// "Keine archivierten Checklisten"
  /// ```
  String get archiveEmptyTitle => """Keine archivierten Checklisten""";

  /// ```dart
  /// "Archivierte Checklisten werden hier angezeigt."
  /// ```
  String get archiveEmptyBody =>
      """Archivierte Checklisten werden hier angezeigt.""";

  /// ```dart
  /// "Dadurch werden alle Checklisten, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get emptyTrashBody =>
      """Dadurch werden alle Checklisten, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Checkliste wiederhergestellt"
  /// ```
  String get listRestored => """Checkliste wiederhergestellt""";

  /// ```dart
  /// "Checkliste in den Papierkorb verschoben"
  /// ```
  String get listMovedToTrash => """Checkliste in den Papierkorb verschoben""";

  /// ```dart
  /// "Checkliste archiviert"
  /// ```
  String get listArchived => """Checkliste archiviert""";

  /// ```dart
  /// "Checkliste dearchiviert"
  /// ```
  String get listUnarchived => """Checkliste dearchiviert""";
}

class InventoryListKindsMessagesDe extends InventoryListKindsMessages {
  final ListKindsMessagesDe _parent;
  const InventoryListKindsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Bestandslisten"
  /// ```
  String get title => """Bestandslisten""";

  /// ```dart
  /// "Bestandsliste"
  /// ```
  String get name => """Bestandsliste""";

  /// ```dart
  /// "Neue Bestandsliste"
  /// ```
  String get newList => """Neue Bestandsliste""";

  /// ```dart
  /// "Bestandsliste erstellen"
  /// ```
  String get createTitle => """Bestandsliste erstellen""";

  /// ```dart
  /// "Bestandsliste bearbeiten"
  /// ```
  String get editTitle => """Bestandsliste bearbeiten""";

  /// ```dart
  /// "Bestandsliste duplizieren"
  /// ```
  String get duplicateTitle => """Bestandsliste duplizieren""";

  /// ```dart
  /// "Die Bestandsliste konnte nicht dupliziert werden"
  /// ```
  String get duplicateFailed =>
      """Die Bestandsliste konnte nicht dupliziert werden""";

  /// ```dart
  /// "Bestandslisten-Aktionen"
  /// ```
  String get listMenu => """Bestandslisten-Aktionen""";

  /// ```dart
  /// "Bestandsliste entfernen"
  /// ```
  String get deleteDialogTitle => """Bestandsliste entfernen""";

  /// ```dart
  /// "Noch keine Bestandslisten"
  /// ```
  String get emptyTitle => """Noch keine Bestandslisten""";

  /// ```dart
  /// "Erstelle deine erste Bestandsliste, um mit dem Hinzufügen von Elementen zu beginnen."
  /// ```
  String get emptyBody =>
      """Erstelle deine erste Bestandsliste, um mit dem Hinzufügen von Elementen zu beginnen.""";

  /// ```dart
  /// "Bestandslisten-Papierkorb"
  /// ```
  String get trashTitle => """Bestandslisten-Papierkorb""";

  /// ```dart
  /// "Gelöschte Bestandslisten werden hier angezeigt."
  /// ```
  String get trashEmptyBody =>
      """Gelöschte Bestandslisten werden hier angezeigt.""";

  /// ```dart
  /// "Archivierte Bestandslisten"
  /// ```
  String get archiveTitle => """Archivierte Bestandslisten""";

  /// ```dart
  /// "Keine archivierten Bestandslisten"
  /// ```
  String get archiveEmptyTitle => """Keine archivierten Bestandslisten""";

  /// ```dart
  /// "Archivierte Bestandslisten werden hier angezeigt."
  /// ```
  String get archiveEmptyBody =>
      """Archivierte Bestandslisten werden hier angezeigt.""";

  /// ```dart
  /// "Dadurch werden alle Bestandslisten, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get emptyTrashBody =>
      """Dadurch werden alle Bestandslisten, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Bestandsliste wiederhergestellt"
  /// ```
  String get listRestored => """Bestandsliste wiederhergestellt""";

  /// ```dart
  /// "Bestandsliste in den Papierkorb verschoben"
  /// ```
  String get listMovedToTrash =>
      """Bestandsliste in den Papierkorb verschoben""";

  /// ```dart
  /// "Bestandsliste archiviert"
  /// ```
  String get listArchived => """Bestandsliste archiviert""";

  /// ```dart
  /// "Bestandsliste dearchiviert"
  /// ```
  String get listUnarchived => """Bestandsliste dearchiviert""";

  /// ```dart
  /// "Alle Bestandslisten"
  /// ```
  String get allTitle => """Alle Bestandslisten""";

  /// ```dart
  /// "Einträge aus allen Bestandslisten"
  /// ```
  String get allSubtitle => """Einträge aus allen Bestandslisten""";
}

class TemplateListKindsMessagesDe extends TemplateListKindsMessages {
  final ListKindsMessagesDe _parent;
  const TemplateListKindsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Vorlagen"
  /// ```
  String get title => """Vorlagen""";

  /// ```dart
  /// "Vorlage"
  /// ```
  String get name => """Vorlage""";

  /// ```dart
  /// "Neue Vorlage"
  /// ```
  String get newList => """Neue Vorlage""";

  /// ```dart
  /// "Vorlage erstellen"
  /// ```
  String get createTitle => """Vorlage erstellen""";

  /// ```dart
  /// "Vorlage bearbeiten"
  /// ```
  String get editTitle => """Vorlage bearbeiten""";

  /// ```dart
  /// "Vorlage duplizieren"
  /// ```
  String get duplicateTitle => """Vorlage duplizieren""";

  /// ```dart
  /// "Die Vorlage konnte nicht dupliziert werden"
  /// ```
  String get duplicateFailed =>
      """Die Vorlage konnte nicht dupliziert werden""";

  /// ```dart
  /// "Vorlagen-Aktionen"
  /// ```
  String get listMenu => """Vorlagen-Aktionen""";

  /// ```dart
  /// "Vorlage entfernen"
  /// ```
  String get deleteDialogTitle => """Vorlage entfernen""";

  /// ```dart
  /// "Noch keine Vorlagen"
  /// ```
  String get emptyTitle => """Noch keine Vorlagen""";

  /// ```dart
  /// "Erstelle deine erste Vorlage, um mit dem Hinzufügen von Elementen zu beginnen."
  /// ```
  String get emptyBody =>
      """Erstelle deine erste Vorlage, um mit dem Hinzufügen von Elementen zu beginnen.""";

  /// ```dart
  /// "Vorlagen-Papierkorb"
  /// ```
  String get trashTitle => """Vorlagen-Papierkorb""";

  /// ```dart
  /// "Gelöschte Vorlagen werden hier angezeigt."
  /// ```
  String get trashEmptyBody => """Gelöschte Vorlagen werden hier angezeigt.""";

  /// ```dart
  /// "Archivierte Vorlagen"
  /// ```
  String get archiveTitle => """Archivierte Vorlagen""";

  /// ```dart
  /// "Keine archivierten Vorlagen"
  /// ```
  String get archiveEmptyTitle => """Keine archivierten Vorlagen""";

  /// ```dart
  /// "Archivierte Vorlagen werden hier angezeigt."
  /// ```
  String get archiveEmptyBody =>
      """Archivierte Vorlagen werden hier angezeigt.""";

  /// ```dart
  /// "Dadurch werden alle Vorlagen, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get emptyTrashBody =>
      """Dadurch werden alle Vorlagen, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Vorlage wiederhergestellt"
  /// ```
  String get listRestored => """Vorlage wiederhergestellt""";

  /// ```dart
  /// "Vorlage in den Papierkorb verschoben"
  /// ```
  String get listMovedToTrash => """Vorlage in den Papierkorb verschoben""";

  /// ```dart
  /// "Vorlage archiviert"
  /// ```
  String get listArchived => """Vorlage archiviert""";

  /// ```dart
  /// "Vorlage dearchiviert"
  /// ```
  String get listUnarchived => """Vorlage dearchiviert""";
}

class TemplatesMessagesDe extends TemplatesMessages {
  final MessagesDe _parent;
  const TemplatesMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Vorschläge"
  /// ```
  String get suggestionsHeader => """Vorschläge""";

  /// ```dart
  /// "Aus Vorlagen: $names"
  /// ```
  String fromTemplates(String names) => """Aus Vorlagen: $names""";

  /// ```dart
  /// ""$name" aus einer Vorlage hinzugefügt"
  /// ```
  String addedFromTemplate(String name) =>
      """"$name" aus einer Vorlage hinzugefügt""";

  /// ```dart
  /// "Der Eintrag konnte nicht aus der Vorlage hinzugefügt werden"
  /// ```
  String get drawFailed =>
      """Der Eintrag konnte nicht aus der Vorlage hinzugefügt werden""";

  /// ```dart
  /// "Vorlagen:"
  /// ```
  String get attachedLabel => """Vorlagen:""";

  /// ```dart
  /// "Keine Vorlagen"
  /// ```
  String get attachedPlaceholder => """Keine Vorlagen""";

  /// ```dart
  /// "Beim Eintippen eines neuen Eintrags werden passende Einträge aus diesen Vorlagen vorgeschlagen."
  /// ```
  String get attachedHint =>
      """Beim Eintippen eines neuen Eintrags werden passende Einträge aus diesen Vorlagen vorgeschlagen.""";

  /// ```dart
  /// "Beim Eintippen eines neuen Eintrags werden passende Einträge aus diesen Vorlagen vorgeschlagen, außerdem aus $names, die für jede Liste gelten."
  /// ```
  String attachedEveryListHint(String names) =>
      """Beim Eintippen eines neuen Eintrags werden passende Einträge aus diesen Vorlagen vorgeschlagen, außerdem aus $names, die für jede Liste gelten.""";

  /// ```dart
  /// "Vorschlagen in:"
  /// ```
  String get suggestInLabel => """Vorschlagen in:""";

  /// ```dart
  /// "Jede Liste"
  /// ```
  String get everyList => """Jede Liste""";

  /// ```dart
  /// "Keine Listen"
  /// ```
  String get suggestInPlaceholder => """Keine Listen""";

  /// ```dart
  /// "Beim Eintippen eines neuen Eintrags auf diesen Listen werden passende Einträge aus dieser Vorlage vorgeschlagen. Mit „Jede Liste“ werden auch später erstellte Listen einbezogen."
  /// ```
  String get suggestInHint =>
      """Beim Eintippen eines neuen Eintrags auf diesen Listen werden passende Einträge aus dieser Vorlage vorgeschlagen. Mit „Jede Liste“ werden auch später erstellte Listen einbezogen.""";

  /// ```dart
  /// "Neue Einträge aus verknüpften Listen automatisch hinzufügen"
  /// ```
  String get learnItems =>
      """Neue Einträge aus verknüpften Listen automatisch hinzufügen""";

  /// ```dart
  /// "Ein auf diesen Listen hinzugefügter Eintrag wird in diese Vorlage kopiert, außer eine mit der Liste verknüpfte Vorlage enthält bereits einen Eintrag mit demselben Namen."
  /// ```
  String get learnItemsHint =>
      """Ein auf diesen Listen hinzugefügter Eintrag wird in diese Vorlage kopiert, außer eine mit der Liste verknüpfte Vorlage enthält bereits einen Eintrag mit demselben Namen.""";

  /// ```dart
  /// "Von Listen lernen:"
  /// ```
  String get learnLabel => """Von Listen lernen:""";

  /// ```dart
  /// "Keine Einträge aus verknüpften Listen hinzufügen"
  /// ```
  String get learnOff => """Keine Einträge aus verknüpften Listen hinzufügen""";

  /// ```dart
  /// "Neue Einträge hinzufügen und aktuell halten"
  /// ```
  String get updateItems => """Neue Einträge hinzufügen und aktuell halten""";

  /// ```dart
  /// "Ein auf diesen Listen hinzugefügter Eintrag wird in diese Vorlage kopiert, und Änderungen daran ändern den gleichnamigen Eintrag der Vorlage. Jede Liste behält ihre eigenen gemerkten Mengen, und der Bestand eines Inventars wird nie übernommen. Geleerte Angaben erreichen die Vorlage nie, und ein Bild wird nur hinzugefügt, wenn der Eintrag der Vorlage keines hat. Nur wer diese Vorlage bearbeiten darf, ändert sie auf diese Weise."
  /// ```
  String get updateItemsHint =>
      """Ein auf diesen Listen hinzugefügter Eintrag wird in diese Vorlage kopiert, und Änderungen daran ändern den gleichnamigen Eintrag der Vorlage. Jede Liste behält ihre eigenen gemerkten Mengen, und der Bestand eines Inventars wird nie übernommen. Geleerte Angaben erreichen die Vorlage nie, und ein Bild wird nur hinzugefügt, wenn der Eintrag der Vorlage keines hat. Nur wer diese Vorlage bearbeiten darf, ändert sie auf diese Weise.""";

  /// ```dart
  /// "Aktuell zu haltende Angaben"
  /// ```
  String get updateFieldsLabel => """Aktuell zu haltende Angaben""";

  /// ```dart
  /// "Alle Angaben"
  /// ```
  String get updateFieldsAll => """Alle Angaben""";

  /// ```dart
  /// "${_plural(count, one: '1 Angabe', many: '$count Angaben')}"
  /// ```
  String updateFieldsSome(int count) =>
      """${_plural(count, one: '1 Angabe', many: '$count Angaben')}""";
  UpdateFieldsTemplatesMessagesDe get updateFields =>
      UpdateFieldsTemplatesMessagesDe(this);

  /// ```dart
  /// "Vorlage aktualisieren"
  /// ```
  String get updateTemplate => """Vorlage aktualisieren""";

  /// ```dart
  /// "Wähle die Vorlage, deren „$item" aktualisiert werden soll."
  /// ```
  String updatePickHint(String item) =>
      """Wähle die Vorlage, deren „$item" aktualisiert werden soll.""";

  /// ```dart
  /// "${_plural(count, one: '1 Angabe weicht ab', many: '$count Angaben weichen ab')}"
  /// ```
  String updateDiffering(int count) =>
      """${_plural(count, one: '1 Angabe weicht ab', many: '$count Angaben weichen ab')}""";

  /// ```dart
  /// "Nichts zu ändern"
  /// ```
  String get updateNothing => """Nichts zu ändern""";

  /// ```dart
  /// "Der Eintrag in $template stimmt bereits mit diesem überein."
  /// ```
  String updateNothingIn(String template) =>
      """Der Eintrag in $template stimmt bereits mit diesem überein.""";

  /// ```dart
  /// "Die angehakten Angaben dieses Eintrags, wie zuletzt gespeichert, in $template übernehmen."
  /// ```
  String updateSummary(String template) =>
      """Die angehakten Angaben dieses Eintrags, wie zuletzt gespeichert, in $template übernehmen.""";

  /// ```dart
  /// "${_plural(count, one: '1 Angabe aktualisieren', many: '$count Angaben aktualisieren')}"
  /// ```
  String updateDetails(int count) =>
      """${_plural(count, one: '1 Angabe aktualisieren', many: '$count Angaben aktualisieren')}""";

  /// ```dart
  /// "Keine"
  /// ```
  String get updateEmpty => """Keine""";

  /// ```dart
  /// "Hat ein Bild"
  /// ```
  String get updateHasImage => """Hat ein Bild""";

  /// ```dart
  /// "$field: $value"
  /// ```
  String updateFieldValue(String field, String value) => """$field: $value""";

  /// ```dart
  /// "Nachkaufschwelle: $value"
  /// ```
  String updateReorderPoint(String value) => """Nachkaufschwelle: $value""";

  /// ```dart
  /// "$template aktualisiert"
  /// ```
  String updated(String template) => """$template aktualisiert""";

  /// ```dart
  /// "Die Vorlage konnte nicht aktualisiert werden"
  /// ```
  String get updateFailed => """Die Vorlage konnte nicht aktualisiert werden""";

  /// ```dart
  /// "$list ($kind)"
  /// ```
  String listWithKind(String list, String kind) => """$list ($kind)""";

  /// ```dart
  /// "Die angehängten Vorlagen konnten nicht gespeichert werden"
  /// ```
  String get attachFailed =>
      """Die angehängten Vorlagen konnten nicht gespeichert werden""";

  /// ```dart
  /// "Vorlageneinträge mit diesen Vorgaben füllen"
  /// ```
  String get fillLabel => """Vorlageneinträge mit diesen Vorgaben füllen""";

  /// ```dart
  /// "Wenn ein Eintrag aus einer Vorlage hinzugefügt wird, starten die Details, die er leer lässt, mit den Werten oben. Jede Person kann dies in ihren persönlichen Einstellungen überschreiben."
  /// ```
  String get fillHint =>
      """Wenn ein Eintrag aus einer Vorlage hinzugefügt wird, starten die Details, die er leer lässt, mit den Werten oben. Jede Person kann dies in ihren persönlichen Einstellungen überschreiben.""";

  /// ```dart
  /// "Vorlageneinträge mit Eintragsvorgaben füllen"
  /// ```
  String get fillPrefLabel =>
      """Vorlageneinträge mit Eintragsvorgaben füllen""";

  /// ```dart
  /// "Wenn du einen Eintrag aus einer Vorlage hinzufügst, werden die Details, die er leer lässt, mit den Eintragsvorgaben der Liste gefüllt. Jede Liste kann dies in ihren Eintragsvorgaben abschalten."
  /// ```
  String get fillPrefHint =>
      """Wenn du einen Eintrag aus einer Vorlage hinzufügst, werden die Details, die er leer lässt, mit den Eintragsvorgaben der Liste gefüllt. Jede Liste kann dies in ihren Eintragsvorgaben abschalten.""";
  FillPrefNamesTemplatesMessagesDe get fillPrefNames =>
      FillPrefNamesTemplatesMessagesDe(this);

  /// ```dart
  /// "Die Einstellung konnte nicht gespeichert werden"
  /// ```
  String get fillPrefFailed =>
      """Die Einstellung konnte nicht gespeichert werden""";

  /// ```dart
  /// "Auf Liste anwenden"
  /// ```
  String get applyToList => """Auf Liste anwenden""";

  /// ```dart
  /// "Vorlage anwenden"
  /// ```
  String get applyTemplate => """Vorlage anwenden""";

  /// ```dart
  /// "An diese Liste angehängt"
  /// ```
  String get attachedTemplates => """An diese Liste angehängt""";

  /// ```dart
  /// "Andere Vorlagen"
  /// ```
  String get otherTemplates => """Andere Vorlagen""";

  /// ```dart
  /// "Es gibt keine Checklisten oder Bestandslisten, auf die diese Vorlage angewendet werden kann."
  /// ```
  String get noTargets =>
      """Es gibt keine Checklisten oder Bestandslisten, auf die diese Vorlage angewendet werden kann.""";

  /// ```dart
  /// "Diese Vorlage hat keine Einträge."
  /// ```
  String get noItems => """Diese Vorlage hat keine Einträge.""";

  /// ```dart
  /// "Bereits auf der Liste"
  /// ```
  String get alreadyOnList => """Bereits auf der Liste""";

  /// ```dart
  /// "Die angehakten Einträge aus $template in $list kopieren."
  /// ```
  String reviewSummary(String template, String list) =>
      """Die angehakten Einträge aus $template in $list kopieren.""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag anwenden', many: '$count Einträge anwenden')}"
  /// ```
  String applyItems(int count) =>
      """${_plural(count, one: '1 Eintrag anwenden', many: '$count Einträge anwenden')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag zu $list hinzugefügt', many: '$count Einträge zu $list hinzugefügt')}"
  /// ```
  String appliedAdded(int count, String list) =>
      """${_plural(count, one: '1 Eintrag zu $list hinzugefügt', many: '$count Einträge zu $list hinzugefügt')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag war bereits auf $list und wurde zurückgeholt', many: '$count Einträge waren bereits auf $list und wurden zurückgeholt')}"
  /// ```
  String appliedReused(int count, String list) =>
      """${_plural(count, one: '1 Eintrag war bereits auf $list und wurde zurückgeholt', many: '$count Einträge waren bereits auf $list und wurden zurückgeholt')}""";

  /// ```dart
  /// "$list: $added hinzugefügt, $reused zurückgeholt"
  /// ```
  String appliedMixed(String list, int added, int reused) =>
      """$list: $added hinzugefügt, $reused zurückgeholt""";

  /// ```dart
  /// "Die Vorlage konnte nicht angewendet werden"
  /// ```
  String get applyFailed => """Die Vorlage konnte nicht angewendet werden""";

  /// ```dart
  /// "Die Vorlagen konnten nicht geladen werden"
  /// ```
  String get loadFailed => """Die Vorlagen konnten nicht geladen werden""";

  /// ```dart
  /// "Zurück"
  /// ```
  String get back => """Zurück""";
}

class UpdateFieldsTemplatesMessagesDe extends UpdateFieldsTemplatesMessages {
  final TemplatesMessagesDe _parent;
  const UpdateFieldsTemplatesMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Menge"
  /// ```
  String get quantity => """Menge""";

  /// ```dart
  /// "Kategorie"
  /// ```
  String get category => """Kategorie""";

  /// ```dart
  /// "Beschreibung"
  /// ```
  String get description => """Beschreibung""";

  /// ```dart
  /// "Geschäfte"
  /// ```
  String get stores => """Geschäfte""";

  /// ```dart
  /// "Preise"
  /// ```
  String get prices => """Preise""";

  /// ```dart
  /// "Etiketten"
  /// ```
  String get labels => """Etiketten""";

  /// ```dart
  /// "Barcode"
  /// ```
  String get barcode => """Barcode""";

  /// ```dart
  /// "Bild"
  /// ```
  String get image => """Bild""";

  /// ```dart
  /// "Benutzerdefinierte Felder"
  /// ```
  String get customFields => """Benutzerdefinierte Felder""";

  /// ```dart
  /// "Wiederholen"
  /// ```
  String get recurrence => """Wiederholen""";

  /// ```dart
  /// "Bestandseinstellungen"
  /// ```
  String get stock => """Bestandseinstellungen""";
}

class FillPrefNamesTemplatesMessagesDe extends FillPrefNamesTemplatesMessages {
  final TemplatesMessagesDe _parent;
  const FillPrefNamesTemplatesMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Wie die jeweilige Liste"
  /// ```
  String get list => """Wie die jeweilige Liste""";

  /// ```dart
  /// "Immer füllen"
  /// ```
  String get always => """Immer füllen""";

  /// ```dart
  /// "Nie füllen"
  /// ```
  String get never => """Nie füllen""";
}

class StockMessagesDe extends StockMessages {
  final MessagesDe _parent;
  const StockMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Vorrätig"
  /// ```
  String get inStock => """Vorrätig""";

  /// ```dart
  /// "Voll"
  /// ```
  String get full => """Voll""";

  /// ```dart
  /// "Knapp"
  /// ```
  String get low => """Knapp""";

  /// ```dart
  /// "Leer"
  /// ```
  String get out => """Leer""";

  /// ```dart
  /// "Knapp · $amount kaufen"
  /// ```
  String lowBuy(String amount) => """Knapp · $amount kaufen""";

  /// ```dart
  /// "Leer · $amount kaufen"
  /// ```
  String outBuy(String amount) => """Leer · $amount kaufen""";

  /// ```dart
  /// "Kein Ziel"
  /// ```
  String get noTarget => """Kein Ziel""";

  /// ```dart
  /// "Keine Menge"
  /// ```
  String get noAmount => """Keine Menge""";

  /// ```dart
  /// "Abgelaufen am $date"
  /// ```
  String expiredOn(String date) => """Abgelaufen am $date""";

  /// ```dart
  /// "Abgelaufen am $date · $amount kaufen"
  /// ```
  String expiredOnBuy(String date, String amount) =>
      """Abgelaufen am $date · $amount kaufen""";

  /// ```dart
  /// "Läuft heute ab"
  /// ```
  String get expiresToday => """Läuft heute ab""";

  /// ```dart
  /// "Läuft heute ab · $amount kaufen"
  /// ```
  String expiresTodayBuy(String amount) =>
      """Läuft heute ab · $amount kaufen""";

  /// ```dart
  /// "Läuft morgen ab"
  /// ```
  String get expiresTomorrow => """Läuft morgen ab""";

  /// ```dart
  /// "Läuft morgen ab · $amount kaufen"
  /// ```
  String expiresTomorrowBuy(String amount) =>
      """Läuft morgen ab · $amount kaufen""";

  /// ```dart
  /// "${_plural(count, one: 'Läuft in 1 Tag ab', many: 'Läuft in $count Tagen ab')}"
  /// ```
  String expiresInDays(int count) =>
      """${_plural(count, one: 'Läuft in 1 Tag ab', many: 'Läuft in $count Tagen ab')}""";

  /// ```dart
  /// "${_plural(count, one: 'Läuft in 1 Tag ab · $amount kaufen', many: 'Läuft in $count Tagen ab · $amount kaufen')}"
  /// ```
  String expiresInDaysBuy(int count, String amount) =>
      """${_plural(count, one: 'Läuft in 1 Tag ab · $amount kaufen', many: 'Läuft in $count Tagen ab · $amount kaufen')}""";

  /// ```dart
  /// "Haltbar bis $date"
  /// ```
  String goodUntil(String date) => """Haltbar bis $date""";

  /// ```dart
  /// "$onHand / $target"
  /// ```
  String amount(String onHand, String target) => """$onHand / $target""";

  /// ```dart
  /// "Vorhandene Menge verringern"
  /// ```
  String get decrease => """Vorhandene Menge verringern""";

  /// ```dart
  /// "Vorhandene Menge erhöhen"
  /// ```
  String get increase => """Vorhandene Menge erhöhen""";

  /// ```dart
  /// "Vorhandene Menge"
  /// ```
  String get onHandEdit => """Vorhandene Menge""";

  /// ```dart
  /// "Bestandsstufe: $level"
  /// ```
  String levelButton(String level) => """Bestandsstufe: $level""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag muss nachgekauft werden', many: '$count Einträge müssen nachgekauft werden')}"
  /// ```
  String needsRestockCount(int count) =>
      """${_plural(count, one: '1 Eintrag muss nachgekauft werden', many: '$count Einträge müssen nachgekauft werden')}""";

  /// ```dart
  /// "Bestand"
  /// ```
  String get filter => """Bestand""";

  /// ```dart
  /// "Alle Einträge"
  /// ```
  String get filterAll => """Alle Einträge""";

  /// ```dart
  /// "Nachkaufen nötig"
  /// ```
  String get filterNeedsRestock => """Nachkaufen nötig""";

  /// ```dart
  /// "Vorrätig"
  /// ```
  String get filterInStock => """Vorrätig""";

  /// ```dart
  /// "Die Bestandsänderung konnte nicht gespeichert werden. Die Bestandsliste zeigt jetzt den Stand des Servers."
  /// ```
  String get writeRefused =>
      """Die Bestandsänderung konnte nicht gespeichert werden. Die Bestandsliste zeigt jetzt den Stand des Servers.""";
  SettingsStockMessagesDe get settings => SettingsStockMessagesDe(this);
  CardStockMessagesDe get card => CardStockMessagesDe(this);
  ExpiryStockMessagesDe get expiry => ExpiryStockMessagesDe(this);
  ComposeStockMessagesDe get compose => ComposeStockMessagesDe(this);

  /// ```dart
  /// "Diese Bestandsliste hat keine Nachkauf-Checkliste, daher werden diese Einträge nur hier markiert. Wähle eine in den Bestandslisten-Einstellungen."
  /// ```
  String get noRestockChecklist =>
      """Diese Bestandsliste hat keine Nachkauf-Checkliste, daher werden diese Einträge nur hier markiert. Wähle eine in den Bestandslisten-Einstellungen.""";

  /// ```dart
  /// "Ablauf erneuern → $date"
  /// ```
  String renewChip(String date) => """Ablauf erneuern → $date""";

  /// ```dart
  /// "Ablauf erneuern"
  /// ```
  String get renewAction => """Ablauf erneuern""";

  /// ```dart
  /// "Tägliche Bestandsübersicht"
  /// ```
  String get summaryPref => """Tägliche Bestandsübersicht""";

  /// ```dart
  /// "Einmal am Tag, was in den Bestandslisten dieses Haushalts neu knapp wurde oder bald abläuft."
  /// ```
  String get summaryPrefHint =>
      """Einmal am Tag, was in den Bestandslisten dieses Haushalts neu knapp wurde oder bald abläuft.""";

  /// ```dart
  /// "Die Einstellung zur Bestandsübersicht konnte nicht gespeichert werden."
  /// ```
  String get summaryPrefFailed =>
      """Die Einstellung zur Bestandsübersicht konnte nicht gespeichert werden.""";
  LinksStockMessagesDe get links => LinksStockMessagesDe(this);
  RestockStockMessagesDe get restock => RestockStockMessagesDe(this);
}

class SettingsStockMessagesDe extends SettingsStockMessages {
  final StockMessagesDe _parent;
  const SettingsStockMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Bestandslisten-Einstellungen"
  /// ```
  String get action => """Bestandslisten-Einstellungen""";

  /// ```dart
  /// "Ablaufwarnungen und die Nachkauf-Checkliste"
  /// ```
  String get summary => """Ablaufwarnungen und die Nachkauf-Checkliste""";

  /// ```dart
  /// "Bestandslisten-Einstellungen"
  /// ```
  String get title => """Bestandslisten-Einstellungen""";

  /// ```dart
  /// "Name"
  /// ```
  String get name => """Name""";

  /// ```dart
  /// "Symbol, Farbe und Teilen funktionieren wie bei Checklisten."
  /// ```
  String get nameHint =>
      """Symbol, Farbe und Teilen funktionieren wie bei Checklisten.""";

  /// ```dart
  /// "Ablaufwarnung"
  /// ```
  String get expiryWarning => """Ablaufwarnung""";

  /// ```dart
  /// "$days Tage vor Ablauf warnen"
  /// ```
  String warnBefore(String days) => """$days Tage vor Ablauf warnen""";

  /// ```dart
  /// "Tage vor Ablauf"
  /// ```
  String get daysBefore => """Tage vor Ablauf""";

  /// ```dart
  /// "0 eingeben, um am Ablaufdatum selbst zu warnen."
  /// ```
  String get warnHint => """0 eingeben, um am Ablaufdatum selbst zu warnen.""";

  /// ```dart
  /// "Nachkauf-Checkliste"
  /// ```
  String get restockChecklist => """Nachkauf-Checkliste""";

  /// ```dart
  /// "Keine"
  /// ```
  String get restockNone => """Keine""";

  /// ```dart
  /// "Einträge, die knapp werden oder bald ablaufen, kommen auf diese Checkliste."
  /// ```
  String get restockSetHint =>
      """Einträge, die knapp werden oder bald ablaufen, kommen auf diese Checkliste.""";

  /// ```dart
  /// "Ohne sie werden knappe und bald ablaufende Einträge nur hier markiert."
  /// ```
  String get restockUnsetHint =>
      """Ohne sie werden knappe und bald ablaufende Einträge nur hier markiert.""";

  /// ```dart
  /// "Benachrichtigungen"
  /// ```
  String get notifications => """Benachrichtigungen""";

  /// ```dart
  /// "Tägliche Bestandsübersicht"
  /// ```
  String get stockSummary => """Tägliche Bestandsübersicht""";

  /// ```dart
  /// "Einmal am Tag den Mitgliedern sagen, was hier neu knapp wurde oder bald abläuft. Jedes Mitglied kann sie auch in den eigenen Einstellungen abschalten."
  /// ```
  String get stockSummaryHint =>
      """Einmal am Tag den Mitgliedern sagen, was hier neu knapp wurde oder bald abläuft. Jedes Mitglied kann sie auch in den eigenen Einstellungen abschalten.""";

  /// ```dart
  /// "Abbrechen"
  /// ```
  String get cancel => """Abbrechen""";

  /// ```dart
  /// "Speichern"
  /// ```
  String get save => """Speichern""";
}

class CardStockMessagesDe extends CardStockMessages {
  final StockMessagesDe _parent;
  const CardStockMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Bestand"
  /// ```
  String get title => """Bestand""";

  /// ```dart
  /// "Bestandsmodus"
  /// ```
  String get mode => """Bestandsmodus""";

  /// ```dart
  /// "Anzahl"
  /// ```
  String get count => """Anzahl""";

  /// ```dart
  /// "Stufe"
  /// ```
  String get level => """Stufe""";

  /// ```dart
  /// "Verfolge, wie viele du hast, z. B. 4 von 12 Eiern."
  /// ```
  String get countHint =>
      """Verfolge, wie viele du hast, z. B. 4 von 12 Eiern.""";

  /// ```dart
  /// "Verfolge es als Voll, Knapp oder Leer, z. B. Mehl oder Gewürze."
  /// ```
  String get levelHint =>
      """Verfolge es als Voll, Knapp oder Leer, z. B. Mehl oder Gewürze.""";

  /// ```dart
  /// "Vorhanden"
  /// ```
  String get onHand => """Vorhanden""";

  /// ```dart
  /// "z. B. 4"
  /// ```
  String get onHandPlaceholder => """z. B. 4""";

  /// ```dart
  /// "Ziel"
  /// ```
  String get target => """Ziel""";

  /// ```dart
  /// "z. B. 12 Eier"
  /// ```
  String get targetPlaceholder => """z. B. 12 Eier""";

  /// ```dart
  /// "Nachkaufschwelle"
  /// ```
  String get reorderPoint => """Nachkaufschwelle""";

  /// ```dart
  /// "z. B. 4"
  /// ```
  String get reorderPlaceholder => """z. B. 4""";

  /// ```dart
  /// "Bestandsstufe"
  /// ```
  String get stockLevel => """Bestandsstufe""";

  /// ```dart
  /// "Nachkaufmenge"
  /// ```
  String get restockAmount => """Nachkaufmenge""";

  /// ```dart
  /// "z. B. 1-kg-Packung"
  /// ```
  String get restockPlaceholder => """z. B. 1-kg-Packung""";

  /// ```dart
  /// "Umgewandelt: Stufe $level, Nachkaufmenge „$amount“."
  /// ```
  String convertedLevelAmount(String level, String amount) =>
      """Umgewandelt: Stufe $level, Nachkaufmenge „$amount“.""";

  /// ```dart
  /// "Umgewandelt: Stufe $level."
  /// ```
  String convertedLevel(String level) => """Umgewandelt: Stufe $level.""";

  /// ```dart
  /// "Umgewandelt: vorhanden „$onHand“, Ziel „$target“."
  /// ```
  String convertedCount(String onHand, String target) =>
      """Umgewandelt: vorhanden „$onHand“, Ziel „$target“.""";

  /// ```dart
  /// "Umgewandelt: Ziel „$target“. Gib die vorhandene Menge ein."
  /// ```
  String convertedTargetOnly(String target) =>
      """Umgewandelt: Ziel „$target“. Gib die vorhandene Menge ein.""";

  /// ```dart
  /// "In eine Anzahl umgewandelt. Gib die vorhandene Menge und ein Ziel ein."
  /// ```
  String get convertedBlank =>
      """In eine Anzahl umgewandelt. Gib die vorhandene Menge und ein Ziel ein.""";

  /// ```dart
  /// "Abgelaufen: $amount kaufen."
  /// ```
  String statusExpiredBuy(String amount) => """Abgelaufen: $amount kaufen.""";

  /// ```dart
  /// "Abgelaufen."
  /// ```
  String get statusExpired => """Abgelaufen.""";

  /// ```dart
  /// "Läuft bald ab: $amount kaufen."
  /// ```
  String statusExpiringBuy(String amount) =>
      """Läuft bald ab: $amount kaufen.""";

  /// ```dart
  /// "Läuft bald ab."
  /// ```
  String get statusExpiring => """Läuft bald ab.""";

  /// ```dart
  /// "Knapp: $amount kaufen."
  /// ```
  String statusLowBuy(String amount) => """Knapp: $amount kaufen.""";

  /// ```dart
  /// "Knapp."
  /// ```
  String get statusLow => """Knapp.""";

  /// ```dart
  /// "Leer: $amount kaufen."
  /// ```
  String statusOutBuy(String amount) => """Leer: $amount kaufen.""";

  /// ```dart
  /// "Leer."
  /// ```
  String get statusOut => """Leer.""";

  /// ```dart
  /// "Kein Ziel: Lege fest, wie viel du haben möchtest, damit Pantry erkennt, wann es knapp wird."
  /// ```
  String get noTargetHint =>
      """Kein Ziel: Lege fest, wie viel du haben möchtest, damit Pantry erkennt, wann es knapp wird.""";

  /// ```dart
  /// "Keine Menge: Gib ein, wie viel du hast, damit Pantry erkennt, wann es knapp wird."
  /// ```
  String get noAmountHint =>
      """Keine Menge: Gib ein, wie viel du hast, damit Pantry erkennt, wann es knapp wird.""";

  /// ```dart
  /// "Vorrätig."
  /// ```
  String get statusInStock => """Vorrätig.""";

  /// ```dart
  /// "Ohne gewählten Bestandsmodus gilt die Vorgabe der Bestandsliste."
  /// ```
  String get templateDefaultMode =>
      """Ohne gewählten Bestandsmodus gilt die Vorgabe der Bestandsliste.""";

  /// ```dart
  /// "In eine Bestandsliste übernommen, startet es voll mit $amount vorhanden."
  /// ```
  String templateStartsCount(String amount) =>
      """In eine Bestandsliste übernommen, startet es voll mit $amount vorhanden.""";

  /// ```dart
  /// "In eine Bestandsliste übernommen, startet es mit Voll und wird mit $amount nachgekauft."
  /// ```
  String templateStartsLevelAmount(String amount) =>
      """In eine Bestandsliste übernommen, startet es mit Voll und wird mit $amount nachgekauft.""";

  /// ```dart
  /// "In eine Bestandsliste übernommen, startet es mit Voll."
  /// ```
  String get templateStartsLevel =>
      """In eine Bestandsliste übernommen, startet es mit Voll.""";

  /// ```dart
  /// "In eine Bestandsliste ohne Ziel übernommen, wird es nicht gezählt."
  /// ```
  String get templateUncounted =>
      """In eine Bestandsliste ohne Ziel übernommen, wird es nicht gezählt.""";
}

class ExpiryStockMessagesDe extends ExpiryStockMessages {
  final StockMessagesDe _parent;
  const ExpiryStockMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Ablauf"
  /// ```
  String get title => """Ablauf""";

  /// ```dart
  /// "Wie der Eintrag abläuft"
  /// ```
  String get mode => """Wie der Eintrag abläuft""";

  /// ```dart
  /// "Keiner"
  /// ```
  String get none => """Keiner""";

  /// ```dart
  /// "Datum"
  /// ```
  String get date => """Datum""";

  /// ```dart
  /// "Hält N Tage"
  /// ```
  String get keeps => """Hält N Tage""";

  /// ```dart
  /// "Ablaufdatum"
  /// ```
  String get expiryDate => """Ablaufdatum""";

  /// ```dart
  /// "Haltbarkeit in Tagen"
  /// ```
  String get daysItKeeps => """Haltbarkeit in Tagen""";

  /// ```dart
  /// "Abgelaufen am $date."
  /// ```
  String expiredSummary(String date) => """Abgelaufen am $date.""";

  /// ```dart
  /// "Haltbar bis $date."
  /// ```
  String goodUntilSummary(String date) => """Haltbar bis $date.""";

  /// ```dart
  /// "${_plural(count, one: 'Jedes Nachkaufen setzt den Ablauf auf 1 Tag ab diesem Tag.', many: 'Jedes Nachkaufen setzt den Ablauf auf $count Tage ab diesem Tag.')}"
  /// ```
  String renews(int count) =>
      """${_plural(count, one: 'Jedes Nachkaufen setzt den Ablauf auf 1 Tag ab diesem Tag.', many: 'Jedes Nachkaufen setzt den Ablauf auf $count Tage ab diesem Tag.')}""";

  /// ```dart
  /// "${_plural(count, one: 'In eine Bestandsliste übernommen, läuft es 1 Tag später ab.', many: 'In eine Bestandsliste übernommen, läuft es $count Tage später ab.')}"
  /// ```
  String templateExpires(int count) =>
      """${_plural(count, one: 'In eine Bestandsliste übernommen, läuft es 1 Tag später ab.', many: 'In eine Bestandsliste übernommen, läuft es $count Tage später ab.')}""";

  /// ```dart
  /// "Ablauf"
  /// ```
  String get chip => """Ablauf""";

  /// ```dart
  /// "Läuft am $date ab"
  /// ```
  String chipExpires(String date) => """Läuft am $date ab""";

  /// ```dart
  /// "Abgelaufen am $date"
  /// ```
  String chipExpired(String date) => """Abgelaufen am $date""";

  /// ```dart
  /// "${_plural(count, one: 'Hält 1 Tag', many: 'Hält $count Tage')}"
  /// ```
  String chipKeeps(int count) =>
      """${_plural(count, one: 'Hält 1 Tag', many: 'Hält $count Tage')}""";
}

class ComposeStockMessagesDe extends ComposeStockMessages {
  final StockMessagesDe _parent;
  const ComposeStockMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Bestand"
  /// ```
  String get chip => """Bestand""";

  /// ```dart
  /// "Anzahl"
  /// ```
  String get count => """Anzahl""";

  /// ```dart
  /// "Stufe"
  /// ```
  String get level => """Stufe""";

  /// ```dart
  /// "Stufe · $amount"
  /// ```
  String levelAmount(String amount) => """Stufe · $amount""";

  /// ```dart
  /// "Ziel: $target"
  /// ```
  String targetValue(String target) => """Ziel: $target""";

  /// ```dart
  /// "Voll, wenn leer"
  /// ```
  String get fullWhenEmpty => """Voll, wenn leer""";
}

class LinksStockMessagesDe extends LinksStockMessages {
  final StockMessagesDe _parent;
  const LinksStockMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Einkaufsliste"
  /// ```
  String get caption => """Einkaufsliste""";

  /// ```dart
  /// "Verknüpft mit $row auf $list"
  /// ```
  String tooltipLinked(String row, String list) =>
      """Verknüpft mit $row auf $list""";

  /// ```dart
  /// "${_plural(count, one: 'Nicht verknüpft: 1 Treffer, wähle einen aus', many: 'Nicht verknüpft: $count Treffer, wähle einen aus')}"
  /// ```
  String tooltipNeedsPick(int count) =>
      """${_plural(count, one: 'Nicht verknüpft: 1 Treffer, wähle einen aus', many: 'Nicht verknüpft: $count Treffer, wähle einen aus')}""";

  /// ```dart
  /// "Noch nicht verknüpft: kommt auf die Einkaufsliste, wenn es knapp wird"
  /// ```
  String get tooltipAutoOn =>
      """Noch nicht verknüpft: kommt auf die Einkaufsliste, wenn es knapp wird""";

  /// ```dart
  /// "Nicht verknüpft: kommt nie auf eine Einkaufsliste"
  /// ```
  String get tooltipAutoOff =>
      """Nicht verknüpft: kommt nie auf eine Einkaufsliste""";

  /// ```dart
  /// "$row auf $list · $state"
  /// ```
  String rowOnList(String row, String list, String state) =>
      """$row auf $list · $state""";

  /// ```dart
  /// "offen"
  /// ```
  String get stateOpen => """offen""";

  /// ```dart
  /// "abgehakt"
  /// ```
  String get stateChecked => """abgehakt""";

  /// ```dart
  /// "archiviert"
  /// ```
  String get stateArchived => """archiviert""";

  /// ```dart
  /// "im Papierkorb"
  /// ```
  String get stateTrashed => """im Papierkorb""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String stateQuantity(String quantity) => """× $quantity""";

  /// ```dart
  /// "Verknüpfung lösen"
  /// ```
  String get unlink => """Verknüpfung lösen""";

  /// ```dart
  /// "Welcher ist es?"
  /// ```
  String get whichOne => """Welcher ist es?""";

  /// ```dart
  /// "$row, $list, $state"
  /// ```
  String candidate(String row, String list, String state) =>
      """$row, $list, $state""";

  /// ```dart
  /// "Auf die Einkaufsliste, wenn knapp"
  /// ```
  String get autoLink => """Auf die Einkaufsliste, wenn knapp""";

  /// ```dart
  /// "Von Hand verknüpfen"
  /// ```
  String get linkByHand => """Von Hand verknüpfen""";

  /// ```dart
  /// "${_plural(count, one: 'Nicht verknüpft · 1 Treffer, wähle einen aus', many: 'Nicht verknüpft · $count Treffer, wähle einen aus')}"
  /// ```
  String chipNeedsPick(int count) =>
      """${_plural(count, one: 'Nicht verknüpft · 1 Treffer, wähle einen aus', many: 'Nicht verknüpft · $count Treffer, wähle einen aus')}""";

  /// ```dart
  /// "Kommt auf keine Einkaufsliste"
  /// ```
  String get chipNotAdded => """Kommt auf keine Einkaufsliste""";

  /// ```dart
  /// "Verknüpft mit $row auf $list · $state"
  /// ```
  String cardLinked(String row, String list, String state) =>
      """Verknüpft mit $row auf $list · $state""";

  /// ```dart
  /// "Mit einem anderen Eintrag verknüpfen …"
  /// ```
  String get linkDifferent => """Mit einem anderen Eintrag verknüpfen …""";

  /// ```dart
  /// "Wenn er knapp wird oder bald abläuft, kommt dieser Eintrag wieder auf diese Liste."
  /// ```
  String get linkedHint =>
      """Wenn er knapp wird oder bald abläuft, kommt dieser Eintrag wieder auf diese Liste.""";

  /// ```dart
  /// "${_plural(count, one: '1 Eintrag passt', many: '$count Einträge passen')}"
  /// ```
  String matches(int count) =>
      """${_plural(count, one: '1 Eintrag passt', many: '$count Einträge passen')}""";

  /// ```dart
  /// "$matches auf der Nachkauf-Checkliste. Welcher ist es?"
  /// ```
  String matchesQuestion(String matches) =>
      """$matches auf der Nachkauf-Checkliste. Welcher ist es?""";

  /// ```dart
  /// "Verknüpfen"
  /// ```
  String get link => """Verknüpfen""";

  /// ```dart
  /// "Findet oder ergänzt „$item“ auf $list, wenn er gebraucht wird."
  /// ```
  String autoHintOn(String item, String list) =>
      """Findet oder ergänzt „$item“ auf $list, wenn er gebraucht wird.""";

  /// ```dart
  /// "Wähle in den Bestandslisten-Einstellungen eine Nachkauf-Checkliste, um diesen Eintrag dort zu finden oder zu ergänzen."
  /// ```
  String get autoHintNoChecklist =>
      """Wähle in den Bestandslisten-Einstellungen eine Nachkauf-Checkliste, um diesen Eintrag dort zu finden oder zu ergänzen.""";

  /// ```dart
  /// "Dieser Eintrag wird nur hier markiert, wenn er knapp wird."
  /// ```
  String get autoHintOff =>
      """Dieser Eintrag wird nur hier markiert, wenn er knapp wird.""";

  /// ```dart
  /// "Mit einem Eintrag verknüpfen …"
  /// ```
  String get linkToItem => """Mit einem Eintrag verknüpfen …""";

  /// ```dart
  /// "Zu einer Einkaufsliste hinzufügen …"
  /// ```
  String get addToList => """Zu einer Einkaufsliste hinzufügen …""";

  /// ```dart
  /// "Zu welcher Liste hinzufügen?"
  /// ```
  String get addToListTitle => """Zu welcher Liste hinzufügen?""";

  /// ```dart
  /// "Konnte nicht zur Liste hinzugefügt werden"
  /// ```
  String get addToListFailed => """Konnte nicht zur Liste hinzugefügt werden""";

  /// ```dart
  /// "Mit einem Checklisten-Eintrag verknüpfen"
  /// ```
  String get pickerTitle => """Mit einem Checklisten-Eintrag verknüpfen""";

  /// ```dart
  /// "Checklisten-Eintrag"
  /// ```
  String get pickerField => """Checklisten-Eintrag""";

  /// ```dart
  /// "Checklisten-Einträge suchen …"
  /// ```
  String get pickerSearch => """Checklisten-Einträge suchen …""";

  /// ```dart
  /// "Suche …"
  /// ```
  String get pickerSearching => """Suche …""";

  /// ```dart
  /// "Keine Checklisten-Einträge gefunden"
  /// ```
  String get pickerEmpty => """Keine Checklisten-Einträge gefunden""";

  /// ```dart
  /// "$row — $list"
  /// ```
  String pickerRow(String row, String list) => """$row — $list""";

  /// ```dart
  /// "archiviert"
  /// ```
  String get pickerArchived => """archiviert""";

  /// ```dart
  /// "Checklisten-Einträge konnten nicht geladen werden. Prüfe die Verbindung und versuche es erneut."
  /// ```
  String get pickerFailed =>
      """Checklisten-Einträge konnten nicht geladen werden. Prüfe die Verbindung und versuche es erneut.""";

  /// ```dart
  /// "Abbrechen"
  /// ```
  String get cancel => """Abbrechen""";
}

class RestockStockMessagesDe extends RestockStockMessages {
  final StockMessagesDe _parent;
  const RestockStockMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "$what zu $list hinzugefügt"
  /// ```
  String added(String what, String list) => """$what zu $list hinzugefügt""";

  /// ```dart
  /// "Wieder auf $list: $row × $quantity"
  /// ```
  String revivedQuantity(String list, String row, String quantity) =>
      """Wieder auf $list: $row × $quantity""";

  /// ```dart
  /// "Wieder auf $list: $row"
  /// ```
  String revived(String list, String row) => """Wieder auf $list: $row""";

  /// ```dart
  /// "$list: $row jetzt × $quantity"
  /// ```
  String changed(String list, String row, String quantity) =>
      """$list: $row jetzt × $quantity""";

  /// ```dart
  /// "$row auf $list ist bei × $quantity angeheftet"
  /// ```
  String pinnedAt(String row, String list, String quantity) =>
      """$row auf $list ist bei × $quantity angeheftet""";

  /// ```dart
  /// "$row auf $list ist angeheftet"
  /// ```
  String pinned(String row, String list) => """$row auf $list ist angeheftet""";

  /// ```dart
  /// "Nicht mehr nötig: $row auf $list"
  /// ```
  String recovered(String row, String list) =>
      """Nicht mehr nötig: $row auf $list""";

  /// ```dart
  /// "$item mit $row auf $list verknüpft"
  /// ```
  String linked(String item, String row, String list) =>
      """$item mit $row auf $list verknüpft""";

  /// ```dart
  /// "Verknüpfung von $item mit $row auf $list gelöst. Es kommt auf keine Einkaufsliste."
  /// ```
  String unlinked(String item, String row, String list) =>
      """Verknüpfung von $item mit $row auf $list gelöst. Es kommt auf keine Einkaufsliste.""";

  /// ```dart
  /// "${_plural(count, one: '$item passt zu 1 Eintrag auf $list. Wähle einen zum Verknüpfen.', many: '$item passt zu $count Einträgen auf $list. Wähle einen zum Verknüpfen.')}"
  /// ```
  String severalMatches(String item, int count, String list) =>
      """${_plural(count, one: '$item passt zu 1 Eintrag auf $list. Wähle einen zum Verknüpfen.', many: '$item passt zu $count Einträgen auf $list. Wähle einen zum Verknüpfen.')}""";

  /// ```dart
  /// "Nachgefüllt: $parts"
  /// ```
  String restocked(String parts) => """Nachgefüllt: $parts""";

  /// ```dart
  /// "Ersetzt: $parts"
  /// ```
  String replaced(String parts) => """Ersetzt: $parts""";

  /// ```dart
  /// "Nachgefüllt: $restock; ersetzt: $replace"
  /// ```
  String restockedReplaced(String restock, String replace) =>
      """Nachgefüllt: $restock; ersetzt: $replace""";

  /// ```dart
  /// "Rückgängig: nachgefüllt $parts"
  /// ```
  String undidRestocked(String parts) => """Rückgängig: nachgefüllt $parts""";

  /// ```dart
  /// "Rückgängig: ersetzt $parts"
  /// ```
  String undidReplaced(String parts) => """Rückgängig: ersetzt $parts""";

  /// ```dart
  /// "Rückgängig: nachgefüllt $restock; ersetzt $replace"
  /// ```
  String undidRestockedReplaced(String restock, String replace) =>
      """Rückgängig: nachgefüllt $restock; ersetzt $replace""";

  /// ```dart
  /// "$item ($inventory) +$amount"
  /// ```
  String partAdded(String item, String inventory, String amount) =>
      """$item ($inventory) +$amount""";

  /// ```dart
  /// "$item ($inventory) auf Voll"
  /// ```
  String partFull(String item, String inventory) =>
      """$item ($inventory) auf Voll""";

  /// ```dart
  /// "$item ($inventory) ×$amount"
  /// ```
  String partReplaced(String item, String inventory, String amount) =>
      """$item ($inventory) ×$amount""";

  /// ```dart
  /// "$item ($inventory), Voll"
  /// ```
  String partReplacedFull(String item, String inventory) =>
      """$item ($inventory), Voll""";

  /// ```dart
  /// "$restock · zum Rückgängigmachen abhaken aufheben"
  /// ```
  String uncheckToUndo(String restock) =>
      """$restock · zum Rückgängigmachen abhaken aufheben""";

  /// ```dart
  /// "$item ($inventory)"
  /// ```
  String source(String item, String inventory) => """$item ($inventory)""";

  /// ```dart
  /// "Füllt nach: $items"
  /// ```
  String restocks(String items) => """Füllt nach: $items""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String pinnedChip(String quantity) => """× $quantity""";

  /// ```dart
  /// "Angeheftet"
  /// ```
  String get pinnedChipBare => """Angeheftet""";

  /// ```dart
  /// "Angeheftet, der Bestand ändert es nicht. Tippen zum Lösen."
  /// ```
  String get pinnedChipTooltip =>
      """Angeheftet, der Bestand ändert es nicht. Tippen zum Lösen.""";

  /// ```dart
  /// "Nicht mehr nötig"
  /// ```
  String get noLongerNeeded => """Nicht mehr nötig""";
}

class NotesWallMessagesDe extends NotesWallMessages {
  final MessagesDe _parent;
  const NotesWallMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Noch keine Notizen."
  /// ```
  String get noNotes => """Noch keine Notizen.""";

  /// ```dart
  /// "Notizen konnten nicht geladen werden."
  /// ```
  String get failedToLoad => """Notizen konnten nicht geladen werden.""";

  /// ```dart
  /// "Notiz konnte nicht gespeichert werden."
  /// ```
  String get saveFailed => """Notiz konnte nicht gespeichert werden.""";

  /// ```dart
  /// "Notiz konnte nicht gelöscht werden."
  /// ```
  String get deleteFailed => """Notiz konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Diese Notiz löschen?"
  /// ```
  String get deleteConfirm => """Diese Notiz löschen?""";

  /// ```dart
  /// "${_plural(count, one: 'Diese Notiz', many: '$count Notizen')} löschen?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """${_plural(count, one: 'Diese Notiz', many: '$count Notizen')} löschen?""";

  /// ```dart
  /// "${_plural(count, one: 'Notiz gelöscht', many: '$count Notizen gelöscht')}"
  /// ```
  String noteRemoved(int count) =>
      """${_plural(count, one: 'Notiz gelöscht', many: '$count Notizen gelöscht')}""";

  /// ```dart
  /// "Notizen auswählen"
  /// ```
  String get selectNotes => """Notizen auswählen""";

  /// ```dart
  /// "${_plural(count, one: '1 ausgewählt', many: '$count ausgewählt')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 ausgewählt', many: '$count ausgewählt')}""";

  /// ```dart
  /// "Papierkorb anzeigen"
  /// ```
  String get viewTrash => """Papierkorb anzeigen""";

  /// ```dart
  /// "Notiz-Einstellungen"
  /// ```
  String get noteSettings => """Notiz-Einstellungen""";

  /// ```dart
  /// "Papierkorb verlassen"
  /// ```
  String get exitTrash => """Papierkorb verlassen""";

  /// ```dart
  /// "Papierkorb"
  /// ```
  String get trashTitle => """Papierkorb""";

  /// ```dart
  /// "Der Papierkorb ist leer."
  /// ```
  String get trashEmpty => """Der Papierkorb ist leer.""";

  /// ```dart
  /// "Papierkorb leeren"
  /// ```
  String get emptyTrash => """Papierkorb leeren""";

  /// ```dart
  /// "Papierkorb leeren?"
  /// ```
  String get emptyTrashConfirm => """Papierkorb leeren?""";

  /// ```dart
  /// "Alle Notizen im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get emptyTrashConfirmBody =>
      """Alle Notizen im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Papierkorb konnte nicht geleert werden."
  /// ```
  String get emptyTrashFailed => """Papierkorb konnte nicht geleert werden.""";

  /// ```dart
  /// "Papierkorb konnte nicht geladen werden."
  /// ```
  String get failedToLoadTrash => """Papierkorb konnte nicht geladen werden.""";

  /// ```dart
  /// "Wiederherstellen"
  /// ```
  String get restore => """Wiederherstellen""";

  /// ```dart
  /// "Notiz konnte nicht wiederhergestellt werden."
  /// ```
  String get restoreFailed =>
      """Notiz konnte nicht wiederhergestellt werden.""";

  /// ```dart
  /// "Endgültig löschen"
  /// ```
  String get permanentlyDelete => """Endgültig löschen""";

  /// ```dart
  /// "Diese Notiz endgültig löschen?"
  /// ```
  String get permanentlyDeleteConfirm => """Diese Notiz endgültig löschen?""";

  /// ```dart
  /// "Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get permanentlyDeleteConfirmBody =>
      """Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Neue Notiz"
  /// ```
  String get newNote => """Neue Notiz""";

  /// ```dart
  /// "Notiz bearbeiten"
  /// ```
  String get editNote => """Notiz bearbeiten""";

  /// ```dart
  /// "Nicht gespeicherte Änderungen"
  /// ```
  String get unsavedChanges => """Nicht gespeicherte Änderungen""";

  /// ```dart
  /// "Du hast nicht gespeicherte Änderungen. Möchtest du sie speichern?"
  /// ```
  String get unsavedChangesBody =>
      """Du hast nicht gespeicherte Änderungen. Möchtest du sie speichern?""";

  /// ```dart
  /// "Verwerfen"
  /// ```
  String get discard => """Verwerfen""";

  /// ```dart
  /// "Weiter bearbeiten"
  /// ```
  String get keepEditing => """Weiter bearbeiten""";

  /// ```dart
  /// "Notiz anheften"
  /// ```
  String get pinNote => """Notiz anheften""";

  /// ```dart
  /// "Notiz lösen"
  /// ```
  String get unpinNote => """Notiz lösen""";

  /// ```dart
  /// "In Liste importieren"
  /// ```
  String get importToList => """In Liste importieren""";

  /// ```dart
  /// "Keine Listen zum Importieren verfügbar."
  /// ```
  String get importNoLists => """Keine Listen zum Importieren verfügbar.""";

  /// ```dart
  /// "Synchronisiert mit ${path}"
  /// ```
  String syncedToFile(String path) => """Synchronisiert mit ${path}""";

  /// ```dart
  /// "Synchronisierte Datei fehlt"
  /// ```
  String get syncedFileMissing => """Synchronisierte Datei fehlt""";

  /// ```dart
  /// "Synchronisiert ${when}"
  /// ```
  String syncedAt(String when) => """Synchronisiert ${when}""";

  /// ```dart
  /// "Mit einer Datei synchronisieren"
  /// ```
  String get startFileSync => """Mit einer Datei synchronisieren""";

  /// ```dart
  /// "Synchronisierung mit Datei beenden"
  /// ```
  String get stopFileSync => """Synchronisierung mit Datei beenden""";

  /// ```dart
  /// "Aus Nextcloud importieren"
  /// ```
  String get importFromNextcloud => """Aus Nextcloud importieren""";

  /// ```dart
  /// "Wird mit ${path} synchronisiert"
  /// ```
  String syncingWith(String path) => """Wird mit ${path} synchronisiert""";

  /// ```dart
  /// "Synchronisierung mit der Datei beendet"
  /// ```
  String get fileSyncStopped => """Synchronisierung mit der Datei beendet""";

  /// ```dart
  /// "${title} importiert"
  /// ```
  String importedNote(String title) => """${title} importiert""";

  /// ```dart
  /// "Synchronisierung mit einer Datei konnte nicht gestartet werden."
  /// ```
  String get startFileSyncFailed =>
      """Synchronisierung mit einer Datei konnte nicht gestartet werden.""";

  /// ```dart
  /// "Synchronisierung mit der Datei konnte nicht beendet werden."
  /// ```
  String get stopFileSyncFailed =>
      """Synchronisierung mit der Datei konnte nicht beendet werden.""";

  /// ```dart
  /// "Die Datei konnte nicht importiert werden."
  /// ```
  String get importFromFileFailed =>
      """Die Datei konnte nicht importiert werden.""";

  /// ```dart
  /// "Synchronisierung mit der Datei beenden?"
  /// ```
  String get stopFileSyncConfirm =>
      """Synchronisierung mit der Datei beenden?""";

  /// ```dart
  /// "Notiz und Datei behalten ihren aktuellen Inhalt, aber Änderungen an einer erreichen die andere nicht mehr."
  /// ```
  String get stopFileSyncConfirmBody =>
      """Notiz und Datei behalten ihren aktuellen Inhalt, aber Änderungen an einer erreichen die andere nicht mehr.""";
  FilePickerNotesWallMessagesDe get filePicker =>
      FilePickerNotesWallMessagesDe(this);

  /// ```dart
  /// "Titel"
  /// ```
  String get title => """Titel""";

  /// ```dart
  /// "Inhalt"
  /// ```
  String get content => """Inhalt""";

  /// ```dart
  /// "Farbe"
  /// ```
  String get color => """Farbe""";
  SortNotesWallMessagesDe get sort => SortNotesWallMessagesDe(this);
}

class FilePickerNotesWallMessagesDe extends FilePickerNotesWallMessages {
  final NotesWallMessagesDe _parent;
  const FilePickerNotesWallMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Ordner auswählen"
  /// ```
  String get chooseFolder => """Ordner auswählen""";

  /// ```dart
  /// "Datei auswählen"
  /// ```
  String get chooseFile => """Datei auswählen""";

  /// ```dart
  /// "Diesen Ordner auswählen"
  /// ```
  String get chooseThisFolder => """Diesen Ordner auswählen""";

  /// ```dart
  /// "Dateien"
  /// ```
  String get root => """Dateien""";

  /// ```dart
  /// "Dieser Ordner ist leer."
  /// ```
  String get emptyFolder => """Dieser Ordner ist leer.""";

  /// ```dart
  /// "Keine Textdateien in diesem Ordner."
  /// ```
  String get noTextFiles => """Keine Textdateien in diesem Ordner.""";

  /// ```dart
  /// "Dieser Ordner konnte nicht geöffnet werden."
  /// ```
  String get failedToLoad => """Dieser Ordner konnte nicht geöffnet werden.""";

  /// ```dart
  /// "Du kannst diesem Ordner keine Dateien hinzufügen."
  /// ```
  String get folderReadOnly =>
      """Du kannst diesem Ordner keine Dateien hinzufügen.""";

  /// ```dart
  /// "Bild auswählen"
  /// ```
  String get chooseImage => """Bild auswählen""";

  /// ```dart
  /// "Keine Bilder in diesem Ordner."
  /// ```
  String get noImages => """Keine Bilder in diesem Ordner.""";

  /// ```dart
  /// "Mit Datei verknüpfen"
  /// ```
  String get linkFile => """Mit Datei verknüpfen""";

  /// ```dart
  /// "Zeigt die Datei aus deiner Nextcloud. Sie bleibt verfügbar, wenn du sie umbenennst oder verschiebst."
  /// ```
  String get linkFileHint =>
      """Zeigt die Datei aus deiner Nextcloud. Sie bleibt verfügbar, wenn du sie umbenennst oder verschiebst.""";

  /// ```dart
  /// "Kopie importieren"
  /// ```
  String get importCopy => """Kopie importieren""";

  /// ```dart
  /// "Speichert eine eigene Kopie in Pantry. Änderungen am Original wirken sich nicht darauf aus."
  /// ```
  String get importCopyHint =>
      """Speichert eine eigene Kopie in Pantry. Änderungen am Original wirken sich nicht darauf aus.""";
}

class SortNotesWallMessagesDe extends SortNotesWallMessages {
  final NotesWallMessagesDe _parent;
  const SortNotesWallMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Neueste zuerst"
  /// ```
  String get newestFirst => """Neueste zuerst""";

  /// ```dart
  /// "Älteste zuerst"
  /// ```
  String get oldestFirst => """Älteste zuerst""";

  /// ```dart
  /// "Titel A–Z"
  /// ```
  String get titleAZ => """Titel A–Z""";

  /// ```dart
  /// "Titel Z–A"
  /// ```
  String get titleZA => """Titel Z–A""";

  /// ```dart
  /// "Benutzerdefiniert"
  /// ```
  String get custom => """Benutzerdefiniert""";
}

class PhotoBoardMessagesDe extends PhotoBoardMessages {
  final MessagesDe _parent;
  const PhotoBoardMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Überall suchen"
  /// ```
  String get searchEverywhere => """Überall suchen""";

  /// ```dart
  /// "Noch keine Fotos."
  /// ```
  String get noPhotos => """Noch keine Fotos.""";

  /// ```dart
  /// "Fotos konnten nicht geladen werden."
  /// ```
  String get failedToLoad => """Fotos konnten nicht geladen werden.""";

  /// ```dart
  /// "Foto konnte nicht hochgeladen werden."
  /// ```
  String get uploadFailed => """Foto konnte nicht hochgeladen werden.""";

  /// ```dart
  /// "${_plural(count, one: 'Keine Verbindung — das Foto wird hochgeladen, sobald du wieder online bist.', many: 'Keine Verbindung — $count Fotos werden hochgeladen, sobald du wieder online bist.')}"
  /// ```
  String queuedOffline(int count) =>
      """${_plural(count, one: 'Keine Verbindung — das Foto wird hochgeladen, sobald du wieder online bist.', many: 'Keine Verbindung — $count Fotos werden hochgeladen, sobald du wieder online bist.')}""";

  /// ```dart
  /// "Die Datei konnte nicht hinzugefügt werden."
  /// ```
  String get attachFromFilesFailed =>
      """Die Datei konnte nicht hinzugefügt werden.""";

  /// ```dart
  /// "Warten auf eine Verbindung"
  /// ```
  String get waitingForConnection => """Warten auf eine Verbindung""";

  /// ```dart
  /// "Foto konnte nicht gelöscht werden."
  /// ```
  String get deleteFailed => """Foto konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Dieses Foto löschen?"
  /// ```
  String get deleteConfirm => """Dieses Foto löschen?""";

  /// ```dart
  /// "${_plural(count, one: 'Dieses Foto', many: '$count Fotos')} löschen?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """${_plural(count, one: 'Dieses Foto', many: '$count Fotos')} löschen?""";

  /// ```dart
  /// "${_plural(count, one: 'Foto gelöscht', many: '$count Fotos gelöscht')}"
  /// ```
  String photoRemoved(int count) =>
      """${_plural(count, one: 'Foto gelöscht', many: '$count Fotos gelöscht')}""";

  /// ```dart
  /// "Fotos auswählen"
  /// ```
  String get selectPhotos => """Fotos auswählen""";

  /// ```dart
  /// "${_plural(count, one: '1 ausgewählt', many: '$count ausgewählt')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 ausgewählt', many: '$count ausgewählt')}""";

  /// ```dart
  /// "Papierkorb anzeigen"
  /// ```
  String get viewTrash => """Papierkorb anzeigen""";

  /// ```dart
  /// "Foto-Einstellungen"
  /// ```
  String get photoSettings => """Foto-Einstellungen""";

  /// ```dart
  /// "Papierkorb verlassen"
  /// ```
  String get exitTrash => """Papierkorb verlassen""";

  /// ```dart
  /// "Papierkorb"
  /// ```
  String get trashTitle => """Papierkorb""";

  /// ```dart
  /// "Der Papierkorb ist leer."
  /// ```
  String get trashEmpty => """Der Papierkorb ist leer.""";

  /// ```dart
  /// "Papierkorb leeren"
  /// ```
  String get emptyTrash => """Papierkorb leeren""";

  /// ```dart
  /// "Papierkorb leeren?"
  /// ```
  String get emptyTrashConfirm => """Papierkorb leeren?""";

  /// ```dart
  /// "Alle Fotos im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get emptyTrashConfirmBody =>
      """Alle Fotos im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Papierkorb konnte nicht geleert werden."
  /// ```
  String get emptyTrashFailed => """Papierkorb konnte nicht geleert werden.""";

  /// ```dart
  /// "Papierkorb konnte nicht geladen werden."
  /// ```
  String get failedToLoadTrash => """Papierkorb konnte nicht geladen werden.""";

  /// ```dart
  /// "Wiederherstellen"
  /// ```
  String get restore => """Wiederherstellen""";

  /// ```dart
  /// "Foto konnte nicht wiederhergestellt werden."
  /// ```
  String get restoreFailed => """Foto konnte nicht wiederhergestellt werden.""";

  /// ```dart
  /// "Endgültig löschen"
  /// ```
  String get permanentlyDelete => """Endgültig löschen""";

  /// ```dart
  /// "Dieses Foto endgültig löschen?"
  /// ```
  String get permanentlyDeleteConfirm => """Dieses Foto endgültig löschen?""";

  /// ```dart
  /// "Dies kann nicht rückgängig gemacht werden."
  /// ```
  String get permanentlyDeleteConfirmBody =>
      """Dies kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Ordner löschen"
  /// ```
  String get deleteFolder => """Ordner löschen""";

  /// ```dart
  /// "Diesen Ordner löschen?"
  /// ```
  String get deleteFolderConfirm => """Diesen Ordner löschen?""";

  /// ```dart
  /// "Fotos ins Stammverzeichnis verschieben"
  /// ```
  String get deleteFolderKeepPhotos =>
      """Fotos ins Stammverzeichnis verschieben""";

  /// ```dart
  /// "Ordner und Fotos löschen"
  /// ```
  String get deleteFolderDeleteAll => """Ordner und Fotos löschen""";

  /// ```dart
  /// "Neuer Ordner"
  /// ```
  String get newFolder => """Neuer Ordner""";

  /// ```dart
  /// "Ordnername"
  /// ```
  String get folderName => """Ordnername""";

  /// ```dart
  /// "Ordner umbenennen"
  /// ```
  String get renameFolder => """Ordner umbenennen""";

  /// ```dart
  /// "Beschriftung"
  /// ```
  String get caption => """Beschriftung""";

  /// ```dart
  /// "$count"
  /// ```
  String photoCount(int count) => """$count""";
  AddMenuPhotoBoardMessagesDe get addMenu => AddMenuPhotoBoardMessagesDe(this);
  SortPhotoBoardMessagesDe get sort => SortPhotoBoardMessagesDe(this);
}

class AddMenuPhotoBoardMessagesDe extends AddMenuPhotoBoardMessages {
  final PhotoBoardMessagesDe _parent;
  const AddMenuPhotoBoardMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Vom Gerät"
  /// ```
  String get fromDevice => """Vom Gerät""";

  /// ```dart
  /// "Vom Computer"
  /// ```
  String get fromComputer => """Vom Computer""";

  /// ```dart
  /// "Foto aufnehmen"
  /// ```
  String get camera => """Foto aufnehmen""";

  /// ```dart
  /// "Aus Nextcloud-Dateien"
  /// ```
  String get fromFiles => """Aus Nextcloud-Dateien""";

  /// ```dart
  /// "Neuer Ordner"
  /// ```
  String get newFolder => """Neuer Ordner""";
}

class SortPhotoBoardMessagesDe extends SortPhotoBoardMessages {
  final PhotoBoardMessagesDe _parent;
  const SortPhotoBoardMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Ordner zuerst"
  /// ```
  String get foldersFirst => """Ordner zuerst""";

  /// ```dart
  /// "Neueste zuerst"
  /// ```
  String get newestFirst => """Neueste zuerst""";

  /// ```dart
  /// "Älteste zuerst"
  /// ```
  String get oldestFirst => """Älteste zuerst""";

  /// ```dart
  /// "Beschriftung A–Z"
  /// ```
  String get captionAZ => """Beschriftung A–Z""";

  /// ```dart
  /// "Beschriftung Z–A"
  /// ```
  String get captionZA => """Beschriftung Z–A""";

  /// ```dart
  /// "Benutzerdefiniert"
  /// ```
  String get custom => """Benutzerdefiniert""";
}

class ShoppingMessagesDe extends ShoppingMessages {
  final MessagesDe _parent;
  const ShoppingMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Einkaufen starten"
  /// ```
  String get startShopping => """Einkaufen starten""";

  /// ```dart
  /// "Einkauf fortsetzen"
  /// ```
  String get resumeShopping => """Einkauf fortsetzen""";

  /// ```dart
  /// "Einkaufsverlauf"
  /// ```
  String get shoppingHistory => """Einkaufsverlauf""";

  /// ```dart
  /// "Fortsetzen"
  /// ```
  String get resume => """Fortsetzen""";

  /// ```dart
  /// "Einkaufen bei ${store}"
  /// ```
  String bannerShoppingAt(String store) => """Einkaufen bei ${store}""";

  /// ```dart
  /// "Geschäft $index/$total"
  /// ```
  String bannerStoreProgress(int index, int total) =>
      """Geschäft $index/$total""";

  /// ```dart
  /// "Einkauf läuft"
  /// ```
  String get bannerShoppingNow => """Einkauf läuft""";

  /// ```dart
  /// "Beitreten"
  /// ```
  String get join => """Beitreten""";

  /// ```dart
  /// "${name} kauft ein"
  /// ```
  String bannerHousemateShopping(String name) => """${name} kauft ein""";

  /// ```dart
  /// "${name} kauft in ${store} ein"
  /// ```
  String bannerHousemateShoppingAt(String name, String store) =>
      """${name} kauft in ${store} ein""";

  /// ```dart
  /// "${_plural(count, one: '$name und 1 weitere Person kaufen ein', many: '$name und $count weitere Personen kaufen ein')}"
  /// ```
  String bannerHousematesShopping(String name, int count) =>
      """${_plural(count, one: '$name und 1 weitere Person kaufen ein', many: '$name und $count weitere Personen kaufen ein')}""";

  /// ```dart
  /// "Diesem Einkauf beitreten?"
  /// ```
  String get joinConfirmTitle => """Diesem Einkauf beitreten?""";

  /// ```dart
  /// "Dein aktueller Einkauf wird beendet und in deinem Verlauf gespeichert, dann trittst du ${name} bei."
  /// ```
  String joinConfirmBody(String name) =>
      """Dein aktueller Einkauf wird beendet und in deinem Verlauf gespeichert, dann trittst du ${name} bei.""";

  /// ```dart
  /// "Meinen beenden und beitreten"
  /// ```
  String get endMineAndJoin => """Meinen beenden und beitreten""";

  /// ```dart
  /// "Beitritt zum Einkauf fehlgeschlagen."
  /// ```
  String get joinFailed => """Beitritt zum Einkauf fehlgeschlagen.""";

  /// ```dart
  /// "Einkauf verlassen"
  /// ```
  String get leaveTrip => """Einkauf verlassen""";

  /// ```dart
  /// "Einkauf konnte nicht verlassen werden."
  /// ```
  String get leaveTripFailed => """Einkauf konnte nicht verlassen werden.""";

  /// ```dart
  /// "Einkaufen starten"
  /// ```
  String get startTitle => """Einkaufen starten""";

  /// ```dart
  /// "Zu kaufende Listen"
  /// ```
  String get listsToShop => """Zu kaufende Listen""";

  /// ```dart
  /// "Alle auswählen"
  /// ```
  String get selectAll => """Alle auswählen""";

  /// ```dart
  /// "Keine auswählen"
  /// ```
  String get selectNone => """Keine auswählen""";

  /// ```dart
  /// "Noch keine Listen zum Einkaufen."
  /// ```
  String get noListsToShop => """Noch keine Listen zum Einkaufen.""";

  /// ```dart
  /// "Alle auf einmal einkaufen"
  /// ```
  String get shopAllStores => """Alle auf einmal einkaufen""";

  /// ```dart
  /// "Damit werden alle Geschäfte in einem einzigen Tab zusammengefasst, um alles in einem Durchgang einzukaufen"
  /// ```
  String get shopAllStoresHint =>
      """Damit werden alle Geschäfte in einem einzigen Tab zusammengefasst, um alles in einem Durchgang einzukaufen""";

  /// ```dart
  /// "Geschäfte"
  /// ```
  String get storesTitle => """Geschäfte""";

  /// ```dart
  /// "Schalte die Geschäfte ein oder aus, die du besuchst, und ziehe sie in die richtige Reihenfolge."
  /// ```
  String get storesHint =>
      """Schalte die Geschäfte ein oder aus, die du besuchst, und ziehe sie in die richtige Reihenfolge.""";

  /// ```dart
  /// "Schalte die Geschäfte ein oder aus, für die du einkaufst."
  /// ```
  String get storesHintAll =>
      """Schalte die Geschäfte ein oder aus, für die du einkaufst.""";

  /// ```dart
  /// "Alle Artikel"
  /// ```
  String get allItems => """Alle Artikel""";

  /// ```dart
  /// "Keine der ausgewählten Listen hat Artikel, die einem Geschäft zugewiesen sind."
  /// ```
  String get noStoresWithItems =>
      """Keine der ausgewählten Listen hat Artikel, die einem Geschäft zugewiesen sind.""";

  /// ```dart
  /// "Artikel ohne Geschäft einbeziehen"
  /// ```
  String get includeUnassigned => """Artikel ohne Geschäft einbeziehen""";

  /// ```dart
  /// "Zu kaufende Artikel"
  /// ```
  String get itemsToShop => """Zu kaufende Artikel""";

  /// ```dart
  /// "${_plural(count, one: 'Alle 1 Artikel', many: 'Alle $count Artikel')}"
  /// ```
  String allItemsPicked(int count) =>
      """${_plural(count, one: 'Alle 1 Artikel', many: 'Alle $count Artikel')}""";

  /// ```dart
  /// "$picked von $total Artikeln"
  /// ```
  String someItemsPicked(int picked, int total) =>
      """$picked von $total Artikeln""";

  /// ```dart
  /// "Umkehren"
  /// ```
  String get selectInvert => """Umkehren""";

  /// ```dart
  /// "In den ausgewählten Listen ist nichts mehr zu kaufen."
  /// ```
  String get noItemsToShop =>
      """In den ausgewählten Listen ist nichts mehr zu kaufen.""";

  /// ```dart
  /// "Wähle mindestens einen Artikel zum Kaufen aus."
  /// ```
  String get pickAtLeastOneItem =>
      """Wähle mindestens einen Artikel zum Kaufen aus.""";

  /// ```dart
  /// "Starten"
  /// ```
  String get start => """Starten""";

  /// ```dart
  /// "Einkauf konnte nicht gestartet werden."
  /// ```
  String get startFailed => """Einkauf konnte nicht gestartet werden.""";

  /// ```dart
  /// "Du hast bereits einen laufenden Einkauf."
  /// ```
  String get tripInProgress => """Du hast bereits einen laufenden Einkauf.""";

  /// ```dart
  /// "Du hast einen laufenden Einkauf in ${house}."
  /// ```
  String tripInProgressElsewhere(String house) =>
      """Du hast einen laufenden Einkauf in ${house}.""";

  /// ```dart
  /// "Du kaufst gemeinsam mit jemandem aus deinem Haushalt ein."
  /// ```
  String get tripWithHousemate =>
      """Du kaufst gemeinsam mit jemandem aus deinem Haushalt ein.""";

  /// ```dart
  /// "Vorherigen Einkauf beenden"
  /// ```
  String get endPreviousTrip => """Vorherigen Einkauf beenden""";

  /// ```dart
  /// "Vorheriger Einkauf konnte nicht beendet werden."
  /// ```
  String get endPreviousFailed =>
      """Vorheriger Einkauf konnte nicht beendet werden.""";

  /// ```dart
  /// "$count im Wagen"
  /// ```
  String inCart(int count) => """$count im Wagen""";

  /// ```dart
  /// "Einkauf vor Mitbewohnern verbergen"
  /// ```
  String get makePrivate => """Einkauf vor Mitbewohnern verbergen""";

  /// ```dart
  /// "Einkauf Mitbewohnern zeigen"
  /// ```
  String get makePublic => """Einkauf Mitbewohnern zeigen""";

  /// ```dart
  /// "Privat"
  /// ```
  String get privateBadge => """Privat""";

  /// ```dart
  /// "Nächstes Geschäft"
  /// ```
  String get nextStore => """Nächstes Geschäft""";

  /// ```dart
  /// "Fertig"
  /// ```
  String get finish => """Fertig""";

  /// ```dart
  /// "Einkauf abschließen"
  /// ```
  String get finishTrip => """Einkauf abschließen""";

  /// ```dart
  /// "Hier alles abgehakt"
  /// ```
  String get allCheckedHere => """Hier alles abgehakt""";

  /// ```dart
  /// "Weiter zum nächsten Geschäft."
  /// ```
  String get moveOnToNext => """Weiter zum nächsten Geschäft.""";

  /// ```dart
  /// "Alles erledigt"
  /// ```
  String get allDone => """Alles erledigt""";

  /// ```dart
  /// "Alles ist im Wagen."
  /// ```
  String get everythingInCart => """Alles ist im Wagen.""";

  /// ```dart
  /// "Erledigt ($count)"
  /// ```
  String doneToday(int count) => """Erledigt ($count)""";

  /// ```dart
  /// "Hier gibt es nichts zu kaufen."
  /// ```
  String get nothingToBuyHere => """Hier gibt es nichts zu kaufen.""";

  /// ```dart
  /// "Artikel konnte nicht aktualisiert werden."
  /// ```
  String get checkFailed => """Artikel konnte nicht aktualisiert werden.""";

  /// ```dart
  /// "Gekaufte Menge verringern"
  /// ```
  String get buyLess => """Gekaufte Menge verringern""";

  /// ```dart
  /// "Gekaufte Menge erhöhen"
  /// ```
  String get buyMore => """Gekaufte Menge erhöhen""";

  /// ```dart
  /// "Die gekaufte Menge konnte nicht geändert werden."
  /// ```
  String get quantityFailed =>
      """Die gekaufte Menge konnte nicht geändert werden.""";

  /// ```dart
  /// "Artikel konnten nicht geladen werden."
  /// ```
  String get loadItemsFailed => """Artikel konnten nicht geladen werden.""";

  /// ```dart
  /// "Dieser Einkauf ist beendet."
  /// ```
  String get tripEndedByHousemate => """Dieser Einkauf ist beendet.""";

  /// ```dart
  /// "Einkauf abbrechen"
  /// ```
  String get cancelTrip => """Einkauf abbrechen""";

  /// ```dart
  /// "Gänge neu ordnen"
  /// ```
  String get reorderAisles => """Gänge neu ordnen""";

  /// ```dart
  /// "Diesen Einkauf abbrechen?"
  /// ```
  String get cancelTripTitle => """Diesen Einkauf abbrechen?""";

  /// ```dart
  /// "Der Einkauf endet für alle, die dabei sind. Nichts, was bei diesem Einkauf abgehakt wurde, wird auf euren Listen abgehakt, und kein Vorrat wird geändert."
  /// ```
  String get cancelTripBody =>
      """Der Einkauf endet für alle, die dabei sind. Nichts, was bei diesem Einkauf abgehakt wurde, wird auf euren Listen abgehakt, und kein Vorrat wird geändert.""";

  /// ```dart
  /// "Weiter einkaufen"
  /// ```
  String get keepShopping => """Weiter einkaufen""";

  /// ```dart
  /// "Einkauf abgebrochen"
  /// ```
  String get tripCancelled => """Einkauf abgebrochen""";

  /// ```dart
  /// "Dieser Einkauf war bereits beendet."
  /// ```
  String get tripAlreadyEnded => """Dieser Einkauf war bereits beendet.""";

  /// ```dart
  /// "Der Einkauf konnte nicht abgebrochen werden."
  /// ```
  String get cancelTripFailed =>
      """Der Einkauf konnte nicht abgebrochen werden.""";

  /// ```dart
  /// "${_plural(count, one: 'Einkauf mit 1 Person', many: 'Einkauf mit $count Personen')}"
  /// ```
  String shoppingWith(int count) =>
      """${_plural(count, one: 'Einkauf mit 1 Person', many: 'Einkauf mit $count Personen')}""";

  /// ```dart
  /// "Aus Einkauf entfernen"
  /// ```
  String get removeFromTrip => """Aus Einkauf entfernen""";

  /// ```dart
  /// "Aus diesem Einkauf entfernt"
  /// ```
  String get removedFromTrip => """Aus diesem Einkauf entfernt""";

  /// ```dart
  /// "Rückgängig"
  /// ```
  String get undo => """Rückgängig""";

  /// ```dart
  /// "Rückgängig machen fehlgeschlagen."
  /// ```
  String get undoRemoveFailed => """Rückgängig machen fehlgeschlagen.""";

  /// ```dart
  /// "Entfernt ($count)"
  /// ```
  String removedSection(int count) => """Entfernt ($count)""";

  /// ```dart
  /// "Wiederherstellen"
  /// ```
  String get restore => """Wiederherstellen""";

  /// ```dart
  /// "Artikel konnte nicht wiederhergestellt werden."
  /// ```
  String get restoreFailed =>
      """Artikel konnte nicht wiederhergestellt werden.""";

  /// ```dart
  /// "Überblick"
  /// ```
  String get reviewTitle => """Überblick""";

  /// ```dart
  /// "Nächstes Geschäft"
  /// ```
  String get advanceTitle => """Nächstes Geschäft""";

  /// ```dart
  /// "Tatsächlich bezahlt"
  /// ```
  String get actualPaid => """Tatsächlich bezahlt""";

  /// ```dart
  /// "Gesamtsumme"
  /// ```
  String get grandTotal => """Gesamtsumme""";

  /// ```dart
  /// "${_plural(count, one: '1 Artikel ohne Preis', many: '$count Artikel ohne Preis')}"
  /// ```
  String itemsWithoutPrice(int count) =>
      """${_plural(count, one: '1 Artikel ohne Preis', many: '$count Artikel ohne Preis')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Artikel noch nicht abgehakt', many: '$count Artikel noch nicht abgehakt')}"
  /// ```
  String itemsStillUnchecked(int count) =>
      """${_plural(count, one: '1 Artikel noch nicht abgehakt', many: '$count Artikel noch nicht abgehakt')}""";

  /// ```dart
  /// "Wenn du den Einkauf beendest, werden diese Artikel auf ihren Listen abgehakt."
  /// ```
  String get finishChecksOff =>
      """Wenn du den Einkauf beendest, werden diese Artikel auf ihren Listen abgehakt.""";

  /// ```dart
  /// "Beliebiges Geschäft"
  /// ```
  String get anyStore => """Beliebiges Geschäft""";

  /// ```dart
  /// "Summen des Einkaufs bearbeiten"
  /// ```
  String get editTotalsTitle => """Summen des Einkaufs bearbeiten""";

  /// ```dart
  /// "Summen bearbeiten"
  /// ```
  String get editTotals => """Summen bearbeiten""";

  /// ```dart
  /// "Fertig"
  /// ```
  String get doneEditing => """Fertig""";

  /// ```dart
  /// "Einräumen"
  /// ```
  String get putAwayTitle => """Einräumen""";

  /// ```dart
  /// "Auffüllen"
  /// ```
  String get putAwayFill => """Auffüllen""";

  /// ```dart
  /// "Füllt den Eintrag bis zum Zielwert auf. Tippe, um stattdessen eine Menge einzugeben."
  /// ```
  String get putAwayFillHint =>
      """Füllt den Eintrag bis zum Zielwert auf. Tippe, um stattdessen eine Menge einzugeben.""";

  /// ```dart
  /// "Verschieben nach"
  /// ```
  String get putAwayMoveTo => """Verschieben nach""";

  /// ```dart
  /// "Auch etwas einräumen in"
  /// ```
  String get putAwaySplitWith => """Auch etwas einräumen in""";

  /// ```dart
  /// "Einräumen in"
  /// ```
  String get putAwayPutIn => """Einräumen in""";

  /// ```dart
  /// "${_plural(count, one: '1 nicht eingeräumt', many: '$count nicht eingeräumt')}"
  /// ```
  String putAwayNotPutAwayCount(int count) =>
      """${_plural(count, one: '1 nicht eingeräumt', many: '$count nicht eingeräumt')}""";

  /// ```dart
  /// "Wohin $item kommt"
  /// ```
  String putAwayItemActions(String item) => """Wohin $item kommt""";

  /// ```dart
  /// "$item einräumen"
  /// ```
  String putAwayPlace(String item) => """$item einräumen""";

  /// ```dart
  /// "Aus dieser Bestandsliste entfernen"
  /// ```
  String get putAwayRemove => """Aus dieser Bestandsliste entfernen""";

  /// ```dart
  /// "Nicht eingeräumt"
  /// ```
  String get notPutAway => """Nicht eingeräumt""";

  /// ```dart
  /// "Unbekannte Bestandsliste"
  /// ```
  String get unknownInventory => """Unbekannte Bestandsliste""";

  /// ```dart
  /// "Menge von $item in $storage"
  /// ```
  String putAwayAmount(String item, String storage) =>
      """Menge von $item in $storage""";

  /// ```dart
  /// "Erinnerungen"
  /// ```
  String get remindersTitle => """Erinnerungen""";

  /// ```dart
  /// "Erinnerungen verwalten"
  /// ```
  String get manageReminders => """Erinnerungen verwalten""";

  /// ```dart
  /// "Zu Beginn"
  /// ```
  String get reminderGroupStart => """Zu Beginn""";

  /// ```dart
  /// "Zwischen Geschäften"
  /// ```
  String get reminderGroupAdvance => """Zwischen Geschäften""";

  /// ```dart
  /// "Am Ende"
  /// ```
  String get reminderGroupEnd => """Am Ende""";

  /// ```dart
  /// "Noch keine Erinnerungen hier."
  /// ```
  String get noRemindersHere => """Noch keine Erinnerungen hier.""";

  /// ```dart
  /// "Noch keine Erinnerungen für diesen Schritt."
  /// ```
  String get noRemindersStep =>
      """Noch keine Erinnerungen für diesen Schritt.""";

  /// ```dart
  /// "Erinnerungen hinzufügen"
  /// ```
  String get addReminders => """Erinnerungen hinzufügen""";

  /// ```dart
  /// "Erinnerung hinzufügen"
  /// ```
  String get addReminderHint => """Erinnerung hinzufügen""";

  /// ```dart
  /// "Wann anzeigen"
  /// ```
  String get reminderWhen => """Wann anzeigen""";

  /// ```dart
  /// "Zu Beginn"
  /// ```
  String get whenOnStart => """Zu Beginn""";

  /// ```dart
  /// "Zwischen Geschäften"
  /// ```
  String get whenOnStoreAdvance => """Zwischen Geschäften""";

  /// ```dart
  /// "Am Ende"
  /// ```
  String get whenOnClose => """Am Ende""";

  /// ```dart
  /// "Hinzufügen"
  /// ```
  String get add => """Hinzufügen""";

  /// ```dart
  /// "Erinnerung konnte nicht gespeichert werden."
  /// ```
  String get reminderSaveFailed =>
      """Erinnerung konnte nicht gespeichert werden.""";

  /// ```dart
  /// "Erinnerung konnte nicht gelöscht werden."
  /// ```
  String get reminderDeleteFailed =>
      """Erinnerung konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Einkaufsverlauf"
  /// ```
  String get historyTitle => """Einkaufsverlauf""";

  /// ```dart
  /// "Meine"
  /// ```
  String get scopeMine => """Meine""";

  /// ```dart
  /// "Haushalt"
  /// ```
  String get scopeHouse => """Haushalt""";

  /// ```dart
  /// "Kein Geschäft"
  /// ```
  String get noStorePath => """Kein Geschäft""";

  /// ```dart
  /// "${_plural(count, one: '1 Artikel', many: '$count Artikel')}"
  /// ```
  String itemsCount(int count) =>
      """${_plural(count, one: '1 Artikel', many: '$count Artikel')}""";

  /// ```dart
  /// "Mehr laden"
  /// ```
  String get loadMore => """Mehr laden""";

  /// ```dart
  /// "Noch keine Einkäufe."
  /// ```
  String get noTripsYet => """Noch keine Einkäufe.""";

  /// ```dart
  /// "Noch keine Einkäufe in diesem Haushalt."
  /// ```
  String get noHouseTripsYet => """Noch keine Einkäufe in diesem Haushalt.""";

  /// ```dart
  /// "Verlauf konnte nicht geladen werden."
  /// ```
  String get loadHistoryFailed => """Verlauf konnte nicht geladen werden.""";

  /// ```dart
  /// "Einkauf löschen"
  /// ```
  String get deleteTrip => """Einkauf löschen""";

  /// ```dart
  /// "Einkauf löschen"
  /// ```
  String get deleteTripTitle => """Einkauf löschen""";

  /// ```dart
  /// "Dieser Einkauf und seine Summen werden dauerhaft aus dem Einkaufsverlauf entfernt. Das kann nicht rückgängig gemacht werden."
  /// ```
  String get deleteTripBody =>
      """Dieser Einkauf und seine Summen werden dauerhaft aus dem Einkaufsverlauf entfernt. Das kann nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Einkauf gelöscht"
  /// ```
  String get tripDeleted => """Einkauf gelöscht""";

  /// ```dart
  /// "Der Einkauf konnte nicht gelöscht werden."
  /// ```
  String get deleteTripFailed =>
      """Der Einkauf konnte nicht gelöscht werden.""";

  /// ```dart
  /// "Abgebrochen"
  /// ```
  String get cancelledBadge => """Abgebrochen""";

  /// ```dart
  /// "Einkauf rückgängig machen"
  /// ```
  String get undoTrip => """Einkauf rückgängig machen""";

  /// ```dart
  /// "Diesen Einkauf rückgängig machen?"
  /// ```
  String get undoTripTitle => """Diesen Einkauf rückgängig machen?""";

  /// ```dart
  /// "Alles, was bei diesem Einkauf abgehakt wurde, kommt zurück auf seine Liste, und was er euren Vorräten hinzugefügt hat, wird wieder abgezogen. Artikel, die seitdem geändert wurden, bleiben, wie sie sind."
  /// ```
  String get undoTripBody =>
      """Alles, was bei diesem Einkauf abgehakt wurde, kommt zurück auf seine Liste, und was er euren Vorräten hinzugefügt hat, wird wieder abgezogen. Artikel, die seitdem geändert wurden, bleiben, wie sie sind.""";

  /// ```dart
  /// "Einkauf rückgängig gemacht"
  /// ```
  String get undoTripDone => """Einkauf rückgängig gemacht""";

  /// ```dart
  /// "Dieser Einkauf kann nicht mehr rückgängig gemacht werden"
  /// ```
  String get undoTripConflict =>
      """Dieser Einkauf kann nicht mehr rückgängig gemacht werden""";

  /// ```dart
  /// "Der Einkauf konnte nicht rückgängig gemacht werden."
  /// ```
  String get undoTripFailed =>
      """Der Einkauf konnte nicht rückgängig gemacht werden.""";

  /// ```dart
  /// "Einige Artikel wurden nicht verändert"
  /// ```
  String get undoSkippedTitle => """Einige Artikel wurden nicht verändert""";

  /// ```dart
  /// "Der Einkauf wurde rückgängig gemacht, aber diese Artikel wurden nicht zurückgesetzt:"
  /// ```
  String get undoSkippedBody =>
      """Der Einkauf wurde rückgängig gemacht, aber diese Artikel wurden nicht zurückgesetzt:""";

  /// ```dart
  /// "Ein Artikel"
  /// ```
  String get undoSkippedUnnamed => """Ein Artikel""";

  /// ```dart
  /// "er wurde nach dem Einkauf geändert"
  /// ```
  String get undoSkippedChanged => """er wurde nach dem Einkauf geändert""";

  /// ```dart
  /// "er wurde gelöscht"
  /// ```
  String get undoSkippedGone => """er wurde gelöscht""";

  /// ```dart
  /// "Rückgängig gemacht"
  /// ```
  String get undoneBadge => """Rückgängig gemacht""";

  /// ```dart
  /// "Etwas ist schiefgelaufen. Bitte versuche es erneut."
  /// ```
  String get loadFailed =>
      """Etwas ist schiefgelaufen. Bitte versuche es erneut.""";

  /// ```dart
  /// "Ohne Kategorie"
  /// ```
  String get uncategorized => """Ohne Kategorie""";
}

class ShareMessagesDe extends ShareMessages {
  final MessagesDe _parent;
  const ShareMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "An Pantry senden"
  /// ```
  String get title => """An Pantry senden""";

  /// ```dart
  /// "Haus auswählen"
  /// ```
  String get chooseHouse => """Haus auswählen""";

  /// ```dart
  /// "Hochladen nach"
  /// ```
  String get choosePhotoDestination => """Hochladen nach""";

  /// ```dart
  /// "Fotowand"
  /// ```
  String get photoBoardRoot => """Fotowand""";

  /// ```dart
  /// "Neuer Ordner"
  /// ```
  String get newFolder => """Neuer Ordner""";

  /// ```dart
  /// "Ordnername"
  /// ```
  String get newFolderName => """Ordnername""";

  /// ```dart
  /// "Ordner konnte nicht erstellt werden."
  /// ```
  String get failedToCreateFolder => """Ordner konnte nicht erstellt werden.""";

  /// ```dart
  /// "Der geteilte Inhalt konnte nicht geöffnet werden."
  /// ```
  String get failedToOpenShare =>
      """Der geteilte Inhalt konnte nicht geöffnet werden.""";

  /// ```dart
  /// "Keine Häuser verfügbar. Erstelle zuerst ein Haus."
  /// ```
  String get noHouses =>
      """Keine Häuser verfügbar. Erstelle zuerst ein Haus.""";
}

class RecurrenceMessagesDe extends RecurrenceMessages {
  final MessagesDe _parent;
  const RecurrenceMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Wiederholung"
  /// ```
  String get title => """Wiederholung""";

  /// ```dart
  /// "Voreinstellungen"
  /// ```
  String get presets => """Voreinstellungen""";

  /// ```dart
  /// "Täglich"
  /// ```
  String get daily => """Täglich""";

  /// ```dart
  /// "Wöchentlich"
  /// ```
  String get weekly => """Wöchentlich""";

  /// ```dart
  /// "Monatlich"
  /// ```
  String get monthly => """Monatlich""";

  /// ```dart
  /// "Alle"
  /// ```
  String get everyLabel => """Alle""";

  /// ```dart
  /// "Einheit"
  /// ```
  String get unit => """Einheit""";

  /// ```dart
  /// "Tage"
  /// ```
  String get unitDays => """Tage""";

  /// ```dart
  /// "Wochen"
  /// ```
  String get unitWeeks => """Wochen""";

  /// ```dart
  /// "Monate"
  /// ```
  String get unitMonths => """Monate""";

  /// ```dart
  /// "Jahre"
  /// ```
  String get unitYears => """Jahre""";

  /// ```dart
  /// "Wiederholen am"
  /// ```
  String get repeatOn => """Wiederholen am""";

  /// ```dart
  /// "Tage des Monats"
  /// ```
  String get monthlyModeDays => """Tage des Monats""";

  /// ```dart
  /// "Ein Wochentag im Monat"
  /// ```
  String get monthlyModeWeekday => """Ein Wochentag im Monat""";

  /// ```dart
  /// "Leer lassen, um jeden Monat am selben Tag zu wiederholen"
  /// ```
  String get monthDaysHint =>
      """Leer lassen, um jeden Monat am selben Tag zu wiederholen""";

  /// ```dart
  /// "Datum"
  /// ```
  String get yearlyDate => """Datum""";

  /// ```dart
  /// "Leer lassen, um jedes Jahr am selben Datum zu wiederholen"
  /// ```
  String get yearlyDateHint =>
      """Leer lassen, um jedes Jahr am selben Datum zu wiederholen""";

  /// ```dart
  /// "Datum wählen"
  /// ```
  String get pickDate => """Datum wählen""";

  /// ```dart
  /// "Endet"
  /// ```
  String get ends => """Endet""";

  /// ```dart
  /// "Nie"
  /// ```
  String get never => """Nie""";

  /// ```dart
  /// "Nach"
  /// ```
  String get after => """Nach""";

  /// ```dart
  /// "Wiederholungen"
  /// ```
  String get occurrences => """Wiederholungen""";

  /// ```dart
  /// "Am Datum"
  /// ```
  String get onDate => """Am Datum""";

  /// ```dart
  /// "Intervall ab dem Zeitpunkt der Erledigung berechnen"
  /// ```
  String get countFromCompletion =>
      """Intervall ab dem Zeitpunkt der Erledigung berechnen""";

  /// ```dart
  /// "Der Zeitplan ist fest: Der Eintrag erscheint zum nächsten geplanten Zeitpunkt wieder, unabhängig davon, wann du ihn abhakst."
  /// ```
  String get countFromCompletionHintOff =>
      """Der Zeitplan ist fest: Der Eintrag erscheint zum nächsten geplanten Zeitpunkt wieder, unabhängig davon, wann du ihn abhakst.""";

  /// ```dart
  /// "Der nächste Zeitpunkt wird ab dem Moment berechnet, in dem du den Eintrag abhakst, sodass er immer ein volles Intervall nach der Erledigung zurückkehrt."
  /// ```
  String get countFromCompletionHintOn =>
      """Der nächste Zeitpunkt wird ab dem Moment berechnet, in dem du den Eintrag abhakst, sodass er immer ein volles Intervall nach der Erledigung zurückkehrt.""";

  /// ```dart
  /// "Zusammenfassung"
  /// ```
  String get summary => """Zusammenfassung""";

  /// ```dart
  /// "nicht gesetzt"
  /// ```
  String get notSet => """nicht gesetzt""";

  /// ```dart
  /// "gesetzt"
  /// ```
  String get set => """gesetzt""";

  /// ```dart
  /// "alle $unit"
  /// ```
  String every(String unit) => """alle $unit""";

  /// ```dart
  /// "Alle $unit"
  /// ```
  String everyButton(String unit) => """Alle $unit""";

  /// ```dart
  /// "am $days"
  /// ```
  String onDays(String days) => """am $days""";

  /// ```dart
  /// "am $days"
  /// ```
  String onTheDays(String days) => """am $days""";

  /// ```dart
  /// "${_plural(count, one: 'am Tag $days', many: 'an den Tagen $days')}"
  /// ```
  String onMonthDays(int count, String days) =>
      """${_plural(count, one: 'am Tag $days', many: 'an den Tagen $days')}""";

  /// ```dart
  /// "am $date"
  /// ```
  String onYearlyDate(String date) => """am $date""";

  /// ```dart
  /// "$ordinal $day"
  /// ```
  String ordinalDay(String ordinal, String day) => """$ordinal $day""";

  /// ```dart
  /// "${_plural(count, one: 'Tag', many: '$count Tage')}"
  /// ```
  String day(int count) =>
      """${_plural(count, one: 'Tag', many: '$count Tage')}""";

  /// ```dart
  /// "${_plural(count, one: 'Woche', many: '$count Wochen')}"
  /// ```
  String week(int count) =>
      """${_plural(count, one: 'Woche', many: '$count Wochen')}""";

  /// ```dart
  /// "${_plural(count, one: 'Monat', many: '$count Monate')}"
  /// ```
  String month(int count) =>
      """${_plural(count, one: 'Monat', many: '$count Monate')}""";

  /// ```dart
  /// "${_plural(count, one: 'Jahr', many: '$count Jahre')}"
  /// ```
  String year(int count) =>
      """${_plural(count, one: 'Jahr', many: '$count Jahre')}""";
  DayNamesRecurrenceMessagesDe get dayNames =>
      DayNamesRecurrenceMessagesDe(this);
  DayAbbrRecurrenceMessagesDe get dayAbbr => DayAbbrRecurrenceMessagesDe(this);
  OrdinalRecurrenceMessagesDe get ordinal => OrdinalRecurrenceMessagesDe(this);
  OrdinalInlineRecurrenceMessagesDe get ordinalInline =>
      OrdinalInlineRecurrenceMessagesDe(this);
}

class DayNamesRecurrenceMessagesDe extends DayNamesRecurrenceMessages {
  final RecurrenceMessagesDe _parent;
  const DayNamesRecurrenceMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Montag"
  /// ```
  String get monday => """Montag""";

  /// ```dart
  /// "Dienstag"
  /// ```
  String get tuesday => """Dienstag""";

  /// ```dart
  /// "Mittwoch"
  /// ```
  String get wednesday => """Mittwoch""";

  /// ```dart
  /// "Donnerstag"
  /// ```
  String get thursday => """Donnerstag""";

  /// ```dart
  /// "Freitag"
  /// ```
  String get friday => """Freitag""";

  /// ```dart
  /// "Samstag"
  /// ```
  String get saturday => """Samstag""";

  /// ```dart
  /// "Sonntag"
  /// ```
  String get sunday => """Sonntag""";
}

class DayAbbrRecurrenceMessagesDe extends DayAbbrRecurrenceMessages {
  final RecurrenceMessagesDe _parent;
  const DayAbbrRecurrenceMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Mo"
  /// ```
  String get mo => """Mo""";

  /// ```dart
  /// "Di"
  /// ```
  String get tu => """Di""";

  /// ```dart
  /// "Mi"
  /// ```
  String get we => """Mi""";

  /// ```dart
  /// "Do"
  /// ```
  String get th => """Do""";

  /// ```dart
  /// "Fr"
  /// ```
  String get fr => """Fr""";

  /// ```dart
  /// "Sa"
  /// ```
  String get sa => """Sa""";

  /// ```dart
  /// "So"
  /// ```
  String get su => """So""";
}

class OrdinalRecurrenceMessagesDe extends OrdinalRecurrenceMessages {
  final RecurrenceMessagesDe _parent;
  const OrdinalRecurrenceMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Erster"
  /// ```
  String get first => """Erster""";

  /// ```dart
  /// "Zweiter"
  /// ```
  String get second => """Zweiter""";

  /// ```dart
  /// "Dritter"
  /// ```
  String get third => """Dritter""";

  /// ```dart
  /// "Vierter"
  /// ```
  String get fourth => """Vierter""";

  /// ```dart
  /// "Letzter"
  /// ```
  String get last => """Letzter""";
}

class OrdinalInlineRecurrenceMessagesDe
    extends OrdinalInlineRecurrenceMessages {
  final RecurrenceMessagesDe _parent;
  const OrdinalInlineRecurrenceMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "ersten"
  /// ```
  String get first => """ersten""";

  /// ```dart
  /// "zweiten"
  /// ```
  String get second => """zweiten""";

  /// ```dart
  /// "dritten"
  /// ```
  String get third => """dritten""";

  /// ```dart
  /// "vierten"
  /// ```
  String get fourth => """vierten""";

  /// ```dart
  /// "letzten"
  /// ```
  String get last => """letzten""";
}

class SyncMessagesDe extends SyncMessages {
  final MessagesDe _parent;
  const SyncMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Offline"
  /// ```
  String get offline => """Offline""";

  /// ```dart
  /// "Änderungen werden synchronisiert…"
  /// ```
  String get syncing => """Änderungen werden synchronisiert…""";

  /// ```dart
  /// "Alle Änderungen gespeichert"
  /// ```
  String get synced => """Alle Änderungen gespeichert""";

  /// ```dart
  /// "${_plural(count, one: '1 Änderung wartet auf Synchronisierung', many: '${count} Änderungen warten auf Synchronisierung')}"
  /// ```
  String pendingChanges(int count) =>
      """${_plural(count, one: '1 Änderung wartet auf Synchronisierung', many: '${count} Änderungen warten auf Synchronisierung')}""";

  /// ```dart
  /// "Synchronisierung fehlgeschlagen"
  /// ```
  String get syncError => """Synchronisierung fehlgeschlagen""";

  /// ```dart
  /// "„${name}“ konnte nicht gespeichert werden: Der Server hat die Änderung abgelehnt (${status})."
  /// ```
  String refusedNamed(String name, int status) =>
      """„${name}“ konnte nicht gespeichert werden: Der Server hat die Änderung abgelehnt (${status}).""";

  /// ```dart
  /// "Eine Änderung konnte nicht gespeichert werden: Der Server hat sie abgelehnt (${status})."
  /// ```
  String refusedOne(int status) =>
      """Eine Änderung konnte nicht gespeichert werden: Der Server hat sie abgelehnt (${status}).""";

  /// ```dart
  /// "${count} Änderungen konnten nicht gespeichert werden: Der Server hat sie abgelehnt (${status})."
  /// ```
  String refusedMany(int count, int status) =>
      """${count} Änderungen konnten nicht gespeichert werden: Der Server hat sie abgelehnt (${status}).""";

  /// ```dart
  /// "„${name}“ konnte nicht gespeichert werden. Der Server meldet: ${reason}"
  /// ```
  String refusedNamedSaying(String name, String reason) =>
      """„${name}“ konnte nicht gespeichert werden. Der Server meldet: ${reason}""";

  /// ```dart
  /// "Eine Änderung konnte nicht gespeichert werden. Der Server meldet: ${reason}"
  /// ```
  String refusedOneSaying(String reason) =>
      """Eine Änderung konnte nicht gespeichert werden. Der Server meldet: ${reason}""";

  /// ```dart
  /// "${count} Änderungen konnten nicht gespeichert werden. Der Server meldet: ${reason}"
  /// ```
  String refusedManySaying(int count, String reason) =>
      """${count} Änderungen konnten nicht gespeichert werden. Der Server meldet: ${reason}""";

  /// ```dart
  /// "„${name}“ konnte nicht gespeichert werden: Der Server hat wiederholt Fehler gemeldet."
  /// ```
  String failedNamed(String name) =>
      """„${name}“ konnte nicht gespeichert werden: Der Server hat wiederholt Fehler gemeldet.""";

  /// ```dart
  /// "Eine Änderung konnte nicht gespeichert werden: Der Server hat wiederholt Fehler gemeldet."
  /// ```
  String get failedOne =>
      """Eine Änderung konnte nicht gespeichert werden: Der Server hat wiederholt Fehler gemeldet.""";

  /// ```dart
  /// "${count} Änderungen konnten nicht gespeichert werden: Der Server hat wiederholt Fehler gemeldet."
  /// ```
  String failedMany(int count) =>
      """${count} Änderungen konnten nicht gespeichert werden: Der Server hat wiederholt Fehler gemeldet.""";

  /// ```dart
  /// "Erneut versuchen"
  /// ```
  String get retry => """Erneut versuchen""";
}

class MarkdownEditorMessagesDe extends MarkdownEditorMessages {
  final MessagesDe _parent;
  const MarkdownEditorMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Markdown"
  /// ```
  String get editSource => """Markdown""";

  /// ```dart
  /// "Rich-Text"
  /// ```
  String get editRich => """Rich-Text""";

  /// ```dart
  /// "Tabelle einfügen"
  /// ```
  String get insertTable => """Tabelle einfügen""";

  /// ```dart
  /// "Spalten"
  /// ```
  String get tableColumns => """Spalten""";

  /// ```dart
  /// "Zeilen"
  /// ```
  String get tableRows => """Zeilen""";

  /// ```dart
  /// "Spalte $n"
  /// ```
  String tableColumnHeader(int n) => """Spalte $n""";

  /// ```dart
  /// "Einfügen"
  /// ```
  String get insert => """Einfügen""";

  /// ```dart
  /// "Zeile hinzufügen"
  /// ```
  String get addTableRow => """Zeile hinzufügen""";

  /// ```dart
  /// "Spalte hinzufügen"
  /// ```
  String get addTableColumn => """Spalte hinzufügen""";

  /// ```dart
  /// "Zeile entfernen"
  /// ```
  String get removeTableRow => """Zeile entfernen""";

  /// ```dart
  /// "Spalte entfernen"
  /// ```
  String get removeTableColumn => """Spalte entfernen""";

  /// ```dart
  /// "Tabelle löschen"
  /// ```
  String get deleteTable => """Tabelle löschen""";

  /// ```dart
  /// "Tabelle bearbeiten"
  /// ```
  String get editTable => """Tabelle bearbeiten""";

  /// ```dart
  /// "Fertig"
  /// ```
  String get doneEditingTable => """Fertig""";
}

class WearMessagesDe extends WearMessages {
  final MessagesDe _parent;
  const WearMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Angemeldet als ${name}"
  /// ```
  String signedInAs(String name) => """Angemeldet als ${name}""";

  /// ```dart
  /// "Melde dich auf deinem Telefon an"
  /// ```
  String get notSignedIn => """Melde dich auf deinem Telefon an""";

  /// ```dart
  /// "Liste wechseln"
  /// ```
  String get changeList => """Liste wechseln""";

  /// ```dart
  /// "Verlauf"
  /// ```
  String get progression => """Verlauf""";

  /// ```dart
  /// "Erledigt"
  /// ```
  String get done => """Erledigt""";

  /// ```dart
  /// "Entfernt"
  /// ```
  String get skipped => """Entfernt""";

  /// ```dart
  /// "Konto"
  /// ```
  String get account => """Konto""";

  /// ```dart
  /// "Als erledigt markieren"
  /// ```
  String get markDone => """Als erledigt markieren""";

  /// ```dart
  /// "Als offen markieren"
  /// ```
  String get markUndone => """Als offen markieren""";

  /// ```dart
  /// "Wiederholung"
  /// ```
  String get repeats => """Wiederholung""";

  /// ```dart
  /// "Auf dem Telefon öffnen"
  /// ```
  String get openOnPhone => """Auf dem Telefon öffnen""";

  /// ```dart
  /// "Schau auf dein Telefon"
  /// ```
  String get openedOnPhone => """Schau auf dein Telefon""";

  /// ```dart
  /// "Telefon nicht erreichbar"
  /// ```
  String get openOnPhoneFailed => """Telefon nicht erreichbar""";

  /// ```dart
  /// "Hinzugefügt von"
  /// ```
  String get addedBy => """Hinzugefügt von""";

  /// ```dart
  /// "Hinzugefügt"
  /// ```
  String get added => """Hinzugefügt""";

  /// ```dart
  /// "Aktualisiert"
  /// ```
  String get updated => """Aktualisiert""";

  /// ```dart
  /// "Aufgaben"
  /// ```
  String get tasks => """Aufgaben""";

  /// ```dart
  /// "$count wartet"
  /// ```
  String queued(int count) => """$count wartet""";

  /// ```dart
  /// "Nichts zum Abhaken"
  /// ```
  String get nothingToCheckOff => """Nichts zum Abhaken""";

  /// ```dart
  /// "Nichts entfernt"
  /// ```
  String get nothingRemoved => """Nichts entfernt""";

  /// ```dart
  /// "Noch $count"
  /// ```
  String tasksLeft(int count) => """Noch $count""";

  /// ```dart
  /// "Alles erledigt"
  /// ```
  String get allTasksDone => """Alles erledigt""";

  /// ```dart
  /// "Diese Notiz ist leer"
  /// ```
  String get emptyNote => """Diese Notiz ist leer""";

  /// ```dart
  /// "Noch keine Listen hier"
  /// ```
  String get noLists => """Noch keine Listen hier""";

  /// ```dart
  /// "Pantry einrichten"
  /// ```
  String get setupTitle => """Pantry einrichten""";

  /// ```dart
  /// "Melde dich vom Telefon aus an — hier musst du nichts tippen."
  /// ```
  String get setupBody =>
      """Melde dich vom Telefon aus an — hier musst du nichts tippen.""";

  /// ```dart
  /// "Keine Telefonverbindung"
  /// ```
  String get setupNoLink => """Keine Telefonverbindung""";

  /// ```dart
  /// "Diese Uhr erreicht kein Telefon. Pantry braucht eins zum Anmelden."
  /// ```
  String get setupNoLinkBody =>
      """Diese Uhr erreicht kein Telefon. Pantry braucht eins zum Anmelden.""";

  /// ```dart
  /// "Telefon verbinden"
  /// ```
  String get setupNoPhone => """Telefon verbinden""";

  /// ```dart
  /// "Nimm dein Telefon näher und lass diesen Bildschirm offen."
  /// ```
  String get setupNoPhoneBody =>
      """Nimm dein Telefon näher und lass diesen Bildschirm offen.""";

  /// ```dart
  /// "Melde dich zuerst auf dem Telefon an"
  /// ```
  String get setupPhoneSignedOut => """Melde dich zuerst auf dem Telefon an""";

  /// ```dart
  /// "Dein Telefon ist noch nicht bei Pantry angemeldet."
  /// ```
  String get setupPhoneSignedOutBody =>
      """Dein Telefon ist noch nicht bei Pantry angemeldet.""";

  /// ```dart
  /// "Deine Listen kommen"
  /// ```
  String get setupSyncing => """Deine Listen kommen""";

  /// ```dart
  /// "Fast fertig."
  /// ```
  String get setupSyncingBody => """Fast fertig.""";

  /// ```dart
  /// "$count noch nicht gesendet"
  /// ```
  String signOutPending(int count) => """$count noch nicht gesendet""";

  /// ```dart
  /// "Erst senden"
  /// ```
  String get signOutWait => """Erst senden""";

  /// ```dart
  /// "Wird gesendet …"
  /// ```
  String get signOutSending => """Wird gesendet …""";

  /// ```dart
  /// "Trotzdem abmelden"
  /// ```
  String get signOutAnyway => """Trotzdem abmelden""";

  /// ```dart
  /// "Abmelden?"
  /// ```
  String get signOutTitle => """Abmelden?""";

  /// ```dart
  /// "Diese Uhr vergisst dein Haus. Dein Telefon bleibt angemeldet."
  /// ```
  String get signOutBody =>
      """Diese Uhr vergisst dein Haus. Dein Telefon bleibt angemeldet.""";

  /// ```dart
  /// "Haus"
  /// ```
  String get house => """Haus""";

  /// ```dart
  /// "Noch keine Häuser"
  /// ```
  String get noHouses => """Noch keine Häuser""";

  /// ```dart
  /// "Zeigt jetzt ${name}"
  /// ```
  String nowShowing(String name) => """Zeigt jetzt ${name}""";

  /// ```dart
  /// "Einstellungen"
  /// ```
  String get settings => """Einstellungen""";

  /// ```dart
  /// "Aktualisieren"
  /// ```
  String get refreshInterval => """Aktualisieren""";

  /// ```dart
  /// "Aus"
  /// ```
  String get refreshOff => """Aus""";

  /// ```dart
  /// "$count Sekunden"
  /// ```
  String refreshSeconds(int count) => """$count Sekunden""";

  /// ```dart
  /// "$count Minuten"
  /// ```
  String refreshMinutes(int count) => """$count Minuten""";

  /// ```dart
  /// "Alles gesichert"
  /// ```
  String get allSaved => """Alles gesichert""";

  /// ```dart
  /// "synchronisiert ${when}"
  /// ```
  String syncedAgo(String when) => """synchronisiert ${when}""";

  /// ```dart
  /// "gerade eben"
  /// ```
  String get agoJustNow => """gerade eben""";

  /// ```dart
  /// "vor $count Min."
  /// ```
  String agoMinutes(int count) => """vor $count Min.""";

  /// ```dart
  /// "vor $count Std."
  /// ```
  String agoHours(int count) => """vor $count Std.""";

  /// ```dart
  /// "vor $count T."
  /// ```
  String agoDays(int count) => """vor $count T.""";

  /// ```dart
  /// "Neu einrichten"
  /// ```
  String get setUpAgain => """Neu einrichten""";

  /// ```dart
  /// "Dein Telefon muss diese Uhr erneut anmelden."
  /// ```
  String get sessionExpiredShort =>
      """Dein Telefon muss diese Uhr erneut anmelden.""";

  /// ```dart
  /// "Privater Einkauf"
  /// ```
  String get privateTrip => """Privater Einkauf""";

  /// ```dart
  /// "Braucht eine Verbindung"
  /// ```
  String get needsConnection => """Braucht eine Verbindung""";

  /// ```dart
  /// "Server braucht WLAN"
  /// ```
  String get needsWifi => """Server braucht WLAN""";

  /// ```dart
  /// "Erst eine Liste wählen"
  /// ```
  String get pickAList => """Erst eine Liste wählen""";

  /// ```dart
  /// "$count ausgewählt"
  /// ```
  String nSelected(int count) => """$count ausgewählt""";

  /// ```dart
  /// "Chips auf dieser Uhr"
  /// ```
  String get chipsTitle => """Chips auf dieser Uhr""";

  /// ```dart
  /// "Noch keine Geschäfte"
  /// ```
  String get noStoresHere => """Noch keine Geschäfte""";

  /// ```dart
  /// "Hier"
  /// ```
  String get hereNow => """Hier""";

  /// ```dart
  /// "Weiter: ${store}"
  /// ```
  String nextIs(String store) => """Weiter: ${store}""";

  /// ```dart
  /// "Weitergehen ging nicht"
  /// ```
  String get advanceFailed => """Weitergehen ging nicht""";

  /// ```dart
  /// "Einkauf ließ sich nicht beenden"
  /// ```
  String get finishFailed => """Einkauf ließ sich nicht beenden""";

  /// ```dart
  /// "Eigenen starten"
  /// ```
  String get startMyOwn => """Eigenen starten""";

  /// ```dart
  /// "$name +$count"
  /// ```
  String plusOthers(String name, int count) => """$name +$count""";

  /// ```dart
  /// "Beitritt ging nicht"
  /// ```
  String get joinFailed => """Beitritt ging nicht""";

  /// ```dart
  /// "Gemeinsamer Einkauf"
  /// ```
  String get sharedTrip => """Gemeinsamer Einkauf""";

  /// ```dart
  /// "Der Einkauf läuft für die anderen weiter."
  /// ```
  String get leaveTripBody => """Der Einkauf läuft für die anderen weiter.""";

  /// ```dart
  /// "Verlassen ging nicht"
  /// ```
  String get leaveFailed => """Verlassen ging nicht""";

  /// ```dart
  /// "Endet für alle. Nichts Abgehakte landet auf euren Listen."
  /// ```
  String get cancelTripBody =>
      """Endet für alle. Nichts Abgehakte landet auf euren Listen.""";

  /// ```dart
  /// "Abbrechen ging nicht"
  /// ```
  String get cancelFailed => """Abbrechen ging nicht""";

  /// ```dart
  /// "${_plural(count, one: '1 gekauft', many: '$count gekauft')}"
  /// ```
  String boughtTally(int count) =>
      """${_plural(count, one: '1 gekauft', many: '$count gekauft')}""";

  /// ```dart
  /// "${_plural(count, one: '1 Geschäft', many: '$count Geschäfte')}"
  /// ```
  String storeTally(int count) =>
      """${_plural(count, one: '1 Geschäft', many: '$count Geschäfte')}""";

  /// ```dart
  /// "Nicht gesetzt"
  /// ```
  String get notBilled => """Nicht gesetzt""";

  /// ```dart
  /// "Währung"
  /// ```
  String get currency => """Währung""";

  /// ```dart
  /// "Nur Zahlen"
  /// ```
  String get notANumber => """Nur Zahlen""";

  /// ```dart
  /// "Krone"
  /// ```
  String get crown => """Krone""";

  /// ```dart
  /// "Liste scrollen"
  /// ```
  String get crownScrollsList => """Liste scrollen""";

  /// ```dart
  /// "Seiten wechseln"
  /// ```
  String get crownTurnsPages => """Seiten wechseln""";

  /// ```dart
  /// "Rückgängig"
  /// ```
  String get undoWindow => """Rückgängig""";

  /// ```dart
  /// "Aus"
  /// ```
  String get undoOff => """Aus""";

  /// ```dart
  /// "${_plural(count, one: '1 Sekunde', many: '$count Sekunden')}"
  /// ```
  String undoSeconds(int count) =>
      """${_plural(count, one: '1 Sekunde', many: '$count Sekunden')}""";

  /// ```dart
  /// "Mit QR anmelden"
  /// ```
  String get qrSignIn => """Mit QR anmelden""";

  /// ```dart
  /// "Dein Server"
  /// ```
  String get qrServer => """Dein Server""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get qrServerHint => """cloud.example.com""";

  /// ```dart
  /// "Code zeigen"
  /// ```
  String get qrShowCode => """Code zeigen""";

  /// ```dart
  /// "Server nicht erreichbar"
  /// ```
  String get qrUnreachable => """Server nicht erreichbar""";

  /// ```dart
  /// "Der Code ist abgelaufen"
  /// ```
  String get qrExpired => """Der Code ist abgelaufen""";

  /// ```dart
  /// "Anmeldung konnte auf dieser Uhr nicht gespeichert werden"
  /// ```
  String get qrNotSaved =>
      """Anmeldung konnte auf dieser Uhr nicht gespeichert werden""";

  /// ```dart
  /// "Neu beginnen"
  /// ```
  String get qrStartOver => """Neu beginnen""";

  /// ```dart
  /// "${host} sendet ein Zertifikat, das diese Uhr nicht prüfen kann. Vertraue ihm nur, wenn der Fingerabdruck der erwartete ist."
  /// ```
  String certUntrustedBody(String host) =>
      """${host} sendet ein Zertifikat, das diese Uhr nicht prüfen kann. Vertraue ihm nur, wenn der Fingerabdruck der erwartete ist.""";

  /// ```dart
  /// "Server nicht geprüft"
  /// ```
  String get certUntrustedShort => """Server nicht geprüft""";

  /// ```dart
  /// "Serveradresse geändert"
  /// ```
  String get serverMovedShort => """Serveradresse geändert""";

  /// ```dart
  /// "Zertifikat vertrauen"
  /// ```
  String get trustCertificate => """Zertifikat vertrauen""";

  /// ```dart
  /// "Vertrauen"
  /// ```
  String get certTrust => """Vertrauen""";

  /// ```dart
  /// "Zertifikat des Servers nicht lesbar"
  /// ```
  String get certUnreadable => """Zertifikat des Servers nicht lesbar""";

  /// ```dart
  /// "Mitteilungen"
  /// ```
  String get notifications => """Mitteilungen""";

  /// ```dart
  /// "Erlaubt"
  /// ```
  String get notificationsAllowed => """Erlaubt""";

  /// ```dart
  /// "Blockiert"
  /// ```
  String get notificationsBlocked => """Blockiert""";

  /// ```dart
  /// "Einkauf"
  /// ```
  String get shoppingTripChip => """Einkauf""";

  /// ```dart
  /// "Wie auf dem Handy"
  /// ```
  String get followPhone => """Wie auf dem Handy""";

  /// ```dart
  /// "Akzentfarbe"
  /// ```
  String get accent => """Akzentfarbe""";

  /// ```dart
  /// "Deine Nextcloud-Farbe"
  /// ```
  String get accentServer => """Deine Nextcloud-Farbe""";

  /// ```dart
  /// "Pantry-Farbe"
  /// ```
  String get accentApp => """Pantry-Farbe""";

  /// ```dart
  /// "+$amount"
  /// ```
  String stockRaised(String amount) => """+$amount""";

  /// ```dart
  /// "−$amount"
  /// ```
  String stockLowered(String amount) => """−$amount""";

  /// ```dart
  /// "Anpassen beenden"
  /// ```
  String get stockClose => """Anpassen beenden""";

  /// ```dart
  /// "Nichts muss nachgekauft werden"
  /// ```
  String get nothingNeedsRestock => """Nichts muss nachgekauft werden""";
}

class WatchMessagesDe extends WatchMessages {
  final MessagesDe _parent;
  const WatchMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Uhr"
  /// ```
  String get title => """Uhr""";

  /// ```dart
  /// "${name} möchte sich anmelden"
  /// ```
  String requestTitle(String name) => """${name} möchte sich anmelden""";

  /// ```dart
  /// "Dabei wird dein Konto ${account} auf ${server} verwendet."
  /// ```
  String requestBody(String account, String server) =>
      """Dabei wird dein Konto ${account} auf ${server} verwendet.""";

  /// ```dart
  /// "Erlaube das nur, wenn die Uhr dir gehört. Sie erhält denselben Zugriff auf deinen Haushalt wie dieses Telefon."
  /// ```
  String get requestWarning =>
      """Erlaube das nur, wenn die Uhr dir gehört. Sie erhält denselben Zugriff auf deinen Haushalt wie dieses Telefon.""";

  /// ```dart
  /// "Erlauben"
  /// ```
  String get allow => """Erlauben""";

  /// ```dart
  /// "Ablehnen"
  /// ```
  String get deny => """Ablehnen""";

  /// ```dart
  /// "Uhr wird angemeldet"
  /// ```
  String get transferring => """Uhr wird angemeldet""";

  /// ```dart
  /// "Lass diesen Bildschirm offen, bis es fertig ist."
  /// ```
  String get transferringBody =>
      """Lass diesen Bildschirm offen, bis es fertig ist.""";

  /// ```dart
  /// "Deine Uhr ist angemeldet"
  /// ```
  String get pairedSnack => """Deine Uhr ist angemeldet""";

  /// ```dart
  /// "Uhr nicht erreichbar"
  /// ```
  String get pairFailedSnack => """Uhr nicht erreichbar""";

  /// ```dart
  /// "Öffne Pantry auf deiner Uhr und tippe auf „Auf dem Telefon öffnen“. Die Anfrage erscheint dann hier."
  /// ```
  String get waitingBody =>
      """Öffne Pantry auf deiner Uhr und tippe auf „Auf dem Telefon öffnen“. Die Anfrage erscheint dann hier.""";

  /// ```dart
  /// "Deine Uhr ist angemeldet und bleibt mit diesem Telefon im Gleichschritt."
  /// ```
  String get pairedBody =>
      """Deine Uhr ist angemeldet und bleibt mit diesem Telefon im Gleichschritt.""";

  /// ```dart
  /// "Angemeldet"
  /// ```
  String get pairedStatus => """Angemeldet""";

  /// ```dart
  /// "Deine Uhr"
  /// ```
  String get unnamedWatch => """Deine Uhr""";

  /// ```dart
  /// "Uhr entkoppeln"
  /// ```
  String get unpair => """Uhr entkoppeln""";

  /// ```dart
  /// "Diese Uhr abmelden und nicht mehr mit ihr synchronisieren"
  /// ```
  String get unpairSubtitle =>
      """Diese Uhr abmelden und nicht mehr mit ihr synchronisieren""";

  /// ```dart
  /// "Diese Uhr entkoppeln?"
  /// ```
  String get unpairTitle => """Diese Uhr entkoppeln?""";

  /// ```dart
  /// "Die Uhr meldet sich ab und vergisst deinen Haushalt. Du kannst sie jederzeit neu einrichten."
  /// ```
  String get unpairBody =>
      """Die Uhr meldet sich ab und vergisst deinen Haushalt. Du kannst sie jederzeit neu einrichten.""";

  /// ```dart
  /// "Artikeldetails auf der Uhr"
  /// ```
  String get chipsTitle => """Artikeldetails auf der Uhr""";

  /// ```dart
  /// "Die Uhr wählt ihre Artikeldetails selbst, unter Chips auf dieser Uhr in ihren Einstellungen. Änderungen auf diesem Handy lassen die Uhr unverändert."
  /// ```
  String get chipsBody =>
      """Die Uhr wählt ihre Artikeldetails selbst, unter Chips auf dieser Uhr in ihren Einstellungen. Änderungen auf diesem Handy lassen die Uhr unverändert.""";
}

class WatchTipsMessagesDe extends WatchTipsMessages {
  final MessagesDe _parent;
  const WatchTipsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Tipps"
  /// ```
  String get section => """Tipps""";

  /// ```dart
  /// "Kurze Anleitungen dazu, wie die Uhren-App am Handgelenk funktioniert."
  /// ```
  String get sectionBody =>
      """Kurze Anleitungen dazu, wie die Uhren-App am Handgelenk funktioniert.""";

  /// ```dart
  /// "Schritt für Schritt"
  /// ```
  String get stepsLabel => """Schritt für Schritt""";

  /// ```dart
  /// "Uhr einrichten"
  /// ```
  String get pairTitle => """Uhr einrichten""";

  /// ```dart
  /// "Die Uhr über dieses Telefon anmelden"
  /// ```
  String get pairSubtitle => """Die Uhr über dieses Telefon anmelden""";

  /// ```dart
  /// "Auf einer Uhr tippt sich ein Passwort schlecht, deshalb übernimmt sie die Anmeldung von diesem Telefon. Am Handgelenk wird nichts getippt."
  /// ```
  String get pairBody =>
      """Auf einer Uhr tippt sich ein Passwort schlecht, deshalb übernimmt sie die Anmeldung von diesem Telefon. Am Handgelenk wird nichts getippt.""";

  /// ```dart
  /// "Öffne Pantry auf deiner Uhr. Sie zeigt einen Einrichtungsbildschirm."
  /// ```
  String get pairStep1 =>
      """Öffne Pantry auf deiner Uhr. Sie zeigt einen Einrichtungsbildschirm.""";

  /// ```dart
  /// "Tippe auf „Auf dem Telefon öffnen“. Die Uhr bittet dieses Telefon zu übernehmen."
  /// ```
  String get pairStep2 =>
      """Tippe auf „Auf dem Telefon öffnen“. Die Uhr bittet dieses Telefon zu übernehmen.""";

  /// ```dart
  /// "Entsperre dieses Telefon und tippe bei der Anfrage, die hier erscheint, auf „Erlauben“."
  /// ```
  String get pairStep3 =>
      """Entsperre dieses Telefon und tippe bei der Anfrage, die hier erscheint, auf „Erlauben“.""";

  /// ```dart
  /// "Lass diesen Bildschirm offen, bis dort steht, dass die Uhr angemeldet ist."
  /// ```
  String get pairStep4 =>
      """Lass diesen Bildschirm offen, bis dort steht, dass die Uhr angemeldet ist.""";

  /// ```dart
  /// "Kein Telefon zur Hand? Die Uhr kann stattdessen einen QR-Code zeigen. Scanne ihn mit einer beliebigen Kamera und schließe die Anmeldung im Browser ab, der sich öffnet."
  /// ```
  String get pairNote =>
      """Kein Telefon zur Hand? Die Uhr kann stattdessen einen QR-Code zeigen. Scanne ihn mit einer beliebigen Kamera und schließe die Anmeldung im Browser ab, der sich öffnet.""";

  /// ```dart
  /// "Dinge abhaken"
  /// ```
  String get itemsTitle => """Dinge abhaken""";

  /// ```dart
  /// "Tippen zum Abhaken, halten für die Details"
  /// ```
  String get itemsSubtitle => """Tippen zum Abhaken, halten für die Details""";

  /// ```dart
  /// "Die Zeile in der Mitte des Bildschirms ist die, auf die dein Tippen wirkt. Alles, was du mit einem Eintrag tun kannst, hängt an dieser Zeile."
  /// ```
  String get itemsBody =>
      """Die Zeile in der Mitte des Bildschirms ist die, auf die dein Tippen wirkt. Alles, was du mit einem Eintrag tun kannst, hängt an dieser Zeile.""";

  /// ```dart
  /// "Tippe auf die mittlere Zeile, um sie abzuhaken. Noch einmal tippen holt sie zurück."
  /// ```
  String get itemsStep1 =>
      """Tippe auf die mittlere Zeile, um sie abzuhaken. Noch einmal tippen holt sie zurück.""";

  /// ```dart
  /// "Um die Zeile herum läuft ein Ring ab, solange die Änderung noch zurückzunehmen ist. Tippst du in diesem Fenster erneut, wird gar nichts geschrieben."
  /// ```
  String get itemsStep2 =>
      """Um die Zeile herum läuft ein Ring ab, solange die Änderung noch zurückzunehmen ist. Tippst du in diesem Fenster erneut, wird gar nichts geschrieben.""";

  /// ```dart
  /// "Halte eine Zeile gedrückt, um sie zu öffnen. Menge, Preis, Kategorie und Notizen stehen dort, dazu eine Schaltfläche, die den Eintrag auf diesem Telefon öffnet."
  /// ```
  String get itemsStep3 =>
      """Halte eine Zeile gedrückt, um sie zu öffnen. Menge, Preis, Kategorie und Notizen stehen dort, dazu eine Schaltfläche, die den Eintrag auf diesem Telefon öffnet.""";

  /// ```dart
  /// "Tippst du auf eine Zeile, die nicht in der Mitte ist, rückt sie einfach dorthin. Erst das nächste Tippen wirkt, ein Danebengreifen kostet also nur ein Stück Scrollen."
  /// ```
  String get itemsNote =>
      """Tippst du auf eine Zeile, die nicht in der Mitte ist, rückt sie einfach dorthin. Erst das nächste Tippen wirkt, ein Danebengreifen kostet also nur ein Stück Scrollen.""";

  /// ```dart
  /// "Zurechtfinden"
  /// ```
  String get pagesTitle => """Zurechtfinden""";

  /// ```dart
  /// "Zwischen Seiten wischen, wieder hinauswischen"
  /// ```
  String get pagesSubtitle =>
      """Zwischen Seiten wischen, wieder hinauswischen""";

  /// ```dart
  /// "Die Uhren-App ist eine Reihe bildschirmfüllender Seiten unter einer Titelzeile. Es gibt kein Menü zu öffnen."
  /// ```
  String get pagesBody =>
      """Die Uhren-App ist eine Reihe bildschirmfüllender Seiten unter einer Titelzeile. Es gibt kein Menü zu öffnen.""";

  /// ```dart
  /// "Wische seitwärts, um zwischen deiner Liste, der Fotowand, der Notizwand und der Kontoseite zu wechseln."
  /// ```
  String get pagesStep1 =>
      """Wische seitwärts, um zwischen deiner Liste, der Fotowand, der Notizwand und der Kontoseite zu wechseln.""";

  /// ```dart
  /// "Die Balken unter dem Titel zeigen, wie viele Seiten es gibt und auf welcher du bist."
  /// ```
  String get pagesStep2 =>
      """Die Balken unter dem Titel zeigen, wie viele Seiten es gibt und auf welcher du bist.""";

  /// ```dart
  /// "Wische vom Bildschirmrand herein, um alles wieder zu verlassen, was du geöffnet hast."
  /// ```
  String get pagesStep3 =>
      """Wische vom Bildschirmrand herein, um alles wieder zu verlassen, was du geöffnet hast.""";

  /// ```dart
  /// "Der Titel nennt immer die Seite, auf der du bist, und die Zeile darunter die Gruppe, zu der die mittlere Zeile gehört."
  /// ```
  String get pagesNote =>
      """Der Titel nennt immer die Seite, auf der du bist, und die Zeile darunter die Gruppe, zu der die mittlere Zeile gehört.""";

  /// ```dart
  /// "Liste wechseln"
  /// ```
  String get listsTitle => """Liste wechseln""";

  /// ```dart
  /// "Tippe oben auf den Titel"
  /// ```
  String get listsSubtitle => """Tippe oben auf den Titel""";

  /// ```dart
  /// "Der Name oben auf dem Bildschirm ist eine Schaltfläche. Ein Tippen darauf öffnet die zwei Dinge, für die man eine Liste verlässt."
  /// ```
  String get listsBody =>
      """Der Name oben auf dem Bildschirm ist eine Schaltfläche. Ein Tippen darauf öffnet die zwei Dinge, für die man eine Liste verlässt.""";

  /// ```dart
  /// "Tippe oben auf dem Bildschirm auf den Listennamen."
  /// ```
  String get listsStep1 =>
      """Tippe oben auf dem Bildschirm auf den Listennamen.""";

  /// ```dart
  /// "Darunter klappen zwei Schaltflächen auf, „Einkaufen starten“ und „Liste wechseln“."
  /// ```
  String get listsStep2 =>
      """Darunter klappen zwei Schaltflächen auf, „Einkaufen starten“ und „Liste wechseln“.""";

  /// ```dart
  /// "Tippe auf „Liste wechseln“ und wähle eine andere, oder „Alle Listen“, um alles auf einmal zu sehen."
  /// ```
  String get listsStep3 =>
      """Tippe auf „Liste wechseln“ und wähle eine andere, oder „Alle Listen“, um alles auf einmal zu sehen.""";

  /// ```dart
  /// "Die Schaltflächen klappen nach ein paar Sekunden von selbst wieder zu, versehentliches Tippen auf den Titel kostet also nichts."
  /// ```
  String get listsNote =>
      """Die Schaltflächen klappen nach ein paar Sekunden von selbst wieder zu, versehentliches Tippen auf den Titel kostet also nichts.""";

  /// ```dart
  /// "Einen Einkauf gehen"
  /// ```
  String get shoppingTitle => """Einen Einkauf gehen""";

  /// ```dart
  /// "Die Läden ablaufen, das Telefon in der Tasche"
  /// ```
  String get shoppingSubtitle =>
      """Die Läden ablaufen, das Telefon in der Tasche""";

  /// ```dart
  /// "Ein Einkauf macht aus der Uhr eine Einkaufsbegleitung. Die Seiten werden zu denen, die du im Gang brauchst, und der Haushalt kann mitverfolgen."
  /// ```
  String get shoppingBody =>
      """Ein Einkauf macht aus der Uhr eine Einkaufsbegleitung. Die Seiten werden zu denen, die du im Gang brauchst, und der Haushalt kann mitverfolgen.""";

  /// ```dart
  /// "Tippe auf den Titel, dann auf „Einkaufen starten“. Wähle die Listen, die Läden und ob Mitbewohner den Einkauf sehen."
  /// ```
  String get shoppingStep1 =>
      """Tippe auf den Titel, dann auf „Einkaufen starten“. Wähle die Listen, die Läden und ob Mitbewohner den Einkauf sehen.""";

  /// ```dart
  /// "Die Seiten werden zum Einkauf selbst, je eine für den Stand, die Liste, das Gekaufte und das Übersprungene."
  /// ```
  String get shoppingStep2 =>
      """Die Seiten werden zum Einkauf selbst, je eine für den Stand, die Liste, das Gekaufte und das Übersprungene.""";

  /// ```dart
  /// "Hake unterwegs ab. Übersprungenes landet auf einer eigenen Seite und kommt mit einem Tippen zurück auf die Liste."
  /// ```
  String get shoppingStep3 =>
      """Hake unterwegs ab. Übersprungenes landet auf einer eigenen Seite und kommt mit einem Tippen zurück auf die Liste.""";

  /// ```dart
  /// "Beim Verlassen eines Ladens fragt die Uhr, was die Kasse berechnet hat, und schickt dich weiter zum nächsten."
  /// ```
  String get shoppingStep4 =>
      """Beim Verlassen eines Ladens fragt die Uhr, was die Kasse berechnet hat, und schickt dich weiter zum nächsten.""";

  /// ```dart
  /// "Nach dem letzten Laden zeigt „Einkauf abschließen“ die Summe, bevor irgendetwas geschlossen wird."
  /// ```
  String get shoppingStep5 =>
      """Nach dem letzten Laden zeigt „Einkauf abschließen“ die Summe, bevor irgendetwas geschlossen wird.""";

  /// ```dart
  /// "Ein Tippen auf einen Laden auf der Standseite bringt den Einkauf direkt dorthin, rückwärts wie vorwärts, ein Umweg ist also eine Korrektur und kein Neuanfang."
  /// ```
  String get shoppingNote =>
      """Ein Tippen auf einen Laden auf der Standseite bringt den Einkauf direkt dorthin, rückwärts wie vorwärts, ein Umweg ist also eine Korrektur und kein Neuanfang.""";

  /// ```dart
  /// "Die Krone drehen"
  /// ```
  String get crownTitle => """Die Krone drehen""";

  /// ```dart
  /// "Die Liste scrollen oder die Seiten wechseln"
  /// ```
  String get crownSubtitle => """Die Liste scrollen oder die Seiten wechseln""";

  /// ```dart
  /// "Ein Dreh an der Krone oder der drehbaren Lünette scrollt die Liste vor dir und hält deinen Finger von dem fern, was du gerade liest."
  /// ```
  String get crownBody =>
      """Ein Dreh an der Krone oder der drehbaren Lünette scrollt die Liste vor dir und hält deinen Finger von dem fern, was du gerade liest.""";

  /// ```dart
  /// "Dreh die Krone, um die Liste Zeile für Zeile durchzugehen. Die Zeile, auf der sie landet, ist die, auf die ein Tippen wirkt."
  /// ```
  String get crownStep1 =>
      """Dreh die Krone, um die Liste Zeile für Zeile durchzugehen. Die Zeile, auf der sie landet, ist die, auf die ein Tippen wirkt.""";

  /// ```dart
  /// "Damit ein Dreh stattdessen die Seiten wechselt, öffne auf der Uhr „Konto“, dann „Einstellungen“, dann „Krone“."
  /// ```
  String get crownStep2 =>
      """Damit ein Dreh stattdessen die Seiten wechselt, öffne auf der Uhr „Konto“, dann „Einstellungen“, dann „Krone“.""";

  /// ```dart
  /// "Ein Dreh tut immer nur eines. Gibst du die Krone den Seiten, werden Listen nur noch mit dem Finger gescrollt."
  /// ```
  String get crownNote =>
      """Ein Dreh tut immer nur eines. Gibst du die Krone den Seiten, werden Listen nur noch mit dem Finger gescrollt.""";

  /// ```dart
  /// "Sie läuft ohne Empfang"
  /// ```
  String get offlineTitle => """Sie läuft ohne Empfang""";

  /// ```dart
  /// "Auch im kalten Gang weiter abhaken"
  /// ```
  String get offlineSubtitle => """Auch im kalten Gang weiter abhaken""";

  /// ```dart
  /// "Die Uhr hält eine eigene Kopie deines Haushalts, sie öffnet und arbeitet also auch ohne alles in Reichweite. Kein Telefon, kein WLAN, kein Datentarif für die Uhr."
  /// ```
  String get offlineBody =>
      """Die Uhr hält eine eigene Kopie deines Haushalts, sie öffnet und arbeitet also auch ohne alles in Reichweite. Kein Telefon, kein WLAN, kein Datentarif für die Uhr.""";

  /// ```dart
  /// "Ein kleiner Punkt oben auf dem Bildschirm heißt, dass alles Getane gespeichert ist."
  /// ```
  String get offlineStep1 =>
      """Ein kleiner Punkt oben auf dem Bildschirm heißt, dass alles Getane gespeichert ist.""";

  /// ```dart
  /// "Eine Wolke mit einer Zahl daneben heißt, dass so viele Änderungen auf eine Verbindung warten."
  /// ```
  String get offlineStep2 =>
      """Eine Wolke mit einer Zahl daneben heißt, dass so viele Änderungen auf eine Verbindung warten.""";

  /// ```dart
  /// "Sie gehen von selbst raus, sobald die Uhr wieder in Reichweite ist. Es gibt nichts zu drücken."
  /// ```
  String get offlineStep3 =>
      """Sie gehen von selbst raus, sobald die Uhr wieder in Reichweite ist. Es gibt nichts zu drücken.""";

  /// ```dart
  /// "Eine Liste einen Wisch entfernt"
  /// ```
  String get tileTitle => """Eine Liste einen Wisch entfernt""";

  /// ```dart
  /// "Die Pantry-Kachel hinzufügen"
  /// ```
  String get tileSubtitle => """Die Pantry-Kachel hinzufügen""";

  /// ```dart
  /// "Kacheln sind die Bildschirme neben deinem Zifferblatt. Pantry veröffentlicht eine, die deine Listen nennt, damit eine Liste einen Wisch statt einen App-Start entfernt ist."
  /// ```
  String get tileBody =>
      """Kacheln sind die Bildschirme neben deinem Zifferblatt. Pantry veröffentlicht eine, die deine Listen nennt, damit eine Liste einen Wisch statt einen App-Start entfernt ist.""";

  /// ```dart
  /// "Wische vom Zifferblatt aus seitwärts, bis du bei den Kacheln bist."
  /// ```
  String get tileStep1 =>
      """Wische vom Zifferblatt aus seitwärts, bis du bei den Kacheln bist.""";

  /// ```dart
  /// "Halte gedrückt, tippe auf das Plus und wähle Pantry aus der Liste."
  /// ```
  String get tileStep2 =>
      """Halte gedrückt, tippe auf das Plus und wähle Pantry aus der Liste.""";

  /// ```dart
  /// "Tippe auf der Kachel auf eine Liste, um die App direkt darauf zu öffnen."
  /// ```
  String get tileStep3 =>
      """Tippe auf der Kachel auf eine Liste, um die App direkt darauf zu öffnen.""";
}

class TourMessagesDe extends TourMessages {
  final MessagesDe _parent;
  const TourMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Listen hier wechseln"
  /// ```
  String get switcherTitle => """Listen hier wechseln""";

  /// ```dart
  /// "Tippe auf den Namen der Liste, um zu einer anderen zu wechseln oder eine neue anzulegen."
  /// ```
  String get switcherBody =>
      """Tippe auf den Namen der Liste, um zu einer anderen zu wechseln oder eine neue anzulegen.""";

  /// ```dart
  /// "Einen Eintrag hinzufügen"
  /// ```
  String get composeTitle => """Einen Eintrag hinzufügen""";

  /// ```dart
  /// "Tippe hier ein, was du brauchst, und füge es hinzu. Die Chips darüber legen Kategorie, Menge und mehr fest."
  /// ```
  String get composeBody =>
      """Tippe hier ein, was du brauchst, und füge es hinzu. Die Chips darüber legen Kategorie, Menge und mehr fest.""";

  /// ```dart
  /// "Alles in einem Menü"
  /// ```
  String get menuTitle => """Alles in einem Menü""";

  /// ```dart
  /// "Halte den Eintrag gedrückt, um alles zu sehen, was du damit tun kannst."
  /// ```
  String get menuBodyTouch =>
      """Halte den Eintrag gedrückt, um alles zu sehen, was du damit tun kannst.""";

  /// ```dart
  /// "Klicke den Eintrag mit rechts an, um alles zu sehen, was du damit tun kannst."
  /// ```
  String get menuBodyPointer =>
      """Klicke den Eintrag mit rechts an, um alles zu sehen, was du damit tun kannst.""";

  /// ```dart
  /// "Wischen für schnelle Aktionen"
  /// ```
  String get swipeTitle => """Wischen für schnelle Aktionen""";

  /// ```dart
  /// "Wische den Eintrag nach rechts, um ihn abzuhaken, oder nach links, um ihn zu entfernen oder zu archivieren. Wische ganz durch, um es sofort zu tun."
  /// ```
  String get swipeBody =>
      """Wische den Eintrag nach rechts, um ihn abzuhaken, oder nach links, um ihn zu entfernen oder zu archivieren. Wische ganz durch, um es sofort zu tun.""";

  /// ```dart
  /// "Schnelle Aktionen beim Darüberfahren"
  /// ```
  String get hoverTitle => """Schnelle Aktionen beim Darüberfahren""";

  /// ```dart
  /// "Zeige mit der Maus auf den Eintrag, und seine schnellen Aktionen erscheinen an seiner Ecke."
  /// ```
  String get hoverBody =>
      """Zeige mit der Maus auf den Eintrag, und seine schnellen Aktionen erscheinen an seiner Ecke.""";

  /// ```dart
  /// "Das Menü deiner Liste"
  /// ```
  String get listMenuTitle => """Das Menü deiner Liste""";

  /// ```dart
  /// "Tippe auf ⋮ für Sortierung und Ansicht, Auswahl, die Einstellungen der Liste sowie ihre Kategorien, Geschäfte und Labels."
  /// ```
  String get listMenuBody =>
      """Tippe auf ⋮ für Sortierung und Ansicht, Auswahl, die Einstellungen der Liste sowie ihre Kategorien, Geschäfte und Labels.""";

  /// ```dart
  /// "Zähle, was du hast"
  /// ```
  String get stockStepperTitle => """Zähle, was du hast""";

  /// ```dart
  /// "Tippe auf − oder +, um einzeln zu zählen. Halte − gedrückt, wenn alles weg ist, oder halte + gedrückt, um bis zum Maximum aufzufüllen."
  /// ```
  String get stockStepperBody =>
      """Tippe auf − oder +, um einzeln zu zählen. Halte − gedrückt, wenn alles weg ist, oder halte + gedrückt, um bis zum Maximum aufzufüllen.""";

  /// ```dart
  /// "Menge eintippen"
  /// ```
  String get stockAmountTitle => """Menge eintippen""";

  /// ```dart
  /// "Halte die Menge gedrückt, um sie von Hand einzutippen."
  /// ```
  String get stockAmountBody =>
      """Halte die Menge gedrückt, um sie von Hand einzutippen.""";

  /// ```dart
  /// "Im Wagen?"
  /// ```
  String get tripCheckTitle => """Im Wagen?""";

  /// ```dart
  /// "Wische den Eintrag nach rechts, um ihn abzuhaken."
  /// ```
  String get tripCheckBodyTouch =>
      """Wische den Eintrag nach rechts, um ihn abzuhaken.""";

  /// ```dart
  /// "Ziehe den Eintrag nach rechts, um ihn abzuhaken."
  /// ```
  String get tripCheckBodyPointer =>
      """Ziehe den Eintrag nach rechts, um ihn abzuhaken.""";

  /// ```dart
  /// "Diesmal nicht?"
  /// ```
  String get tripDropTitle => """Diesmal nicht?""";

  /// ```dart
  /// "Wische den Eintrag nach links, um ihn aus diesem Einkauf zu nehmen. Er bleibt auf deiner Liste."
  /// ```
  String get tripDropBodyTouch =>
      """Wische den Eintrag nach links, um ihn aus diesem Einkauf zu nehmen. Er bleibt auf deiner Liste.""";

  /// ```dart
  /// "Ziehe den Eintrag nach links, um ihn aus diesem Einkauf zu nehmen. Er bleibt auf deiner Liste."
  /// ```
  String get tripDropBodyPointer =>
      """Ziehe den Eintrag nach links, um ihn aus diesem Einkauf zu nehmen. Er bleibt auf deiner Liste.""";

  /// ```dart
  /// "Verstanden"
  /// ```
  String get gotIt => """Verstanden""";

  /// ```dart
  /// "Mehr als nur ein Name?"
  /// ```
  String get expandTitle => """Mehr als nur ein Name?""";

  /// ```dart
  /// "Erweitere die Eingabeleiste zum vollen Formular für Menge, Kategorie, Notizen und mehr."
  /// ```
  String get expandBody =>
      """Erweitere die Eingabeleiste zum vollen Formular für Menge, Kategorie, Notizen und mehr.""";

  /// ```dart
  /// "Alles für diese Liste"
  /// ```
  String get gridMenuTitle => """Alles für diese Liste""";

  /// ```dart
  /// "Jede Kachel ist eine Gruppe. Tippe darauf, um zu sehen, was darin ist, oder um es gleich zu tun."
  /// ```
  String get gridMenuBody =>
      """Jede Kachel ist eine Gruppe. Tippe darauf, um zu sehen, was darin ist, oder um es gleich zu tun.""";

  /// ```dart
  /// "Auswählen"
  /// ```
  String get selectionTitle => """Auswählen""";

  /// ```dart
  /// "Tippe auf Einträge, um sie aus- oder abzuwählen. Die Leiste unten wirkt auf alles Ausgewählte."
  /// ```
  String get selectionBodyTouch =>
      """Tippe auf Einträge, um sie aus- oder abzuwählen. Die Leiste unten wirkt auf alles Ausgewählte.""";

  /// ```dart
  /// "Klicke auf Einträge, um sie aus- oder abzuwählen. Die Schaltflächen hier oben wirken auf alles Ausgewählte."
  /// ```
  String get selectionBodyPointer =>
      """Klicke auf Einträge, um sie aus- oder abzuwählen. Die Schaltflächen hier oben wirken auf alles Ausgewählte.""";

  /// ```dart
  /// "Die Suche ist hier unten"
  /// ```
  String get navSearchTitle => """Die Suche ist hier unten""";

  /// ```dart
  /// "Die Suche sitzt unten, in Reichweite deines Daumens. Tippe darauf, um diese Liste zu durchsuchen. Was diese Schaltflächen enthalten, legst du in den Einstellungen fest."
  /// ```
  String get navSearchBody =>
      """Die Suche sitzt unten, in Reichweite deines Daumens. Tippe darauf, um diese Liste zu durchsuchen. Was diese Schaltflächen enthalten, legst du in den Einstellungen fest.""";

  /// ```dart
  /// "Suchen und filtern"
  /// ```
  String get searchFieldTitle => """Suchen und filtern""";

  /// ```dart
  /// "Gib Wörter in beliebiger Reihenfolge ein, mit oder ohne Akzente. Tippe einen Filter wie etikett:dringend oder laden:aldi und drücke die Leertaste, um ihn zum Filter zu machen."
  /// ```
  String get searchFieldBody =>
      """Gib Wörter in beliebiger Reihenfolge ein, mit oder ohne Akzente. Tippe einen Filter wie etikett:dringend oder laden:aldi und drücke die Leertaste, um ihn zum Filter zu machen.""";
}

class ImageActionsMessagesDe extends ImageActionsMessages {
  final MessagesDe _parent;
  const ImageActionsMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Herunterladen"
  /// ```
  String get download => """Herunterladen""";

  /// ```dart
  /// "Teilen"
  /// ```
  String get share => """Teilen""";

  /// ```dart
  /// "Bild wird geladen…"
  /// ```
  String get preparing => """Bild wird geladen…""";

  /// ```dart
  /// "Bild gespeichert"
  /// ```
  String get saved => """Bild gespeichert""";

  /// ```dart
  /// "Bild konnte nicht gespeichert werden"
  /// ```
  String get saveFailed => """Bild konnte nicht gespeichert werden""";

  /// ```dart
  /// "Bild konnte nicht geteilt werden"
  /// ```
  String get shareFailed => """Bild konnte nicht geteilt werden""";
}

class SharingMessagesDe extends SharingMessages {
  final MessagesDe _parent;
  const SharingMessagesDe(this._parent) : super(_parent);

  /// ```dart
  /// "Mit Personen teilen"
  /// ```
  String get action => """Mit Personen teilen""";

  /// ```dart
  /// "Geteilt mit"
  /// ```
  String get title => """Geteilt mit""";

  /// ```dart
  /// "Personen, mit denen du teilst, sehen dies auch dann, wenn sie es sonst nicht könnten. Nur Personen aus diesem Haushalt können hinzugefügt werden."
  /// ```
  String get hint =>
      """Personen, mit denen du teilst, sehen dies auch dann, wenn sie es sonst nicht könnten. Nur Personen aus diesem Haushalt können hinzugefügt werden.""";

  /// ```dart
  /// "Wähle, wer im Haushalt diese Liste sehen kann und ob er sie bearbeiten darf"
  /// ```
  String get listHint =>
      """Wähle, wer im Haushalt diese Liste sehen kann und ob er sie bearbeiten darf""";

  /// ```dart
  /// "Mit niemandem geteilt"
  /// ```
  String get empty => """Mit niemandem geteilt""";

  /// ```dart
  /// "Person hinzufügen"
  /// ```
  String get add => """Person hinzufügen""";

  /// ```dart
  /// "Teilen mit"
  /// ```
  String get addTitle => """Teilen mit""";

  /// ```dart
  /// "Sonst niemand im Haushalt, mit dem du teilen kannst"
  /// ```
  String get noOneToAdd =>
      """Sonst niemand im Haushalt, mit dem du teilen kannst""";

  /// ```dart
  /// "Kann ansehen"
  /// ```
  String get canView => """Kann ansehen""";

  /// ```dart
  /// "Kann bearbeiten"
  /// ```
  String get canEdit => """Kann bearbeiten""";

  /// ```dart
  /// "Nicht mehr mit ${name} teilen"
  /// ```
  String remove(String name) => """Nicht mehr mit ${name} teilen""";

  /// ```dart
  /// "Freigabe aktualisiert"
  /// ```
  String get saved => """Freigabe aktualisiert""";

  /// ```dart
  /// "Konnte nicht laden, mit wem dies geteilt ist"
  /// ```
  String get loadFailed => """Konnte nicht laden, mit wem dies geteilt ist""";

  /// ```dart
  /// "Konnte nicht ändern, mit wem dies geteilt ist"
  /// ```
  String get saveFailed => """Konnte nicht ändern, mit wem dies geteilt ist""";

  /// ```dart
  /// "Du kannst nicht ändern, mit wem dies geteilt ist"
  /// ```
  String get notAllowed =>
      """Du kannst nicht ändern, mit wem dies geteilt ist""";

  /// ```dart
  /// "Du kannst nur mit Personen aus diesem Haushalt teilen"
  /// ```
  String get notMember =>
      """Du kannst nur mit Personen aus diesem Haushalt teilen""";
}

Map<String, String> get messagesDeMap => {
  """common.scopeFilter""": """Anzeigen""",
  """common.scopeEverything""": """Alles""",
  """common.scopeGlobalOnly""": """Nur global""",
  """common.appTitle""": """Pantry""",
  """common.add""": """Hinzufügen""",
  """common.cancel""": """Abbrechen""",
  """common.delete""": """Löschen""",
  """common.save""": """Speichern""",
  """common.retry""": """Erneut versuchen""",
  """common.refresh""": """Aktualisieren""",
  """common.logout""": """Abmelden""",
  """common.loading""": """Laden...""",
  """common.error""": """Fehler""",
  """common.copy""": """Kopieren""",
  """common.copied""": """Kopiert""",
  """common.closeDialog""": """Fertig""",
  """common.dismiss""": """Ausblenden""",
  """common.remove""": """Entfernen""",
  """common.noSearchResults""": """Nichts passt zu deiner Suche.""",
  """common.selectAll""": """Alle auswählen""",
  """common.clearSelection""": """Auswahl aufheben""",
  """common.select""": """Auswählen""",
  """common.search""": """Suchen""",
  """common.clear""": """Leeren""",
  """common.more""": """Mehr""",
  """common.sort""": """Sortieren""",
  """common.permissionDenied""": """Dazu hast du keine Berechtigung""",
  """common.noAccessTitle""": """Kein Zugriff""",
  """common.noAccessBody""":
      """Du hast noch keinen Zugriff auf Inhalte in diesem Haushalt. Eine Administratorin oder ein Administrator kann dir in der Pantry-Web-App Berechtigungen erteilen.""",
  """common.sessionExpiredTitle""": """Anmeldung abgelaufen""",
  """common.sessionExpiredBody""":
      """Der Server akzeptiert deine Anmeldung nicht mehr. Deine Daten sind weiterhin vorhanden, und alle Änderungen warten, bis du dich erneut anmeldest.""",
  """common.signInAgain""": """Erneut anmelden""",
  """common.serverMovedTitle""": """Serveradresse hat sich geändert""",
  """common.serverMovedUnknownBody""":
      """Dein Server leitet Änderungen an eine andere Adresse weiter, daher können sie nicht gespeichert werden. Sie warten hier, bis du dich mit der aktuellen Serveradresse erneut anmeldest.""",
  """common.useNewAddress""": """Neue Adresse verwenden""",
  """login.connectToNextcloud""": """Mit deiner Nextcloud-Instanz verbinden""",
  """login.serverUrl""": """Server-URL""",
  """login.serverUrlHint""": """cloud.example.com""",
  """login.connect""": """Verbinden""",
  """login.waitingForAuth""": """Warte auf Authentifizierung...
Bitte melde dich in deinem Browser an.""",
  """login.couldNotConnect""":
      """Verbindung zum Server fehlgeschlagen. Bitte überprüfe die URL.""",
  """login.loginFailed""":
      """Anmeldung fehlgeschlagen. Bitte versuche es erneut.""",
  """login.seeDetails""": """Details anzeigen""",
  """login.errorDetailsTitle""": """Fehlerdetails""",
  """login.untrustedCertTitle""": """Nicht vertrauenswürdiges Zertifikat""",
  """login.untrustedCertWarning""":
      """Vertraue diesem Zertifikat nur, wenn du den Fingerabdruck wiedererkennst. Einem unerwarteten Zertifikat zu vertrauen kann es einem Angreifer ermöglichen, deinen Datenverkehr mitzulesen.""",
  """login.trustCertificate""": """Zertifikat vertrauen""",
  """login.certFingerprint""": """SHA-256-Fingerabdruck""",
  """login.certSubject""": """Inhaber""",
  """login.certIssuer""": """Aussteller""",
  """login.certValidity""": """Gültig""",
  """login.useAppPassword""": """Stattdessen mit App-Passwort anmelden""",
  """login.useBrowserLogin""": """Stattdessen im Browser anmelden""",
  """login.username""": """Benutzername""",
  """login.appPassword""": """App-Passwort""",
  """login.appPasswordHelp""":
      """Erstelle ein App-Passwort in Nextcloud unter Einstellungen → Sicherheit → Geräte & Sitzungen. Nutze dies, wenn die Browser-Anmeldung nicht startet oder dein Server ein selbstsigniertes Zertifikat verwendet.""",
  """login.appPasswordMissing""":
      """Bitte gib deinen Benutzernamen und dein App-Passwort ein.""",
  """login.signIn""": """Anmelden""",
  """login.couldNotReachServer""":
      """Server nicht erreichbar. Prüfe die Adresse sowie deine Netzwerk- oder VPN-Verbindung.""",
  """login.connectionTimeout""":
      """Der Server hat zu lange nicht geantwortet. Prüfe deine Netzwerk- oder VPN-Verbindung und versuche es erneut.""",
  """login.couldNotSaveSignIn""":
      """Angemeldet, aber dieses Gerät konnte deine Anmeldung nicht speichern. Lösche den Speicher von Pantry in den Geräteeinstellungen und melde dich erneut an.""",
  """login.certProbeFailed""":
      """Das Zertifikat des Servers konnte nicht zur Überprüfung gelesen werden. Die Verbindung ist möglicherweise instabil oder der Server nicht erreichbar.""",
  """home.noHouses""": """Noch keine Häuser.""",
  """home.noHousesBody""":
      """Häuser sind gemeinsame Bereiche für deinen Haushalt. Erstelle dein erstes Haus, um Listen, Fotos und Notizen hinzuzufügen.""",
  """home.createHouse""": """Haus erstellen""",
  """home.houseName""": """Hausname""",
  """home.houseDescription""": """Beschreibung (optional)""",
  """home.createHouseFailed""": """Haus konnte nicht erstellt werden.""",
  """home.failedToLoadHouses""": """Häuser konnten nicht geladen werden.""",
  """home.serverAppMissingTitle""": """Pantry ist nicht installiert""",
  """home.serverAppMissingBody""":
      """Diese App ist ein Client für die Pantry-App auf Nextcloud. Es scheint, dass Pantry noch nicht auf deinem Server installiert ist. Bitte deinen Administrator, es aus dem Nextcloud App Store zu installieren, oder installiere es selbst, wenn du Administratorzugang hast.""",
  """home.openAppStore""": """Nextcloud-Apps öffnen""",
  """home.learnMore""": """Mehr erfahren""",
  """nav.checklists""": """Checklisten""",
  """nav.checklist""": """Checkliste""",
  """nav.lists""": """Listen""",
  """nav.list""": """Liste""",
  """nav.photoBoard""": """Fotowand""",
  """nav.notesWall""": """Notizwand""",
  """widget.chooseListsTitle""": """Listen auswählen""",
  """widget.chooseListsSubtitle""":
      """Wähle, welche Listen dieses Widget zeigt.""",
  """widget.chooseListTitle""": """Liste auswählen""",
  """widget.chooseListSubtitle""":
      """Wähle die Liste, die dieses Widget zeigt.""",
  """widget.noLists""": """Keine Listen verfügbar.""",
  """widget.hideCheckbox""": """Kontrollkästchen ausblenden""",
  """widget.hideCheckboxBody""":
      """Tippe auf einen Eintrag, um ihn abzuhaken. Tippe dort, wo das Kontrollkästchen war, um den Eintrag zu öffnen.""",
  """onboarding.next""": """Weiter""",
  """onboarding.back""": """Zurück""",
  """onboarding.skip""": """Überspringen""",
  """onboarding.done""": """Loslegen""",
  """onboarding.welcomeUpdateTitle""": """Was ist neu""",
  """onboarding.checklistsRedesignTitle""": """Checklisten im neuen Look""",
  """onboarding.checklistsRedesignBody""":
      """Die Checklisten-Seite wurde von Grund auf neu gebaut — übersichtlicheres Layout, schnelleres Hinzufügen und Schnellaktionen für jede Zeile. Die nächsten Seiten zeigen dir, was neu ist.""",
  """onboarding.checklistSelectorTitle""": """Listen oben wechseln""",
  """onboarding.checklistSelectorBody""":
      """Tippe auf den Listennamen oder das Symbol oben, um zwischen Listen zu wechseln oder eine neue zu erstellen.""",
  """onboarding.checklistSelectorHint""": """Tippen zum Wechseln""",
  """onboarding.mockListGroceries""": """Lebensmittel""",
  """onboarding.mockListHardware""": """Baumarkt""",
  """onboarding.mockListWeekend""": """Wochenendtrip""",
  """onboarding.newListLabel""": """Neue Liste""",
  """onboarding.swipeActionsTitle""": """Wischen für schnelle Aktionen""",
  """onboarding.swipeActionsBody""":
      """Wische einen Eintrag nach rechts, um ihn abzuhaken, oder nach links, um ihn zu entfernen oder zu archivieren. Wische ganz durch, um es sofort zu erledigen – mit „Rückgängig“ gleich zur Hand, falls es ein Versehen war.""",
  """onboarding.swipeActionsHint""": """Nach links wischen""",
  """onboarding.swipeActionsHintBack""": """Nach rechts wischen""",
  """onboarding.swipeActionsHintFull""": """Ganz durchwischen""",
  """onboarding.contextMenuTitle""": """Alles in einem Menü""",
  """onboarding.contextMenuBody""":
      """Halte einen Eintrag, eine Liste, eine Notiz oder ein Foto gedrückt, um alles zu sehen, was du damit tun kannst. Mit der Maus geht das per Rechtsklick.""",
  """onboarding.contextMenuHintTouch""": """Gedrückt halten""",
  """onboarding.addItemsTitle""": """Einträge schneller hinzufügen""",
  """onboarding.addItemsBody""":
      """Tippe auf das Feld unten, um einen neuen Eintrag einzugeben, und versieh ihn dann über die Chips darüber mit Kategorie, Menge, Wiederholung oder Foto.""",
  """onboarding.mockComposeListName""": """Lebensmittel""",
  """onboarding.progressHeroTitle""": """Fortschrittskarte ausblenden""",
  """onboarding.progressHeroBody""":
      """Brauchst du den Fortschrittsring oben nicht? Wisch ihn einfach weg.""",
  """onboarding.progressHeroHint""": """Zum Ausblenden wischen""",
  """onboarding.progressHeroDismissTitle""": """Fortschrittskarte ausblenden""",
  """onboarding.progressHeroDismissBody""":
      """Brauchst du den Fortschrittsring oben nicht? Klicke auf das X auf der Karte, um sie auszublenden.""",
  """onboarding.widgetListsTitle""": """Listen für dein Widget auswählen""",
  """onboarding.widgetListsBody""":
      """Füge das Pantry-Widget zu deinem Startbildschirm hinzu, um auf einen Blick zu sehen, wie viele Einträge auf jeder Liste noch offen sind — ohne die App zu öffnen.""",
  """onboarding.widgetListsActionLabel""": """Listen auswählen""",
  """onboarding.widgetListsWidgetTitle""": """Pantry""",
  """onboarding.widgetListsWidgetEmpty""": """Alles erledigt""",
  """onboarding.pinnedNotesTitle""": """Wichtige Notizen oben halten""",
  """onboarding.pinnedNotesBody""":
      """Hefte eine Notiz über ihr Menü an – halte sie gedrückt oder klicke sie mit rechts –, damit sie oben an deiner Notizwand bleibt, über neueren Notizen.""",
  """onboarding.mockPinnedNoteTitle""": """WLAN-Passwort""",
  """onboarding.mockPinnedNoteContent""": """Netzwerk: Zuhause
Passwort: pantry-rocks""",
  """onboarding.mockItemName""": """Tomaten""",
  """onboarding.mockItemQuantity""": """x2""",
  """onboarding.mockItemCategory""": """Gemüse""",
  """onboarding.mockHardwareItemName""": """Glühbirnen""",
  """onboarding.mockBulkItemThird""": """Milch""",
  """onboarding.mockBulkItemFourth""": """Brot""",
  """onboarding.allListsTitle""": """Alles in einer Ansicht""",
  """onboarding.allListsBody""":
      """Öffne die Ansicht Alle Listen über den Listenwechsler, um Einträge aus allen Listen gemeinsam zu sehen. Wenn du dort einen Eintrag hinzufügst, fragt das Formular über den Listen-Chip, in welche Liste er gehören soll.""",
  """onboarding.bulkAddTitle""": """Viele Einträge auf einmal hinzufügen""",
  """onboarding.bulkAddBody""":
      """Aktiviere den Mehrfach-Schalter, und das Eingabefeld wird zu einem mehrzeiligen Feld — jede Zeile wird zu einem eigenen Eintrag. Praktisch, wenn du eine Liste einfügst oder einen ganzen Einkauf auf einmal notierst.""",
  """onboarding.bulkSelectTitle""":
      """Mehrere Einträge auf einmal bearbeiten""",
  """onboarding.bulkSelectBody""":
      """Wähle im Menü eines Eintrags „Auswählen“ – oder „Einträge auswählen“ im Listenmenü –, um mit der Auswahl zu beginnen, und verschiebe, kopiere, kategorisiere oder lösche dann alles Ausgewählte auf einmal.""",
  """onboarding.barcodeScanTitle""":
      """Barcode scannen, um Einträge hinzuzufügen""",
  """onboarding.barcodeScanBody""":
      """Tippe in der Eingabeleiste auf die Scan-Schaltfläche und richte die Kamera auf den Barcode eines Produkts. Pantry sucht Name, Kategorie und Foto heraus und füllt sie für dich aus – oder gib die Nummer von Hand ein. Der erste Scan eines Produkts führt die Suche durch; danach ist es für alle in deinem Haushalt sofort da.""",
  """onboarding.barcodeScanMockName""": """Coca-Cola Zero""",
  """onboarding.barcodeScanMockCategory""": """Getränke""",
  """onboarding.priceTitle""": """Preise zu Artikeln hinzufügen""",
  """onboarding.priceBody""":
      """Geben Sie einem Artikel einen Preis – einen einzelnen Betrag oder eine Spanne – in der Währung Ihrer Wahl. Er erscheint als Chip am Artikel, und Sie können Ihre Liste nach Preis filtern, um im Budget zu bleiben.""",
  """onboarding.priceMockName""": """Olivenöl""",
  """onboarding.shoppingIntroTitle""": """Geschäft für Geschäft einkaufen""",
  """onboarding.shoppingIntroBody""":
      """Starte einen Einkauf über deine Listen, gehe die Geschäfte der Reihe nach ab und hake Artikel unterwegs ab — mit laufender Preissumme.""",
  """onboarding.shoppingMockStoreActive""": """Supermarkt""",
  """onboarding.shoppingMockStoreNext""": """Apotheke""",
  """onboarding.categoryScopeTitle""": """Kategorien pro Liste""",
  """onboarding.categoryScopeBody""":
      """Behalte eine Kategorie auf einer einzigen Liste oder mache sie global, damit sie auf jeder Liste erscheint. Neue Kategorien bleiben global, sofern du keine Liste wählst.""",
  """onboarding.categoryScopeGlobalCaption""": """Erscheint auf allen Listen""",
  """onboarding.categoryScopeScopedCaption""":
      """Erscheint nur auf dieser Liste""",
  """onboarding.customFieldsTitle""": """Eigene Felder""",
  """onboarding.customFieldsBody""":
      """Erfasse die Details, die dir wichtig sind — ein Ablaufdatum, einen Gang, eine Größe. Lege ein Feld einmal für den ganzen Haushalt oder für eine einzelne Liste an, und es erscheint bei jedem Eintrag.""",
  """onboarding.customFieldsMockExpiry""": """Ablauf""",
  """onboarding.customFieldsMockExpiryValue""": """12. Sep.""",
  """onboarding.customFieldsMockAisle""": """Gang""",
  """onboarding.customFieldsMockAisleValue""": """Milchprodukte""",
  """onboarding.customFieldsTypesCaption""":
      """Wähle den Typ, der zu deinen Angaben passt.""",
  """onboarding.watchTitle""": """Pantry am Handgelenk""",
  """onboarding.watchBody""":
      """Es gibt eine Wear-OS-App. Deine Listen, Notizen und die Fotowand auf der Uhr, ganz ohne Empfang — und Einkäufe, die du mit dem Telefon in der Tasche gehen kannst.""",
  """onboarding.joinTripTitle""": """Gemeinsam einkaufen""",
  """onboarding.joinTripBody""":
      """Wenn jemand in deinem Haushalt gerade einkauft, bietet dir ein Banner dessen Einkauf an, statt eines zweiten eigenen. Ihr geht ihn gemeinsam durch — was eine:r von euch abhakt, ist auch für die anderen weg.""",
  """onboarding.joinTripMockHousemate""": """Dana""",
  """onboarding.joinTripHow""":
      """Schon unterwegs? Beim Beitreten wird dein eigener Einkauf zuerst in deinem Verlauf gespeichert. Steigst du aus einem Einkauf aus, dem du beigetreten bist, läuft er für alle anderen weiter.""",
  """onboarding.inventoryTitle""": """Wissen, was im Schrank ist""",
  """onboarding.inventoryBody""":
      """Vorräte halten fest, wie viel du von allem hast und wann es abläuft. Zähl Mengen herunter, während du sie verbrauchst, und Pantry markiert, was knapp wird oder bald abläuft.""",
  """onboarding.inventoryHow""":
      """Gib einem Vorrat in seinen Einstellungen eine Nachkauf-Liste, und alles, was knapp wird oder abläuft, landet von selbst darauf. Hak es im Laden ab, und der Vorrat füllt sich wieder auf.""",
  """onboarding.inventoryMockEggs""": """Eier""",
  """onboarding.inventoryMockMilk""": """Milch""",
  """onboarding.inventoryMockFlour""": """Mehl""",
  """onboarding.templateTitle""": """Vorlagen für das, was du immer kaufst""",
  """onboarding.templateBody""":
      """Leg Artikel, die du immer wieder hinzufügst, in einer Vorlage ab. Häng sie an eine Liste, und beim Tippen dort werden ihre Artikel samt Details vorgeschlagen.""",
  """onboarding.templateMockName""": """Wocheneinkauf""",
  """onboarding.templateMockTyped""": """Mi""",
  """onboarding.templateMockFirst""": """Milch""",
  """onboarding.templateMockSecond""": """Mineralwasser""",
  """onboarding.smartInputTitle""": """Schreib es, wie du es sagst""",
  """onboarding.smartInputBody""":
      """Schreib „2 L Milch“, und Pantry trägt die Menge ein und schlägt eine Kategorie vor – nach dem, was dein Haushalt zuvor für diesen Artikel gewählt hat. Was du selbst eingibst oder auswählst, hat immer Vorrang.""",
  """onboarding.smartInputMockTyped""": """2 L Milch""",
  """onboarding.smartInputMockName""": """Milch""",
  """onboarding.smartInputMockAmount""": """2 L""",
  """onboarding.smartInputMockCategory""": """Milchprodukte""",
  """onboarding.dev.showOnboarding""": """Onboarding anzeigen""",
  """onboarding.dev.pickLastSeenTitle""": """Neuigkeiten ansehen""",
  """onboarding.dev.pickLastSeenBody""":
      """Wähle eine Plattform und die Version: Du siehst die Neuigkeiten und Touren, die jemand beim Update darauf dort bekommt.""",
  """onboarding.dev.neverSeen""": """Noch nie gesehen (neuer Benutzer)""",
  """onboarding.dev.platformAndroid""": """Android""",
  """onboarding.dev.platformIphone""": """iPhone""",
  """onboarding.dev.platformDesktop""": """Desktop""",
  """onboarding.dev.previewNewUser""": """Die ganze Tour""",
  """onboarding.dev.previewNoPages""": """Keine Neuigkeiten""",
  """onboarding.dev.forceAllFeatures""": """Alle Funktionen erzwingen""",
  """onboarding.dev.sendTestNotification""": """Testbenachrichtigung senden""",
  """onboarding.dev.pretendTouch""": """Touch-Bedienung vortäuschen""",
  """notificationsIntro.title""": """Bleib auf dem Laufenden""",
  """notificationsIntro.body""":
      """Pantry kann dich benachrichtigen, wenn Haushaltsmitglieder Einträge zu Listen hinzufügen, Fotos hochladen oder Notizen hinterlassen. Benachrichtigungen werden direkt von deinem Nextcloud-Server abgerufen — nichts geht über Google oder Drittanbieter.""",
  """notificationsIntro.bullet1""":
      """Benachrichtigungen über Haushaltsaktivitäten""",
  """notificationsIntro.bullet2""": """Direkt von deinem Server abgerufen""",
  """notificationsIntro.bullet3""":
      """Funktioniert auch bei geschlossener App""",
  """notificationsIntro.enableButton""": """Benachrichtigungen aktivieren""",
  """notificationsIntro.skipButton""": """Nicht jetzt""",
  """notificationsIntro.permissionDeniedTitle""": """Berechtigung verweigert""",
  """notificationsIntro.permissionDeniedBody""":
      """Du kannst Benachrichtigungen später in den App-Einstellungen aktivieren. Wenn dein Gerät sie blockiert, musst du sie zuerst in den Systemeinstellungen erlauben.""",
  """notificationsIntro.ok""": """OK""",
  """about.title""": """Über""",
  """about.developer""": """Entwickler""",
  """about.documentation""": """Dokumentation""",
  """about.tour""": """Tour starten""",
  """about.tourConfirmBody""":
      """Das bringt dich zurück zu deinen Listen und startet dort die Tour. Die anderen Tipps, etwa für Vorräte und Einkäufe, erscheinen wieder, sobald du darauf stößt.""",
  """about.tourConfirmStart""": """Tour starten""",
  """about.whatsNew""": """Was ist neu""",
  """about.repository""": """Quellcode""",
  """about.nextcloudApp""": """Nextcloud-App""",
  """about.privacyPolicy""": """Datenschutzerklärung""",
  """about.feedback""": """Feedback & Probleme""",
  """about.serverVersion""": """Nextcloud-Server""",
  """about.pantryServerVersion""": """Pantry auf Server""",
  """about.versionUnknown""": """Unbekannt""",
  """about.buyMeACoffee""": """Spendier mir einen Kaffee""",
  """settings.title""": """App-Einstellungen""",
  """settings.searchHint""": """Einstellungen durchsuchen""",
  """settings.searchEmpty""": """Keine Einstellung passt zu deiner Suche.""",
  """settings.generalSection""": """Allgemein""",
  """settings.generalSectionBody""": """Sprache, Design und Farben""",
  """settings.interfaceSection""": """Oberfläche""",
  """settings.interfaceSectionBody""":
      """Navigation, Listen, Notizen und Fotos""",
  """settings.houseSection""": """Haushalt""",
  """settings.houseSectionBody""":
      """Name, Zeiten, Papierkorb, Kategorien, Geschäfte und mehr""",
  """settings.houseCategories""": """Kategorien""",
  """settings.houseCategoriesBody""":
      """Einträge gruppieren und die Einkaufsreihenfolge festlegen""",
  """settings.houseLabels""": """Etiketten""",
  """settings.houseLabelsBody""": """Einträge listenübergreifend markieren""",
  """settings.houseCustomFields""": """Benutzerdefinierte Felder""",
  """settings.houseCustomFieldsBody""": """Zusätzliche Angaben zu Einträgen""",
  """settings.houseStores""": """Geschäfte""",
  """settings.houseStoresBody""": """Wo du einkaufst und was du dort kaufst""",
  """settings.houseReminders""": """Einkaufserinnerungen""",
  """settings.houseRemindersBody""":
      """Woran du beim Start eines Einkaufs denken willst""",
  """settings.houseGeneral""": """Allgemein""",
  """settings.houseAdminOnly""":
      """Nur die Admins des Hauses können das ändern.""",
  """settings.houseDescriptionTitle""": """Beschreibung""",
  """settings.houseNoDescription""": """Keine Beschreibung""",
  """settings.houseTimes""": """Zeiten""",
  """settings.houseTimezone""": """Zeitzone""",
  """settings.houseTimezoneBody""":
      """Die Zeiten zum Wiedereröffnen und Erinnern sowie der Tagesbeginn richten sich nach dieser Zeitzone.""",
  """settings.houseTimezoneSearch""": """Zeitzonen durchsuchen""",
  """settings.houseRecurrenceTime""": """Wiederkehrende Einträge öffnen""",
  """settings.houseRecurrenceTimeBody""":
      """Wiederkehrende Einträge werden um diese Zeit wieder fällig, in der Zeitzone des Hauses.""",
  """settings.houseRecurrenceTimeBodyServer""":
      """Wiederkehrende Einträge werden um diese Zeit wieder fällig, in der Zeitzone des Servers.""",
  """settings.houseFieldReminderTime""": """Datumserinnerungen""",
  """settings.houseFieldReminderTimeBody""":
      """Erinnerungen für Datumsfelder werden um diese Zeit verschickt, in der Zeitzone des Hauses.""",
  """settings.houseFieldReminderTimeBodyServer""":
      """Erinnerungen für Datumsfelder werden um diese Zeit verschickt, in der Zeitzone des Servers.""",
  """settings.houseTrash""": """Papierkorb""",
  """settings.houseTrashRetention""": """Im Papierkorb behalten""",
  """settings.houseTrashRetentionBody""":
      """Wie lange gelöschte Listen, Einträge, Notizen und Fotos im Papierkorb bleiben, bevor sie endgültig weg sind.""",
  """settings.houseTrashRetentionForever""": """Bis zum Entfernen""",
  """settings.houseTrashRetentionLabel""": """Tage""",
  """settings.houseTrashRetentionHint""":
      """Bei 0 bleiben sie, bis du sie entfernst.""",
  """settings.houseTrashRetentionInvalid""":
      """Gib eine ganze Zahl von 0 bis 3650 ein.""",
  """settings.houseSaveFailed""":
      """Die Hauseinstellungen konnten nicht gespeichert werden.""",
  """settings.interfaceNavigationSection""": """Navigation""",
  """settings.interfaceListsSection""": """Listen""",
  """settings.interfaceItemActionsSection""": """Eintragsaktionen""",
  """settings.interfaceAddingSection""": """Einträge hinzufügen""",
  """settings.interfaceNotesSection""": """Notizen""",
  """settings.interfacePhotosSection""": """Fotos""",
  """settings.interfaceNavigationPage""": """Navigation & Menüs""",
  """settings.interfaceNavigationPageBody""":
      """Reihenfolge der Tabs, untere Schaltflächen und Menüstil""",
  """settings.interfaceListsPageBody""":
      """Eintragszeilen, Tippen, Wischen und Hinzufügen""",
  """settings.interfaceNotesPageBody""":
      """Reihenfolge, Tippen und langes Drücken""",
  """settings.interfacePhotosPageBody""": """Tippen und langes Drücken""",
  """settings.interfaceDevicePage""": """Gerät""",
  """settings.interfaceDevicePageBody""": """Bildschirm eingeschaltet lassen""",
  """settings.interfaceDisplaySection""": """Darstellung""",
  """settings.noteTapAction""": """Tippen auf eine Notiz""",
  """settings.noteTapActionBody""":
      """Was passiert, wenn du eine Notiz antippst.""",
  """settings.noteLongPressAction""": """Langes Drücken auf eine Notiz""",
  """settings.noteLongPressActionBody""":
      """Was passiert, wenn du eine Notiz lange drückst, ohne sie zu ziehen.""",
  """settings.photoTapAction""": """Tippen auf ein Foto""",
  """settings.photoTapActionBody""":
      """Was passiert, wenn du ein Foto antippst.""",
  """settings.photoLongPressAction""": """Langes Drücken auf ein Foto""",
  """settings.photoLongPressActionBody""":
      """Was passiert, wenn du ein Foto lange drückst, ohne es zu ziehen.""",
  """settings.gestureActionNames.open""": """Öffnen""",
  """settings.gestureActionNames.edit""": """Bearbeiten""",
  """settings.gestureActionNames.menu""": """Aktionen anzeigen""",
  """settings.gestureActionNames.select""": """Auswählen""",
  """settings.gestureActionNames.none""": """Nichts""",
  """settings.mainButton""": """Haupttaste""",
  """settings.mainButtonBody""": """Die große Taste unten am Bildschirm.""",
  """settings.sideButton""": """Seitentaste""",
  """settings.sideButtonBody""":
      """Die kleine Taste darüber, gut mit dem Daumen erreichbar.""",
  """settings.navButtonNames.search""": """Suchen""",
  """settings.navButtonNames.none""": """Nichts""",
  """settings.navButtonNames.addNote""": """Neue Notiz""",
  """settings.navButtonNames.addPhoto""": """Foto hinzufügen""",
  """settings.interfaceBarcodeSection""": """Barcode-Scan""",
  """settings.interfaceFiltersSection""": """Filter""",
  """settings.listFilters""": """Filter merken""",
  """settings.listFiltersBody""":
      """Ob Checklisten und Bestandslisten ihre eigenen Filter behalten.""",
  """settings.listFiltersSeparate""":
      """Getrennt für Checklisten und Bestandslisten""",
  """settings.listFiltersSeparateHint""":
      """Jede Art von Liste behält die Filter, die du darauf wählst.""",
  """settings.listFiltersShared""": """Für alle Listen gemeinsam""",
  """settings.listFiltersSharedHint""":
      """Ein gewählter Filter gilt für jede Liste.""",
  """settings.defaultItemTapAction""": """Standardaktion beim Tippen""",
  """settings.defaultItemTapActionBody""":
      """Was passiert, wenn du eine Eintragszeile antippst.""",
  """settings.itemTapActionNames.done""": """Als erledigt markieren""",
  """settings.itemTapActionNames.view""": """Anzeigen""",
  """settings.itemTapActionNames.edit""": """Bearbeiten""",
  """settings.itemTapActionNames.none""": """Keine""",
  """settings.defaultItemLongPressAction""":
      """Standardaktion beim langen Drücken""",
  """settings.defaultItemLongPressActionBody""":
      """Was passiert, wenn du eine Eintragszeile lange gedrückt hältst.""",
  """settings.itemLongPressActionHints.menu""":
      """Öffnet die Aktionen des Eintrags. Halten und ziehen zum Umsortieren.""",
  """settings.itemLongPressActionHints.multiselect""":
      """Startet die Auswahl von Einträgen. Halten und ziehen zum Umsortieren.""",
  """settings.itemLongPressActionNames.menu""":
      """Aktionen anzeigen/Neu anordnen""",
  """settings.itemLongPressActionNames.multiselect""":
      """Mehrfachauswahl/Neu anordnen""",
  """settings.itemLongPressActionNames.done""": """Als erledigt markieren""",
  """settings.itemLongPressActionNames.view""": """Anzeigen""",
  """settings.itemLongPressActionNames.edit""": """Bearbeiten""",
  """settings.itemLongPressActionNames.none""": """Keine""",
  """settings.checkboxPosition""": """Position des Kontrollkästchens""",
  """settings.checkboxPositionBody""":
      """Auf welcher Seite der Zeile das Kontrollkästchen erscheint.""",
  """settings.checkboxPositionNames.start""": """Anfang""",
  """settings.checkboxPositionNames.end""": """Ende""",
  """settings.composeBarPosition""": """Position der Eingabeleiste""",
  """settings.composeBarPositionBody""":
      """An welcher Kante der Liste die Leiste zum Hinzufügen von Einträgen sitzt.""",
  """settings.composeBarPositionNames.bottom""": """Unten""",
  """settings.composeBarPositionNames.top""": """Oben""",
  """settings.itemView""": """Ansicht der Einträge""",
  """settings.itemViewBody""":
      """Einträge als Zeilen oder als Raster aus Karten anzeigen.""",
  """settings.itemViewNames.list""": """Liste""",
  """settings.itemViewNames.cards""": """Karten""",
  """settings.density""": """Listendichte""",
  """settings.densityBody""":
      """Wie viel Platz jeder Eintrag in deinen Listen einnimmt.""",
  """settings.densityHints.normal""":
      """Großzügige Zeilen, leicht anzutippen.""",
  """settings.densityHints.dense""":
      """Engere Zeilen, damit mehr auf den Bildschirm passen.""",
  """settings.densityHints.compact""":
      """Die meisten Zeilen auf dem Bildschirm, mit kleineren Tippflächen.""",
  """settings.densityNames.normal""": """Normal""",
  """settings.densityNames.dense""": """Kompakt""",
  """settings.densityNames.compact""": """Sehr kompakt""",
  """settings.swipeActions""": """Wischgesten""",
  """settings.swipeActionsBody""":
      """Wische Einträge in eine der beiden Richtungen, um Schnellaktionen anzuzeigen. Wenn aus, wandern die Aktionen in ein Menü an jedem Eintrag.""",
  """settings.swipeChecklistRight""": """Nach rechts wischen (Checkliste)""",
  """settings.swipeChecklistLeft""": """Nach links wischen (Checkliste)""",
  """settings.swipeInventoryRight""": """Nach rechts wischen (Vorrat)""",
  """settings.swipeInventoryLeft""": """Nach links wischen (Vorrat)""",
  """settings.swipeShoppingRight""": """Beim Einkaufen nach rechts wischen""",
  """settings.swipeSideBody""":
      """Ganz durchgewischt wird es sofort ausgeführt.""",
  """settings.swipeActionNames.done""": """Abhaken""",
  """settings.swipeActionNames.renew""": """Erneuern""",
  """settings.swipeActionNames.view""": """Anzeigen""",
  """settings.swipeActionNames.edit""": """Bearbeiten""",
  """settings.swipeActionNames.move""": """Verschieben""",
  """settings.swipeActionNames.copy""": """Kopieren""",
  """settings.swipeActionNames.archive""": """Archivieren""",
  """settings.swipeActionNames.delete""": """Entfernen""",
  """settings.swipeActionNames.none""": """Nichts""",
  """settings.itemActions""": """Eintragsaktionen""",
  """settings.itemActionsBody""":
      """Schnellaktionen anzeigen, wenn du auf einen Eintrag zeigst. Wenn aus, erscheinen die Aktionen über eine Menütaste an jedem Eintrag.""",
  """settings.listMenuStyle""": """Stil des Listenmenüs""",
  """settings.listMenuStyleBody""":
      """Wie das Listenmenü seine Aktionen zeigt: als Karten nach Kategorie oder als eine Liste mit allen Aktionen.""",
  """settings.listMenuStyleHints.grid""":
      """Aktionen nach Zweck in Karten gruppiert.""",
  """settings.listMenuStyleHints.list""":
      """Alle Aktionen in einer scrollbaren Liste.""",
  """settings.listMenuStyleNames.grid""": """Karten""",
  """settings.listMenuStyleNames.list""": """Liste""",
  """settings.truncateItemNames""": """Lange Eintragsnamen kürzen""",
  """settings.truncateItemNamesBody""":
      """Jeden Eintragsnamen einzeilig halten und mit Auslassungspunkten kürzen. Wenn aus, werden lange Namen auf mehrere Zeilen umgebrochen.""",
  """settings.notesCheckedToBottom""":
      """Erledigte Einträge nach unten verschieben""",
  """settings.notesCheckedToBottomBody""":
      """Wenn du einen Checklisteneintrag in einer Notiz abhakst, wird er unter die offenen Einträge verschoben. Beim Zurücksetzen wandert er wieder nach oben.""",
  """settings.keepScreenOnWhileShopping""":
      """Bildschirm beim Einkaufen anlassen""",
  """settings.keepScreenOnWhileShoppingBody""":
      """Der Bildschirm schaltet sich während eines Einkaufs nicht von selbst aus. Mit der Ein-/Aus-Taste kannst du ihn weiterhin ausschalten.""",
  """settings.itemDescription""": """Beschreibung bei Einträgen""",
  """settings.itemDescriptionBody""":
      """Wo die Beschreibung eines Eintrags in seiner Zeile erscheint. Eine zu lange Beschreibung endet in beiden Fällen mit Auslassungspunkten.""",
  """settings.itemDescriptionHints.off""":
      """Ein kleines Symbol zeigt, dass ein Eintrag eine Beschreibung hat. Öffne den Eintrag, um sie zu lesen.""",
  """settings.itemDescriptionHints.line""":
      """Die Beschreibung steht unter dem Namen des Eintrags.""",
  """settings.itemDescriptionHints.chip""":
      """Die Beschreibung steht im Notiz-Chip bei den Details des Eintrags.""",
  """settings.itemDescriptionNames.off""": """Nur Notizsymbol""",
  """settings.itemDescriptionNames.line""": """In einer eigenen Zeile""",
  """settings.itemDescriptionNames.chip""": """Im Notiz-Chip""",
  """settings.reuseExistingItems""":
      """Vorhandene Einträge beim Hinzufügen wiederverwenden""",
  """settings.reuseExistingItemsBody""":
      """Wenn du einen Eintrag hinzufügst, der bereits in der Liste vorhanden ist, wird dieser Eintrag wiederverwendet.""",
  """settings.reuseExistingItemsHints.ask""":
      """Fragt, ob der vorhandene Eintrag verwendet oder ein neuer hinzugefügt werden soll.""",
  """settings.reuseExistingItemsHints.reuse""":
      """Verwendet den vorhandenen Eintrag ohne Nachfrage.""",
  """settings.reuseExistingItemsHints.never""":
      """Fügt immer einen neuen Eintrag hinzu.""",
  """settings.reuseExistingItemsNames.ask""": """Immer fragen""",
  """settings.reuseExistingItemsNames.reuse""": """Immer wiederverwenden""",
  """settings.reuseExistingItemsNames.never""": """Nie wiederverwenden""",
  """settings.suggestArchivedItems""": """Archivierte Einträge vorschlagen""",
  """settings.suggestArchivedItemsBody""":
      """Beim Hinzufügen eines Eintrags auch archivierte Einträge für Wiederverwendungsvorschläge durchsuchen. Das Wiederverwenden eines archivierten Eintrags hebt die Archivierung auf.""",
  """settings.smartItemInput""": """Intelligente Eingabe""",
  """settings.smartItemInputBody""":
      """Mengen wie „2 L Milch“ beim Tippen erkennen und die zuvor verwendete Kategorie und Menge vorschlagen.""",
  """settings.barcodeFillName""": """Namen ausfüllen""",
  """settings.barcodeFillNameBody""":
      """Den Produktnamen eines gescannten Barcodes als Namen des Eintrags verwenden.""",
  """settings.barcodeFillCategory""": """Kategorie ausfüllen""",
  """settings.barcodeFillCategoryBody""":
      """Die am besten passende Kategorie für ein gescanntes Produkt auswählen.""",
  """settings.barcodeFillImage""": """Bild ausfüllen""",
  """settings.barcodeFillImageBody""":
      """Das Produktfoto eines gescannten Barcodes an den Eintrag anhängen.""",
  """settings.navOrderTitle""": """Navigationsreihenfolge""",
  """settings.navOrderSubtitle""":
      """Reihenfolge der Navigationsleiste anpassen. Der erste Eintrag wird beim Start geöffnet.""",
  """settings.navOrderBody""":
      """Zum Neuanordnen ziehen. Der erste sichtbare Bereich wird beim Start der App geöffnet. Schalte nicht genutzte Bereiche aus, um ihren Tab auszublenden – mindestens einer muss aktiviert bleiben.""",
  """settings.navOrderDefaultHint""": """Öffnet sich beim Start""",
  """settings.navOrderReset""": """Zurücksetzen""",
  """settings.visibleChipsTitle""": """Artikeldetails""",
  """settings.visibleChipsSubtitle""":
      """Wählen Sie, welche Details bei jedem Artikel angezeigt werden.""",
  """settings.visibleChipsBody""":
      """Deaktivieren Sie alle Details, die nicht als Chip in den Artikelzeilen erscheinen sollen.""",
  """settings.visibleChipsReset""": """Zurücksetzen""",
  """settings.chipNames.category""": """Kategorie""",
  """settings.chipNames.store""": """Geschäft""",
  """settings.chipNames.label""": """Etikett""",
  """settings.chipNames.quantity""": """Menge""",
  """settings.chipNames.price""": """Preis""",
  """settings.chipNames.note""": """Beschreibung""",
  """settings.chipNames.oneTime""": """Einmalig""",
  """settings.chipNames.recurring""": """Wiederkehrend""",
  """settings.chipNames.list""": """Liste""",
  """settings.language""": """Sprache""",
  """settings.systemLanguage""": """Systemstandard""",
  """settings.theme""": """Design""",
  """settings.themeNames.system""": """Systemstandard""",
  """settings.themeNames.light""": """Hell""",
  """settings.themeNames.dark""": """Dunkel""",
  """settings.useServerThemeColor""": """Nextcloud-Designfarbe verwenden""",
  """settings.useServerThemeColorBody""":
      """Färbt die App mit der Designfarbe deines Nextcloud-Benutzers. Ausschalten, um die eigenen Farben der App zu verwenden.""",
  """settings.syncLastHouse""": """Geöffnetes Haus synchronisieren""",
  """settings.syncLastHouseBody""":
      """Öffnet das Haus, das du zuletzt auf einem beliebigen Gerät genutzt hast, und lässt die Web-App und deine anderen Geräte diesem hier folgen. Ausschalten, um hier ein eigenes Haus zu behalten.""",
  """settings.notificationsSection""": """Benachrichtigungen""",
  """settings.notificationsSectionBody""":
      """Hinweise und wie oft nach Aktivität gesucht wird""",
  """settings.enableNotifications""": """Benachrichtigungen aktivieren""",
  """settings.enableNotificationsBody""":
      """Zeige Benachrichtigungen, wenn Haushaltsmitglieder Inhalte hinzufugen oder aktualisieren.""",
  """settings.pollInterval""": """Auf neue Aktivität prüfen""",
  """settings.pollInterval15m""": """Alle 15 Minuten""",
  """settings.pollInterval30m""": """Alle 30 Minuten""",
  """settings.pollInterval1h""": """Stündlich""",
  """settings.pollInterval2h""": """Alle 2 Stunden""",
  """settings.pollInterval6h""": """Alle 6 Stunden""",
  """settings.permissionDenied""":
      """Benachrichtigungsberechtigung wurde verweigert. Aktiviere sie in den Systemeinstellungen.""",
  """settings.delivery""": """Zustellung""",
  """settings.deliveryPolling""": """Regelmäßige Abfrage""",
  """settings.deliveryUnifiedPush""": """UnifiedPush""",
  """settings.deliveryPollingBody""":
      """Pantry fragt deinen Server regelmäßig nach neuen Aktivitäten ab.""",
  """settings.deliveryNoDistributor""":
      """Kein UnifiedPush-Distributor verfügbar. Pantry fragt regelmäßig ab, bis einer eingerichtet ist.""",
  """settings.deliveryServerUnsupported""":
      """Dein Server unterstützt kein Web Push. Pantry fragt stattdessen regelmäßig ab.""",
  """settings.deliveryFailed""":
      """Push-Benachrichtigungen konnten nicht abonniert werden. Pantry fragt stattdessen regelmäßig ab.""",
  """settings.noDistributorTitle""": """Distributor installieren""",
  """settings.noDistributorBody""":
      """UnifiedPush stellt Benachrichtigungen über eine separate Distributor-App zu, etwa ntfy, NextPush oder Sunup. Installiere eine davon und wähle dann erneut UnifiedPush.""",
  """settings.chooseDistributor""": """Distributor auswählen""",
  """settings.learnMore""": """Mehr erfahren""",
  """settings.serverNoWebPush""":
      """Dein Server unterstützt kein Web Push. Dafür ist Nextcloud 34 oder neuer nötig, mit erlaubtem Web Push unter Verwaltungseinstellungen → Benachrichtigungen.""",
  """settings.deliveryEnabled""":
      """Sofortige Benachrichtigungen sind aktiv.""",
  """settings.pushSetup""": """UnifiedPush einrichten""",
  """settings.pushSetupSubtitle""":
      """Was sofortige Benachrichtigungen brauchen""",
  """settings.pushSetupStep1""":
      """Installiere eine UnifiedPush-Distributor-App, etwa ntfy, NextPush oder Sunup.""",
  """settings.pushSetupStep2""":
      """Dein Server braucht Nextcloud 34 oder neuer, mit Web Push, das eine Administratorin oder ein Administrator unter Verwaltungseinstellungen → Benachrichtigungen erlaubt hat.""",
  """settings.pushSetupStep3""":
      """Wähle unter Zustellung UnifiedPush und dann deinen Distributor.""",
  """settings.pushSetupNote""":
      """Bis dein Server das Abonnement bestätigt, prüft Pantry weiterhin nach Zeitplan.""",
  """settings.refreshSection""": """Automatische Aktualisierung""",
  """settings.refreshSectionBody""":
      """Wie oft jeder Bildschirm den Server auf Änderungen prüft, während du ihn ansiehst. Zum manuellen Aktualisieren kannst du jederzeit nach unten ziehen.""",
  """settings.refreshSectionSubtitle""":
      """Wie oft jeder Bildschirm nach Änderungen sucht""",
  """settings.checklistRefresh""": """Listen""",
  """settings.notesRefresh""": """Notizen""",
  """settings.photosRefresh""": """Fotos""",
  """settings.shoppingRefresh""": """Einkaufsmodus""",
  """settings.refreshOff""": """Aus""",
  """settings.refreshInherit""": """Wie Listen""",
  """settings.refresh15s""": """Alle 15 Sekunden""",
  """settings.refresh30s""": """Alle 30 Sekunden""",
  """settings.refresh1m""": """Jede Minute""",
  """settings.refresh2m""": """Alle 2 Minuten""",
  """settings.refresh5m""": """Alle 5 Minuten""",
  """settings.watchSection""": """Uhr""",
  """settings.watchSubtitle""": """Eine Wear OS Uhr koppeln und anmelden""",
  """settings.diagnostics.title""": """Diagnoseprotokoll""",
  """settings.diagnostics.subtitle""":
      """Ein anonymisiertes Protokoll für Fehlerberichte ansehen und teilen""",
  """settings.diagnostics.body""":
      """Pantry führt auf diesem Gerät ein kurzes Protokoll seiner Anfragen, Synchronisierungen und Fehler. Serveradressen, Benutzernamen, Passwörter und Tokens werden maskiert, und der Inhalt deiner Listen, Einträge und Notizen wird nie aufgezeichnet. Teile es, wenn du ein Problem meldest.""",
  """settings.diagnostics.thisDevice""": """Dieses Gerät""",
  """settings.diagnostics.watch""": """Uhr""",
  """settings.diagnostics.problemsOnly""": """Nur Probleme""",
  """settings.diagnostics.empty""": """Noch nichts protokolliert""",
  """settings.diagnostics.copied""": """Protokoll kopiert""",
  """settings.diagnostics.share""": """Teilen""",
  """settings.diagnostics.shareFailed""":
      """Protokoll konnte nicht geteilt werden""",
  """settings.diagnostics.clearTitle""": """Protokoll löschen?""",
  """settings.diagnostics.clearBody""":
      """Dadurch wird alles gelöscht, was bisher auf diesem Gerät protokolliert wurde.""",
  """settings.diagnostics.watchLoading""": """Uhr wird abgefragt…""",
  """settings.diagnostics.watchUnavailable""":
      """Deine Uhr ist nicht erreichbar. Öffne Pantry auf der Uhr und versuche es erneut.""",
  """notifications.title""": """Benachrichtigungen""",
  """notifications.empty""": """Keine neuen Benachrichtigungen.""",
  """notifications.failedToLoad""":
      """Benachrichtigungen konnten nicht geladen werden.""",
  """notifications.dismissAll""": """Alle verwerfen""",
  """notifications.justNow""": """gerade eben""",
  """notifications.dismissed""": """Benachrichtigung verworfen""",
  """categories.manageTitle""": """Kategorien verwalten""",
  """categories.noCategories""": """Noch keine Kategorien.""",
  """categories.editTitle""": """Kategorie bearbeiten""",
  """categories.addTitle""": """Neue Kategorie""",
  """categories.name""": """Name""",
  """categories.icon""": """Symbol""",
  """categories.color""": """Farbe""",
  """categories.saveFailed""": """Kategorie konnte nicht gespeichert werden.""",
  """categories.deleteFailed""": """Kategorie konnte nicht gelöscht werden.""",
  """categories.deleteConfirm""": """Diese Kategorie löschen?""",
  """categories.deleteConfirmBody""":
      """Einträge in dieser Kategorie werden unkategorisiert. Dies kann nicht rückgängig gemacht werden.""",
  """categories.list""": """Liste""",
  """categories.globalList""": """Alle Listen (global)""",
  """categories.nameTaken""":
      """Eine Kategorie mit diesem Namen gibt es bereits""",
  """categories.sort.nameAZ""": """Name A–Z""",
  """categories.sort.nameZA""": """Name Z–A""",
  """categories.sort.custom""": """Benutzerdefiniert""",
  """categories.storeOrder.title""": """Gangreihenfolge""",
  """categories.storeOrder.hint""":
      """Ordne die Kategorien so an, wie du dieses Geschäft abläufst. Der Einkaufsmodus folgt dieser Reihenfolge, solange du dort bist.""",
  """categories.storeOrder.store""": """Geschäft""",
  """categories.storeOrder.noStores""":
      """Noch keine Geschäfte. Füge eines hinzu, um ihm eine eigene Reihenfolge zu geben.""",
  """categories.storeOrder.dragHandle""": """Zum Umsortieren ziehen""",
  """categories.storeOrder.useSharedOrder""":
      """Gemeinsame Reihenfolge verwenden""",
  """categories.storeOrder.loadFailed""":
      """Reihenfolge für dieses Geschäft konnte nicht geladen werden.""",
  """customFields.manageTitle""": """Benutzerdefinierte Felder""",
  """customFields.empty""":
      """Noch keine benutzerdefinierten Felder. Füge eines hinzu, um Einträgen zusätzliche Informationen anzuhängen.""",
  """customFields.addField""": """Feld hinzufügen""",
  """customFields.addTitle""": """Neues Feld""",
  """customFields.editTitle""": """Feld bearbeiten""",
  """customFields.allLists""": """Alle Listen""",
  """customFields.deleteTitle""": """Feld löschen""",
  """customFields.deleteConfirm""":
      """Dieses Feld löschen? Bereits gesetzte Werte bleiben erhalten, werden aber ausgeblendet.""",
  """customFields.optionDeleteFailed""":
      """Option konnte nicht entfernt werden.""",
  """customFields.types.text""": """Text""",
  """customFields.types.number""": """Zahl""",
  """customFields.types.checkbox""": """Kontrollkästchen""",
  """customFields.types.date""": """Datum""",
  """customFields.types.select""": """Auswahl""",
  """customFields.name""": """Name""",
  """customFields.namePlaceholder""": """z. B. Ablaufdatum, Gang""",
  """customFields.type""": """Typ""",
  """customFields.typeLocked""":
      """Der Typ kann nach dem Erstellen des Felds nicht mehr geändert werden.""",
  """customFields.scope""": """Geltungsbereich""",
  """customFields.hint""": """Hinweistext""",
  """customFields.hintPlaceholder""":
      """Wird als Platzhalter des Werts angezeigt""",
  """customFields.multiline""": """Mehrzeiliges Textfeld""",
  """customFields.options""": """Optionen""",
  """customFields.optionPlaceholder""": """Optionsbezeichnung""",
  """customFields.addOption""": """Option hinzufügen""",
  """customFields.removeOption""": """Option entfernen""",
  """customFields.entryMode""": """Datumseingabe""",
  """customFields.dateAbsolute""": """Absolut""",
  """customFields.dateRelative""": """Relativ""",
  """customFields.defaultOffset""": """Standard-Versatz (Tage)""",
  """customFields.defaultOffsetPlaceholder""": """z. B. 7""",
  """customFields.notifyDefault""": """Standardmäßig erinnern""",
  """customFields.leadTime""": """Erinnern""",
  """customFields.leadOnDay""": """Am selben Tag""",
  """customFields.leadDay1""": """1 Tag vorher""",
  """customFields.leadDay2""": """2 Tage vorher""",
  """customFields.leadDay3""": """3 Tage vorher""",
  """customFields.leadWeek1""": """1 Woche vorher""",
  """customFields.overridePolicy""": """Erinnerungs-Übersteuerung""",
  """customFields.overrideFieldOnly""":
      """Gleiche Erinnerung für jeden Eintrag""",
  """customFields.overrideItem""":
      """Jeder Eintrag legt seine eigene Erinnerung fest""",
  """customFields.stopWhenDone""":
      """Nicht mehr erinnern, sobald der Eintrag erledigt ist""",
  """customFields.defaultValue""": """Standardwert""",
  """customFields.defaultChecked""": """Standardmäßig aktiviert""",
  """customFields.noDefault""": """Kein Standard""",
  """customFields.noValue""": """Kein Wert""",
  """customFields.daysFromToday""": """Tage ab heute""",
  """customFields.reanchor""": """Datum neu verankern""",
  """customFields.remindMe""": """Mich erinnern""",
  """customFields.customReminder""": """Eigene Erinnerung für diesen Eintrag""",
  """customFields.useFieldDefault""": """Feldstandard verwenden""",
  """customFields.done""": """Fertig""",
  """customFields.remapTitle""": """Option in Verwendung""",
  """customFields.remapClear""": """Aus diesen Einträgen entfernen""",
  """stores.manageTitle""": """Geschäfte verwalten""",
  """stores.noStores""": """Noch keine Geschäfte.""",
  """stores.itemStoresTitle""": """Geschäfte""",
  """stores.editTitle""": """Geschäft bearbeiten""",
  """stores.addTitle""": """Neues Geschäft""",
  """stores.name""": """Name""",
  """stores.icon""": """Symbol""",
  """stores.color""": """Farbe""",
  """stores.saveFailed""": """Geschäft konnte nicht gespeichert werden.""",
  """stores.deleteFailed""": """Geschäft konnte nicht gelöscht werden.""",
  """stores.deleteConfirm""": """Dieses Geschäft löschen?""",
  """stores.deleteConfirmBody""":
      """Dieses Geschäft wird von allen Artikeln entfernt. Dies kann nicht rückgängig gemacht werden.""",
  """stores.brand""": """Marke/Kette""",
  """stores.brandHint""": """z. B. Walmart, IKEA""",
  """stores.location""": """Standort""",
  """stores.locationHint""": """z. B. Hauptstraße 12""",
  """stores.openingHours""": """Öffnungszeiten""",
  """stores.aisleOrder""": """Gangreihenfolge""",
  """stores.aisleOrderBody""":
      """Die Reihenfolge, in der du die Gänge dieses Geschäfts abläufst""",
  """stores.addOpeningHours""": """Öffnungszeiten hinzufügen""",
  """stores.openingHoursStart""": """Von""",
  """stores.openingHoursEnd""": """Bis""",
  """stores.openingHoursAdd""": """Hinzufügen""",
  """stores.contact""": """Kontakt""",
  """stores.contactHint""": """z. B. Telefon, Website, soziale Medien""",
  """stores.responsible""": """Verantwortlich""",
  """stores.responsibleHint""": """z. B. Filialleitung""",
  """stores.notes""": """Notizen""",
  """stores.notesHint""": """Alles Weitere, was man sich merken sollte""",
  """stores.noDetails""": """Noch keine Angaben hinzugefügt.""",
  """stores.editAction""": """Bearbeiten""",
  """stores.sort.nameAZ""": """Name A–Z""",
  """stores.sort.nameZA""": """Name Z–A""",
  """stores.sort.custom""": """Benutzerdefiniert""",
  """labels.manageTitle""": """Etiketten verwalten""",
  """labels.noLabels""": """Noch keine Etiketten.""",
  """labels.editTitle""": """Etikett bearbeiten""",
  """labels.addTitle""": """Neues Etikett""",
  """labels.name""": """Name""",
  """labels.icon""": """Symbol""",
  """labels.color""": """Farbe""",
  """labels.saveFailed""": """Etikett konnte nicht gespeichert werden.""",
  """labels.deleteFailed""": """Etikett konnte nicht gelöscht werden.""",
  """labels.deleteConfirm""": """Dieses Etikett löschen?""",
  """labels.deleteConfirmBody""":
      """Dieses Etikett wird von allen Artikeln entfernt. Dies kann nicht rückgängig gemacht werden.""",
  """labels.list""": """Liste""",
  """labels.globalList""": """Alle Listen (global)""",
  """labels.sort.nameAZ""": """Name A–Z""",
  """labels.sort.nameZA""": """Name Z–A""",
  """labels.sort.custom""": """Benutzerdefiniert""",
  """checklists.categories""": """Kategorien""",
  """checklists.noChecklists""": """Noch keine Checklisten.""",
  """checklists.noItems""": """Keine Einträge in dieser Liste.""",
  """checklists.noSearchResults""":
      """Keine Einträge entsprechen Ihrer Suche.""",
  """checklists.searchHint""": """Zum Filtern tippen...""",
  """checklists.search.clear""": """Suche leeren""",
  """checklists.search.options""": """Suchoptionen""",
  """checklists.search.includeArchived""": """Archivierte einbeziehen""",
  """checklists.search.allLists""": """Alle Listen durchsuchen""",
  """checklists.search.allInventories""": """Alle Bestandslisten durchsuchen""",
  """checklists.search.archived""": """Archiviert""",
  """checklists.search.operators.category""": """kat""",
  """checklists.search.operators.label""": """etikett""",
  """checklists.search.operators.store""": """laden""",
  """checklists.search.operators.list""": """liste""",
  """checklists.search.operators.isKeyword""": """ist""",
  """checklists.search.operators.archived""": """archiviert""",
  """checklists.search.operators.yes""": """ja""",
  """checklists.search.operators.no""": """nein""",
  """checklists.barcode.scan""": """Barcode scannen""",
  """checklists.barcode.scanTitle""": """Barcode scannen""",
  """checklists.barcode.scanInstructions""":
      """Richte die Kamera auf einen Produkt-Barcode""",
  """checklists.barcode.torch""": """Blitz umschalten""",
  """checklists.barcode.enterManually""": """Manuell eingeben""",
  """checklists.barcode.manualTitle""": """Barcode eingeben""",
  """checklists.barcode.manualHint""": """Barcode-Nummer""",
  """checklists.barcode.invalidBarcode""":
      """Das sieht nicht nach einem gültigen Barcode aus""",
  """checklists.barcode.notFound""":
      """Für diesen Barcode wurden keine Produktinfos gefunden""",
  """checklists.allCategories""": """Alle""",
  """checklists.allListsChip""": """Alle""",
  """checklists.filterByList""": """Nach Liste filtern""",
  """checklists.filterByCategory""": """Nach Kategorie filtern""",
  """checklists.filters.clear""": """Filter zurücksetzen""",
  """checklists.filters.lists""": """Listen""",
  """checklists.filters.categories""": """Kategorien""",
  """checklists.filters.stores""": """Geschäfte""",
  """checklists.filters.labels""": """Etiketten""",
  """checklists.filters.allLists""": """Alle Listen""",
  """checklists.filters.allCategories""": """Alle Kategorien""",
  """checklists.filters.allStores""": """Alle Geschäfte""",
  """checklists.filters.allLabels""": """Alle Etiketten""",
  """checklists.filters.noCategory""": """Keine Kategorie""",
  """checklists.filters.noStores""": """Keine Geschäfte""",
  """checklists.filters.noLabels""": """Kein Etikett""",
  """checklists.filters.price""": """Preis""",
  """checklists.filters.anyCurrency""": """Beliebige Währung""",
  """checklists.failedToLoad""":
      """Checklisten konnten nicht geladen werden.""",
  """checklists.failedToLoadItems""":
      """Einträge konnten nicht geladen werden.""",
  """checklists.editItem""": """Eintrag bearbeiten""",
  """checklists.removeItem""": """Eintrag entfernen""",
  """checklists.moveItem""": """In Liste verschieben""",
  """checklists.moveFailed""": """Eintrag konnte nicht verschoben werden.""",
  """checklists.copyItem""": """In Liste kopieren""",
  """checklists.copyFailed""": """Eintrag konnte nicht kopiert werden.""",
  """checklists.itemCopied""": """Eintrag kopiert""",
  """checklists.itemMarkedDone""": """Eintrag als erledigt markiert""",
  """checklists.itemRemoved""": """Eintrag entfernt""",
  """checklists.undo""": """Rückgängig""",
  """checklists.selectItems""": """Auswählen""",
  """checklists.tasksSync.menuAction""": """Mit Aufgaben synchronisieren …""",
  """checklists.tasksSync.title""": """Mit Aufgaben synchronisieren""",
  """checklists.tasksSync.hint""":
      """Einträge dieser Liste erscheinen in Nextcloud Aufgaben und in jeder To-do-App, die mit deinem Konto verbunden ist. Nur du siehst sie; andere Mitglieder können das für sich selbst einschalten.""",
  """checklists.tasksSync.taskListGone""":
      """Die Aufgabenliste, in die diese Liste synchronisiert wurde, ist weg oder kann nicht mehr geändert werden. Wähle eine andere.""",
  """checklists.tasksSync.taskList""": """Aufgabenliste""",
  """checklists.tasksSync.newTaskList""": """Neue Aufgabenliste""",
  """checklists.tasksSync.newName""": """Name der neuen Aufgabenliste""",
  """checklists.tasksSync.scope""": """Zu synchronisierende Einträge""",
  """checklists.tasksSync.scopeAll""": """Alle Einträge""",
  """checklists.tasksSync.scopeScheduled""": """Nur geplante Einträge""",
  """checklists.tasksSync.turnOn""": """Einschalten""",
  """checklists.tasksSync.save""": """Speichern""",
  """checklists.tasksSync.cancel""": """Abbrechen""",
  """checklists.tasksSync.turnOff""": """Ausschalten""",
  """checklists.tasksSync.back""": """Zurück""",
  """checklists.tasksSync.offQuestion""":
      """Was soll mit den synchronisierten Aufgaben passieren?""",
  """checklists.tasksSync.removeTasks""":
      """Synchronisierte Aufgaben entfernen""",
  """checklists.tasksSync.keepTasks""": """Als normale Aufgaben behalten""",
  """checklists.tasksSync.removeTasksHint""":
      """Die Aufgaben werden aus Aufgaben entfernt. Eine von Pantry erstellte Aufgabenliste wird ebenfalls entfernt, sobald sie leer ist.""",
  """checklists.tasksSync.keepTasksHint""":
      """Die Aufgaben bleiben als deine eigenen in Aufgaben. Änderungen in Pantry erreichen sie nicht mehr, und Änderungen an ihnen erreichen Pantry nicht mehr.""",
  """checklists.tasksSync.turnedOn""": """Aufgaben-Synchronisierung ist an""",
  """checklists.tasksSync.turnedOff""": """Aufgaben-Synchronisierung ist aus""",
  """checklists.tasksSync.loadFailed""":
      """Deine Aufgabenlisten konnten nicht geladen werden.""",
  """checklists.tasksSync.saveFailed""":
      """Die Aufgaben-Synchronisierung konnte nicht geändert werden.""",
  """checklists.tasksSync.syncToTasks""": """Mit Aufgaben synchronisieren""",
  """checklists.tasksSync.swipeSyncToTasks""": """Zu Aufgaben""",
  """checklists.tasksSync.relinkFailed""":
      """Der Eintrag konnte nicht mit Aufgaben synchronisiert werden.""",
  """checklists.menu.sortAndView""": """Sortierung & Ansicht""",
  """checklists.menu.moreDisplaySettings""":
      """Weitere Anzeigeeinstellungen…""",
  """checklists.menu.manage""": """Verwalten""",
  """checklists.menu.list""": """Liste""",
  """checklists.menu.shopping""": """Einkaufen""",
  """checklists.menu.developer""": """Entwickler""",
  """checklists.batch.moveTitle""": """Einträge verschieben nach""",
  """checklists.batch.copyTitle""": """Einträge kopieren nach""",
  """checklists.batch.categoryTitle""": """Kategorie festlegen""",
  """checklists.batch.storesTitle""": """Geschäfte festlegen""",
  """checklists.batch.labelsTitle""": """Etiketten festlegen""",
  """checklists.batch.clearCategory""": """Keine Kategorie""",
  """checklists.batch.noSharedCategories""":
      """Die ausgewählten Einträge liegen in verschiedenen Listen, die keine gemeinsamen Kategorien haben.""",
  """checklists.batch.noSharedLabels""":
      """Die ausgewählten Einträge liegen in verschiedenen Listen, die keine gemeinsamen Etiketten haben.""",
  """checklists.batch.move""": """Verschieben""",
  """checklists.batch.copy""": """Kopieren""",
  """checklists.batch.category""": """Kategorie""",
  """checklists.batch.stores""": """Geschäfte""",
  """checklists.batch.labels""": """Etiketten""",
  """checklists.batch.delete""": """Löschen""",
  """checklists.batch.archive""": """Archivieren""",
  """checklists.batch.unarchive""": """Dearchivieren""",
  """checklists.batch.deleteConfirmTitle""": """Einträge löschen?""",
  """checklists.batch.failed""":
      """Etwas ist schiefgelaufen. Bitte versuche es erneut.""",
  """checklists.viewTrash""": """Papierkorb anzeigen""",
  """checklists.exitTrash""": """Papierkorb verlassen""",
  """checklists.showAddedBy""": """Anzeigen, wer Einträge hinzugefügt hat""",
  """checklists.showProgressHero""":
      """Fortschrittskarte in dieser Liste anzeigen""",
  """checklists.trashTitle""": """Papierkorb""",
  """checklists.noTrashedItems""": """Der Papierkorb ist leer.""",
  """checklists.emptyTrash""": """Papierkorb leeren""",
  """checklists.emptyTrashConfirm""": """Papierkorb leeren?""",
  """checklists.emptyTrashConfirmBody""":
      """Alle Einträge im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""",
  """checklists.emptyTrashFailed""":
      """Papierkorb konnte nicht geleert werden.""",
  """checklists.restoreItem""": """Wiederherstellen""",
  """checklists.permanentlyDeleteItem""": """Löschen""",
  """checklists.permanentlyDeleteConfirm""":
      """Diesen Eintrag endgültig löschen?""",
  """checklists.permanentlyDeleteConfirmBody""":
      """Dies kann nicht rückgängig gemacht werden.""",
  """checklists.restoreFailed""":
      """Eintrag konnte nicht wiederhergestellt werden.""",
  """checklists.permanentlyDeleteFailed""":
      """Eintrag konnte nicht gelöscht werden.""",
  """checklists.itemRestored""": """Eintrag wiederhergestellt""",
  """checklists.viewArchive""": """Archiv anzeigen""",
  """checklists.exitArchive""": """Archiv verlassen""",
  """checklists.archiveTitle""": """Archiv""",
  """checklists.noCategory""": """Keine Kategorie""",
  """checklists.noStore""": """Kein Geschäft""",
  """checklists.noArchivedItems""": """Das Archiv ist leer.""",
  """checklists.archiveItem""": """Archivieren""",
  """checklists.unarchiveItem""": """Dearchivieren""",
  """checklists.archiveFailed""": """Eintrag konnte nicht archiviert werden.""",
  """checklists.unarchiveFailed""":
      """Eintrag konnte nicht dearchiviert werden.""",
  """checklists.itemArchived""": """Eintrag archiviert""",
  """checklists.itemUnarchived""": """Eintrag dearchiviert""",
  """checklists.failedToLoadArchive""":
      """Archiv konnte nicht geladen werden.""",
  """checklists.viewListsTrash""": """Gelöschte Listen""",
  """checklists.listsTrashTitle""": """Gelöschte Listen""",
  """checklists.failedToLoadTrash""":
      """Papierkorb konnte nicht geladen werden.""",
  """checklists.listTrashEmpty""": """Keine gelöschten Listen.""",
  """checklists.copyLink""": """Link kopieren""",
  """checklists.addToHomeScreen""": """Zum Startbildschirm hinzufügen""",
  """checklists.addToHomeScreenFailed""":
      """Verknüpfung konnte nicht hinzugefügt werden.""",
  """checklists.removeList""": """Liste entfernen""",
  """checklists.editList""": """Liste bearbeiten""",
  """checklists.editListTitle""": """Liste bearbeiten""",
  """checklists.saveListButton""": """Änderungen speichern""",
  """checklists.updateListFailed""":
      """Liste konnte nicht aktualisiert werden.""",
  """checklists.removeListConfirm""": """Liste entfernen?""",
  """checklists.removeListFailed""": """Liste konnte nicht entfernt werden.""",
  """checklists.restoreList""": """Liste wiederherstellen""",
  """checklists.permanentlyDeleteList""": """Endgültig löschen""",
  """checklists.listRemoved""": """Liste entfernt""",
  """checklists.archivedLists""": """Archivierte Checklisten""",
  """checklists.archivedListsTitle""": """Archivierte Checklisten""",
  """checklists.archivedListsEmpty""":
      """Archivierte Checklisten werden hier angezeigt.""",
  """checklists.failedToLoadArchivedLists""":
      """Archivierte Checklisten konnten nicht geladen werden.""",
  """checklists.archiveList""": """Archivieren""",
  """checklists.unarchiveList""": """Aus Archiv holen""",
  """checklists.listArchived""": """Checkliste archiviert""",
  """checklists.archiveListFailed""":
      """Checkliste konnte nicht archiviert werden.""",
  """checklists.unarchiveListFailed""":
      """Checkliste konnte nicht aus dem Archiv geholt werden.""",
  """checklists.duplicateList""": """Duplizieren""",
  """checklists.duplicateListTitle""": """Liste duplizieren""",
  """checklists.duplicateListResetDone""":
      """Alle Einträge als unerledigt markieren""",
  """checklists.duplicateListFailed""":
      """Checkliste konnte nicht dupliziert werden.""",
  """checklists.createList""": """Neue Liste""",
  """checklists.listName""": """Listenname""",
  """checklists.listDescription""": """Beschreibung (optional)""",
  """checklists.listIcon""": """Symbol""",
  """checklists.createListFailed""": """Liste konnte nicht erstellt werden.""",
  """checklists.viewItem.quantity""": """Menge:""",
  """checklists.viewItem.category""": """Kategorie:""",
  """checklists.viewItem.recurrence""": """Wiederholung:""",
  """checklists.viewItem.nextDue""": """Nächstes Fälligkeitsdatum:""",
  """checklists.viewItem.nextDueFromCompletion""":
      """Nächstes Fälligkeitsdatum (ab Erledigung):""",
  """checklists.viewItem.overdue""": """Überfällig""",
  """checklists.viewItem.quantityLabel""": """Menge""",
  """checklists.viewItem.typeLabel""": """Wiederholung""",
  """checklists.viewItem.priceLabel""": """Preis""",
  """checklists.viewItem.barcodeLabel""": """Strichcode""",
  """checklists.viewItem.descriptionLabel""": """Beschreibung""",
  """checklists.viewItem.noDescription""":
      """Keine Beschreibung hinzugefügt.""",
  """checklists.viewItem.relJustNow""": """gerade eben""",
  """checklists.viewItem.relToday""": """heute""",
  """checklists.viewItem.relYesterday""": """gestern""",
  """checklists.itemForm.addTitle""": """Eintrag hinzufügen""",
  """checklists.itemForm.addDetails""": """Details hinzufügen""",
  """checklists.itemForm.editTitle""": """Eintrag bearbeiten""",
  """checklists.itemForm.name""": """Eintragsname""",
  """checklists.itemForm.description""": """Beschreibung""",
  """checklists.itemForm.quantity""": """Menge""",
  """checklists.itemForm.category""": """Kategorie""",
  """checklists.itemForm.noCategory""": """Keine""",
  """checklists.itemForm.noCategories""": """Keine Kategorien verfügbar.""",
  """checklists.itemForm.createCategory""": """Neue Kategorie""",
  """checklists.itemForm.categoryName""": """Name""",
  """checklists.itemForm.categoryIcon""": """Symbol""",
  """checklists.itemForm.categoryColor""": """Farbe""",
  """checklists.itemForm.categoryCreated""": """Kategorie erstellt.""",
  """checklists.itemForm.categoryCreateFailed""":
      """Kategorie konnte nicht erstellt werden.""",
  """checklists.itemForm.stores""": """Geschäfte""",
  """checklists.itemForm.noStores""": """Keine""",
  """checklists.itemForm.createStore""": """Neues Geschäft""",
  """checklists.itemForm.storesChange""": """Ändern""",
  """checklists.itemForm.storesPick""": """Auswählen""",
  """checklists.itemForm.labels""": """Etiketten""",
  """checklists.itemForm.noLabels""": """Keine""",
  """checklists.itemForm.createLabel""": """Neues Etikett""",
  """checklists.itemForm.labelsChange""": """Ändern""",
  """checklists.itemForm.labelsPick""": """Auswählen""",
  """checklists.itemForm.repeat""": """Wiederholen""",
  """checklists.itemForm.once""": """Einmalig""",
  """checklists.itemForm.onceDescription""":
      """Diesen Eintrag löschen, sobald er als erledigt markiert ist.""",
  """checklists.itemForm.image""": """Bild""",
  """checklists.itemForm.barcode""": """Strichcode""",
  """checklists.itemForm.barcodeHint""": """z. B. 0062338016108""",
  """checklists.itemForm.addImage""": """Bild hinzufügen""",
  """checklists.itemForm.takePhoto""": """Foto aufnehmen""",
  """checklists.itemForm.fromDevice""": """Vom Gerät""",
  """checklists.itemForm.fromComputer""": """Vom Computer""",
  """checklists.itemForm.fromNextcloud""": """Aus Nextcloud""",
  """checklists.itemForm.replaceImage""": """Ersetzen""",
  """checklists.itemForm.removeImage""": """Entfernen""",
  """checklists.itemForm.imageQueuedOffline""":
      """Keine Verbindung — das Bild wird angehängt, sobald du wieder online bist.""",
  """checklists.itemForm.saveFailed""":
      """Eintrag konnte nicht gespeichert werden.""",
  """checklists.itemForm.deleteFailed""":
      """Eintrag konnte nicht gelöscht werden.""",
  """checklists.itemForm.deleteConfirm""": """Diesen Eintrag löschen?""",
  """checklists.itemForm.save""": """Änderungen speichern""",
  """checklists.itemForm.descHint""": """Beschreibung hinzufügen (optional)""",
  """checklists.itemForm.categoryChange""": """Ändern""",
  """checklists.itemForm.categoryPick""": """Auswählen""",
  """checklists.itemForm.untitledItem""": """Unbenannter Eintrag""",
  """checklists.itemForm.typeStaple""": """Standardeintrag""",
  """checklists.itemForm.typeOnce""": """Einmaliger Eintrag""",
  """checklists.itemForm.typeRecurring""": """Wiederkehrend""",
  """checklists.sort.newestFirst""": """Neueste zuerst""",
  """checklists.sort.oldestFirst""": """Älteste zuerst""",
  """checklists.sort.nameAZ""": """Name A–Z""",
  """checklists.sort.nameZA""": """Name Z–A""",
  """checklists.sort.category""": """Nach Kategorie""",
  """checklists.sort.store""": """Nach Geschäft""",
  """checklists.sort.custom""": """Benutzerdefiniert""",
  """checklists.allDone""": """Alles erledigt 🎉""",
  """checklists.hideProgressHero""": """Fortschrittskarte ausblenden""",
  """checklists.sortTooltip""": """Sortieren""",
  """checklists.estimatedTotal""": """Geschätzte Summe:""",
  """checklists.uncheckAll""": """Alle Häkchen entfernen""",
  """checklists.uncheckAllConfirm""":
      """Bei allen Einträgen das Häkchen entfernen?""",
  """checklists.uncheckAllConfirmBody""":
      """Jeder abgehakte Eintrag in dieser Liste wird in die aktive Liste zurückgeholt.""",
  """checklists.removeAll""": """Alle entfernen""",
  """checklists.removeAllConfirm""": """Alle erledigten Einträge entfernen?""",
  """checklists.removeAllConfirmBody""":
      """Jeder abgehakte Eintrag dieser Liste wird in den Papierkorb verschoben. Du kannst sie danach wiederherstellen.""",
  """checklists.archiveAll""": """Alle archivieren""",
  """checklists.archiveAllConfirm""":
      """Alle erledigten Einträge archivieren?""",
  """checklists.archiveAllConfirmBody""":
      """Jeder abgehakte Eintrag dieser Liste wird ins Archiv verschoben. Du kannst sie danach dearchivieren.""",
  """checklists.resetOrder.menuLabel""": """Eigene Reihenfolge zurücksetzen…""",
  """checklists.resetOrder.pickTitle""":
      """Eigene Reihenfolge zurücksetzen auf…""",
  """checklists.resetOrder.confirmTitle""":
      """Eigene Reihenfolge zurücksetzen?""",
  """checklists.resetOrder.confirmBody""":
      """Dies überschreibt die aktuelle eigene Reihenfolge dieser Liste. Du kannst die Einträge danach neu anordnen.""",
  """checklists.resetOrder.action""": """Reihenfolge zurücksetzen""",
  """checklists.resetOrder.success""": """Eigene Reihenfolge zurückgesetzt""",
  """checklists.resetOrder.basisDateAdded""": """Hinzugefügt am""",
  """checklists.resetOrder.basisNameAsc""": """Name A–Z""",
  """checklists.resetOrder.basisNameDesc""": """Name Z–A""",
  """checklists.addFirstItem""": """Füge deinen ersten Eintrag hinzu…""",
  """checklists.noItemsTitle""": """Noch nichts auf dieser Liste""",
  """checklists.noItemsBody""":
      """Füge deinen ersten Eintrag über die Leiste unten hinzu — setze Kategorie, Menge oder Zeitplan über die Chips.""",
  """checklists.noListsTitle""": """Noch keine Listen""",
  """checklists.noListsBody""":
      """Erstelle deine erste Liste, um Einkäufe, Besorgungen, Aufgaben oder alles, was dein Haushalt im Blick behalten muss, zu verfolgen.""",
  """checklists.createFirstList""": """Erste Liste erstellen""",
  """checklists.yourChecklists""": """Deine Listen""",
  """checklists.allDoneSummary""": """Alles erledigt · 0 übrig""",
  """checklists.newChecklist""": """Neue Liste""",
  """checklists.createListButton""": """Liste erstellen""",
  """checklists.view""": """Anzeigen""",
  """checklists.swipeView""": """Anzeigen""",
  """checklists.swipeEdit""": """Bearbeiten""",
  """checklists.swipeMove""": """Verschieben""",
  """checklists.swipeCopy""": """Kopieren""",
  """checklists.swipeDelete""": """Entfernen""",
  """checklists.swipeArchive""": """Archivieren""",
  """checklists.swipeCheck""": """Abhaken""",
  """checklists.swipeUncheck""": """Haken entfernen""",
  """checklists.progressHeroHidden""": """Fortschrittskarte ausgeblendet""",
  """checklists.moreActions""": """Weitere Aktionen""",
  """checklists.listColor""": """Farbe""",
  """checklists.listRecurrence.label""": """Standard-Wiederholung""",
  """checklists.listRecurrence.remember""": """Letzte merken""",
  """checklists.listRecurrence.rememberHint""":
      """Neue Einträge starten mit derselben Wiederholung wie der zuletzt zu dieser Liste hinzugefügte Eintrag.""",
  """checklists.listRecurrence.none""": """Keine""",
  """checklists.listRecurrence.noneHint""":
      """Neue Einträge bleiben auf der Liste, nachdem sie erledigt wurden.""",
  """checklists.listRecurrence.once""": """Einmalig""",
  """checklists.listRecurrence.onceHint""":
      """Neue Einträge werden entfernt, sobald sie erledigt wurden.""",
  """checklists.listRecurrence.recurring""": """Wiederkehrend""",
  """checklists.listRecurrence.recurringHint""":
      """Neue Einträge kommen nach dem Zeitplan unten zurück.""",
  """checklists.listSettingsTitle""": """Listeneinstellungen""",
  """checklists.listSettingsBody""":
      """Die Einstellungen dieser Liste und die Werte, mit denen neue Einträge beginnen""",
  """checklists.privacy.label""": """Privat""",
  """checklists.privacy.hint""":
      """Nur du und die Personen, mit denen du sie teilst, können sie sehen. Auch Haus-Admins können sie nicht sehen.""",
  """checklists.privacy.takeoverHint""":
      """Die Liste gehört dann dir. Alle anderen verlieren den Zugriff, sofern du sie nicht mit ihnen teilst.""",
  """checklists.privacy.badge""":
      """Privat: Nur die Besitzerin oder der Besitzer und die Personen, mit denen sie geteilt ist, können sie sehen""",
  """checklists.privacy.giveTo""": """Übergeben an""",
  """checklists.privacy.giveToPlaceholder""": """Mitglied auswählen""",
  """checklists.privacy.giveToPrivateHint""":
      """Diese Person wird Besitzer. Du verlierst den Zugriff, sofern sie die Liste nicht mit dir teilt.""",
  """checklists.privacy.giveToHouseHint""":
      """Die Liste wird privat für diese Person. Alle anderen, auch du, verlieren den Zugriff, sofern sie sie nicht teilt.""",
  """checklists.privacy.keepOwner""": """Nicht übergeben""",
  """checklists.privacy.changeFailed""":
      """Konnte nicht ändern, wer diese Liste sehen kann""",
  """checklists.privacy.giveFailed""": """Konnte diese Liste nicht übergeben""",
  """checklists.itemDefaults.title""": """Eintragsvorgaben""",
  """checklists.itemDefaults.intro""":
      """Neue Einträge auf dieser Liste starten mit diesen Werten.""",
  """checklists.itemDefaults.readOnly""":
      """Nur wer diese Liste bearbeiten darf, kann ihre Eintragsvorgaben ändern.""",
  """checklists.itemDefaults.edit""": """Eintragsvorgaben bearbeiten""",
  """checklists.itemDefaults.modeNone""": """Nicht gesetzt""",
  """checklists.itemDefaults.modeFixed""": """Fest""",
  """checklists.itemDefaults.modeRemember""": """Letzte merken""",
  """checklists.itemDefaults.modeFieldDefault""": """Feldstandard""",
  """checklists.itemDefaults.noneHint""":
      """Neue Einträge starten ohne Wert.""",
  """checklists.itemDefaults.fixedHint""":
      """Neue Einträge starten immer mit dem Wert unten.""",
  """checklists.itemDefaults.rememberHint""":
      """Neue Einträge starten mit dem Wert des zuletzt zu dieser Liste hinzugefügten Eintrags.""",
  """checklists.itemDefaults.inheritEmpty""":
      """Nutzt den Feldstandard, der leer ist.""",
  """checklists.itemDefaults.checked""": """Angehakt""",
  """checklists.itemTypes.label""": """Wiederholung""",
  """checklists.itemTypes.staple""": """Standard""",
  """checklists.itemTypes.stapleBody""":
      """Bleibt auf der Liste, nachdem du ihn erledigt hast""",
  """checklists.itemTypes.onceTime""": """Einmalig""",
  """checklists.itemTypes.onceTimeBody""":
      """Wird entfernt, sobald du ihn erledigt hast""",
  """checklists.itemTypes.recurring""": """Wiederkehrend""",
  """checklists.itemTypes.recurringBody""": """Kommt nach Zeitplan zurück""",
  """checklists.itemTypes.weekly""": """Wöchentlich""",
  """checklists.compose.expand""": """Vollständiges Formular öffnen""",
  """checklists.compose.chipCategory""": """Kategorie""",
  """checklists.compose.chipStore""": """Geschäfte""",
  """checklists.compose.chipLabel""": """Etiketten""",
  """checklists.compose.chipQuantity""": """Menge""",
  """checklists.compose.chipType""": """Wiederholung""",
  """checklists.compose.chipImage""": """Bild""",
  """checklists.compose.chipDescription""": """Beschreibung""",
  """checklists.compose.descHint""": """Notizen, Hinweise, Links…""",
  """checklists.compose.qtyHint""": """z. B. 2 L, 500 g""",
  """checklists.compose.qtyStepperHelp""":
      """＋ / − ändern die Zahl und behalten die Einheit.""",
  """checklists.compose.none""": """Keine""",
  """checklists.compose.every""": """Alle""",
  """checklists.compose.week""": """Woche""",
  """checklists.compose.weeks""": """Wochen""",
  """checklists.compose.chipTargetList""": """Liste""",
  """checklists.compose.pickTargetList""": """Liste wählen""",
  """checklists.compose.multiple""": """Mehrere""",
  """checklists.compose.multipleHint""":
      """Einträge durch Zeilenumbrüche trennen""",
  """checklists.compose.suggested""": """Vorgeschlagen""",
  """checklists.compose.dropSuggestion""": """Vorschlag entfernen""",
  """checklists.price.label""": """Preis""",
  """checklists.price.set""": """Fest""",
  """checklists.price.range""": """Bereich""",
  """checklists.price.amount""": """Betrag""",
  """checklists.price.min""": """Min""",
  """checklists.price.max""": """Max""",
  """checklists.price.currency""": """Währung""",
  """checklists.price.clear""": """Preis entfernen""",
  """checklists.price.anyStore""": """Beliebiger Laden""",
  """checklists.price.store""": """Laden""",
  """checklists.price.addPrice""": """Preis hinzufügen""",
  """checklists.price.removePrice""": """Preis entfernen""",
  """checklists.reuse.dialogTitle""": """Eintrag existiert bereits""",
  """checklists.reuse.reuseExisting""": """Vorhandenen wiederverwenden""",
  """checklists.reuse.addAnyway""": """Trotzdem hinzufügen""",
  """checklists.reuse.suggestionsHeader""": """Bereits auf dieser Liste""",
  """checklists.reuse.archivedBadge""": """Archiviert""",
  """checklists.allLists""": """Alle Listen""",
  """checklists.allListsSubtitle""": """Einträge aus allen Listen""",
  """checklists.addToAnyList""": """Eintrag hinzufügen…""",
  """checklists.pickListTitle""": """Zu welcher Liste hinzufügen?""",
  """checklists.markdown.uncategorized""": """Ohne Kategorie""",
  """checklists.markdown.exportTitle""": """Als Markdown exportieren""",
  """checklists.markdown.importTitle""": """Aus Markdown importieren""",
  """checklists.markdown.importToLabel""": """Importieren nach""",
  """checklists.markdown.includeCompleted""":
      """Erledigte Einträge einschließen""",
  """checklists.markdown.editHint""":
      """Bearbeite den Text unten, um die exportierte Liste anzupassen""",
  """checklists.markdown.copy""": """Kopieren""",
  """checklists.markdown.download""": """.md herunterladen""",
  """checklists.markdown.copied""": """In die Zwischenablage kopiert""",
  """checklists.markdown.copyFailed""":
      """Konnte nicht in die Zwischenablage kopieren""",
  """checklists.markdown.close""": """Schließen""",
  """checklists.markdown.shareFailed""":
      """Datei konnte nicht exportiert werden""",
  """checklists.markdown.uploadFile""": """.md-Datei hochladen""",
  """checklists.markdown.pasteLabel""": """Markdown einfügen""",
  """checklists.markdown.pastePlaceholder""":
      """Füge hier eine Markdown-Liste ein…""",
  """checklists.markdown.noneFound""":
      """Keine Listeneinträge im Text gefunden.""",
  """checklists.markdown.selectAll""": """Alle auswählen""",
  """checklists.markdown.deselectAll""": """Alle abwählen""",
  """checklists.markdown.reuseExisting""":
      """Vorhandene Einträge wiederverwenden statt Duplikate hinzuzufügen""",
  """checklists.markdown.defaultFields""":
      """Standardwerte für jeden importierten Eintrag""",
  """listKinds.duplicateAs""": """Duplizieren als:""",
  """listKinds.checklist.title""": """Checklisten""",
  """listKinds.checklist.name""": """Checkliste""",
  """listKinds.checklist.newList""": """Neue Checkliste""",
  """listKinds.checklist.createTitle""": """Checkliste erstellen""",
  """listKinds.checklist.editTitle""": """Checkliste bearbeiten""",
  """listKinds.checklist.duplicateTitle""": """Checkliste duplizieren""",
  """listKinds.checklist.duplicateFailed""":
      """Die Checkliste konnte nicht dupliziert werden""",
  """listKinds.checklist.listMenu""": """Checklisten-Aktionen""",
  """listKinds.checklist.deleteDialogTitle""": """Checkliste entfernen""",
  """listKinds.checklist.emptyTitle""": """Noch keine Checklisten""",
  """listKinds.checklist.emptyBody""":
      """Erstelle deine erste Checkliste, um mit dem Hinzufügen von Elementen zu beginnen.""",
  """listKinds.checklist.trashTitle""": """Checklisten-Papierkorb""",
  """listKinds.checklist.trashEmptyBody""":
      """Gelöschte Checklisten werden hier angezeigt.""",
  """listKinds.checklist.archiveTitle""": """Archivierte Checklisten""",
  """listKinds.checklist.archiveEmptyTitle""":
      """Keine archivierten Checklisten""",
  """listKinds.checklist.archiveEmptyBody""":
      """Archivierte Checklisten werden hier angezeigt.""",
  """listKinds.checklist.emptyTrashBody""":
      """Dadurch werden alle Checklisten, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""",
  """listKinds.checklist.listRestored""": """Checkliste wiederhergestellt""",
  """listKinds.checklist.listMovedToTrash""":
      """Checkliste in den Papierkorb verschoben""",
  """listKinds.checklist.listArchived""": """Checkliste archiviert""",
  """listKinds.checklist.listUnarchived""": """Checkliste dearchiviert""",
  """listKinds.inventory.title""": """Bestandslisten""",
  """listKinds.inventory.name""": """Bestandsliste""",
  """listKinds.inventory.newList""": """Neue Bestandsliste""",
  """listKinds.inventory.createTitle""": """Bestandsliste erstellen""",
  """listKinds.inventory.editTitle""": """Bestandsliste bearbeiten""",
  """listKinds.inventory.duplicateTitle""": """Bestandsliste duplizieren""",
  """listKinds.inventory.duplicateFailed""":
      """Die Bestandsliste konnte nicht dupliziert werden""",
  """listKinds.inventory.listMenu""": """Bestandslisten-Aktionen""",
  """listKinds.inventory.deleteDialogTitle""": """Bestandsliste entfernen""",
  """listKinds.inventory.emptyTitle""": """Noch keine Bestandslisten""",
  """listKinds.inventory.emptyBody""":
      """Erstelle deine erste Bestandsliste, um mit dem Hinzufügen von Elementen zu beginnen.""",
  """listKinds.inventory.trashTitle""": """Bestandslisten-Papierkorb""",
  """listKinds.inventory.trashEmptyBody""":
      """Gelöschte Bestandslisten werden hier angezeigt.""",
  """listKinds.inventory.archiveTitle""": """Archivierte Bestandslisten""",
  """listKinds.inventory.archiveEmptyTitle""":
      """Keine archivierten Bestandslisten""",
  """listKinds.inventory.archiveEmptyBody""":
      """Archivierte Bestandslisten werden hier angezeigt.""",
  """listKinds.inventory.emptyTrashBody""":
      """Dadurch werden alle Bestandslisten, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""",
  """listKinds.inventory.listRestored""": """Bestandsliste wiederhergestellt""",
  """listKinds.inventory.listMovedToTrash""":
      """Bestandsliste in den Papierkorb verschoben""",
  """listKinds.inventory.listArchived""": """Bestandsliste archiviert""",
  """listKinds.inventory.listUnarchived""": """Bestandsliste dearchiviert""",
  """listKinds.inventory.allTitle""": """Alle Bestandslisten""",
  """listKinds.inventory.allSubtitle""":
      """Einträge aus allen Bestandslisten""",
  """listKinds.template.title""": """Vorlagen""",
  """listKinds.template.name""": """Vorlage""",
  """listKinds.template.newList""": """Neue Vorlage""",
  """listKinds.template.createTitle""": """Vorlage erstellen""",
  """listKinds.template.editTitle""": """Vorlage bearbeiten""",
  """listKinds.template.duplicateTitle""": """Vorlage duplizieren""",
  """listKinds.template.duplicateFailed""":
      """Die Vorlage konnte nicht dupliziert werden""",
  """listKinds.template.listMenu""": """Vorlagen-Aktionen""",
  """listKinds.template.deleteDialogTitle""": """Vorlage entfernen""",
  """listKinds.template.emptyTitle""": """Noch keine Vorlagen""",
  """listKinds.template.emptyBody""":
      """Erstelle deine erste Vorlage, um mit dem Hinzufügen von Elementen zu beginnen.""",
  """listKinds.template.trashTitle""": """Vorlagen-Papierkorb""",
  """listKinds.template.trashEmptyBody""":
      """Gelöschte Vorlagen werden hier angezeigt.""",
  """listKinds.template.archiveTitle""": """Archivierte Vorlagen""",
  """listKinds.template.archiveEmptyTitle""": """Keine archivierten Vorlagen""",
  """listKinds.template.archiveEmptyBody""":
      """Archivierte Vorlagen werden hier angezeigt.""",
  """listKinds.template.emptyTrashBody""":
      """Dadurch werden alle Vorlagen, mit all ihren Elementen, im Papierkorb endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""",
  """listKinds.template.listRestored""": """Vorlage wiederhergestellt""",
  """listKinds.template.listMovedToTrash""":
      """Vorlage in den Papierkorb verschoben""",
  """listKinds.template.listArchived""": """Vorlage archiviert""",
  """listKinds.template.listUnarchived""": """Vorlage dearchiviert""",
  """templates.suggestionsHeader""": """Vorschläge""",
  """templates.drawFailed""":
      """Der Eintrag konnte nicht aus der Vorlage hinzugefügt werden""",
  """templates.attachedLabel""": """Vorlagen:""",
  """templates.attachedPlaceholder""": """Keine Vorlagen""",
  """templates.attachedHint""":
      """Beim Eintippen eines neuen Eintrags werden passende Einträge aus diesen Vorlagen vorgeschlagen.""",
  """templates.suggestInLabel""": """Vorschlagen in:""",
  """templates.everyList""": """Jede Liste""",
  """templates.suggestInPlaceholder""": """Keine Listen""",
  """templates.suggestInHint""":
      """Beim Eintippen eines neuen Eintrags auf diesen Listen werden passende Einträge aus dieser Vorlage vorgeschlagen. Mit „Jede Liste“ werden auch später erstellte Listen einbezogen.""",
  """templates.learnItems""":
      """Neue Einträge aus verknüpften Listen automatisch hinzufügen""",
  """templates.learnItemsHint""":
      """Ein auf diesen Listen hinzugefügter Eintrag wird in diese Vorlage kopiert, außer eine mit der Liste verknüpfte Vorlage enthält bereits einen Eintrag mit demselben Namen.""",
  """templates.learnLabel""": """Von Listen lernen:""",
  """templates.learnOff""":
      """Keine Einträge aus verknüpften Listen hinzufügen""",
  """templates.updateItems""":
      """Neue Einträge hinzufügen und aktuell halten""",
  """templates.updateItemsHint""":
      """Ein auf diesen Listen hinzugefügter Eintrag wird in diese Vorlage kopiert, und Änderungen daran ändern den gleichnamigen Eintrag der Vorlage. Jede Liste behält ihre eigenen gemerkten Mengen, und der Bestand eines Inventars wird nie übernommen. Geleerte Angaben erreichen die Vorlage nie, und ein Bild wird nur hinzugefügt, wenn der Eintrag der Vorlage keines hat. Nur wer diese Vorlage bearbeiten darf, ändert sie auf diese Weise.""",
  """templates.updateFieldsLabel""": """Aktuell zu haltende Angaben""",
  """templates.updateFieldsAll""": """Alle Angaben""",
  """templates.updateFields.quantity""": """Menge""",
  """templates.updateFields.category""": """Kategorie""",
  """templates.updateFields.description""": """Beschreibung""",
  """templates.updateFields.stores""": """Geschäfte""",
  """templates.updateFields.prices""": """Preise""",
  """templates.updateFields.labels""": """Etiketten""",
  """templates.updateFields.barcode""": """Barcode""",
  """templates.updateFields.image""": """Bild""",
  """templates.updateFields.customFields""": """Benutzerdefinierte Felder""",
  """templates.updateFields.recurrence""": """Wiederholen""",
  """templates.updateFields.stock""": """Bestandseinstellungen""",
  """templates.updateTemplate""": """Vorlage aktualisieren""",
  """templates.updateNothing""": """Nichts zu ändern""",
  """templates.updateEmpty""": """Keine""",
  """templates.updateHasImage""": """Hat ein Bild""",
  """templates.updateFailed""":
      """Die Vorlage konnte nicht aktualisiert werden""",
  """templates.attachFailed""":
      """Die angehängten Vorlagen konnten nicht gespeichert werden""",
  """templates.fillLabel""": """Vorlageneinträge mit diesen Vorgaben füllen""",
  """templates.fillHint""":
      """Wenn ein Eintrag aus einer Vorlage hinzugefügt wird, starten die Details, die er leer lässt, mit den Werten oben. Jede Person kann dies in ihren persönlichen Einstellungen überschreiben.""",
  """templates.fillPrefLabel""":
      """Vorlageneinträge mit Eintragsvorgaben füllen""",
  """templates.fillPrefHint""":
      """Wenn du einen Eintrag aus einer Vorlage hinzufügst, werden die Details, die er leer lässt, mit den Eintragsvorgaben der Liste gefüllt. Jede Liste kann dies in ihren Eintragsvorgaben abschalten.""",
  """templates.fillPrefNames.list""": """Wie die jeweilige Liste""",
  """templates.fillPrefNames.always""": """Immer füllen""",
  """templates.fillPrefNames.never""": """Nie füllen""",
  """templates.fillPrefFailed""":
      """Die Einstellung konnte nicht gespeichert werden""",
  """templates.applyToList""": """Auf Liste anwenden""",
  """templates.applyTemplate""": """Vorlage anwenden""",
  """templates.attachedTemplates""": """An diese Liste angehängt""",
  """templates.otherTemplates""": """Andere Vorlagen""",
  """templates.noTargets""":
      """Es gibt keine Checklisten oder Bestandslisten, auf die diese Vorlage angewendet werden kann.""",
  """templates.noItems""": """Diese Vorlage hat keine Einträge.""",
  """templates.alreadyOnList""": """Bereits auf der Liste""",
  """templates.applyFailed""": """Die Vorlage konnte nicht angewendet werden""",
  """templates.loadFailed""": """Die Vorlagen konnten nicht geladen werden""",
  """templates.back""": """Zurück""",
  """stock.inStock""": """Vorrätig""",
  """stock.full""": """Voll""",
  """stock.low""": """Knapp""",
  """stock.out""": """Leer""",
  """stock.noTarget""": """Kein Ziel""",
  """stock.noAmount""": """Keine Menge""",
  """stock.expiresToday""": """Läuft heute ab""",
  """stock.expiresTomorrow""": """Läuft morgen ab""",
  """stock.decrease""": """Vorhandene Menge verringern""",
  """stock.increase""": """Vorhandene Menge erhöhen""",
  """stock.onHandEdit""": """Vorhandene Menge""",
  """stock.filter""": """Bestand""",
  """stock.filterAll""": """Alle Einträge""",
  """stock.filterNeedsRestock""": """Nachkaufen nötig""",
  """stock.filterInStock""": """Vorrätig""",
  """stock.writeRefused""":
      """Die Bestandsänderung konnte nicht gespeichert werden. Die Bestandsliste zeigt jetzt den Stand des Servers.""",
  """stock.settings.action""": """Bestandslisten-Einstellungen""",
  """stock.settings.summary""":
      """Ablaufwarnungen und die Nachkauf-Checkliste""",
  """stock.settings.title""": """Bestandslisten-Einstellungen""",
  """stock.settings.name""": """Name""",
  """stock.settings.nameHint""":
      """Symbol, Farbe und Teilen funktionieren wie bei Checklisten.""",
  """stock.settings.expiryWarning""": """Ablaufwarnung""",
  """stock.settings.daysBefore""": """Tage vor Ablauf""",
  """stock.settings.warnHint""":
      """0 eingeben, um am Ablaufdatum selbst zu warnen.""",
  """stock.settings.restockChecklist""": """Nachkauf-Checkliste""",
  """stock.settings.restockNone""": """Keine""",
  """stock.settings.restockSetHint""":
      """Einträge, die knapp werden oder bald ablaufen, kommen auf diese Checkliste.""",
  """stock.settings.restockUnsetHint""":
      """Ohne sie werden knappe und bald ablaufende Einträge nur hier markiert.""",
  """stock.settings.notifications""": """Benachrichtigungen""",
  """stock.settings.stockSummary""": """Tägliche Bestandsübersicht""",
  """stock.settings.stockSummaryHint""":
      """Einmal am Tag den Mitgliedern sagen, was hier neu knapp wurde oder bald abläuft. Jedes Mitglied kann sie auch in den eigenen Einstellungen abschalten.""",
  """stock.settings.cancel""": """Abbrechen""",
  """stock.settings.save""": """Speichern""",
  """stock.card.title""": """Bestand""",
  """stock.card.mode""": """Bestandsmodus""",
  """stock.card.count""": """Anzahl""",
  """stock.card.level""": """Stufe""",
  """stock.card.countHint""":
      """Verfolge, wie viele du hast, z. B. 4 von 12 Eiern.""",
  """stock.card.levelHint""":
      """Verfolge es als Voll, Knapp oder Leer, z. B. Mehl oder Gewürze.""",
  """stock.card.onHand""": """Vorhanden""",
  """stock.card.onHandPlaceholder""": """z. B. 4""",
  """stock.card.target""": """Ziel""",
  """stock.card.targetPlaceholder""": """z. B. 12 Eier""",
  """stock.card.reorderPoint""": """Nachkaufschwelle""",
  """stock.card.reorderPlaceholder""": """z. B. 4""",
  """stock.card.stockLevel""": """Bestandsstufe""",
  """stock.card.restockAmount""": """Nachkaufmenge""",
  """stock.card.restockPlaceholder""": """z. B. 1-kg-Packung""",
  """stock.card.convertedBlank""":
      """In eine Anzahl umgewandelt. Gib die vorhandene Menge und ein Ziel ein.""",
  """stock.card.statusExpired""": """Abgelaufen.""",
  """stock.card.statusExpiring""": """Läuft bald ab.""",
  """stock.card.statusLow""": """Knapp.""",
  """stock.card.statusOut""": """Leer.""",
  """stock.card.noTargetHint""":
      """Kein Ziel: Lege fest, wie viel du haben möchtest, damit Pantry erkennt, wann es knapp wird.""",
  """stock.card.noAmountHint""":
      """Keine Menge: Gib ein, wie viel du hast, damit Pantry erkennt, wann es knapp wird.""",
  """stock.card.statusInStock""": """Vorrätig.""",
  """stock.card.templateDefaultMode""":
      """Ohne gewählten Bestandsmodus gilt die Vorgabe der Bestandsliste.""",
  """stock.card.templateStartsLevel""":
      """In eine Bestandsliste übernommen, startet es mit Voll.""",
  """stock.card.templateUncounted""":
      """In eine Bestandsliste ohne Ziel übernommen, wird es nicht gezählt.""",
  """stock.expiry.title""": """Ablauf""",
  """stock.expiry.mode""": """Wie der Eintrag abläuft""",
  """stock.expiry.none""": """Keiner""",
  """stock.expiry.date""": """Datum""",
  """stock.expiry.keeps""": """Hält N Tage""",
  """stock.expiry.expiryDate""": """Ablaufdatum""",
  """stock.expiry.daysItKeeps""": """Haltbarkeit in Tagen""",
  """stock.expiry.chip""": """Ablauf""",
  """stock.compose.chip""": """Bestand""",
  """stock.compose.count""": """Anzahl""",
  """stock.compose.level""": """Stufe""",
  """stock.compose.fullWhenEmpty""": """Voll, wenn leer""",
  """stock.noRestockChecklist""":
      """Diese Bestandsliste hat keine Nachkauf-Checkliste, daher werden diese Einträge nur hier markiert. Wähle eine in den Bestandslisten-Einstellungen.""",
  """stock.renewAction""": """Ablauf erneuern""",
  """stock.summaryPref""": """Tägliche Bestandsübersicht""",
  """stock.summaryPrefHint""":
      """Einmal am Tag, was in den Bestandslisten dieses Haushalts neu knapp wurde oder bald abläuft.""",
  """stock.summaryPrefFailed""":
      """Die Einstellung zur Bestandsübersicht konnte nicht gespeichert werden.""",
  """stock.links.caption""": """Einkaufsliste""",
  """stock.links.tooltipAutoOn""":
      """Noch nicht verknüpft: kommt auf die Einkaufsliste, wenn es knapp wird""",
  """stock.links.tooltipAutoOff""":
      """Nicht verknüpft: kommt nie auf eine Einkaufsliste""",
  """stock.links.stateOpen""": """offen""",
  """stock.links.stateChecked""": """abgehakt""",
  """stock.links.stateArchived""": """archiviert""",
  """stock.links.stateTrashed""": """im Papierkorb""",
  """stock.links.unlink""": """Verknüpfung lösen""",
  """stock.links.whichOne""": """Welcher ist es?""",
  """stock.links.autoLink""": """Auf die Einkaufsliste, wenn knapp""",
  """stock.links.linkByHand""": """Von Hand verknüpfen""",
  """stock.links.chipNotAdded""": """Kommt auf keine Einkaufsliste""",
  """stock.links.linkDifferent""": """Mit einem anderen Eintrag verknüpfen …""",
  """stock.links.linkedHint""":
      """Wenn er knapp wird oder bald abläuft, kommt dieser Eintrag wieder auf diese Liste.""",
  """stock.links.link""": """Verknüpfen""",
  """stock.links.autoHintNoChecklist""":
      """Wähle in den Bestandslisten-Einstellungen eine Nachkauf-Checkliste, um diesen Eintrag dort zu finden oder zu ergänzen.""",
  """stock.links.autoHintOff""":
      """Dieser Eintrag wird nur hier markiert, wenn er knapp wird.""",
  """stock.links.linkToItem""": """Mit einem Eintrag verknüpfen …""",
  """stock.links.addToList""": """Zu einer Einkaufsliste hinzufügen …""",
  """stock.links.addToListTitle""": """Zu welcher Liste hinzufügen?""",
  """stock.links.addToListFailed""":
      """Konnte nicht zur Liste hinzugefügt werden""",
  """stock.links.pickerTitle""": """Mit einem Checklisten-Eintrag verknüpfen""",
  """stock.links.pickerField""": """Checklisten-Eintrag""",
  """stock.links.pickerSearch""": """Checklisten-Einträge suchen …""",
  """stock.links.pickerSearching""": """Suche …""",
  """stock.links.pickerEmpty""": """Keine Checklisten-Einträge gefunden""",
  """stock.links.pickerArchived""": """archiviert""",
  """stock.links.pickerFailed""":
      """Checklisten-Einträge konnten nicht geladen werden. Prüfe die Verbindung und versuche es erneut.""",
  """stock.links.cancel""": """Abbrechen""",
  """stock.restock.pinnedChipBare""": """Angeheftet""",
  """stock.restock.pinnedChipTooltip""":
      """Angeheftet, der Bestand ändert es nicht. Tippen zum Lösen.""",
  """stock.restock.noLongerNeeded""": """Nicht mehr nötig""",
  """notesWall.noNotes""": """Noch keine Notizen.""",
  """notesWall.failedToLoad""": """Notizen konnten nicht geladen werden.""",
  """notesWall.saveFailed""": """Notiz konnte nicht gespeichert werden.""",
  """notesWall.deleteFailed""": """Notiz konnte nicht gelöscht werden.""",
  """notesWall.deleteConfirm""": """Diese Notiz löschen?""",
  """notesWall.selectNotes""": """Notizen auswählen""",
  """notesWall.viewTrash""": """Papierkorb anzeigen""",
  """notesWall.noteSettings""": """Notiz-Einstellungen""",
  """notesWall.exitTrash""": """Papierkorb verlassen""",
  """notesWall.trashTitle""": """Papierkorb""",
  """notesWall.trashEmpty""": """Der Papierkorb ist leer.""",
  """notesWall.emptyTrash""": """Papierkorb leeren""",
  """notesWall.emptyTrashConfirm""": """Papierkorb leeren?""",
  """notesWall.emptyTrashConfirmBody""":
      """Alle Notizen im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""",
  """notesWall.emptyTrashFailed""":
      """Papierkorb konnte nicht geleert werden.""",
  """notesWall.failedToLoadTrash""":
      """Papierkorb konnte nicht geladen werden.""",
  """notesWall.restore""": """Wiederherstellen""",
  """notesWall.restoreFailed""":
      """Notiz konnte nicht wiederhergestellt werden.""",
  """notesWall.permanentlyDelete""": """Endgültig löschen""",
  """notesWall.permanentlyDeleteConfirm""":
      """Diese Notiz endgültig löschen?""",
  """notesWall.permanentlyDeleteConfirmBody""":
      """Dies kann nicht rückgängig gemacht werden.""",
  """notesWall.newNote""": """Neue Notiz""",
  """notesWall.editNote""": """Notiz bearbeiten""",
  """notesWall.unsavedChanges""": """Nicht gespeicherte Änderungen""",
  """notesWall.unsavedChangesBody""":
      """Du hast nicht gespeicherte Änderungen. Möchtest du sie speichern?""",
  """notesWall.discard""": """Verwerfen""",
  """notesWall.keepEditing""": """Weiter bearbeiten""",
  """notesWall.pinNote""": """Notiz anheften""",
  """notesWall.unpinNote""": """Notiz lösen""",
  """notesWall.importToList""": """In Liste importieren""",
  """notesWall.importNoLists""": """Keine Listen zum Importieren verfügbar.""",
  """notesWall.syncedFileMissing""": """Synchronisierte Datei fehlt""",
  """notesWall.startFileSync""": """Mit einer Datei synchronisieren""",
  """notesWall.stopFileSync""": """Synchronisierung mit Datei beenden""",
  """notesWall.importFromNextcloud""": """Aus Nextcloud importieren""",
  """notesWall.fileSyncStopped""": """Synchronisierung mit der Datei beendet""",
  """notesWall.startFileSyncFailed""":
      """Synchronisierung mit einer Datei konnte nicht gestartet werden.""",
  """notesWall.stopFileSyncFailed""":
      """Synchronisierung mit der Datei konnte nicht beendet werden.""",
  """notesWall.importFromFileFailed""":
      """Die Datei konnte nicht importiert werden.""",
  """notesWall.stopFileSyncConfirm""":
      """Synchronisierung mit der Datei beenden?""",
  """notesWall.stopFileSyncConfirmBody""":
      """Notiz und Datei behalten ihren aktuellen Inhalt, aber Änderungen an einer erreichen die andere nicht mehr.""",
  """notesWall.filePicker.chooseFolder""": """Ordner auswählen""",
  """notesWall.filePicker.chooseFile""": """Datei auswählen""",
  """notesWall.filePicker.chooseThisFolder""": """Diesen Ordner auswählen""",
  """notesWall.filePicker.root""": """Dateien""",
  """notesWall.filePicker.emptyFolder""": """Dieser Ordner ist leer.""",
  """notesWall.filePicker.noTextFiles""":
      """Keine Textdateien in diesem Ordner.""",
  """notesWall.filePicker.failedToLoad""":
      """Dieser Ordner konnte nicht geöffnet werden.""",
  """notesWall.filePicker.folderReadOnly""":
      """Du kannst diesem Ordner keine Dateien hinzufügen.""",
  """notesWall.filePicker.chooseImage""": """Bild auswählen""",
  """notesWall.filePicker.noImages""": """Keine Bilder in diesem Ordner.""",
  """notesWall.filePicker.linkFile""": """Mit Datei verknüpfen""",
  """notesWall.filePicker.linkFileHint""":
      """Zeigt die Datei aus deiner Nextcloud. Sie bleibt verfügbar, wenn du sie umbenennst oder verschiebst.""",
  """notesWall.filePicker.importCopy""": """Kopie importieren""",
  """notesWall.filePicker.importCopyHint""":
      """Speichert eine eigene Kopie in Pantry. Änderungen am Original wirken sich nicht darauf aus.""",
  """notesWall.title""": """Titel""",
  """notesWall.content""": """Inhalt""",
  """notesWall.color""": """Farbe""",
  """notesWall.sort.newestFirst""": """Neueste zuerst""",
  """notesWall.sort.oldestFirst""": """Älteste zuerst""",
  """notesWall.sort.titleAZ""": """Titel A–Z""",
  """notesWall.sort.titleZA""": """Titel Z–A""",
  """notesWall.sort.custom""": """Benutzerdefiniert""",
  """photoBoard.searchEverywhere""": """Überall suchen""",
  """photoBoard.noPhotos""": """Noch keine Fotos.""",
  """photoBoard.failedToLoad""": """Fotos konnten nicht geladen werden.""",
  """photoBoard.uploadFailed""": """Foto konnte nicht hochgeladen werden.""",
  """photoBoard.attachFromFilesFailed""":
      """Die Datei konnte nicht hinzugefügt werden.""",
  """photoBoard.waitingForConnection""": """Warten auf eine Verbindung""",
  """photoBoard.deleteFailed""": """Foto konnte nicht gelöscht werden.""",
  """photoBoard.deleteConfirm""": """Dieses Foto löschen?""",
  """photoBoard.selectPhotos""": """Fotos auswählen""",
  """photoBoard.viewTrash""": """Papierkorb anzeigen""",
  """photoBoard.photoSettings""": """Foto-Einstellungen""",
  """photoBoard.exitTrash""": """Papierkorb verlassen""",
  """photoBoard.trashTitle""": """Papierkorb""",
  """photoBoard.trashEmpty""": """Der Papierkorb ist leer.""",
  """photoBoard.emptyTrash""": """Papierkorb leeren""",
  """photoBoard.emptyTrashConfirm""": """Papierkorb leeren?""",
  """photoBoard.emptyTrashConfirmBody""":
      """Alle Fotos im Papierkorb werden endgültig gelöscht. Dies kann nicht rückgängig gemacht werden.""",
  """photoBoard.emptyTrashFailed""":
      """Papierkorb konnte nicht geleert werden.""",
  """photoBoard.failedToLoadTrash""":
      """Papierkorb konnte nicht geladen werden.""",
  """photoBoard.restore""": """Wiederherstellen""",
  """photoBoard.restoreFailed""":
      """Foto konnte nicht wiederhergestellt werden.""",
  """photoBoard.permanentlyDelete""": """Endgültig löschen""",
  """photoBoard.permanentlyDeleteConfirm""":
      """Dieses Foto endgültig löschen?""",
  """photoBoard.permanentlyDeleteConfirmBody""":
      """Dies kann nicht rückgängig gemacht werden.""",
  """photoBoard.deleteFolder""": """Ordner löschen""",
  """photoBoard.deleteFolderConfirm""": """Diesen Ordner löschen?""",
  """photoBoard.deleteFolderKeepPhotos""":
      """Fotos ins Stammverzeichnis verschieben""",
  """photoBoard.deleteFolderDeleteAll""": """Ordner und Fotos löschen""",
  """photoBoard.newFolder""": """Neuer Ordner""",
  """photoBoard.folderName""": """Ordnername""",
  """photoBoard.renameFolder""": """Ordner umbenennen""",
  """photoBoard.caption""": """Beschriftung""",
  """photoBoard.addMenu.fromDevice""": """Vom Gerät""",
  """photoBoard.addMenu.fromComputer""": """Vom Computer""",
  """photoBoard.addMenu.camera""": """Foto aufnehmen""",
  """photoBoard.addMenu.fromFiles""": """Aus Nextcloud-Dateien""",
  """photoBoard.addMenu.newFolder""": """Neuer Ordner""",
  """photoBoard.sort.foldersFirst""": """Ordner zuerst""",
  """photoBoard.sort.newestFirst""": """Neueste zuerst""",
  """photoBoard.sort.oldestFirst""": """Älteste zuerst""",
  """photoBoard.sort.captionAZ""": """Beschriftung A–Z""",
  """photoBoard.sort.captionZA""": """Beschriftung Z–A""",
  """photoBoard.sort.custom""": """Benutzerdefiniert""",
  """shopping.startShopping""": """Einkaufen starten""",
  """shopping.resumeShopping""": """Einkauf fortsetzen""",
  """shopping.shoppingHistory""": """Einkaufsverlauf""",
  """shopping.resume""": """Fortsetzen""",
  """shopping.bannerShoppingNow""": """Einkauf läuft""",
  """shopping.join""": """Beitreten""",
  """shopping.joinConfirmTitle""": """Diesem Einkauf beitreten?""",
  """shopping.endMineAndJoin""": """Meinen beenden und beitreten""",
  """shopping.joinFailed""": """Beitritt zum Einkauf fehlgeschlagen.""",
  """shopping.leaveTrip""": """Einkauf verlassen""",
  """shopping.leaveTripFailed""": """Einkauf konnte nicht verlassen werden.""",
  """shopping.startTitle""": """Einkaufen starten""",
  """shopping.listsToShop""": """Zu kaufende Listen""",
  """shopping.selectAll""": """Alle auswählen""",
  """shopping.selectNone""": """Keine auswählen""",
  """shopping.noListsToShop""": """Noch keine Listen zum Einkaufen.""",
  """shopping.shopAllStores""": """Alle auf einmal einkaufen""",
  """shopping.shopAllStoresHint""":
      """Damit werden alle Geschäfte in einem einzigen Tab zusammengefasst, um alles in einem Durchgang einzukaufen""",
  """shopping.storesTitle""": """Geschäfte""",
  """shopping.storesHint""":
      """Schalte die Geschäfte ein oder aus, die du besuchst, und ziehe sie in die richtige Reihenfolge.""",
  """shopping.storesHintAll""":
      """Schalte die Geschäfte ein oder aus, für die du einkaufst.""",
  """shopping.allItems""": """Alle Artikel""",
  """shopping.noStoresWithItems""":
      """Keine der ausgewählten Listen hat Artikel, die einem Geschäft zugewiesen sind.""",
  """shopping.includeUnassigned""": """Artikel ohne Geschäft einbeziehen""",
  """shopping.itemsToShop""": """Zu kaufende Artikel""",
  """shopping.selectInvert""": """Umkehren""",
  """shopping.noItemsToShop""":
      """In den ausgewählten Listen ist nichts mehr zu kaufen.""",
  """shopping.pickAtLeastOneItem""":
      """Wähle mindestens einen Artikel zum Kaufen aus.""",
  """shopping.start""": """Starten""",
  """shopping.startFailed""": """Einkauf konnte nicht gestartet werden.""",
  """shopping.tripInProgress""": """Du hast bereits einen laufenden Einkauf.""",
  """shopping.tripWithHousemate""":
      """Du kaufst gemeinsam mit jemandem aus deinem Haushalt ein.""",
  """shopping.endPreviousTrip""": """Vorherigen Einkauf beenden""",
  """shopping.endPreviousFailed""":
      """Vorheriger Einkauf konnte nicht beendet werden.""",
  """shopping.makePrivate""": """Einkauf vor Mitbewohnern verbergen""",
  """shopping.makePublic""": """Einkauf Mitbewohnern zeigen""",
  """shopping.privateBadge""": """Privat""",
  """shopping.nextStore""": """Nächstes Geschäft""",
  """shopping.finish""": """Fertig""",
  """shopping.finishTrip""": """Einkauf abschließen""",
  """shopping.allCheckedHere""": """Hier alles abgehakt""",
  """shopping.moveOnToNext""": """Weiter zum nächsten Geschäft.""",
  """shopping.allDone""": """Alles erledigt""",
  """shopping.everythingInCart""": """Alles ist im Wagen.""",
  """shopping.nothingToBuyHere""": """Hier gibt es nichts zu kaufen.""",
  """shopping.checkFailed""": """Artikel konnte nicht aktualisiert werden.""",
  """shopping.buyLess""": """Gekaufte Menge verringern""",
  """shopping.buyMore""": """Gekaufte Menge erhöhen""",
  """shopping.quantityFailed""":
      """Die gekaufte Menge konnte nicht geändert werden.""",
  """shopping.loadItemsFailed""": """Artikel konnten nicht geladen werden.""",
  """shopping.tripEndedByHousemate""": """Dieser Einkauf ist beendet.""",
  """shopping.cancelTrip""": """Einkauf abbrechen""",
  """shopping.reorderAisles""": """Gänge neu ordnen""",
  """shopping.cancelTripTitle""": """Diesen Einkauf abbrechen?""",
  """shopping.cancelTripBody""":
      """Der Einkauf endet für alle, die dabei sind. Nichts, was bei diesem Einkauf abgehakt wurde, wird auf euren Listen abgehakt, und kein Vorrat wird geändert.""",
  """shopping.keepShopping""": """Weiter einkaufen""",
  """shopping.tripCancelled""": """Einkauf abgebrochen""",
  """shopping.tripAlreadyEnded""": """Dieser Einkauf war bereits beendet.""",
  """shopping.cancelTripFailed""":
      """Der Einkauf konnte nicht abgebrochen werden.""",
  """shopping.removeFromTrip""": """Aus Einkauf entfernen""",
  """shopping.removedFromTrip""": """Aus diesem Einkauf entfernt""",
  """shopping.undo""": """Rückgängig""",
  """shopping.undoRemoveFailed""": """Rückgängig machen fehlgeschlagen.""",
  """shopping.restore""": """Wiederherstellen""",
  """shopping.restoreFailed""":
      """Artikel konnte nicht wiederhergestellt werden.""",
  """shopping.reviewTitle""": """Überblick""",
  """shopping.advanceTitle""": """Nächstes Geschäft""",
  """shopping.actualPaid""": """Tatsächlich bezahlt""",
  """shopping.grandTotal""": """Gesamtsumme""",
  """shopping.finishChecksOff""":
      """Wenn du den Einkauf beendest, werden diese Artikel auf ihren Listen abgehakt.""",
  """shopping.anyStore""": """Beliebiges Geschäft""",
  """shopping.editTotalsTitle""": """Summen des Einkaufs bearbeiten""",
  """shopping.editTotals""": """Summen bearbeiten""",
  """shopping.doneEditing""": """Fertig""",
  """shopping.putAwayTitle""": """Einräumen""",
  """shopping.putAwayFill""": """Auffüllen""",
  """shopping.putAwayFillHint""":
      """Füllt den Eintrag bis zum Zielwert auf. Tippe, um stattdessen eine Menge einzugeben.""",
  """shopping.putAwayMoveTo""": """Verschieben nach""",
  """shopping.putAwaySplitWith""": """Auch etwas einräumen in""",
  """shopping.putAwayPutIn""": """Einräumen in""",
  """shopping.putAwayRemove""": """Aus dieser Bestandsliste entfernen""",
  """shopping.notPutAway""": """Nicht eingeräumt""",
  """shopping.unknownInventory""": """Unbekannte Bestandsliste""",
  """shopping.remindersTitle""": """Erinnerungen""",
  """shopping.manageReminders""": """Erinnerungen verwalten""",
  """shopping.reminderGroupStart""": """Zu Beginn""",
  """shopping.reminderGroupAdvance""": """Zwischen Geschäften""",
  """shopping.reminderGroupEnd""": """Am Ende""",
  """shopping.noRemindersHere""": """Noch keine Erinnerungen hier.""",
  """shopping.noRemindersStep""":
      """Noch keine Erinnerungen für diesen Schritt.""",
  """shopping.addReminders""": """Erinnerungen hinzufügen""",
  """shopping.addReminderHint""": """Erinnerung hinzufügen""",
  """shopping.reminderWhen""": """Wann anzeigen""",
  """shopping.whenOnStart""": """Zu Beginn""",
  """shopping.whenOnStoreAdvance""": """Zwischen Geschäften""",
  """shopping.whenOnClose""": """Am Ende""",
  """shopping.add""": """Hinzufügen""",
  """shopping.reminderSaveFailed""":
      """Erinnerung konnte nicht gespeichert werden.""",
  """shopping.reminderDeleteFailed""":
      """Erinnerung konnte nicht gelöscht werden.""",
  """shopping.historyTitle""": """Einkaufsverlauf""",
  """shopping.scopeMine""": """Meine""",
  """shopping.scopeHouse""": """Haushalt""",
  """shopping.noStorePath""": """Kein Geschäft""",
  """shopping.loadMore""": """Mehr laden""",
  """shopping.noTripsYet""": """Noch keine Einkäufe.""",
  """shopping.noHouseTripsYet""": """Noch keine Einkäufe in diesem Haushalt.""",
  """shopping.loadHistoryFailed""": """Verlauf konnte nicht geladen werden.""",
  """shopping.deleteTrip""": """Einkauf löschen""",
  """shopping.deleteTripTitle""": """Einkauf löschen""",
  """shopping.deleteTripBody""":
      """Dieser Einkauf und seine Summen werden dauerhaft aus dem Einkaufsverlauf entfernt. Das kann nicht rückgängig gemacht werden.""",
  """shopping.tripDeleted""": """Einkauf gelöscht""",
  """shopping.deleteTripFailed""":
      """Der Einkauf konnte nicht gelöscht werden.""",
  """shopping.cancelledBadge""": """Abgebrochen""",
  """shopping.undoTrip""": """Einkauf rückgängig machen""",
  """shopping.undoTripTitle""": """Diesen Einkauf rückgängig machen?""",
  """shopping.undoTripBody""":
      """Alles, was bei diesem Einkauf abgehakt wurde, kommt zurück auf seine Liste, und was er euren Vorräten hinzugefügt hat, wird wieder abgezogen. Artikel, die seitdem geändert wurden, bleiben, wie sie sind.""",
  """shopping.undoTripDone""": """Einkauf rückgängig gemacht""",
  """shopping.undoTripConflict""":
      """Dieser Einkauf kann nicht mehr rückgängig gemacht werden""",
  """shopping.undoTripFailed""":
      """Der Einkauf konnte nicht rückgängig gemacht werden.""",
  """shopping.undoSkippedTitle""": """Einige Artikel wurden nicht verändert""",
  """shopping.undoSkippedBody""":
      """Der Einkauf wurde rückgängig gemacht, aber diese Artikel wurden nicht zurückgesetzt:""",
  """shopping.undoSkippedUnnamed""": """Ein Artikel""",
  """shopping.undoSkippedChanged""": """er wurde nach dem Einkauf geändert""",
  """shopping.undoSkippedGone""": """er wurde gelöscht""",
  """shopping.undoneBadge""": """Rückgängig gemacht""",
  """shopping.loadFailed""":
      """Etwas ist schiefgelaufen. Bitte versuche es erneut.""",
  """shopping.uncategorized""": """Ohne Kategorie""",
  """share.title""": """An Pantry senden""",
  """share.chooseHouse""": """Haus auswählen""",
  """share.choosePhotoDestination""": """Hochladen nach""",
  """share.photoBoardRoot""": """Fotowand""",
  """share.newFolder""": """Neuer Ordner""",
  """share.newFolderName""": """Ordnername""",
  """share.failedToCreateFolder""": """Ordner konnte nicht erstellt werden.""",
  """share.failedToOpenShare""":
      """Der geteilte Inhalt konnte nicht geöffnet werden.""",
  """share.noHouses""": """Keine Häuser verfügbar. Erstelle zuerst ein Haus.""",
  """recurrence.title""": """Wiederholung""",
  """recurrence.presets""": """Voreinstellungen""",
  """recurrence.daily""": """Täglich""",
  """recurrence.weekly""": """Wöchentlich""",
  """recurrence.monthly""": """Monatlich""",
  """recurrence.everyLabel""": """Alle""",
  """recurrence.unit""": """Einheit""",
  """recurrence.unitDays""": """Tage""",
  """recurrence.unitWeeks""": """Wochen""",
  """recurrence.unitMonths""": """Monate""",
  """recurrence.unitYears""": """Jahre""",
  """recurrence.repeatOn""": """Wiederholen am""",
  """recurrence.monthlyModeDays""": """Tage des Monats""",
  """recurrence.monthlyModeWeekday""": """Ein Wochentag im Monat""",
  """recurrence.monthDaysHint""":
      """Leer lassen, um jeden Monat am selben Tag zu wiederholen""",
  """recurrence.yearlyDate""": """Datum""",
  """recurrence.yearlyDateHint""":
      """Leer lassen, um jedes Jahr am selben Datum zu wiederholen""",
  """recurrence.pickDate""": """Datum wählen""",
  """recurrence.ends""": """Endet""",
  """recurrence.never""": """Nie""",
  """recurrence.after""": """Nach""",
  """recurrence.occurrences""": """Wiederholungen""",
  """recurrence.onDate""": """Am Datum""",
  """recurrence.countFromCompletion""":
      """Intervall ab dem Zeitpunkt der Erledigung berechnen""",
  """recurrence.countFromCompletionHintOff""":
      """Der Zeitplan ist fest: Der Eintrag erscheint zum nächsten geplanten Zeitpunkt wieder, unabhängig davon, wann du ihn abhakst.""",
  """recurrence.countFromCompletionHintOn""":
      """Der nächste Zeitpunkt wird ab dem Moment berechnet, in dem du den Eintrag abhakst, sodass er immer ein volles Intervall nach der Erledigung zurückkehrt.""",
  """recurrence.summary""": """Zusammenfassung""",
  """recurrence.notSet""": """nicht gesetzt""",
  """recurrence.set""": """gesetzt""",
  """recurrence.dayNames.monday""": """Montag""",
  """recurrence.dayNames.tuesday""": """Dienstag""",
  """recurrence.dayNames.wednesday""": """Mittwoch""",
  """recurrence.dayNames.thursday""": """Donnerstag""",
  """recurrence.dayNames.friday""": """Freitag""",
  """recurrence.dayNames.saturday""": """Samstag""",
  """recurrence.dayNames.sunday""": """Sonntag""",
  """recurrence.dayAbbr.mo""": """Mo""",
  """recurrence.dayAbbr.tu""": """Di""",
  """recurrence.dayAbbr.we""": """Mi""",
  """recurrence.dayAbbr.th""": """Do""",
  """recurrence.dayAbbr.fr""": """Fr""",
  """recurrence.dayAbbr.sa""": """Sa""",
  """recurrence.dayAbbr.su""": """So""",
  """recurrence.ordinal.first""": """Erster""",
  """recurrence.ordinal.second""": """Zweiter""",
  """recurrence.ordinal.third""": """Dritter""",
  """recurrence.ordinal.fourth""": """Vierter""",
  """recurrence.ordinal.last""": """Letzter""",
  """recurrence.ordinalInline.first""": """ersten""",
  """recurrence.ordinalInline.second""": """zweiten""",
  """recurrence.ordinalInline.third""": """dritten""",
  """recurrence.ordinalInline.fourth""": """vierten""",
  """recurrence.ordinalInline.last""": """letzten""",
  """sync.offline""": """Offline""",
  """sync.syncing""": """Änderungen werden synchronisiert…""",
  """sync.synced""": """Alle Änderungen gespeichert""",
  """sync.syncError""": """Synchronisierung fehlgeschlagen""",
  """sync.failedOne""":
      """Eine Änderung konnte nicht gespeichert werden: Der Server hat wiederholt Fehler gemeldet.""",
  """sync.retry""": """Erneut versuchen""",
  """markdownEditor.editSource""": """Markdown""",
  """markdownEditor.editRich""": """Rich-Text""",
  """markdownEditor.insertTable""": """Tabelle einfügen""",
  """markdownEditor.tableColumns""": """Spalten""",
  """markdownEditor.tableRows""": """Zeilen""",
  """markdownEditor.insert""": """Einfügen""",
  """markdownEditor.addTableRow""": """Zeile hinzufügen""",
  """markdownEditor.addTableColumn""": """Spalte hinzufügen""",
  """markdownEditor.removeTableRow""": """Zeile entfernen""",
  """markdownEditor.removeTableColumn""": """Spalte entfernen""",
  """markdownEditor.deleteTable""": """Tabelle löschen""",
  """markdownEditor.editTable""": """Tabelle bearbeiten""",
  """markdownEditor.doneEditingTable""": """Fertig""",
  """wear.notSignedIn""": """Melde dich auf deinem Telefon an""",
  """wear.changeList""": """Liste wechseln""",
  """wear.progression""": """Verlauf""",
  """wear.done""": """Erledigt""",
  """wear.skipped""": """Entfernt""",
  """wear.account""": """Konto""",
  """wear.markDone""": """Als erledigt markieren""",
  """wear.markUndone""": """Als offen markieren""",
  """wear.repeats""": """Wiederholung""",
  """wear.openOnPhone""": """Auf dem Telefon öffnen""",
  """wear.openedOnPhone""": """Schau auf dein Telefon""",
  """wear.openOnPhoneFailed""": """Telefon nicht erreichbar""",
  """wear.addedBy""": """Hinzugefügt von""",
  """wear.added""": """Hinzugefügt""",
  """wear.updated""": """Aktualisiert""",
  """wear.tasks""": """Aufgaben""",
  """wear.nothingToCheckOff""": """Nichts zum Abhaken""",
  """wear.nothingRemoved""": """Nichts entfernt""",
  """wear.allTasksDone""": """Alles erledigt""",
  """wear.emptyNote""": """Diese Notiz ist leer""",
  """wear.noLists""": """Noch keine Listen hier""",
  """wear.setupTitle""": """Pantry einrichten""",
  """wear.setupBody""":
      """Melde dich vom Telefon aus an — hier musst du nichts tippen.""",
  """wear.setupNoLink""": """Keine Telefonverbindung""",
  """wear.setupNoLinkBody""":
      """Diese Uhr erreicht kein Telefon. Pantry braucht eins zum Anmelden.""",
  """wear.setupNoPhone""": """Telefon verbinden""",
  """wear.setupNoPhoneBody""":
      """Nimm dein Telefon näher und lass diesen Bildschirm offen.""",
  """wear.setupPhoneSignedOut""": """Melde dich zuerst auf dem Telefon an""",
  """wear.setupPhoneSignedOutBody""":
      """Dein Telefon ist noch nicht bei Pantry angemeldet.""",
  """wear.setupSyncing""": """Deine Listen kommen""",
  """wear.setupSyncingBody""": """Fast fertig.""",
  """wear.signOutWait""": """Erst senden""",
  """wear.signOutSending""": """Wird gesendet …""",
  """wear.signOutAnyway""": """Trotzdem abmelden""",
  """wear.signOutTitle""": """Abmelden?""",
  """wear.signOutBody""":
      """Diese Uhr vergisst dein Haus. Dein Telefon bleibt angemeldet.""",
  """wear.house""": """Haus""",
  """wear.noHouses""": """Noch keine Häuser""",
  """wear.settings""": """Einstellungen""",
  """wear.refreshInterval""": """Aktualisieren""",
  """wear.refreshOff""": """Aus""",
  """wear.allSaved""": """Alles gesichert""",
  """wear.agoJustNow""": """gerade eben""",
  """wear.setUpAgain""": """Neu einrichten""",
  """wear.sessionExpiredShort""":
      """Dein Telefon muss diese Uhr erneut anmelden.""",
  """wear.privateTrip""": """Privater Einkauf""",
  """wear.needsConnection""": """Braucht eine Verbindung""",
  """wear.needsWifi""": """Server braucht WLAN""",
  """wear.pickAList""": """Erst eine Liste wählen""",
  """wear.chipsTitle""": """Chips auf dieser Uhr""",
  """wear.noStoresHere""": """Noch keine Geschäfte""",
  """wear.hereNow""": """Hier""",
  """wear.advanceFailed""": """Weitergehen ging nicht""",
  """wear.finishFailed""": """Einkauf ließ sich nicht beenden""",
  """wear.startMyOwn""": """Eigenen starten""",
  """wear.joinFailed""": """Beitritt ging nicht""",
  """wear.sharedTrip""": """Gemeinsamer Einkauf""",
  """wear.leaveTripBody""": """Der Einkauf läuft für die anderen weiter.""",
  """wear.leaveFailed""": """Verlassen ging nicht""",
  """wear.cancelTripBody""":
      """Endet für alle. Nichts Abgehakte landet auf euren Listen.""",
  """wear.cancelFailed""": """Abbrechen ging nicht""",
  """wear.notBilled""": """Nicht gesetzt""",
  """wear.currency""": """Währung""",
  """wear.notANumber""": """Nur Zahlen""",
  """wear.crown""": """Krone""",
  """wear.crownScrollsList""": """Liste scrollen""",
  """wear.crownTurnsPages""": """Seiten wechseln""",
  """wear.undoWindow""": """Rückgängig""",
  """wear.undoOff""": """Aus""",
  """wear.qrSignIn""": """Mit QR anmelden""",
  """wear.qrServer""": """Dein Server""",
  """wear.qrServerHint""": """cloud.example.com""",
  """wear.qrShowCode""": """Code zeigen""",
  """wear.qrUnreachable""": """Server nicht erreichbar""",
  """wear.qrExpired""": """Der Code ist abgelaufen""",
  """wear.qrNotSaved""":
      """Anmeldung konnte auf dieser Uhr nicht gespeichert werden""",
  """wear.qrStartOver""": """Neu beginnen""",
  """wear.certUntrustedShort""": """Server nicht geprüft""",
  """wear.serverMovedShort""": """Serveradresse geändert""",
  """wear.trustCertificate""": """Zertifikat vertrauen""",
  """wear.certTrust""": """Vertrauen""",
  """wear.certUnreadable""": """Zertifikat des Servers nicht lesbar""",
  """wear.notifications""": """Mitteilungen""",
  """wear.notificationsAllowed""": """Erlaubt""",
  """wear.notificationsBlocked""": """Blockiert""",
  """wear.shoppingTripChip""": """Einkauf""",
  """wear.followPhone""": """Wie auf dem Handy""",
  """wear.accent""": """Akzentfarbe""",
  """wear.accentServer""": """Deine Nextcloud-Farbe""",
  """wear.accentApp""": """Pantry-Farbe""",
  """wear.stockClose""": """Anpassen beenden""",
  """wear.nothingNeedsRestock""": """Nichts muss nachgekauft werden""",
  """watch.title""": """Uhr""",
  """watch.requestWarning""":
      """Erlaube das nur, wenn die Uhr dir gehört. Sie erhält denselben Zugriff auf deinen Haushalt wie dieses Telefon.""",
  """watch.allow""": """Erlauben""",
  """watch.deny""": """Ablehnen""",
  """watch.transferring""": """Uhr wird angemeldet""",
  """watch.transferringBody""":
      """Lass diesen Bildschirm offen, bis es fertig ist.""",
  """watch.pairedSnack""": """Deine Uhr ist angemeldet""",
  """watch.pairFailedSnack""": """Uhr nicht erreichbar""",
  """watch.waitingBody""":
      """Öffne Pantry auf deiner Uhr und tippe auf „Auf dem Telefon öffnen“. Die Anfrage erscheint dann hier.""",
  """watch.pairedBody""":
      """Deine Uhr ist angemeldet und bleibt mit diesem Telefon im Gleichschritt.""",
  """watch.pairedStatus""": """Angemeldet""",
  """watch.unnamedWatch""": """Deine Uhr""",
  """watch.unpair""": """Uhr entkoppeln""",
  """watch.unpairSubtitle""":
      """Diese Uhr abmelden und nicht mehr mit ihr synchronisieren""",
  """watch.unpairTitle""": """Diese Uhr entkoppeln?""",
  """watch.unpairBody""":
      """Die Uhr meldet sich ab und vergisst deinen Haushalt. Du kannst sie jederzeit neu einrichten.""",
  """watch.chipsTitle""": """Artikeldetails auf der Uhr""",
  """watch.chipsBody""":
      """Die Uhr wählt ihre Artikeldetails selbst, unter Chips auf dieser Uhr in ihren Einstellungen. Änderungen auf diesem Handy lassen die Uhr unverändert.""",
  """watchTips.section""": """Tipps""",
  """watchTips.sectionBody""":
      """Kurze Anleitungen dazu, wie die Uhren-App am Handgelenk funktioniert.""",
  """watchTips.stepsLabel""": """Schritt für Schritt""",
  """watchTips.pairTitle""": """Uhr einrichten""",
  """watchTips.pairSubtitle""": """Die Uhr über dieses Telefon anmelden""",
  """watchTips.pairBody""":
      """Auf einer Uhr tippt sich ein Passwort schlecht, deshalb übernimmt sie die Anmeldung von diesem Telefon. Am Handgelenk wird nichts getippt.""",
  """watchTips.pairStep1""":
      """Öffne Pantry auf deiner Uhr. Sie zeigt einen Einrichtungsbildschirm.""",
  """watchTips.pairStep2""":
      """Tippe auf „Auf dem Telefon öffnen“. Die Uhr bittet dieses Telefon zu übernehmen.""",
  """watchTips.pairStep3""":
      """Entsperre dieses Telefon und tippe bei der Anfrage, die hier erscheint, auf „Erlauben“.""",
  """watchTips.pairStep4""":
      """Lass diesen Bildschirm offen, bis dort steht, dass die Uhr angemeldet ist.""",
  """watchTips.pairNote""":
      """Kein Telefon zur Hand? Die Uhr kann stattdessen einen QR-Code zeigen. Scanne ihn mit einer beliebigen Kamera und schließe die Anmeldung im Browser ab, der sich öffnet.""",
  """watchTips.itemsTitle""": """Dinge abhaken""",
  """watchTips.itemsSubtitle""":
      """Tippen zum Abhaken, halten für die Details""",
  """watchTips.itemsBody""":
      """Die Zeile in der Mitte des Bildschirms ist die, auf die dein Tippen wirkt. Alles, was du mit einem Eintrag tun kannst, hängt an dieser Zeile.""",
  """watchTips.itemsStep1""":
      """Tippe auf die mittlere Zeile, um sie abzuhaken. Noch einmal tippen holt sie zurück.""",
  """watchTips.itemsStep2""":
      """Um die Zeile herum läuft ein Ring ab, solange die Änderung noch zurückzunehmen ist. Tippst du in diesem Fenster erneut, wird gar nichts geschrieben.""",
  """watchTips.itemsStep3""":
      """Halte eine Zeile gedrückt, um sie zu öffnen. Menge, Preis, Kategorie und Notizen stehen dort, dazu eine Schaltfläche, die den Eintrag auf diesem Telefon öffnet.""",
  """watchTips.itemsNote""":
      """Tippst du auf eine Zeile, die nicht in der Mitte ist, rückt sie einfach dorthin. Erst das nächste Tippen wirkt, ein Danebengreifen kostet also nur ein Stück Scrollen.""",
  """watchTips.pagesTitle""": """Zurechtfinden""",
  """watchTips.pagesSubtitle""":
      """Zwischen Seiten wischen, wieder hinauswischen""",
  """watchTips.pagesBody""":
      """Die Uhren-App ist eine Reihe bildschirmfüllender Seiten unter einer Titelzeile. Es gibt kein Menü zu öffnen.""",
  """watchTips.pagesStep1""":
      """Wische seitwärts, um zwischen deiner Liste, der Fotowand, der Notizwand und der Kontoseite zu wechseln.""",
  """watchTips.pagesStep2""":
      """Die Balken unter dem Titel zeigen, wie viele Seiten es gibt und auf welcher du bist.""",
  """watchTips.pagesStep3""":
      """Wische vom Bildschirmrand herein, um alles wieder zu verlassen, was du geöffnet hast.""",
  """watchTips.pagesNote""":
      """Der Titel nennt immer die Seite, auf der du bist, und die Zeile darunter die Gruppe, zu der die mittlere Zeile gehört.""",
  """watchTips.listsTitle""": """Liste wechseln""",
  """watchTips.listsSubtitle""": """Tippe oben auf den Titel""",
  """watchTips.listsBody""":
      """Der Name oben auf dem Bildschirm ist eine Schaltfläche. Ein Tippen darauf öffnet die zwei Dinge, für die man eine Liste verlässt.""",
  """watchTips.listsStep1""":
      """Tippe oben auf dem Bildschirm auf den Listennamen.""",
  """watchTips.listsStep2""":
      """Darunter klappen zwei Schaltflächen auf, „Einkaufen starten“ und „Liste wechseln“.""",
  """watchTips.listsStep3""":
      """Tippe auf „Liste wechseln“ und wähle eine andere, oder „Alle Listen“, um alles auf einmal zu sehen.""",
  """watchTips.listsNote""":
      """Die Schaltflächen klappen nach ein paar Sekunden von selbst wieder zu, versehentliches Tippen auf den Titel kostet also nichts.""",
  """watchTips.shoppingTitle""": """Einen Einkauf gehen""",
  """watchTips.shoppingSubtitle""":
      """Die Läden ablaufen, das Telefon in der Tasche""",
  """watchTips.shoppingBody""":
      """Ein Einkauf macht aus der Uhr eine Einkaufsbegleitung. Die Seiten werden zu denen, die du im Gang brauchst, und der Haushalt kann mitverfolgen.""",
  """watchTips.shoppingStep1""":
      """Tippe auf den Titel, dann auf „Einkaufen starten“. Wähle die Listen, die Läden und ob Mitbewohner den Einkauf sehen.""",
  """watchTips.shoppingStep2""":
      """Die Seiten werden zum Einkauf selbst, je eine für den Stand, die Liste, das Gekaufte und das Übersprungene.""",
  """watchTips.shoppingStep3""":
      """Hake unterwegs ab. Übersprungenes landet auf einer eigenen Seite und kommt mit einem Tippen zurück auf die Liste.""",
  """watchTips.shoppingStep4""":
      """Beim Verlassen eines Ladens fragt die Uhr, was die Kasse berechnet hat, und schickt dich weiter zum nächsten.""",
  """watchTips.shoppingStep5""":
      """Nach dem letzten Laden zeigt „Einkauf abschließen“ die Summe, bevor irgendetwas geschlossen wird.""",
  """watchTips.shoppingNote""":
      """Ein Tippen auf einen Laden auf der Standseite bringt den Einkauf direkt dorthin, rückwärts wie vorwärts, ein Umweg ist also eine Korrektur und kein Neuanfang.""",
  """watchTips.crownTitle""": """Die Krone drehen""",
  """watchTips.crownSubtitle""":
      """Die Liste scrollen oder die Seiten wechseln""",
  """watchTips.crownBody""":
      """Ein Dreh an der Krone oder der drehbaren Lünette scrollt die Liste vor dir und hält deinen Finger von dem fern, was du gerade liest.""",
  """watchTips.crownStep1""":
      """Dreh die Krone, um die Liste Zeile für Zeile durchzugehen. Die Zeile, auf der sie landet, ist die, auf die ein Tippen wirkt.""",
  """watchTips.crownStep2""":
      """Damit ein Dreh stattdessen die Seiten wechselt, öffne auf der Uhr „Konto“, dann „Einstellungen“, dann „Krone“.""",
  """watchTips.crownNote""":
      """Ein Dreh tut immer nur eines. Gibst du die Krone den Seiten, werden Listen nur noch mit dem Finger gescrollt.""",
  """watchTips.offlineTitle""": """Sie läuft ohne Empfang""",
  """watchTips.offlineSubtitle""": """Auch im kalten Gang weiter abhaken""",
  """watchTips.offlineBody""":
      """Die Uhr hält eine eigene Kopie deines Haushalts, sie öffnet und arbeitet also auch ohne alles in Reichweite. Kein Telefon, kein WLAN, kein Datentarif für die Uhr.""",
  """watchTips.offlineStep1""":
      """Ein kleiner Punkt oben auf dem Bildschirm heißt, dass alles Getane gespeichert ist.""",
  """watchTips.offlineStep2""":
      """Eine Wolke mit einer Zahl daneben heißt, dass so viele Änderungen auf eine Verbindung warten.""",
  """watchTips.offlineStep3""":
      """Sie gehen von selbst raus, sobald die Uhr wieder in Reichweite ist. Es gibt nichts zu drücken.""",
  """watchTips.tileTitle""": """Eine Liste einen Wisch entfernt""",
  """watchTips.tileSubtitle""": """Die Pantry-Kachel hinzufügen""",
  """watchTips.tileBody""":
      """Kacheln sind die Bildschirme neben deinem Zifferblatt. Pantry veröffentlicht eine, die deine Listen nennt, damit eine Liste einen Wisch statt einen App-Start entfernt ist.""",
  """watchTips.tileStep1""":
      """Wische vom Zifferblatt aus seitwärts, bis du bei den Kacheln bist.""",
  """watchTips.tileStep2""":
      """Halte gedrückt, tippe auf das Plus und wähle Pantry aus der Liste.""",
  """watchTips.tileStep3""":
      """Tippe auf der Kachel auf eine Liste, um die App direkt darauf zu öffnen.""",
  """tour.switcherTitle""": """Listen hier wechseln""",
  """tour.switcherBody""":
      """Tippe auf den Namen der Liste, um zu einer anderen zu wechseln oder eine neue anzulegen.""",
  """tour.composeTitle""": """Einen Eintrag hinzufügen""",
  """tour.composeBody""":
      """Tippe hier ein, was du brauchst, und füge es hinzu. Die Chips darüber legen Kategorie, Menge und mehr fest.""",
  """tour.menuTitle""": """Alles in einem Menü""",
  """tour.menuBodyTouch""":
      """Halte den Eintrag gedrückt, um alles zu sehen, was du damit tun kannst.""",
  """tour.menuBodyPointer""":
      """Klicke den Eintrag mit rechts an, um alles zu sehen, was du damit tun kannst.""",
  """tour.swipeTitle""": """Wischen für schnelle Aktionen""",
  """tour.swipeBody""":
      """Wische den Eintrag nach rechts, um ihn abzuhaken, oder nach links, um ihn zu entfernen oder zu archivieren. Wische ganz durch, um es sofort zu tun.""",
  """tour.hoverTitle""": """Schnelle Aktionen beim Darüberfahren""",
  """tour.hoverBody""":
      """Zeige mit der Maus auf den Eintrag, und seine schnellen Aktionen erscheinen an seiner Ecke.""",
  """tour.listMenuTitle""": """Das Menü deiner Liste""",
  """tour.listMenuBody""":
      """Tippe auf ⋮ für Sortierung und Ansicht, Auswahl, die Einstellungen der Liste sowie ihre Kategorien, Geschäfte und Labels.""",
  """tour.stockStepperTitle""": """Zähle, was du hast""",
  """tour.stockStepperBody""":
      """Tippe auf − oder +, um einzeln zu zählen. Halte − gedrückt, wenn alles weg ist, oder halte + gedrückt, um bis zum Maximum aufzufüllen.""",
  """tour.stockAmountTitle""": """Menge eintippen""",
  """tour.stockAmountBody""":
      """Halte die Menge gedrückt, um sie von Hand einzutippen.""",
  """tour.tripCheckTitle""": """Im Wagen?""",
  """tour.tripCheckBodyTouch""":
      """Wische den Eintrag nach rechts, um ihn abzuhaken.""",
  """tour.tripCheckBodyPointer""":
      """Ziehe den Eintrag nach rechts, um ihn abzuhaken.""",
  """tour.tripDropTitle""": """Diesmal nicht?""",
  """tour.tripDropBodyTouch""":
      """Wische den Eintrag nach links, um ihn aus diesem Einkauf zu nehmen. Er bleibt auf deiner Liste.""",
  """tour.tripDropBodyPointer""":
      """Ziehe den Eintrag nach links, um ihn aus diesem Einkauf zu nehmen. Er bleibt auf deiner Liste.""",
  """tour.gotIt""": """Verstanden""",
  """tour.expandTitle""": """Mehr als nur ein Name?""",
  """tour.expandBody""":
      """Erweitere die Eingabeleiste zum vollen Formular für Menge, Kategorie, Notizen und mehr.""",
  """tour.gridMenuTitle""": """Alles für diese Liste""",
  """tour.gridMenuBody""":
      """Jede Kachel ist eine Gruppe. Tippe darauf, um zu sehen, was darin ist, oder um es gleich zu tun.""",
  """tour.selectionTitle""": """Auswählen""",
  """tour.selectionBodyTouch""":
      """Tippe auf Einträge, um sie aus- oder abzuwählen. Die Leiste unten wirkt auf alles Ausgewählte.""",
  """tour.selectionBodyPointer""":
      """Klicke auf Einträge, um sie aus- oder abzuwählen. Die Schaltflächen hier oben wirken auf alles Ausgewählte.""",
  """tour.navSearchTitle""": """Die Suche ist hier unten""",
  """tour.navSearchBody""":
      """Die Suche sitzt unten, in Reichweite deines Daumens. Tippe darauf, um diese Liste zu durchsuchen. Was diese Schaltflächen enthalten, legst du in den Einstellungen fest.""",
  """tour.searchFieldTitle""": """Suchen und filtern""",
  """tour.searchFieldBody""":
      """Gib Wörter in beliebiger Reihenfolge ein, mit oder ohne Akzente. Tippe einen Filter wie etikett:dringend oder laden:aldi und drücke die Leertaste, um ihn zum Filter zu machen.""",
  """imageActions.download""": """Herunterladen""",
  """imageActions.share""": """Teilen""",
  """imageActions.preparing""": """Bild wird geladen…""",
  """imageActions.saved""": """Bild gespeichert""",
  """imageActions.saveFailed""": """Bild konnte nicht gespeichert werden""",
  """imageActions.shareFailed""": """Bild konnte nicht geteilt werden""",
  """sharing.action""": """Mit Personen teilen""",
  """sharing.title""": """Geteilt mit""",
  """sharing.hint""":
      """Personen, mit denen du teilst, sehen dies auch dann, wenn sie es sonst nicht könnten. Nur Personen aus diesem Haushalt können hinzugefügt werden.""",
  """sharing.listHint""":
      """Wähle, wer im Haushalt diese Liste sehen kann und ob er sie bearbeiten darf""",
  """sharing.empty""": """Mit niemandem geteilt""",
  """sharing.add""": """Person hinzufügen""",
  """sharing.addTitle""": """Teilen mit""",
  """sharing.noOneToAdd""":
      """Sonst niemand im Haushalt, mit dem du teilen kannst""",
  """sharing.canView""": """Kann ansehen""",
  """sharing.canEdit""": """Kann bearbeiten""",
  """sharing.saved""": """Freigabe aktualisiert""",
  """sharing.loadFailed""": """Konnte nicht laden, mit wem dies geteilt ist""",
  """sharing.saveFailed""": """Konnte nicht ändern, mit wem dies geteilt ist""",
  """sharing.notAllowed""":
      """Du kannst nicht ändern, mit wem dies geteilt ist""",
  """sharing.notMember""":
      """Du kannst nur mit Personen aus diesem Haushalt teilen""",
};
