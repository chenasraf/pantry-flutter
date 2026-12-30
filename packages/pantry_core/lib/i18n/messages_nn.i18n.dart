// GENERATED FILE, do not edit!
// ignore_for_file: annotate_overrides, non_constant_identifier_names, prefer_single_quotes, unused_element, unused_field, unnecessary_string_interpolations, unnecessary_brace_in_string_interps
import 'package:i18n/i18n.dart' as i18n;
import 'messages.i18n.dart';

String get _languageCode => 'nn';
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

class MessagesNn extends Messages {
  const MessagesNn();
  String get locale => "nn";
  String get languageCode => "nn";
  CommonMessagesNn get common => CommonMessagesNn(this);
  LoginMessagesNn get login => LoginMessagesNn(this);
  HomeMessagesNn get home => HomeMessagesNn(this);
  NavMessagesNn get nav => NavMessagesNn(this);
  WidgetMessagesNn get widget => WidgetMessagesNn(this);
  OnboardingMessagesNn get onboarding => OnboardingMessagesNn(this);
  NotificationsIntroMessagesNn get notificationsIntro =>
      NotificationsIntroMessagesNn(this);
  AboutMessagesNn get about => AboutMessagesNn(this);
  SettingsMessagesNn get settings => SettingsMessagesNn(this);
  NotificationsMessagesNn get notifications => NotificationsMessagesNn(this);
  CategoriesMessagesNn get categories => CategoriesMessagesNn(this);
  CustomFieldsMessagesNn get customFields => CustomFieldsMessagesNn(this);
  StoresMessagesNn get stores => StoresMessagesNn(this);
  LabelsMessagesNn get labels => LabelsMessagesNn(this);
  ChecklistsMessagesNn get checklists => ChecklistsMessagesNn(this);
  ListKindsMessagesNn get listKinds => ListKindsMessagesNn(this);
  TemplatesMessagesNn get templates => TemplatesMessagesNn(this);
  StockMessagesNn get stock => StockMessagesNn(this);
  NotesWallMessagesNn get notesWall => NotesWallMessagesNn(this);
  PhotoBoardMessagesNn get photoBoard => PhotoBoardMessagesNn(this);
  ShoppingMessagesNn get shopping => ShoppingMessagesNn(this);
  ShareMessagesNn get share => ShareMessagesNn(this);
  RecurrenceMessagesNn get recurrence => RecurrenceMessagesNn(this);
  SyncMessagesNn get sync => SyncMessagesNn(this);
  MarkdownEditorMessagesNn get markdownEditor => MarkdownEditorMessagesNn(this);
  WearMessagesNn get wear => WearMessagesNn(this);
  WatchMessagesNn get watch => WatchMessagesNn(this);
  WatchTipsMessagesNn get watchTips => WatchTipsMessagesNn(this);
  TourMessagesNn get tour => TourMessagesNn(this);
  ImageActionsMessagesNn get imageActions => ImageActionsMessagesNn(this);
  SharingMessagesNn get sharing => SharingMessagesNn(this);
}

class CommonMessagesNn extends CommonMessages {
  final MessagesNn _parent;
  const CommonMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Vis"
  /// ```
  String get scopeFilter => """Vis""";

  /// ```dart
  /// "Alt"
  /// ```
  String get scopeEverything => """Alt""";

  /// ```dart
  /// "Berre globale"
  /// ```
  String get scopeGlobalOnly => """Berre globale""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get appTitle => """Pantry""";

  /// ```dart
  /// "Legg til"
  /// ```
  String get add => """Legg til""";

  /// ```dart
  /// "Avbryt"
  /// ```
  String get cancel => """Avbryt""";

  /// ```dart
  /// "Slett"
  /// ```
  String get delete => """Slett""";

  /// ```dart
  /// "Lagre"
  /// ```
  String get save => """Lagre""";

  /// ```dart
  /// "Prøv på nytt"
  /// ```
  String get retry => """Prøv på nytt""";

  /// ```dart
  /// "Oppfrisk"
  /// ```
  String get refresh => """Oppfrisk""";

  /// ```dart
  /// "Logg ut"
  /// ```
  String get logout => """Logg ut""";

  /// ```dart
  /// "Lastar..."
  /// ```
  String get loading => """Lastar...""";

  /// ```dart
  /// "Feil"
  /// ```
  String get error => """Feil""";

  /// ```dart
  /// "Kopier"
  /// ```
  String get copy => """Kopier""";

  /// ```dart
  /// "Kopiert"
  /// ```
  String get copied => """Kopiert""";

  /// ```dart
  /// "Ferdig"
  /// ```
  String get closeDialog => """Ferdig""";

  /// ```dart
  /// "Lukk"
  /// ```
  String get dismiss => """Lukk""";

  /// ```dart
  /// "Fjern"
  /// ```
  String get remove => """Fjern""";

  /// ```dart
  /// "Ingenting passar med søket."
  /// ```
  String get noSearchResults => """Ingenting passar med søket.""";

  /// ```dart
  /// "Vel alle"
  /// ```
  String get selectAll => """Vel alle""";

  /// ```dart
  /// "Fjern utvalet"
  /// ```
  String get clearSelection => """Fjern utvalet""";

  /// ```dart
  /// "Vel"
  /// ```
  String get select => """Vel""";

  /// ```dart
  /// "${_plural(count, one: '1 vald', many: '$count vald')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 vald', many: '$count vald')}""";

  /// ```dart
  /// "Søk"
  /// ```
  String get search => """Søk""";

  /// ```dart
  /// "Tøm"
  /// ```
  String get clear => """Tøm""";

  /// ```dart
  /// "Meir"
  /// ```
  String get more => """Meir""";

  /// ```dart
  /// "Sorter"
  /// ```
  String get sort => """Sorter""";

  /// ```dart
  /// "Du har ikkje tilgang til å gjere det"
  /// ```
  String get permissionDenied => """Du har ikkje tilgang til å gjere det""";

  /// ```dart
  /// "Ingen tilgang"
  /// ```
  String get noAccessTitle => """Ingen tilgang""";

  /// ```dart
  /// "Du har ikkje tilgang til noko i dette huset enno. Ein administrator kan gi deg tilgang gjennom Pantry-nettappen."
  /// ```
  String get noAccessBody =>
      """Du har ikkje tilgang til noko i dette huset enno. Ein administrator kan gi deg tilgang gjennom Pantry-nettappen.""";

  /// ```dart
  /// "Innlogginga har gått ut"
  /// ```
  String get sessionExpiredTitle => """Innlogginga har gått ut""";

  /// ```dart
  /// "Tenaren godtek ikkje innlogginga di lenger. Dataa dine er framleis her, og alle endringar ventar til du loggar inn att."
  /// ```
  String get sessionExpiredBody =>
      """Tenaren godtek ikkje innlogginga di lenger. Dataa dine er framleis her, og alle endringar ventar til du loggar inn att.""";

  /// ```dart
  /// "Logg inn att"
  /// ```
  String get signInAgain => """Logg inn att""";

  /// ```dart
  /// "Tenaradressa er endra"
  /// ```
  String get serverMovedTitle => """Tenaradressa er endra""";

  /// ```dart
  /// "Tenaren din svarar no på ${address}. Endringane dine ventar her til appen brukar den nye adressa."
  /// ```
  String serverMovedBody(String address) =>
      """Tenaren din svarar no på ${address}. Endringane dine ventar her til appen brukar den nye adressa.""";

  /// ```dart
  /// "Tenaren din sender endringar vidare til ei anna adresse, så dei kan ikkje lagrast. Dei ventar her til du loggar inn att med den gjeldande adressa til tenaren."
  /// ```
  String get serverMovedUnknownBody =>
      """Tenaren din sender endringar vidare til ei anna adresse, så dei kan ikkje lagrast. Dei ventar her til du loggar inn att med den gjeldande adressa til tenaren.""";

  /// ```dart
  /// "Bruk ny adresse"
  /// ```
  String get useNewAddress => """Bruk ny adresse""";
}

class LoginMessagesNn extends LoginMessages {
  final MessagesNn _parent;
  const LoginMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Koble til Nextcloud-instansen din"
  /// ```
  String get connectToNextcloud => """Koble til Nextcloud-instansen din""";

  /// ```dart
  /// "Tenaradresse"
  /// ```
  String get serverUrl => """Tenaradresse""";

  /// ```dart
  /// "sky.example.com"
  /// ```
  String get serverUrlHint => """sky.example.com""";

  /// ```dart
  /// "Koble til"
  /// ```
  String get connect => """Koble til""";

  /// ```dart
  /// """
  /// Ventar på autentisering...
  /// Fullfør innlogginga i nettlesaren din.
  /// """
  /// ```
  String get waitingForAuth => """Ventar på autentisering...
Fullfør innlogginga i nettlesaren din.""";

  /// ```dart
  /// "Kunne ikkje koble til tenaren. Sjekk at adressa er korrekt."
  /// ```
  String get couldNotConnect =>
      """Kunne ikkje koble til tenaren. Sjekk at adressa er korrekt.""";

  /// ```dart
  /// "Innlogginga mislukkast. Prøv igjen."
  /// ```
  String get loginFailed => """Innlogginga mislukkast. Prøv igjen.""";

  /// ```dart
  /// "Sjå detaljar"
  /// ```
  String get seeDetails => """Sjå detaljar""";

  /// ```dart
  /// "Feildetaljar"
  /// ```
  String get errorDetailsTitle => """Feildetaljar""";

  /// ```dart
  /// "Sertifikat ikkje godkjent"
  /// ```
  String get untrustedCertTitle => """Sertifikat ikkje godkjent""";

  /// ```dart
  /// "${host} brukar eit sertifikat som ikkje er godkjent av eininga di - som oftast er dette fordi det ikkje er sjølvsignert. Bekreft at fingeravtrykket stemmar med det administratoren av tenaren ga til deg før du vel å stole på det."
  /// ```
  String untrustedCertBody(String host) =>
      """${host} brukar eit sertifikat som ikkje er godkjent av eininga di - som oftast er dette fordi det ikkje er sjølvsignert. Bekreft at fingeravtrykket stemmar med det administratoren av tenaren ga til deg før du vel å stole på det.""";

  /// ```dart
  /// "Berre stol på sertifikatet viss du kjennar att fingeravtrykket. Å stole på eit sertifikat frå nokon uvedkommande kan la ein angripar lese trafikken din."
  /// ```
  String get untrustedCertWarning =>
      """Berre stol på sertifikatet viss du kjennar att fingeravtrykket. Å stole på eit sertifikat frå nokon uvedkommande kan la ein angripar lese trafikken din.""";

  /// ```dart
  /// "Stol på sertifikat"
  /// ```
  String get trustCertificate => """Stol på sertifikat""";

  /// ```dart
  /// "SHA-256 fingeravtrykk"
  /// ```
  String get certFingerprint => """SHA-256 fingeravtrykk""";

  /// ```dart
  /// "Emne"
  /// ```
  String get certSubject => """Emne""";

  /// ```dart
  /// "Utstedt av"
  /// ```
  String get certIssuer => """Utstedt av""";

  /// ```dart
  /// "Gyldig"
  /// ```
  String get certValidity => """Gyldig""";

  /// ```dart
  /// "Logg inn med eit app-passord i stadenfor"
  /// ```
  String get useAppPassword => """Logg inn med eit app-passord i stadenfor""";

  /// ```dart
  /// "Logg inn med nettlesaren i stadenfor"
  /// ```
  String get useBrowserLogin => """Logg inn med nettlesaren i stadenfor""";

  /// ```dart
  /// "Brukarnamn"
  /// ```
  String get username => """Brukarnamn""";

  /// ```dart
  /// "App passord"
  /// ```
  String get appPassword => """App passord""";

  /// ```dart
  /// "Lag eit app passord i Nextcloud under Innstillingar → Sikkerheit → Einingar & sesjonar. Bruk dette viss nettlesaren ikkje vil opne eller tenaren brukar eit sjølvsignert sertifikat."
  /// ```
  String get appPasswordHelp =>
      """Lag eit app passord i Nextcloud under Innstillingar → Sikkerheit → Einingar & sesjonar. Bruk dette viss nettlesaren ikkje vil opne eller tenaren brukar eit sjølvsignert sertifikat.""";

  /// ```dart
  /// "Skriv inn brukarnamn og app passord."
  /// ```
  String get appPasswordMissing => """Skriv inn brukarnamn og app passord.""";

  /// ```dart
  /// "Logg inn"
  /// ```
  String get signIn => """Logg inn""";

  /// ```dart
  /// "Kunne ikkje kople til tenaren. Sjekk adressa og nettverk- eller VPN-tilkoblinga di."
  /// ```
  String get couldNotReachServer =>
      """Kunne ikkje kople til tenaren. Sjekk adressa og nettverk- eller VPN-tilkoblinga di.""";

  /// ```dart
  /// "Tenaren tok for lang tid til å svare. Sjekk adressa og nettverk- eller VPN-tilkoblinga di."
  /// ```
  String get connectionTimeout =>
      """Tenaren tok for lang tid til å svare. Sjekk adressa og nettverk- eller VPN-tilkoblinga di.""";

  /// ```dart
  /// "Du er logga inn, men denne eininga klarte ikkje å lagre innlogginga. Tøm lagringa til Pantry i innstillingane på eininga, og logg inn på nytt."
  /// ```
  String get couldNotSaveSignIn =>
      """Du er logga inn, men denne eininga klarte ikkje å lagre innlogginga. Tøm lagringa til Pantry i innstillingane på eininga, og logg inn på nytt.""";

  /// ```dart
  /// "Klarte ikkje å lese sertifikatet til tenaren for å bekrefte det. Tilkoblinga kan vere ustabil, eller tenaren kan vere utilgjengeleg."
  /// ```
  String get certProbeFailed =>
      """Klarte ikkje å lese sertifikatet til tenaren for å bekrefte det. Tilkoblinga kan vere ustabil, eller tenaren kan vere utilgjengeleg.""";
}

class HomeMessagesNn extends HomeMessages {
  final MessagesNn _parent;
  const HomeMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Ingen hus enno."
  /// ```
  String get noHouses => """Ingen hus enno.""";

  /// ```dart
  /// "Hus er eit område for hushaldninga di. Opprett ditt fyrste hus for å kunne leggje til lister, bilete og notat."
  /// ```
  String get noHousesBody =>
      """Hus er eit område for hushaldninga di. Opprett ditt fyrste hus for å kunne leggje til lister, bilete og notat.""";

  /// ```dart
  /// "Opprett hus"
  /// ```
  String get createHouse => """Opprett hus""";

  /// ```dart
  /// "Namn på hus"
  /// ```
  String get houseName => """Namn på hus""";

  /// ```dart
  /// "Skildring (valfritt)"
  /// ```
  String get houseDescription => """Skildring (valfritt)""";

  /// ```dart
  /// "Klarte ikkje opprette hus"
  /// ```
  String get createHouseFailed => """Klarte ikkje opprette hus""";

  /// ```dart
  /// "Klarte ikkje laste hus"
  /// ```
  String get failedToLoadHouses => """Klarte ikkje laste hus""";

  /// ```dart
  /// "Pantry er ikkje installert"
  /// ```
  String get serverAppMissingTitle => """Pantry er ikkje installert""";

  /// ```dart
  /// "Denne appen er ein klient for Pantry-appen i Nextcloud. Det ser ut til at Pantry ikkje er installert på tenaren din enno. Spør administratoren om dei kan installere den frå Nextcloud app-butikken, eller installer den sjølv viss du har administratortilgang."
  /// ```
  String get serverAppMissingBody =>
      """Denne appen er ein klient for Pantry-appen i Nextcloud. Det ser ut til at Pantry ikkje er installert på tenaren din enno. Spør administratoren om dei kan installere den frå Nextcloud app-butikken, eller installer den sjølv viss du har administratortilgang.""";

  /// ```dart
  /// "Opne Nextcloud appar"
  /// ```
  String get openAppStore => """Opne Nextcloud appar""";

  /// ```dart
  /// "Lær meir"
  /// ```
  String get learnMore => """Lær meir""";
}

class NavMessagesNn extends NavMessages {
  final MessagesNn _parent;
  const NavMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Sjekkliste"
  /// ```
  String get checklists => """Sjekkliste""";

  /// ```dart
  /// "Sjekkliste"
  /// ```
  String get checklist => """Sjekkliste""";

  /// ```dart
  /// "Lister"
  /// ```
  String get lists => """Lister""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Fotovegg"
  /// ```
  String get photoBoard => """Fotovegg""";

  /// ```dart
  /// "Notatvegg"
  /// ```
  String get notesWall => """Notatvegg""";
}

class WidgetMessagesNn extends WidgetMessages {
  final MessagesNn _parent;
  const WidgetMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Vel lister"
  /// ```
  String get chooseListsTitle => """Vel lister""";

  /// ```dart
  /// "Vel kva lister denne widgeten viser."
  /// ```
  String get chooseListsSubtitle => """Vel kva lister denne widgeten viser.""";

  /// ```dart
  /// "Vel ei liste"
  /// ```
  String get chooseListTitle => """Vel ei liste""";

  /// ```dart
  /// "Vel lista denne widgeten viser."
  /// ```
  String get chooseListSubtitle => """Vel lista denne widgeten viser.""";

  /// ```dart
  /// "Ingen lister tilgjengelege."
  /// ```
  String get noLists => """Ingen lister tilgjengelege.""";

  /// ```dart
  /// "Gøym avkryssingsboksar"
  /// ```
  String get hideCheckbox => """Gøym avkryssingsboksar""";

  /// ```dart
  /// "Trykk på ein ting for å krysse han av. Trykk der avkryssingsboksen var for å opne tingen."
  /// ```
  String get hideCheckboxBody =>
      """Trykk på ein ting for å krysse han av. Trykk der avkryssingsboksen var for å opne tingen.""";
}

class OnboardingMessagesNn extends OnboardingMessages {
  final MessagesNn _parent;
  const OnboardingMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Neste"
  /// ```
  String get next => """Neste""";

  /// ```dart
  /// "Tilbake"
  /// ```
  String get back => """Tilbake""";

  /// ```dart
  /// "Hopp over"
  /// ```
  String get skip => """Hopp over""";

  /// ```dart
  /// "Kom i gang"
  /// ```
  String get done => """Kom i gang""";

  /// ```dart
  /// "Steg ${current} av ${total}"
  /// ```
  String stepLabel(int current, int total) => """Steg ${current} av ${total}""";

  /// ```dart
  /// "Kva er nytt"
  /// ```
  String get welcomeUpdateTitle => """Kva er nytt""";

  /// ```dart
  /// "Sjekklister har fått ein ny utsjånad"
  /// ```
  String get checklistsRedesignTitle =>
      """Sjekklister har fått ein ny utsjånad""";

  /// ```dart
  /// "Sjekklistesida har blit bygga opp på nytt med eit reinare oppsett, raskare måtar å leggje til oppføringar og hurtighandlingar på kvar rad. Dei neste sidene tek deg gjennom kva som er nytt."
  /// ```
  String get checklistsRedesignBody =>
      """Sjekklistesida har blit bygga opp på nytt med eit reinare oppsett, raskare måtar å leggje til oppføringar og hurtighandlingar på kvar rad. Dei neste sidene tek deg gjennom kva som er nytt.""";

  /// ```dart
  /// "Byt lister på toppen"
  /// ```
  String get checklistSelectorTitle => """Byt lister på toppen""";

  /// ```dart
  /// "Trykk på eit namnet eller ikonet til ei liste på toppen av skjermen for å byte mellom lister eller opprette ei ny liste."
  /// ```
  String get checklistSelectorBody =>
      """Trykk på eit namnet eller ikonet til ei liste på toppen av skjermen for å byte mellom lister eller opprette ei ny liste.""";

  /// ```dart
  /// "Trykk for å byte lister"
  /// ```
  String get checklistSelectorHint => """Trykk for å byte lister""";

  /// ```dart
  /// "Daglegvarer"
  /// ```
  String get mockListGroceries => """Daglegvarer""";

  /// ```dart
  /// "Jernvarebutikk"
  /// ```
  String get mockListHardware => """Jernvarebutikk""";

  /// ```dart
  /// "Helgetur"
  /// ```
  String get mockListWeekend => """Helgetur""";

  /// ```dart
  /// "${count} oppføringar"
  /// ```
  String mockItemCountSummary(int count) => """${count} oppføringar""";

  /// ```dart
  /// "Ny liste"
  /// ```
  String get newListLabel => """Ny liste""";

  /// ```dart
  /// "Sveip for snarhandlingar"
  /// ```
  String get swipeActionsTitle => """Sveip for snarhandlingar""";

  /// ```dart
  /// "Sveip ei oppføring mot høgre for å hake henne av, eller mot venstre for å fjerne eller arkivere henne. Sveip heilt over for å gjere det med ein gong, med Angre rett for handa om det var eit mistak."
  /// ```
  String get swipeActionsBody =>
      """Sveip ei oppføring mot høgre for å hake henne av, eller mot venstre for å fjerne eller arkivere henne. Sveip heilt over for å gjere det med ein gong, med Angre rett for handa om det var eit mistak.""";

  /// ```dart
  /// "Sveip mot venstre"
  /// ```
  String get swipeActionsHint => """Sveip mot venstre""";

  /// ```dart
  /// "Sveip mot høgre"
  /// ```
  String get swipeActionsHintBack => """Sveip mot høgre""";

  /// ```dart
  /// "Sveip heilt over"
  /// ```
  String get swipeActionsHintFull => """Sveip heilt over""";

  /// ```dart
  /// "Alt i éin meny"
  /// ```
  String get contextMenuTitle => """Alt i éin meny""";

  /// ```dart
  /// "Hald inne på ei oppføring, ei liste, eit notat eller eit bilete for å sjå alt du kan gjere med det. Med mus høgreklikkar du i staden."
  /// ```
  String get contextMenuBody =>
      """Hald inne på ei oppføring, ei liste, eit notat eller eit bilete for å sjå alt du kan gjere med det. Med mus høgreklikkar du i staden.""";

  /// ```dart
  /// "Hald inne"
  /// ```
  String get contextMenuHintTouch => """Hald inne""";

  /// ```dart
  /// "Ein raskare måte å leggje til oppføringar"
  /// ```
  String get addItemsTitle => """Ein raskare måte å leggje til oppføringar""";

  /// ```dart
  /// "Trykk på feltet ved bunnen for å skrive inn ei ny oppføring, merk det med ein kategori, mengd, gjentaking eller bilete ved å bruke brikkene over."
  /// ```
  String get addItemsBody =>
      """Trykk på feltet ved bunnen for å skrive inn ei ny oppføring, merk det med ein kategori, mengd, gjentaking eller bilete ved å bruke brikkene over.""";

  /// ```dart
  /// "Daglegvarer"
  /// ```
  String get mockComposeListName => """Daglegvarer""";

  /// ```dart
  /// "Skjul framgangskortet"
  /// ```
  String get progressHeroTitle => """Skjul framgangskortet""";

  /// ```dart
  /// "Treng du ikkje framdriftsringen på toppen? Sveip den bort."
  /// ```
  String get progressHeroBody =>
      """Treng du ikkje framdriftsringen på toppen? Sveip den bort.""";

  /// ```dart
  /// "Hent det tilbake når som helst frå listemenyen → ${toggle}."
  /// ```
  String progressHeroBringBack(String toggle) =>
      """Hent det tilbake når som helst frå listemenyen → ${toggle}.""";

  /// ```dart
  /// "Sveip for å avvise"
  /// ```
  String get progressHeroHint => """Sveip for å avvise""";

  /// ```dart
  /// "Skjul framgangskortet"
  /// ```
  String get progressHeroDismissTitle => """Skjul framgangskortet""";

  /// ```dart
  /// "Treng du ikkje framdriftsringen på toppen? Trykk på X-en på kortet for å skjule det."
  /// ```
  String get progressHeroDismissBody =>
      """Treng du ikkje framdriftsringen på toppen? Trykk på X-en på kortet for å skjule det.""";

  /// ```dart
  /// "Vel lister for skjermelementet"
  /// ```
  String get widgetListsTitle => """Vel lister for skjermelementet""";

  /// ```dart
  /// "Legg skjermelementet til Pantry på heimskjermen for å sjå kor mange oppføringar som er igjen på kvar liste utan å opne appen."
  /// ```
  String get widgetListsBody =>
      """Legg skjermelementet til Pantry på heimskjermen for å sjå kor mange oppføringar som er igjen på kvar liste utan å opne appen.""";

  /// ```dart
  /// "Når du legg til eit skjermelement, vel du listene med ein gong. Trykk på ${action} på eit skjermelement for å endre dei seinare, og legg til så mange skjermelement du vil — kvart med sine eigne lister."
  /// ```
  String widgetListsHow(String action) =>
      """Når du legg til eit skjermelement, vel du listene med ein gong. Trykk på ${action} på eit skjermelement for å endre dei seinare, og legg til så mange skjermelement du vil — kvart med sine eigne lister.""";

  /// ```dart
  /// "Vel lister"
  /// ```
  String get widgetListsActionLabel => """Vel lister""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get widgetListsWidgetTitle => """Pantry""";

  /// ```dart
  /// "${_plural(count, one: '1 igjen', many: '${count} igjen')}"
  /// ```
  String widgetListsWidgetItemsLeft(int count) =>
      """${_plural(count, one: '1 igjen', many: '${count} igjen')}""";

  /// ```dart
  /// "Ferdig"
  /// ```
  String get widgetListsWidgetEmpty => """Ferdig""";

  /// ```dart
  /// "Hald viktige notat på toppen"
  /// ```
  String get pinnedNotesTitle => """Hald viktige notat på toppen""";

  /// ```dart
  /// "Fest eit notat frå menyen til notatet – hald inne eller høgreklikk – så det blir liggjande øvst på notatveggen, over nyare notat."
  /// ```
  String get pinnedNotesBody =>
      """Fest eit notat frå menyen til notatet – hald inne eller høgreklikk – så det blir liggjande øvst på notatveggen, over nyare notat.""";

  /// ```dart
  /// "Wi-Fi passord"
  /// ```
  String get mockPinnedNoteTitle => """Wi-Fi passord""";

  /// ```dart
  /// """
  /// Nettverk: Heime
  /// Passord: pantry
  /// """
  /// ```
  String get mockPinnedNoteContent => """Nettverk: Heime
Passord: pantry""";

  /// ```dart
  /// "Tomat"
  /// ```
  String get mockItemName => """Tomat""";

  /// ```dart
  /// "x2"
  /// ```
  String get mockItemQuantity => """x2""";

  /// ```dart
  /// "Meieriprodukt"
  /// ```
  String get mockItemCategory => """Meieriprodukt""";

  /// ```dart
  /// "Lyspærer"
  /// ```
  String get mockHardwareItemName => """Lyspærer""";

  /// ```dart
  /// "Mjølk"
  /// ```
  String get mockBulkItemThird => """Mjølk""";

  /// ```dart
  /// "Brød"
  /// ```
  String get mockBulkItemFourth => """Brød""";

  /// ```dart
  /// "Alt i ei visning"
  /// ```
  String get allListsTitle => """Alt i ei visning""";

  /// ```dart
  /// "Opne «Alle lister»-visninga frå listebytaren for å sjå oppføringar frå alle listene dine samla. Når du legg til ein oppføring her vil du bli spurd om kva liste du vil putte det i, det kan du velje frå «Liste»-brikka."
  /// ```
  String get allListsBody =>
      """Opne «Alle lister»-visninga frå listebytaren for å sjå oppføringar frå alle listene dine samla. Når du legg til ein oppføring her vil du bli spurd om kva liste du vil putte det i, det kan du velje frå «Liste»-brikka.""";

  /// ```dart
  /// "Legg til mange oppføringar på ein gang"
  /// ```
  String get bulkAddTitle => """Legg til mange oppføringar på ein gang""";

  /// ```dart
  /// "Slå på «fleire» og tekstfeltet blir til eit felt med fleire linjer, og kvar linje blir sin eigen oppføring. Nyttig når du limar inn eller skriv ned ei heil handleliste."
  /// ```
  String get bulkAddBody =>
      """Slå på «fleire» og tekstfeltet blir til eit felt med fleire linjer, og kvar linje blir sin eigen oppføring. Nyttig når du limar inn eller skriv ned ei heil handleliste.""";

  /// ```dart
  /// "Utfør handlingar på fleire oppføringar om gangen"
  /// ```
  String get bulkSelectTitle =>
      """Utfør handlingar på fleire oppføringar om gangen""";

  /// ```dart
  /// "Vel «Vel» i menyen til ei oppføring – eller «Vel oppføringar» i listemenyen – for å byrje å velje, og flytt, kopier, set kategori på eller slett alt du valde på ein gong."
  /// ```
  String get bulkSelectBody =>
      """Vel «Vel» i menyen til ei oppføring – eller «Vel oppføringar» i listemenyen – for å byrje å velje, og flytt, kopier, set kategori på eller slett alt du valde på ein gong.""";

  /// ```dart
  /// "Skann ein strekkode for å legge til oppføringar"
  /// ```
  String get barcodeScanTitle =>
      """Skann ein strekkode for å legge til oppføringar""";

  /// ```dart
  /// "Trykk på skanneknappen i tilleggsfeltet og rett kameraet mot strekkoden på eit produkt. Pantry slår opp namn, kategori og bilete og fyller dei inn for deg - eller skriv nummeret inn for hand. Den første skanninga av eit produkt gjer oppslaget, etter det er det momentant for alle i huset ditt."
  /// ```
  String get barcodeScanBody =>
      """Trykk på skanneknappen i tilleggsfeltet og rett kameraet mot strekkoden på eit produkt. Pantry slår opp namn, kategori og bilete og fyller dei inn for deg - eller skriv nummeret inn for hand. Den første skanninga av eit produkt gjer oppslaget, etter det er det momentant for alle i huset ditt.""";

  /// ```dart
  /// "Coca-Cola Zero"
  /// ```
  String get barcodeScanMockName => """Coca-Cola Zero""";

  /// ```dart
  /// "Drikke"
  /// ```
  String get barcodeScanMockCategory => """Drikke""";

  /// ```dart
  /// "Legg til prisar på oppføringane dine"
  /// ```
  String get priceTitle => """Legg til prisar på oppføringane dine""";

  /// ```dart
  /// "Gje ei kvar oppføring ein pris – eit enkelt beløp eller eit område – i valutaen du vil. Han vert vist som ein brikke på oppføringa, og du kan filtrere lista etter pris for å halde deg innanfor budsjettet."
  /// ```
  String get priceBody =>
      """Gje ei kvar oppføring ein pris – eit enkelt beløp eller eit område – i valutaen du vil. Han vert vist som ein brikke på oppføringa, og du kan filtrere lista etter pris for å halde deg innanfor budsjettet.""";

  /// ```dart
  /// "Olivenolje"
  /// ```
  String get priceMockName => """Olivenolje""";

  /// ```dart
  /// "Handle butikk for butikk"
  /// ```
  String get shoppingIntroTitle => """Handle butikk for butikk""";

  /// ```dart
  /// "Start ein handletur over listene dine, gå gjennom kvar butikk i rekkjefølgje og kryss av varer undervegs — med ei løpande prissum."
  /// ```
  String get shoppingIntroBody =>
      """Start ein handletur over listene dine, gå gjennom kvar butikk i rekkjefølgje og kryss av varer undervegs — med ei løpande prissum.""";

  /// ```dart
  /// "Supermarknad"
  /// ```
  String get shoppingMockStoreActive => """Supermarknad""";

  /// ```dart
  /// "Apotek"
  /// ```
  String get shoppingMockStoreNext => """Apotek""";

  /// ```dart
  /// "Kategoriar per liste"
  /// ```
  String get categoryScopeTitle => """Kategoriar per liste""";

  /// ```dart
  /// "Hald ein kategori på éi liste, eller gjer han global så han dukkar opp på alle listene. Nye kategoriar er globale om du ikkje vel ei liste."
  /// ```
  String get categoryScopeBody =>
      """Hald ein kategori på éi liste, eller gjer han global så han dukkar opp på alle listene. Nye kategoriar er globale om du ikkje vel ei liste.""";

  /// ```dart
  /// "Synest på alle listene"
  /// ```
  String get categoryScopeGlobalCaption => """Synest på alle listene""";

  /// ```dart
  /// "Synest berre på denne lista"
  /// ```
  String get categoryScopeScopedCaption => """Synest berre på denne lista""";

  /// ```dart
  /// "Dine eigne felt"
  /// ```
  String get customFieldsTitle => """Dine eigne felt""";

  /// ```dart
  /// "Hald styr på detaljane som betyr noko for deg — ein utløpsdato, ein gang, ein storleik. Lag eit felt éin gong for heile huset eller for éi liste, så dukkar det opp på kvar vare."
  /// ```
  String get customFieldsBody =>
      """Hald styr på detaljane som betyr noko for deg — ein utløpsdato, ein gang, ein storleik. Lag eit felt éin gong for heile huset eller for éi liste, så dukkar det opp på kvar vare.""";

  /// ```dart
  /// "Utløp"
  /// ```
  String get customFieldsMockExpiry => """Utløp""";

  /// ```dart
  /// "12. sep."
  /// ```
  String get customFieldsMockExpiryValue => """12. sep.""";

  /// ```dart
  /// "Gang"
  /// ```
  String get customFieldsMockAisle => """Gang""";

  /// ```dart
  /// "Meieri"
  /// ```
  String get customFieldsMockAisleValue => """Meieri""";

  /// ```dart
  /// "Vel typen som passar til det du noterer."
  /// ```
  String get customFieldsTypesCaption =>
      """Vel typen som passar til det du noterer.""";

  /// ```dart
  /// "* Krev Pantry for Nextcloud v${version}+"
  /// ```
  String serverRequirementNote(String version) =>
      """* Krev Pantry for Nextcloud v${version}+""";

  /// ```dart
  /// "Pantry på handleddet"
  /// ```
  String get watchTitle => """Pantry på handleddet""";

  /// ```dart
  /// "Det finst ein Wear OS-app. Listene, notata og fotoveggen din på klokka, heilt utan dekning — og handleturar du kan gå med telefonen i lomma."
  /// ```
  String get watchBody =>
      """Det finst ein Wear OS-app. Listene, notata og fotoveggen din på klokka, heilt utan dekning — og handleturar du kan gå med telefonen i lomma.""";

  /// ```dart
  /// "Opna Pantry på klokka, så loggar ho inn frå denne telefonen. Tips til bruken finn du under ${settings} → ${watch}."
  /// ```
  String watchHowTo(String settings, String watch) =>
      """Opna Pantry på klokka, så loggar ho inn frå denne telefonen. Tips til bruken finn du under ${settings} → ${watch}.""";

  /// ```dart
  /// "Handle saman"
  /// ```
  String get joinTripTitle => """Handle saman""";

  /// ```dart
  /// "Når nokon i huset er ute og handlar, tilbyr eit banner deg handleturen deira i staden for ein til av din eigen. De går han saman — det ein av dykk kryssar av, er borte for den andre."
  /// ```
  String get joinTripBody =>
      """Når nokon i huset er ute og handlar, tilbyr eit banner deg handleturen deira i staden for ein til av din eigen. De går han saman — det ein av dykk kryssar av, er borte for den andre.""";

  /// ```dart
  /// "Dana"
  /// ```
  String get joinTripMockHousemate => """Dana""";

  /// ```dart
  /// "Alt i gang med din eigen? Blir du med, blir han først lagra i historikken din. Går du ut av ein handletur du blei med på, held han fram for alle som er att i han."
  /// ```
  String get joinTripHow =>
      """Alt i gang med din eigen? Blir du med, blir han først lagra i historikken din. Går du ut av ein handletur du blei med på, held han fram for alle som er att i han.""";

  /// ```dart
  /// "Vit kva som er i skapet"
  /// ```
  String get inventoryTitle => """Vit kva som er i skapet""";

  /// ```dart
  /// "Lager held styr på kor mykje du har av kvar ting og når det går ut. Tel ned mengdene medan du brukar dei, og Pantry merkjer det som minkar eller snart går ut."
  /// ```
  String get inventoryBody =>
      """Lager held styr på kor mykje du har av kvar ting og når det går ut. Tel ned mengdene medan du brukar dei, og Pantry merkjer det som minkar eller snart går ut.""";

  /// ```dart
  /// "Gje eit lager ei påfyllingsliste i innstillingane, så kjem alt som minkar eller går ut på ho av seg sjølv. Kryss det av i butikken, og lageret blir fylt opp att."
  /// ```
  String get inventoryHow =>
      """Gje eit lager ei påfyllingsliste i innstillingane, så kjem alt som minkar eller går ut på ho av seg sjølv. Kryss det av i butikken, og lageret blir fylt opp att.""";

  /// ```dart
  /// "Egg"
  /// ```
  String get inventoryMockEggs => """Egg""";

  /// ```dart
  /// "Mjølk"
  /// ```
  String get inventoryMockMilk => """Mjølk""";

  /// ```dart
  /// "Mjøl"
  /// ```
  String get inventoryMockFlour => """Mjøl""";

  /// ```dart
  /// "Malar for det du alltid kjøper"
  /// ```
  String get templateTitle => """Malar for det du alltid kjøper""";

  /// ```dart
  /// "Ta vare på varene du legg til om att og om att i ein mal. Knyt han til ei liste, så føreslår skriving der varene hans, med alle detaljar."
  /// ```
  String get templateBody =>
      """Ta vare på varene du legg til om att og om att i ein mal. Knyt han til ei liste, så føreslår skriving der varene hans, med alle detaljar.""";

  /// ```dart
  /// "For å kopiere heile malen på ein gong, opna menyen hans i listeveljaren og vel ${apply}."
  /// ```
  String templateHow(String apply) =>
      """For å kopiere heile malen på ein gong, opna menyen hans i listeveljaren og vel ${apply}.""";

  /// ```dart
  /// "Vekehandel"
  /// ```
  String get templateMockName => """Vekehandel""";

  /// ```dart
  /// "Mj"
  /// ```
  String get templateMockTyped => """Mj""";

  /// ```dart
  /// "Mjølk"
  /// ```
  String get templateMockFirst => """Mjølk""";

  /// ```dart
  /// "Mjøl"
  /// ```
  String get templateMockSecond => """Mjøl""";

  /// ```dart
  /// "Skriv det slik du seier det"
  /// ```
  String get smartInputTitle => """Skriv det slik du seier det""";

  /// ```dart
  /// "Skriv "2 L mjølk", så fyller Pantry inn mengda og føreslår ein kategori ut frå kva hushaldet ditt valde for varen før. Det du skriv eller vel sjølv, går alltid føre."
  /// ```
  String get smartInputBody =>
      """Skriv "2 L mjølk", så fyller Pantry inn mengda og føreslår ein kategori ut frå kva hushaldet ditt valde for varen før. Det du skriv eller vel sjølv, går alltid føre.""";

  /// ```dart
  /// "Fjern eit forslag du ikkje vil ha med ✕-en. For å slutte med forslag heilt, slå av ${toggle} under ${settings} → ${section} → ${page}."
  /// ```
  String smartInputHow(
    String settings,
    String section,
    String page,
    String toggle,
  ) =>
      """Fjern eit forslag du ikkje vil ha med ✕-en. For å slutte med forslag heilt, slå av ${toggle} under ${settings} → ${section} → ${page}.""";

  /// ```dart
  /// "2 L mjølk"
  /// ```
  String get smartInputMockTyped => """2 L mjølk""";

  /// ```dart
  /// "mjølk"
  /// ```
  String get smartInputMockName => """mjølk""";

  /// ```dart
  /// "2 L"
  /// ```
  String get smartInputMockAmount => """2 L""";

  /// ```dart
  /// "Meieri"
  /// ```
  String get smartInputMockCategory => """Meieri""";

  /// ```dart
  /// "* Kategoriforslag krev Pantry for Nextcloud v${version}+"
  /// ```
  String smartInputMemoryNote(String version) =>
      """* Kategoriforslag krev Pantry for Nextcloud v${version}+""";
  DevOnboardingMessagesNn get dev => DevOnboardingMessagesNn(this);
}

class DevOnboardingMessagesNn extends DevOnboardingMessages {
  final OnboardingMessagesNn _parent;
  const DevOnboardingMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Vis oppstartshjelp"
  /// ```
  String get showOnboarding => """Vis oppstartshjelp""";

  /// ```dart
  /// "Førehandsvis kva som er nytt"
  /// ```
  String get pickLastSeenTitle => """Førehandsvis kva som er nytt""";

  /// ```dart
  /// "Vel ei plattform og versjonen: du ser nyheitene og omvisingane den som oppdaterer til ho får der."
  /// ```
  String get pickLastSeenBody =>
      """Vel ei plattform og versjonen: du ser nyheitene og omvisingane den som oppdaterer til ho får der.""";

  /// ```dart
  /// "Aldri sett (ny brukar)"
  /// ```
  String get neverSeen => """Aldri sett (ny brukar)""";

  /// ```dart
  /// "Android"
  /// ```
  String get platformAndroid => """Android""";

  /// ```dart
  /// "iPhone"
  /// ```
  String get platformIphone => """iPhone""";

  /// ```dart
  /// "Datamaskin"
  /// ```
  String get platformDesktop => """Datamaskin""";

  /// ```dart
  /// "Heile omvisinga"
  /// ```
  String get previewNewUser => """Heile omvisinga""";

  /// ```dart
  /// "Ingen nyheiter"
  /// ```
  String get previewNoPages => """Ingen nyheiter""";

  /// ```dart
  /// "${_plural(count, one: '1 nyheitsside', many: '$count nyheitssider')}"
  /// ```
  String previewPages(int count) =>
      """${_plural(count, one: '1 nyheitsside', many: '$count nyheitssider')}""";

  /// ```dart
  /// "${_plural(count, one: '1 omvising', many: '$count omvisingar')}"
  /// ```
  String previewTours(int count) =>
      """${_plural(count, one: '1 omvising', many: '$count omvisingar')}""";

  /// ```dart
  /// "Tving alle funksjonar på"
  /// ```
  String get forceAllFeatures => """Tving alle funksjonar på""";

  /// ```dart
  /// "Send ein testvarsling"
  /// ```
  String get sendTestNotification => """Send ein testvarsling""";

  /// ```dart
  /// "Lat som det er berøring"
  /// ```
  String get pretendTouch => """Lat som det er berøring""";
}

class NotificationsIntroMessagesNn extends NotificationsIntroMessages {
  final MessagesNn _parent;
  const NotificationsIntroMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Hald deg oppdatert"
  /// ```
  String get title => """Hald deg oppdatert""";

  /// ```dart
  /// "Pantry kan varsle deg når nokon legg oppføringar til på lister, lastar opp bilete eller legg igjen notat. Varslingar vert henta frå din Nextcloud-tenar - ingenting blir sendt via Google eller andre tredjepartar."
  /// ```
  String get body =>
      """Pantry kan varsle deg når nokon legg oppføringar til på lister, lastar opp bilete eller legg igjen notat. Varslingar vert henta frå din Nextcloud-tenar - ingenting blir sendt via Google eller andre tredjepartar.""";

  /// ```dart
  /// "Varslingar for hushaldningsaktivitet"
  /// ```
  String get bullet1 => """Varslingar for hushaldningsaktivitet""";

  /// ```dart
  /// "Henta direkte frå tenaren"
  /// ```
  String get bullet2 => """Henta direkte frå tenaren""";

  /// ```dart
  /// "Fungerer sjølv om appen er lukka"
  /// ```
  String get bullet3 => """Fungerer sjølv om appen er lukka""";

  /// ```dart
  /// "Slå på varslingar"
  /// ```
  String get enableButton => """Slå på varslingar""";

  /// ```dart
  /// "Ikkje no"
  /// ```
  String get skipButton => """Ikkje no""";

  /// ```dart
  /// "Tilgang nekta"
  /// ```
  String get permissionDeniedTitle => """Tilgang nekta""";

  /// ```dart
  /// "Du kan slå på varslingar seinare i innstillingane til appen. Om eininga di blokkerer varslingane må du endre det i innstillingane til eininga di."
  /// ```
  String get permissionDeniedBody =>
      """Du kan slå på varslingar seinare i innstillingane til appen. Om eininga di blokkerer varslingane må du endre det i innstillingane til eininga di.""";

  /// ```dart
  /// "Ok"
  /// ```
  String get ok => """Ok""";
}

class AboutMessagesNn extends AboutMessages {
  final MessagesNn _parent;
  const AboutMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Om"
  /// ```
  String get title => """Om""";

  /// ```dart
  /// "Utviklar"
  /// ```
  String get developer => """Utviklar""";

  /// ```dart
  /// "Dokumentasjon"
  /// ```
  String get documentation => """Dokumentasjon""";

  /// ```dart
  /// "Ta omvisinga"
  /// ```
  String get tour => """Ta omvisinga""";

  /// ```dart
  /// "Dette tek deg attende til listene dine og startar omvisinga der. Dei andre tipsa, som dei for lager og handleturar, blir viste att når du kjem til dei."
  /// ```
  String get tourConfirmBody =>
      """Dette tek deg attende til listene dine og startar omvisinga der. Dei andre tipsa, som dei for lager og handleturar, blir viste att når du kjem til dei.""";

  /// ```dart
  /// "Start omvisinga"
  /// ```
  String get tourConfirmStart => """Start omvisinga""";

  /// ```dart
  /// "Kva er nytt"
  /// ```
  String get whatsNew => """Kva er nytt""";

  /// ```dart
  /// "Kjeldekode"
  /// ```
  String get repository => """Kjeldekode""";

  /// ```dart
  /// "Nextcloud-app"
  /// ```
  String get nextcloudApp => """Nextcloud-app""";

  /// ```dart
  /// "Personvern"
  /// ```
  String get privacyPolicy => """Personvern""";

  /// ```dart
  /// "Tilbakemelding og problemrapportar"
  /// ```
  String get feedback => """Tilbakemelding og problemrapportar""";

  /// ```dart
  /// "Nextcloud tenar"
  /// ```
  String get serverVersion => """Nextcloud tenar""";

  /// ```dart
  /// "Pantry på tenar"
  /// ```
  String get pantryServerVersion => """Pantry på tenar""";

  /// ```dart
  /// "Ukjend"
  /// ```
  String get versionUnknown => """Ukjend""";

  /// ```dart
  /// "Kjøp ein kaffi"
  /// ```
  String get buyMeACoffee => """Kjøp ein kaffi""";
}

class SettingsMessagesNn extends SettingsMessages {
  final MessagesNn _parent;
  const SettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Innstillingar"
  /// ```
  String get title => """Innstillingar""";

  /// ```dart
  /// "Søk i innstillingane"
  /// ```
  String get searchHint => """Søk i innstillingane""";

  /// ```dart
  /// "Ingen innstillingar passar til søket."
  /// ```
  String get searchEmpty => """Ingen innstillingar passar til søket.""";

  /// ```dart
  /// "Generelt"
  /// ```
  String get generalSection => """Generelt""";

  /// ```dart
  /// "Språk, tema og fargar"
  /// ```
  String get generalSectionBody => """Språk, tema og fargar""";

  /// ```dart
  /// "Brukargrensesnitt"
  /// ```
  String get interfaceSection => """Brukargrensesnitt""";

  /// ```dart
  /// "Navigasjon, lister, notat og bilete"
  /// ```
  String get interfaceSectionBody => """Navigasjon, lister, notat og bilete""";

  /// ```dart
  /// "Hushald"
  /// ```
  String get houseSection => """Hushald""";

  /// ```dart
  /// "Namn, tider, papirkorg, kategoriar, butikkar og meir"
  /// ```
  String get houseSectionBody =>
      """Namn, tider, papirkorg, kategoriar, butikkar og meir""";

  /// ```dart
  /// "Delt av alle i ${house}."
  /// ```
  String houseBody(String house) => """Delt av alle i ${house}.""";

  /// ```dart
  /// "Kategoriar"
  /// ```
  String get houseCategories => """Kategoriar""";

  /// ```dart
  /// "Grupper oppføringar og vel rekkjefølgja du handlar i"
  /// ```
  String get houseCategoriesBody =>
      """Grupper oppføringar og vel rekkjefølgja du handlar i""";

  /// ```dart
  /// "Etikettar"
  /// ```
  String get houseLabels => """Etikettar""";

  /// ```dart
  /// "Merk oppføringar på tvers av listene"
  /// ```
  String get houseLabelsBody => """Merk oppføringar på tvers av listene""";

  /// ```dart
  /// "Eigendefinerte felt"
  /// ```
  String get houseCustomFields => """Eigendefinerte felt""";

  /// ```dart
  /// "Ekstra detaljar å halde på oppføringar"
  /// ```
  String get houseCustomFieldsBody =>
      """Ekstra detaljar å halde på oppføringar""";

  /// ```dart
  /// "Butikkar"
  /// ```
  String get houseStores => """Butikkar""";

  /// ```dart
  /// "Kvar du handlar og kva du kjøper der"
  /// ```
  String get houseStoresBody => """Kvar du handlar og kva du kjøper der""";

  /// ```dart
  /// "Handlepåminningar"
  /// ```
  String get houseReminders => """Handlepåminningar""";

  /// ```dart
  /// "Kva du skal hugse når ein handletur byrjar"
  /// ```
  String get houseRemindersBody =>
      """Kva du skal hugse når ein handletur byrjar""";

  /// ```dart
  /// "Generelt"
  /// ```
  String get houseGeneral => """Generelt""";

  /// ```dart
  /// "Berre administratorane i huset kan endre dette."
  /// ```
  String get houseAdminOnly =>
      """Berre administratorane i huset kan endre dette.""";

  /// ```dart
  /// "Skildring"
  /// ```
  String get houseDescriptionTitle => """Skildring""";

  /// ```dart
  /// "Inga skildring"
  /// ```
  String get houseNoDescription => """Inga skildring""";

  /// ```dart
  /// "Tider"
  /// ```
  String get houseTimes => """Tider""";

  /// ```dart
  /// "Tidssone"
  /// ```
  String get houseTimezone => """Tidssone""";

  /// ```dart
  /// "Tidene for gjenopning og påminningar, og når kvar dag byrjar, følgjer denne tidssona."
  /// ```
  String get houseTimezoneBody =>
      """Tidene for gjenopning og påminningar, og når kvar dag byrjar, følgjer denne tidssona.""";

  /// ```dart
  /// "Søk i tidssoner"
  /// ```
  String get houseTimezoneSearch => """Søk i tidssoner""";

  /// ```dart
  /// "Gjentakande oppføringar opnar att"
  /// ```
  String get houseRecurrenceTime => """Gjentakande oppføringar opnar att""";

  /// ```dart
  /// "Gjentakande oppføringar blir aktuelle att rundt dette klokkeslettet, i tidssona til huset."
  /// ```
  String get houseRecurrenceTimeBody =>
      """Gjentakande oppføringar blir aktuelle att rundt dette klokkeslettet, i tidssona til huset.""";

  /// ```dart
  /// "Gjentakande oppføringar blir aktuelle att rundt dette klokkeslettet, i tidssona til tenaren."
  /// ```
  String get houseRecurrenceTimeBodyServer =>
      """Gjentakande oppføringar blir aktuelle att rundt dette klokkeslettet, i tidssona til tenaren.""";

  /// ```dart
  /// "Datopåminningar"
  /// ```
  String get houseFieldReminderTime => """Datopåminningar""";

  /// ```dart
  /// "Påminningar for datofelt blir sende rundt dette klokkeslettet, i tidssona til huset."
  /// ```
  String get houseFieldReminderTimeBody =>
      """Påminningar for datofelt blir sende rundt dette klokkeslettet, i tidssona til huset.""";

  /// ```dart
  /// "Påminningar for datofelt blir sende rundt dette klokkeslettet, i tidssona til tenaren."
  /// ```
  String get houseFieldReminderTimeBodyServer =>
      """Påminningar for datofelt blir sende rundt dette klokkeslettet, i tidssona til tenaren.""";

  /// ```dart
  /// "Papirkorg"
  /// ```
  String get houseTrash => """Papirkorg""";

  /// ```dart
  /// "Ta vare på i papirkorga"
  /// ```
  String get houseTrashRetention => """Ta vare på i papirkorga""";

  /// ```dart
  /// "Kor lenge sletta lister, oppføringar, notat og bilete blir verande i papirkorga før dei er borte for godt."
  /// ```
  String get houseTrashRetentionBody =>
      """Kor lenge sletta lister, oppføringar, notat og bilete blir verande i papirkorga før dei er borte for godt.""";

  /// ```dart
  /// "${_plural(count, one: '1 dag', many: '$count dagar')}"
  /// ```
  String houseTrashRetentionDays(int count) =>
      """${_plural(count, one: '1 dag', many: '$count dagar')}""";

  /// ```dart
  /// "Til dei blir fjerna"
  /// ```
  String get houseTrashRetentionForever => """Til dei blir fjerna""";

  /// ```dart
  /// "Dagar"
  /// ```
  String get houseTrashRetentionLabel => """Dagar""";

  /// ```dart
  /// "Med 0 blir dei verande til du fjernar dei."
  /// ```
  String get houseTrashRetentionHint =>
      """Med 0 blir dei verande til du fjernar dei.""";

  /// ```dart
  /// "Skriv eit heiltal frå 0 til 3650."
  /// ```
  String get houseTrashRetentionInvalid =>
      """Skriv eit heiltal frå 0 til 3650.""";

  /// ```dart
  /// "Kunne ikkje lagre innstillingane for huset."
  /// ```
  String get houseSaveFailed =>
      """Kunne ikkje lagre innstillingane for huset.""";

  /// ```dart
  /// "Navigasjon"
  /// ```
  String get interfaceNavigationSection => """Navigasjon""";

  /// ```dart
  /// "Lister"
  /// ```
  String get interfaceListsSection => """Lister""";

  /// ```dart
  /// "Handlingar på oppføringar"
  /// ```
  String get interfaceItemActionsSection => """Handlingar på oppføringar""";

  /// ```dart
  /// "Leggja til oppføringar"
  /// ```
  String get interfaceAddingSection => """Leggja til oppføringar""";

  /// ```dart
  /// "Notat"
  /// ```
  String get interfaceNotesSection => """Notat""";

  /// ```dart
  /// "Bilete"
  /// ```
  String get interfacePhotosSection => """Bilete""";

  /// ```dart
  /// "Navigasjon og menyar"
  /// ```
  String get interfaceNavigationPage => """Navigasjon og menyar""";

  /// ```dart
  /// "Rekkjefølgja på fanene, knappane nedst og menystil"
  /// ```
  String get interfaceNavigationPageBody =>
      """Rekkjefølgja på fanene, knappane nedst og menystil""";

  /// ```dart
  /// "Rader, trykk, sveip og å leggje til oppføringar"
  /// ```
  String get interfaceListsPageBody =>
      """Rader, trykk, sveip og å leggje til oppføringar""";

  /// ```dart
  /// "Rekkjefølgje, trykk og langt trykk"
  /// ```
  String get interfaceNotesPageBody => """Rekkjefølgje, trykk og langt trykk""";

  /// ```dart
  /// "Trykk og langt trykk"
  /// ```
  String get interfacePhotosPageBody => """Trykk og langt trykk""";

  /// ```dart
  /// "Eining"
  /// ```
  String get interfaceDevicePage => """Eining""";

  /// ```dart
  /// "Halde skjermen på"
  /// ```
  String get interfaceDevicePageBody => """Halde skjermen på""";

  /// ```dart
  /// "Vising"
  /// ```
  String get interfaceDisplaySection => """Vising""";

  /// ```dart
  /// "Trykk på eit notat"
  /// ```
  String get noteTapAction => """Trykk på eit notat""";

  /// ```dart
  /// "Kva som skjer når du trykkar på eit notat."
  /// ```
  String get noteTapActionBody =>
      """Kva som skjer når du trykkar på eit notat.""";

  /// ```dart
  /// "Langt trykk på eit notat"
  /// ```
  String get noteLongPressAction => """Langt trykk på eit notat""";

  /// ```dart
  /// "Kva som skjer når du held inne eit notat utan å dra det."
  /// ```
  String get noteLongPressActionBody =>
      """Kva som skjer når du held inne eit notat utan å dra det.""";

  /// ```dart
  /// "Trykk på eit bilete"
  /// ```
  String get photoTapAction => """Trykk på eit bilete""";

  /// ```dart
  /// "Kva som skjer når du trykkar på eit bilete."
  /// ```
  String get photoTapActionBody =>
      """Kva som skjer når du trykkar på eit bilete.""";

  /// ```dart
  /// "Langt trykk på eit bilete"
  /// ```
  String get photoLongPressAction => """Langt trykk på eit bilete""";

  /// ```dart
  /// "Kva som skjer når du held inne eit bilete utan å dra det."
  /// ```
  String get photoLongPressActionBody =>
      """Kva som skjer når du held inne eit bilete utan å dra det.""";
  GestureActionNamesSettingsMessagesNn get gestureActionNames =>
      GestureActionNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Hovudknapp"
  /// ```
  String get mainButton => """Hovudknapp""";

  /// ```dart
  /// "Den store knappen nedst på skjermen."
  /// ```
  String get mainButtonBody => """Den store knappen nedst på skjermen.""";

  /// ```dart
  /// "Sideknapp"
  /// ```
  String get sideButton => """Sideknapp""";

  /// ```dart
  /// "Den vesle knappen over han, innanfor rekkjevidd for tommelen."
  /// ```
  String get sideButtonBody =>
      """Den vesle knappen over han, innanfor rekkjevidd for tommelen.""";
  NavButtonNamesSettingsMessagesNn get navButtonNames =>
      NavButtonNamesSettingsMessagesNn(this);

  String get interfaceBarcodeSection => """null""";

  /// ```dart
  /// "Filter"
  /// ```
  String get interfaceFiltersSection => """Filter""";

  /// ```dart
  /// "Hugs filter"
  /// ```
  String get listFilters => """Hugs filter""";

  /// ```dart
  /// "Om sjekklister og lagerlister held på sine eigne filter."
  /// ```
  String get listFiltersBody =>
      """Om sjekklister og lagerlister held på sine eigne filter.""";

  /// ```dart
  /// "Skilde for sjekklister og lagerlister"
  /// ```
  String get listFiltersSeparate => """Skilde for sjekklister og lagerlister""";

  /// ```dart
  /// "Kvar type liste held på filtera du vel på han."
  /// ```
  String get listFiltersSeparateHint =>
      """Kvar type liste held på filtera du vel på han.""";

  /// ```dart
  /// "Delte av alle lister"
  /// ```
  String get listFiltersShared => """Delte av alle lister""";

  /// ```dart
  /// "Eit filter du vel, gjeld alle lister."
  /// ```
  String get listFiltersSharedHint =>
      """Eit filter du vel, gjeld alle lister.""";

  /// ```dart
  /// "Standardhandling for rad"
  /// ```
  String get defaultItemTapAction => """Standardhandling for rad""";

  /// ```dart
  /// "Kva som skjer når du trykkar på ei rad."
  /// ```
  String get defaultItemTapActionBody =>
      """Kva som skjer når du trykkar på ei rad.""";
  ItemTapActionNamesSettingsMessagesNn get itemTapActionNames =>
      ItemTapActionNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Standardhandling for trykk-og-hald"
  /// ```
  String get defaultItemLongPressAction =>
      """Standardhandling for trykk-og-hald""";

  /// ```dart
  /// "Kva som skjer når du trykkar og hald nede på ei rad"
  /// ```
  String get defaultItemLongPressActionBody =>
      """Kva som skjer når du trykkar og hald nede på ei rad""";
  ItemLongPressActionHintsSettingsMessagesNn get itemLongPressActionHints =>
      ItemLongPressActionHintsSettingsMessagesNn(this);
  ItemLongPressActionNamesSettingsMessagesNn get itemLongPressActionNames =>
      ItemLongPressActionNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Posisjon for avkrysningsboks"
  /// ```
  String get checkboxPosition => """Posisjon for avkrysningsboks""";

  /// ```dart
  /// "Kva side av rada avkrysningsboksen kjem opp på"
  /// ```
  String get checkboxPositionBody =>
      """Kva side av rada avkrysningsboksen kjem opp på""";
  CheckboxPositionNamesSettingsMessagesNn get checkboxPositionNames =>
      CheckboxPositionNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Plassering av innleggingsfeltet"
  /// ```
  String get composeBarPosition => """Plassering av innleggingsfeltet""";

  /// ```dart
  /// "Kva kant av lista feltet for å leggja til oppføringar ligg mot"
  /// ```
  String get composeBarPositionBody =>
      """Kva kant av lista feltet for å leggja til oppføringar ligg mot""";
  ComposeBarPositionNamesSettingsMessagesNn get composeBarPositionNames =>
      ComposeBarPositionNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Vising av element"
  /// ```
  String get itemView => """Vising av element""";

  /// ```dart
  /// "Vis elementa som rader eller som eit rutenett av kort."
  /// ```
  String get itemViewBody =>
      """Vis elementa som rader eller som eit rutenett av kort.""";
  ItemViewNamesSettingsMessagesNn get itemViewNames =>
      ItemViewNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Listetettleik"
  /// ```
  String get density => """Listetettleik""";

  /// ```dart
  /// "Kor mykje plass kvar oppføring får i listene."
  /// ```
  String get densityBody => """Kor mykje plass kvar oppføring får i listene.""";
  DensityHintsSettingsMessagesNn get densityHints =>
      DensityHintsSettingsMessagesNn(this);
  DensityNamesSettingsMessagesNn get densityNames =>
      DensityNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Sveiphandlingar"
  /// ```
  String get swipeActions => """Sveiphandlingar""";

  /// ```dart
  /// "Sveip oppføringar til éi av sidene for å vise hurtighandlingar. Når slått av vil handlingane bli flytta til ein menyknapp på kvar oppføring."
  /// ```
  String get swipeActionsBody =>
      """Sveip oppføringar til éi av sidene for å vise hurtighandlingar. Når slått av vil handlingane bli flytta til ein menyknapp på kvar oppføring.""";

  /// ```dart
  /// "Sveip til høgre i ei sjekkliste"
  /// ```
  String get swipeChecklistRight => """Sveip til høgre i ei sjekkliste""";

  /// ```dart
  /// "Sveip til venstre i ei sjekkliste"
  /// ```
  String get swipeChecklistLeft => """Sveip til venstre i ei sjekkliste""";

  /// ```dart
  /// "Sveip til høgre i eit lager"
  /// ```
  String get swipeInventoryRight => """Sveip til høgre i eit lager""";

  /// ```dart
  /// "Sveip til venstre i eit lager"
  /// ```
  String get swipeInventoryLeft => """Sveip til venstre i eit lager""";

  /// ```dart
  /// "Sveip til høgre medan du handlar"
  /// ```
  String get swipeShoppingRight => """Sveip til høgre medan du handlar""";

  /// ```dart
  /// "Eit heilt sveip køyrer det med ein gong."
  /// ```
  String get swipeSideBody => """Eit heilt sveip køyrer det med ein gong.""";
  SwipeActionNamesSettingsMessagesNn get swipeActionNames =>
      SwipeActionNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Handlingar"
  /// ```
  String get itemActions => """Handlingar""";

  /// ```dart
  /// "Vis hurtighandlingar når du peikar på ei oppføring. Når slått av vil handlingane bli flytta til ein menyknapp på kvar oppføring."
  /// ```
  String get itemActionsBody =>
      """Vis hurtighandlingar når du peikar på ei oppføring. Når slått av vil handlingane bli flytta til ein menyknapp på kvar oppføring.""";

  /// ```dart
  /// "Stil på listemenyen"
  /// ```
  String get listMenuStyle => """Stil på listemenyen""";

  /// ```dart
  /// "Korleis listemenyen viser handlingane sine: kort etter kategori, eller éi liste med alle handlingane."
  /// ```
  String get listMenuStyleBody =>
      """Korleis listemenyen viser handlingane sine: kort etter kategori, eller éi liste med alle handlingane.""";
  ListMenuStyleHintsSettingsMessagesNn get listMenuStyleHints =>
      ListMenuStyleHintsSettingsMessagesNn(this);
  ListMenuStyleNamesSettingsMessagesNn get listMenuStyleNames =>
      ListMenuStyleNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Forkort lange oppføringsnamn"
  /// ```
  String get truncateItemNames => """Forkort lange oppføringsnamn""";

  /// ```dart
  /// "Hald kvart oppføringsnamn på ei enkelt linje, som sluttar med ellipse. Når slått av, bryt lange namn over fleire linjer."
  /// ```
  String get truncateItemNamesBody =>
      """Hald kvart oppføringsnamn på ei enkelt linje, som sluttar med ellipse. Når slått av, bryt lange namn over fleire linjer.""";

  /// ```dart
  /// "Flytt avkryssa punkt nedst"
  /// ```
  String get notesCheckedToBottom => """Flytt avkryssa punkt nedst""";

  /// ```dart
  /// "Når du kryssar av eit punkt i ei sjekkliste i eit notat, blir det flytt under dei som ikkje er kryssa av. Fjernar du krysset, flyttar det seg opp att."
  /// ```
  String get notesCheckedToBottomBody =>
      """Når du kryssar av eit punkt i ei sjekkliste i eit notat, blir det flytt under dei som ikkje er kryssa av. Fjernar du krysset, flyttar det seg opp att.""";

  /// ```dart
  /// "Hald skjermen på under handelen"
  /// ```
  String get keepScreenOnWhileShopping => """Hald skjermen på under handelen""";

  /// ```dart
  /// "Skjermen slår seg ikkje av av seg sjølv under ein handel. Av/på-knappen slår han framleis av."
  /// ```
  String get keepScreenOnWhileShoppingBody =>
      """Skjermen slår seg ikkje av av seg sjølv under ein handel. Av/på-knappen slår han framleis av.""";

  /// ```dart
  /// "Skildring på oppføringar"
  /// ```
  String get itemDescription => """Skildring på oppføringar""";

  /// ```dart
  /// "Kvar skildringa til ei oppføring blir vist i linja hennar. Ei skildring som er for lang, sluttar med ellipse i begge tilfelle."
  /// ```
  String get itemDescriptionBody =>
      """Kvar skildringa til ei oppføring blir vist i linja hennar. Ei skildring som er for lang, sluttar med ellipse i begge tilfelle.""";
  ItemDescriptionHintsSettingsMessagesNn get itemDescriptionHints =>
      ItemDescriptionHintsSettingsMessagesNn(this);
  ItemDescriptionNamesSettingsMessagesNn get itemDescriptionNames =>
      ItemDescriptionNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Bruk eksisterande oppføringar på nytt når du leggjer til nye"
  /// ```
  String get reuseExistingItems =>
      """Bruk eksisterande oppføringar på nytt når du leggjer til nye""";

  /// ```dart
  /// "Når du prøver å leggje til ei oppføring som allereie finst, bruk den eksisterande oppføringa på nytt i staden for å lage ei ny oppføring."
  /// ```
  String get reuseExistingItemsBody =>
      """Når du prøver å leggje til ei oppføring som allereie finst, bruk den eksisterande oppføringa på nytt i staden for å lage ei ny oppføring.""";
  ReuseExistingItemsHintsSettingsMessagesNn get reuseExistingItemsHints =>
      ReuseExistingItemsHintsSettingsMessagesNn(this);
  ReuseExistingItemsNamesSettingsMessagesNn get reuseExistingItemsNames =>
      ReuseExistingItemsNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Føreslå arkiverte oppføringar"
  /// ```
  String get suggestArchivedItems => """Føreslå arkiverte oppføringar""";

  String get suggestArchivedItemsBody => """null""";

  /// ```dart
  /// "Smart innskriving"
  /// ```
  String get smartItemInput => """Smart innskriving""";

  /// ```dart
  /// "Les mengder som «2 L mjølk» medan du skriv, og føreslå kategorien og mengda som vart brukt før."
  /// ```
  String get smartItemInputBody =>
      """Les mengder som «2 L mjølk» medan du skriv, og føreslå kategorien og mengda som vart brukt før.""";

  String get barcodeFillName => """null""";

  String get barcodeFillNameBody => """null""";

  String get barcodeFillCategory => """null""";

  String get barcodeFillCategoryBody => """null""";

  String get barcodeFillImage => """null""";

  /// ```dart
  /// "Når du leggjer til ei oppføring, søk òg blant arkiverte oppføringar etter forslag til gjenbruk. Å bruke ei arkivert oppføring på nytt hentar ho ut av arkivet."
  /// ```
  String get barcodeFillImageBody =>
      """Når du leggjer til ei oppføring, søk òg blant arkiverte oppføringar etter forslag til gjenbruk. Å bruke ei arkivert oppføring på nytt hentar ho ut av arkivet.""";

  /// ```dart
  /// "Navigasjonsrekkefylgje"
  /// ```
  String get navOrderTitle => """Navigasjonsrekkefylgje""";

  /// ```dart
  /// "Endre rekkefylgja på navigasjonsfanene. Den fyrste oppføringa er den som blir vist når du opnar appen."
  /// ```
  String get navOrderSubtitle =>
      """Endre rekkefylgja på navigasjonsfanene. Den fyrste oppføringa er den som blir vist når du opnar appen.""";

  /// ```dart
  /// "Dra for å endre rekkefylgja på fanene. Den fyrste synlege oppføringa blir vist når du opnar appen. Slå av delar du ikkje brukar for å skjula fana deira – minst éi må vera på."
  /// ```
  String get navOrderBody =>
      """Dra for å endre rekkefylgja på fanene. Den fyrste synlege oppføringa blir vist når du opnar appen. Slå av delar du ikkje brukar for å skjula fana deira – minst éi må vera på.""";

  /// ```dart
  /// "Blir vist når du opnar appen"
  /// ```
  String get navOrderDefaultHint => """Blir vist når du opnar appen""";

  /// ```dart
  /// "Nullstill"
  /// ```
  String get navOrderReset => """Nullstill""";

  /// ```dart
  /// "Varedetaljar"
  /// ```
  String get visibleChipsTitle => """Varedetaljar""";

  /// ```dart
  /// "Vel kva detaljar som blir viste på kvar vare."
  /// ```
  String get visibleChipsSubtitle =>
      """Vel kva detaljar som blir viste på kvar vare.""";

  /// ```dart
  /// "Slå av detaljar du ikkje vil ha viste som merkelapp på varelinjene."
  /// ```
  String get visibleChipsBody =>
      """Slå av detaljar du ikkje vil ha viste som merkelapp på varelinjene.""";

  /// ```dart
  /// "Nullstill"
  /// ```
  String get visibleChipsReset => """Nullstill""";
  ChipNamesSettingsMessagesNn get chipNames =>
      ChipNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Språk"
  /// ```
  String get language => """Språk""";

  /// ```dart
  /// "Systemstandard"
  /// ```
  String get systemLanguage => """Systemstandard""";

  /// ```dart
  /// "Drakt"
  /// ```
  String get theme => """Drakt""";
  ThemeNamesSettingsMessagesNn get themeNames =>
      ThemeNamesSettingsMessagesNn(this);

  /// ```dart
  /// "Bruk Nextcloud-temafarge"
  /// ```
  String get useServerThemeColor => """Bruk Nextcloud-temafarge""";

  /// ```dart
  /// "Fargelegg appen med temafargen til Nextcloud-brukaren din. Slå av for å bruke appen sine eigne fargar."
  /// ```
  String get useServerThemeColorBody =>
      """Fargelegg appen med temafargen til Nextcloud-brukaren din. Slå av for å bruke appen sine eigne fargar.""";

  /// ```dart
  /// "Synkroniser ope hus"
  /// ```
  String get syncLastHouse => """Synkroniser ope hus""";

  /// ```dart
  /// "Opnar huset du sist brukte på ei kva som helst eining, og lèt vev-appen og dei andre einingane dine følgje denne. Slå av for å halde på eit eige hus her."
  /// ```
  String get syncLastHouseBody =>
      """Opnar huset du sist brukte på ei kva som helst eining, og lèt vev-appen og dei andre einingane dine følgje denne. Slå av for å halde på eit eige hus her.""";

  /// ```dart
  /// "Varsel"
  /// ```
  String get notificationsSection => """Varsel""";

  /// ```dart
  /// "Varsel og kor ofte det blir sett etter aktivitet"
  /// ```
  String get notificationsSectionBody =>
      """Varsel og kor ofte det blir sett etter aktivitet""";

  /// ```dart
  /// "Slå på varsel"
  /// ```
  String get enableNotifications => """Slå på varsel""";

  /// ```dart
  /// "Vis varsel når nokon legg til eller opppdaterer innhald."
  /// ```
  String get enableNotificationsBody =>
      """Vis varsel når nokon legg til eller opppdaterer innhald.""";

  /// ```dart
  /// "Sjå etter ny aktivitet"
  /// ```
  String get pollInterval => """Sjå etter ny aktivitet""";

  /// ```dart
  /// "Kvart 15. minutt"
  /// ```
  String get pollInterval15m => """Kvart 15. minutt""";

  /// ```dart
  /// "Kvart 30. minutt"
  /// ```
  String get pollInterval30m => """Kvart 30. minutt""";

  /// ```dart
  /// "Kvar time"
  /// ```
  String get pollInterval1h => """Kvar time""";

  /// ```dart
  /// "Kvart 2. time"
  /// ```
  String get pollInterval2h => """Kvart 2. time""";

  /// ```dart
  /// "Kvart 6. time"
  /// ```
  String get pollInterval6h => """Kvart 6. time""";

  /// ```dart
  /// "Tilgang til å sende varslar vart ikkje gitt. Slå det på i systeminnstillingane."
  /// ```
  String get permissionDenied =>
      """Tilgang til å sende varslar vart ikkje gitt. Slå det på i systeminnstillingane.""";

  /// ```dart
  /// "Levering"
  /// ```
  String get delivery => """Levering""";

  /// ```dart
  /// "Faste kontrollar"
  /// ```
  String get deliveryPolling => """Faste kontrollar""";

  /// ```dart
  /// "UnifiedPush"
  /// ```
  String get deliveryUnifiedPush => """UnifiedPush""";

  /// ```dart
  /// "Pantry ser etter ny aktivitet på tenaren din med faste mellomrom."
  /// ```
  String get deliveryPollingBody =>
      """Pantry ser etter ny aktivitet på tenaren din med faste mellomrom.""";

  /// ```dart
  /// "Koplar til gjennom ${distributor}…"
  /// ```
  String deliveryConnecting(String distributor) =>
      """Koplar til gjennom ${distributor}…""";

  /// ```dart
  /// "Varslar kjem med ein gong gjennom ${distributor}."
  /// ```
  String deliveryActive(String distributor) =>
      """Varslar kjem med ein gong gjennom ${distributor}.""";

  /// ```dart
  /// "Ingen UnifiedPush-distributør er tilgjengeleg. Pantry ser etter med faste mellomrom til ein er sett opp."
  /// ```
  String get deliveryNoDistributor =>
      """Ingen UnifiedPush-distributør er tilgjengeleg. Pantry ser etter med faste mellomrom til ein er sett opp.""";

  /// ```dart
  /// "Tenaren din tek ikkje imot web push. Pantry ser etter med faste mellomrom i staden."
  /// ```
  String get deliveryServerUnsupported =>
      """Tenaren din tek ikkje imot web push. Pantry ser etter med faste mellomrom i staden.""";

  /// ```dart
  /// "Klarte ikkje å abonnere på push-varslar. Pantry ser etter med faste mellomrom i staden."
  /// ```
  String get deliveryFailed =>
      """Klarte ikkje å abonnere på push-varslar. Pantry ser etter med faste mellomrom i staden.""";

  /// ```dart
  /// "Installer ein distributør"
  /// ```
  String get noDistributorTitle => """Installer ein distributør""";

  /// ```dart
  /// "UnifiedPush leverer varslar gjennom ein eigen distributør-app, som ntfy, NextPush eller Sunup. Installer ein, og vel UnifiedPush på nytt."
  /// ```
  String get noDistributorBody =>
      """UnifiedPush leverer varslar gjennom ein eigen distributør-app, som ntfy, NextPush eller Sunup. Installer ein, og vel UnifiedPush på nytt.""";

  /// ```dart
  /// "Vel ein distributør"
  /// ```
  String get chooseDistributor => """Vel ein distributør""";

  /// ```dart
  /// "Les meir"
  /// ```
  String get learnMore => """Les meir""";

  /// ```dart
  /// "Tenaren din tek ikkje imot web push. Han treng Nextcloud 34 eller nyare, med web push tillate under Administrasjonsinnstillingar → Varslar."
  /// ```
  String get serverNoWebPush =>
      """Tenaren din tek ikkje imot web push. Han treng Nextcloud 34 eller nyare, med web push tillate under Administrasjonsinnstillingar → Varslar.""";

  /// ```dart
  /// "Dette tek lengre tid enn vanleg. Sjå til at ${distributor} køyrer og er kopla til tenaren sin."
  /// ```
  String connectingSlow(String distributor) =>
      """Dette tek lengre tid enn vanleg. Sjå til at ${distributor} køyrer og er kopla til tenaren sin.""";

  /// ```dart
  /// "Augneblinksvarsel er slått på."
  /// ```
  String get deliveryEnabled => """Augneblinksvarsel er slått på.""";

  /// ```dart
  /// "Set opp UnifiedPush"
  /// ```
  String get pushSetup => """Set opp UnifiedPush""";

  /// ```dart
  /// "Kva augneblinksvarsel treng"
  /// ```
  String get pushSetupSubtitle => """Kva augneblinksvarsel treng""";

  /// ```dart
  /// "Installer ein UnifiedPush-distributør, som ntfy, NextPush eller Sunup."
  /// ```
  String get pushSetupStep1 =>
      """Installer ein UnifiedPush-distributør, som ntfy, NextPush eller Sunup.""";

  /// ```dart
  /// "Tenaren treng Nextcloud 34 eller nyare, med web push tillate av ein administrator under Administrasjonsinnstillingar → Varslar."
  /// ```
  String get pushSetupStep2 =>
      """Tenaren treng Nextcloud 34 eller nyare, med web push tillate av ein administrator under Administrasjonsinnstillingar → Varslar.""";

  /// ```dart
  /// "Vel UnifiedPush under Levering, og vel så distributøren din."
  /// ```
  String get pushSetupStep3 =>
      """Vel UnifiedPush under Levering, og vel så distributøren din.""";

  /// ```dart
  /// "Pantry held fram med å sjekke etter tidsplan til tenaren stadfestar abonnementet."
  /// ```
  String get pushSetupNote =>
      """Pantry held fram med å sjekke etter tidsplan til tenaren stadfestar abonnementet.""";

  /// ```dart
  /// "Automatisk oppdatering"
  /// ```
  String get refreshSection => """Automatisk oppdatering""";

  /// ```dart
  /// "Kor ofte kvar skjerm ser etter endringar på tenaren medan du ser på han. Du kan alltid dra ned for å oppdatere manuelt."
  /// ```
  String get refreshSectionBody =>
      """Kor ofte kvar skjerm ser etter endringar på tenaren medan du ser på han. Du kan alltid dra ned for å oppdatere manuelt.""";

  /// ```dart
  /// "Kor ofte kvar skjerm ser etter endringar"
  /// ```
  String get refreshSectionSubtitle =>
      """Kor ofte kvar skjerm ser etter endringar""";

  /// ```dart
  /// "Lister"
  /// ```
  String get checklistRefresh => """Lister""";

  /// ```dart
  /// "Notat"
  /// ```
  String get notesRefresh => """Notat""";

  /// ```dart
  /// "Bilete"
  /// ```
  String get photosRefresh => """Bilete""";

  /// ```dart
  /// "Handlemodus"
  /// ```
  String get shoppingRefresh => """Handlemodus""";

  /// ```dart
  /// "Av"
  /// ```
  String get refreshOff => """Av""";

  /// ```dart
  /// "Som lister"
  /// ```
  String get refreshInherit => """Som lister""";

  /// ```dart
  /// "Kvart 15. sekund"
  /// ```
  String get refresh15s => """Kvart 15. sekund""";

  /// ```dart
  /// "Kvart 30. sekund"
  /// ```
  String get refresh30s => """Kvart 30. sekund""";

  /// ```dart
  /// "Kvart minutt"
  /// ```
  String get refresh1m => """Kvart minutt""";

  /// ```dart
  /// "Kvart 2. minutt"
  /// ```
  String get refresh2m => """Kvart 2. minutt""";

  /// ```dart
  /// "Kvart 5. minutt"
  /// ```
  String get refresh5m => """Kvart 5. minutt""";

  /// ```dart
  /// "Klokke"
  /// ```
  String get watchSection => """Klokke""";

  /// ```dart
  /// "Kople til ei Wear OS-klokke og logg henne inn"
  /// ```
  String get watchSubtitle =>
      """Kople til ei Wear OS-klokke og logg henne inn""";
  DiagnosticsSettingsMessagesNn get diagnostics =>
      DiagnosticsSettingsMessagesNn(this);
}

class GestureActionNamesSettingsMessagesNn
    extends GestureActionNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const GestureActionNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Opne"
  /// ```
  String get open => """Opne""";

  /// ```dart
  /// "Rediger"
  /// ```
  String get edit => """Rediger""";

  /// ```dart
  /// "Vis handlingar"
  /// ```
  String get menu => """Vis handlingar""";

  /// ```dart
  /// "Vel"
  /// ```
  String get select => """Vel""";

  /// ```dart
  /// "Ingenting"
  /// ```
  String get none => """Ingenting""";
}

class NavButtonNamesSettingsMessagesNn extends NavButtonNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const NavButtonNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Søk"
  /// ```
  String get search => """Søk""";

  /// ```dart
  /// "Ingenting"
  /// ```
  String get none => """Ingenting""";

  /// ```dart
  /// "Nytt notat"
  /// ```
  String get addNote => """Nytt notat""";

  /// ```dart
  /// "Legg til bilete"
  /// ```
  String get addPhoto => """Legg til bilete""";
}

class ItemTapActionNamesSettingsMessagesNn
    extends ItemTapActionNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ItemTapActionNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Marker som ferdig"
  /// ```
  String get done => """Marker som ferdig""";

  /// ```dart
  /// "Vis"
  /// ```
  String get view => """Vis""";

  /// ```dart
  /// "Rediger"
  /// ```
  String get edit => """Rediger""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get none => """Ingen""";
}

class ItemLongPressActionHintsSettingsMessagesNn
    extends ItemLongPressActionHintsSettingsMessages {
  final SettingsMessagesNn _parent;
  const ItemLongPressActionHintsSettingsMessagesNn(this._parent)
    : super(_parent);

  /// ```dart
  /// "Opnar handlingane for oppføringa. Hald inne og dra for å endre rekkjefølgja."
  /// ```
  String get menu =>
      """Opnar handlingane for oppføringa. Hald inne og dra for å endre rekkjefølgja.""";

  /// ```dart
  /// "Byrjar å velje oppføringar. Hald inne og dra for å endre rekkjefølgja."
  /// ```
  String get multiselect =>
      """Byrjar å velje oppføringar. Hald inne og dra for å endre rekkjefølgja.""";
}

class ItemLongPressActionNamesSettingsMessagesNn
    extends ItemLongPressActionNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ItemLongPressActionNamesSettingsMessagesNn(this._parent)
    : super(_parent);

  /// ```dart
  /// "Vis handlingar/Endre rekkefylgje"
  /// ```
  String get menu => """Vis handlingar/Endre rekkefylgje""";

  /// ```dart
  /// "Fleirval/Endre rekkefylgje"
  /// ```
  String get multiselect => """Fleirval/Endre rekkefylgje""";

  /// ```dart
  /// "Marker som ferdig"
  /// ```
  String get done => """Marker som ferdig""";

  /// ```dart
  /// "Vis"
  /// ```
  String get view => """Vis""";

  /// ```dart
  /// "Rediger"
  /// ```
  String get edit => """Rediger""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get none => """Ingen""";
}

class CheckboxPositionNamesSettingsMessagesNn
    extends CheckboxPositionNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const CheckboxPositionNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Start"
  /// ```
  String get start => """Start""";

  /// ```dart
  /// "Slutt"
  /// ```
  String get end => """Slutt""";
}

class ComposeBarPositionNamesSettingsMessagesNn
    extends ComposeBarPositionNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ComposeBarPositionNamesSettingsMessagesNn(this._parent)
    : super(_parent);

  /// ```dart
  /// "Nedst"
  /// ```
  String get bottom => """Nedst""";

  /// ```dart
  /// "Øvst"
  /// ```
  String get top => """Øvst""";
}

class ItemViewNamesSettingsMessagesNn extends ItemViewNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ItemViewNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Kort"
  /// ```
  String get cards => """Kort""";
}

class DensityHintsSettingsMessagesNn extends DensityHintsSettingsMessages {
  final SettingsMessagesNn _parent;
  const DensityHintsSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Romslege rader som er lette å trykkje på."
  /// ```
  String get normal => """Romslege rader som er lette å trykkje på.""";

  /// ```dart
  /// "Tettare rader, så fleire får plass."
  /// ```
  String get dense => """Tettare rader, så fleire får plass.""";

  /// ```dart
  /// "Flest mogleg rader på skjermen, med mindre trykkflater."
  /// ```
  String get compact =>
      """Flest mogleg rader på skjermen, med mindre trykkflater.""";
}

class DensityNamesSettingsMessagesNn extends DensityNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const DensityNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Normal"
  /// ```
  String get normal => """Normal""";

  /// ```dart
  /// "Tett"
  /// ```
  String get dense => """Tett""";

  /// ```dart
  /// "Ekstra tett"
  /// ```
  String get compact => """Ekstra tett""";
}

class SwipeActionNamesSettingsMessagesNn
    extends SwipeActionNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const SwipeActionNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Hak av"
  /// ```
  String get done => """Hak av""";

  /// ```dart
  /// "Forny"
  /// ```
  String get renew => """Forny""";

  /// ```dart
  /// "Vis"
  /// ```
  String get view => """Vis""";

  /// ```dart
  /// "Rediger"
  /// ```
  String get edit => """Rediger""";

  /// ```dart
  /// "Flytt"
  /// ```
  String get move => """Flytt""";

  /// ```dart
  /// "Kopier"
  /// ```
  String get copy => """Kopier""";

  /// ```dart
  /// "Arkiver"
  /// ```
  String get archive => """Arkiver""";

  /// ```dart
  /// "Fjern"
  /// ```
  String get delete => """Fjern""";

  /// ```dart
  /// "Ingenting"
  /// ```
  String get none => """Ingenting""";
}

class ListMenuStyleHintsSettingsMessagesNn
    extends ListMenuStyleHintsSettingsMessages {
  final SettingsMessagesNn _parent;
  const ListMenuStyleHintsSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Handlingar samla i kort etter kva dei er til."
  /// ```
  String get grid => """Handlingar samla i kort etter kva dei er til.""";

  /// ```dart
  /// "Alle handlingane i éi rulleliste."
  /// ```
  String get list => """Alle handlingane i éi rulleliste.""";
}

class ListMenuStyleNamesSettingsMessagesNn
    extends ListMenuStyleNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ListMenuStyleNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Kort"
  /// ```
  String get grid => """Kort""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";
}

class ItemDescriptionHintsSettingsMessagesNn
    extends ItemDescriptionHintsSettingsMessages {
  final SettingsMessagesNn _parent;
  const ItemDescriptionHintsSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Eit lite ikon viser at oppføringa har ei skildring. Opne oppføringa for å lese ho."
  /// ```
  String get off =>
      """Eit lite ikon viser at oppføringa har ei skildring. Opne oppføringa for å lese ho.""";

  /// ```dart
  /// "Skildringa står under namnet på oppføringa."
  /// ```
  String get line => """Skildringa står under namnet på oppføringa.""";

  /// ```dart
  /// "Skildringa står i notatbrikka saman med detaljane til oppføringa."
  /// ```
  String get chip =>
      """Skildringa står i notatbrikka saman med detaljane til oppføringa.""";
}

class ItemDescriptionNamesSettingsMessagesNn
    extends ItemDescriptionNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ItemDescriptionNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Berre notatikon"
  /// ```
  String get off => """Berre notatikon""";

  /// ```dart
  /// "På si eiga linje"
  /// ```
  String get line => """På si eiga linje""";

  /// ```dart
  /// "I notatmerkelappen"
  /// ```
  String get chip => """I notatmerkelappen""";
}

class ReuseExistingItemsHintsSettingsMessagesNn
    extends ReuseExistingItemsHintsSettingsMessages {
  final SettingsMessagesNn _parent;
  const ReuseExistingItemsHintsSettingsMessagesNn(this._parent)
    : super(_parent);

  /// ```dart
  /// "Spør om du vil bruke oppføringa på nytt eller leggje til ei ny."
  /// ```
  String get ask =>
      """Spør om du vil bruke oppføringa på nytt eller leggje til ei ny.""";

  /// ```dart
  /// "Brukar oppføringa som alt er i lista, utan å spørje."
  /// ```
  String get reuse =>
      """Brukar oppføringa som alt er i lista, utan å spørje.""";

  /// ```dart
  /// "Legg alltid til ei ny oppføring."
  /// ```
  String get never => """Legg alltid til ei ny oppføring.""";
}

class ReuseExistingItemsNamesSettingsMessagesNn
    extends ReuseExistingItemsNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ReuseExistingItemsNamesSettingsMessagesNn(this._parent)
    : super(_parent);

  /// ```dart
  /// "Alltid spør"
  /// ```
  String get ask => """Alltid spør""";

  /// ```dart
  /// "Alltid bruk igjen"
  /// ```
  String get reuse => """Alltid bruk igjen""";

  /// ```dart
  /// "Aldri bruk igjen"
  /// ```
  String get never => """Aldri bruk igjen""";
}

class ChipNamesSettingsMessagesNn extends ChipNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ChipNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Kategori"
  /// ```
  String get category => """Kategori""";

  /// ```dart
  /// "Butikk"
  /// ```
  String get store => """Butikk""";

  /// ```dart
  /// "Etikett"
  /// ```
  String get label => """Etikett""";

  /// ```dart
  /// "Mengd"
  /// ```
  String get quantity => """Mengd""";

  /// ```dart
  /// "Pris"
  /// ```
  String get price => """Pris""";

  /// ```dart
  /// "Skildring"
  /// ```
  String get note => """Skildring""";

  /// ```dart
  /// "Eingongs"
  /// ```
  String get oneTime => """Eingongs""";

  /// ```dart
  /// "Gjentakande"
  /// ```
  String get recurring => """Gjentakande""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";
}

class ThemeNamesSettingsMessagesNn extends ThemeNamesSettingsMessages {
  final SettingsMessagesNn _parent;
  const ThemeNamesSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Systemstandard"
  /// ```
  String get system => """Systemstandard""";

  /// ```dart
  /// "Lys"
  /// ```
  String get light => """Lys""";

  /// ```dart
  /// "Mørk"
  /// ```
  String get dark => """Mørk""";
}

class DiagnosticsSettingsMessagesNn extends DiagnosticsSettingsMessages {
  final SettingsMessagesNn _parent;
  const DiagnosticsSettingsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Diagnoselogg"
  /// ```
  String get title => """Diagnoselogg""";

  /// ```dart
  /// "Sjå og del ein anonymisert logg for feilrapportar"
  /// ```
  String get subtitle =>
      """Sjå og del ein anonymisert logg for feilrapportar""";

  /// ```dart
  /// "Pantry fører ein kort logg over førespurnader, synkronisering og feil på denne eininga. Tenaradresser, brukarnamn, passord og token blir maskerte, og innhaldet i listene, elementa og notata dine blir aldri registrert. Del han når du rapporterer eit problem."
  /// ```
  String get body =>
      """Pantry fører ein kort logg over førespurnader, synkronisering og feil på denne eininga. Tenaradresser, brukarnamn, passord og token blir maskerte, og innhaldet i listene, elementa og notata dine blir aldri registrert. Del han når du rapporterer eit problem.""";

  /// ```dart
  /// "Denne eininga"
  /// ```
  String get thisDevice => """Denne eininga""";

  /// ```dart
  /// "Klokke"
  /// ```
  String get watch => """Klokke""";

  /// ```dart
  /// "Berre problem"
  /// ```
  String get problemsOnly => """Berre problem""";

  /// ```dart
  /// "Ingenting er logga enno"
  /// ```
  String get empty => """Ingenting er logga enno""";

  /// ```dart
  /// "Loggen er kopiert"
  /// ```
  String get copied => """Loggen er kopiert""";

  /// ```dart
  /// "Del"
  /// ```
  String get share => """Del""";

  /// ```dart
  /// "Klarte ikkje å dele loggen"
  /// ```
  String get shareFailed => """Klarte ikkje å dele loggen""";

  /// ```dart
  /// "Tøm loggen?"
  /// ```
  String get clearTitle => """Tøm loggen?""";

  /// ```dart
  /// "Dette slettar alt som er logga på denne eininga så langt."
  /// ```
  String get clearBody =>
      """Dette slettar alt som er logga på denne eininga så langt.""";

  /// ```dart
  /// "Spør klokka…"
  /// ```
  String get watchLoading => """Spør klokka…""";

  /// ```dart
  /// "Fekk ikkje kontakt med klokka. Opne Pantry på klokka og prøv igjen."
  /// ```
  String get watchUnavailable =>
      """Fekk ikkje kontakt med klokka. Opne Pantry på klokka og prøv igjen.""";
}

class NotificationsMessagesNn extends NotificationsMessages {
  final MessagesNn _parent;
  const NotificationsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Varsel"
  /// ```
  String get title => """Varsel""";

  /// ```dart
  /// "Ingen nye varsel."
  /// ```
  String get empty => """Ingen nye varsel.""";

  /// ```dart
  /// "Klart ikkje laste varslingar."
  /// ```
  String get failedToLoad => """Klart ikkje laste varslingar.""";

  /// ```dart
  /// "Avvis alle"
  /// ```
  String get dismissAll => """Avvis alle""";

  /// ```dart
  /// "nett no"
  /// ```
  String get justNow => """nett no""";

  /// ```dart
  /// "Varsel avvist"
  /// ```
  String get dismissed => """Varsel avvist""";

  /// ```dart
  /// "${count}m sidan"
  /// ```
  String minutesAgo(int count) => """${count}m sidan""";

  /// ```dart
  /// "${count}t sidan"
  /// ```
  String hoursAgo(int count) => """${count}t sidan""";

  /// ```dart
  /// "${count}d sidan"
  /// ```
  String daysAgo(int count) => """${count}d sidan""";
}

class CategoriesMessagesNn extends CategoriesMessages {
  final MessagesNn _parent;
  const CategoriesMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Behandle kategoriar"
  /// ```
  String get manageTitle => """Behandle kategoriar""";

  /// ```dart
  /// "Ingen kategoriar enno."
  /// ```
  String get noCategories => """Ingen kategoriar enno.""";

  /// ```dart
  /// "Rediger kategori"
  /// ```
  String get editTitle => """Rediger kategori""";

  /// ```dart
  /// "Ny kategori"
  /// ```
  String get addTitle => """Ny kategori""";

  /// ```dart
  /// "Namn"
  /// ```
  String get name => """Namn""";

  /// ```dart
  /// "Ikon"
  /// ```
  String get icon => """Ikon""";

  /// ```dart
  /// "Farge"
  /// ```
  String get color => """Farge""";

  /// ```dart
  /// "Klarte ikkje lagre kategori."
  /// ```
  String get saveFailed => """Klarte ikkje lagre kategori.""";

  /// ```dart
  /// "Klarte ikkje slette kategori."
  /// ```
  String get deleteFailed => """Klarte ikkje slette kategori.""";

  /// ```dart
  /// "Slett denne kategorien?"
  /// ```
  String get deleteConfirm => """Slett denne kategorien?""";

  /// ```dart
  /// "Oppføringar i denne kategorien vil verta ukategoriserte. Dette kan ikkje angrast."
  /// ```
  String get deleteConfirmBody =>
      """Oppføringar i denne kategorien vil verta ukategoriserte. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Alle lister (global)"
  /// ```
  String get globalList => """Alle lister (global)""";

  /// ```dart
  /// "Det finst alt ein kategori med dette namnet"
  /// ```
  String get nameTaken => """Det finst alt ein kategori med dette namnet""";
  SortCategoriesMessagesNn get sort => SortCategoriesMessagesNn(this);
  StoreOrderCategoriesMessagesNn get storeOrder =>
      StoreOrderCategoriesMessagesNn(this);
}

class SortCategoriesMessagesNn extends SortCategoriesMessages {
  final CategoriesMessagesNn _parent;
  const SortCategoriesMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Namn A-Z"
  /// ```
  String get nameAZ => """Namn A-Z""";

  /// ```dart
  /// "Namn Z-A"
  /// ```
  String get nameZA => """Namn Z-A""";

  /// ```dart
  /// "Sjølvvald"
  /// ```
  String get custom => """Sjølvvald""";
}

class StoreOrderCategoriesMessagesNn extends StoreOrderCategoriesMessages {
  final CategoriesMessagesNn _parent;
  const StoreOrderCategoriesMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Rekkjefølgje på gangar"
  /// ```
  String get title => """Rekkjefølgje på gangar""";

  /// ```dart
  /// "Sorter kategoriane i den rekkjefølgja du går gjennom denne butikken. Handlemodus følgjer denne rekkjefølgja medan du er der."
  /// ```
  String get hint =>
      """Sorter kategoriane i den rekkjefølgja du går gjennom denne butikken. Handlemodus følgjer denne rekkjefølgja medan du er der.""";

  /// ```dart
  /// "Butikk"
  /// ```
  String get store => """Butikk""";

  /// ```dart
  /// "Ingen butikkar enno. Legg til ein butikk for å gje han si eiga rekkjefølgje."
  /// ```
  String get noStores =>
      """Ingen butikkar enno. Legg til ein butikk for å gje han si eiga rekkjefølgje.""";

  /// ```dart
  /// "Dra for å sortere"
  /// ```
  String get dragHandle => """Dra for å sortere""";

  /// ```dart
  /// "Bruk den delte rekkjefølgja"
  /// ```
  String get useSharedOrder => """Bruk den delte rekkjefølgja""";

  /// ```dart
  /// "Klarte ikkje laste rekkjefølgja for denne butikken."
  /// ```
  String get loadFailed =>
      """Klarte ikkje laste rekkjefølgja for denne butikken.""";
}

class CustomFieldsMessagesNn extends CustomFieldsMessages {
  final MessagesNn _parent;
  const CustomFieldsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Eigendefinerte felt"
  /// ```
  String get manageTitle => """Eigendefinerte felt""";

  /// ```dart
  /// "Ingen eigendefinerte felt enno. Legg til eitt for å knyte ekstra informasjon til oppføringar."
  /// ```
  String get empty =>
      """Ingen eigendefinerte felt enno. Legg til eitt for å knyte ekstra informasjon til oppføringar.""";

  /// ```dart
  /// "Legg til felt"
  /// ```
  String get addField => """Legg til felt""";

  /// ```dart
  /// "Nytt felt"
  /// ```
  String get addTitle => """Nytt felt""";

  /// ```dart
  /// "Rediger felt"
  /// ```
  String get editTitle => """Rediger felt""";

  /// ```dart
  /// "Alle lister"
  /// ```
  String get allLists => """Alle lister""";

  /// ```dart
  /// "Slett felt"
  /// ```
  String get deleteTitle => """Slett felt""";

  /// ```dart
  /// "Slette dette feltet? Verdiar som alt er sette på oppføringar vert tekne vare på, men gøymde."
  /// ```
  String get deleteConfirm =>
      """Slette dette feltet? Verdiar som alt er sette på oppføringar vert tekne vare på, men gøymde.""";

  /// ```dart
  /// "Klarte ikkje fjerne alternativet."
  /// ```
  String get optionDeleteFailed => """Klarte ikkje fjerne alternativet.""";
  TypesCustomFieldsMessagesNn get types => TypesCustomFieldsMessagesNn(this);

  /// ```dart
  /// "Namn"
  /// ```
  String get name => """Namn""";

  /// ```dart
  /// "t.d. Utløp, Gang"
  /// ```
  String get namePlaceholder => """t.d. Utløp, Gang""";

  /// ```dart
  /// "Type"
  /// ```
  String get type => """Type""";

  /// ```dart
  /// "Typen kan ikkje endrast etter at feltet er oppretta."
  /// ```
  String get typeLocked =>
      """Typen kan ikkje endrast etter at feltet er oppretta.""";

  /// ```dart
  /// "Omfang"
  /// ```
  String get scope => """Omfang""";

  /// ```dart
  /// "Hjelpetekst"
  /// ```
  String get hint => """Hjelpetekst""";

  /// ```dart
  /// "Vist som plasshaldar for verdien"
  /// ```
  String get hintPlaceholder => """Vist som plasshaldar for verdien""";

  /// ```dart
  /// "Fleirlinja tekstområde"
  /// ```
  String get multiline => """Fleirlinja tekstområde""";

  /// ```dart
  /// "Alternativ"
  /// ```
  String get options => """Alternativ""";

  /// ```dart
  /// "Alternativnamn"
  /// ```
  String get optionPlaceholder => """Alternativnamn""";

  /// ```dart
  /// "Legg til alternativ"
  /// ```
  String get addOption => """Legg til alternativ""";

  /// ```dart
  /// "Fjern alternativ"
  /// ```
  String get removeOption => """Fjern alternativ""";

  /// ```dart
  /// "Datoinntasting"
  /// ```
  String get entryMode => """Datoinntasting""";

  /// ```dart
  /// "Absolutt"
  /// ```
  String get dateAbsolute => """Absolutt""";

  /// ```dart
  /// "Relativ"
  /// ```
  String get dateRelative => """Relativ""";

  /// ```dart
  /// "Standardforskyving (dagar)"
  /// ```
  String get defaultOffset => """Standardforskyving (dagar)""";

  /// ```dart
  /// "t.d. 7"
  /// ```
  String get defaultOffsetPlaceholder => """t.d. 7""";

  /// ```dart
  /// "Minn på som standard"
  /// ```
  String get notifyDefault => """Minn på som standard""";

  /// ```dart
  /// "Minn på"
  /// ```
  String get leadTime => """Minn på""";

  /// ```dart
  /// "Same dag"
  /// ```
  String get leadOnDay => """Same dag""";

  /// ```dart
  /// "1 dag før"
  /// ```
  String get leadDay1 => """1 dag før""";

  /// ```dart
  /// "2 dagar før"
  /// ```
  String get leadDay2 => """2 dagar før""";

  /// ```dart
  /// "3 dagar før"
  /// ```
  String get leadDay3 => """3 dagar før""";

  /// ```dart
  /// "1 veke før"
  /// ```
  String get leadWeek1 => """1 veke før""";

  /// ```dart
  /// "Overstyring av påminning"
  /// ```
  String get overridePolicy => """Overstyring av påminning""";

  /// ```dart
  /// "Same påminning for kvar oppføring"
  /// ```
  String get overrideFieldOnly => """Same påminning for kvar oppføring""";

  /// ```dart
  /// "Kvar oppføring set si eiga påminning"
  /// ```
  String get overrideItem => """Kvar oppføring set si eiga påminning""";

  /// ```dart
  /// "Slutt å minne på når oppføringa er ferdig"
  /// ```
  String get stopWhenDone => """Slutt å minne på når oppføringa er ferdig""";

  /// ```dart
  /// "Standardverdi"
  /// ```
  String get defaultValue => """Standardverdi""";

  /// ```dart
  /// "På som standard"
  /// ```
  String get defaultChecked => """På som standard""";

  /// ```dart
  /// "Ingen standard"
  /// ```
  String get noDefault => """Ingen standard""";

  /// ```dart
  /// "Ingen verdi"
  /// ```
  String get noValue => """Ingen verdi""";

  /// ```dart
  /// "Dagar frå i dag"
  /// ```
  String get daysFromToday => """Dagar frå i dag""";

  /// ```dart
  /// "Forfell ${date}"
  /// ```
  String due(String date) => """Forfell ${date}""";

  /// ```dart
  /// "Forankre datoen på nytt"
  /// ```
  String get reanchor => """Forankre datoen på nytt""";

  /// ```dart
  /// "Minn meg på"
  /// ```
  String get remindMe => """Minn meg på""";

  /// ```dart
  /// "Eiga påminning for denne oppføringa"
  /// ```
  String get customReminder => """Eiga påminning for denne oppføringa""";

  /// ```dart
  /// "Bruk feltstandarden"
  /// ```
  String get useFieldDefault => """Bruk feltstandarden""";

  /// ```dart
  /// "Ferdig"
  /// ```
  String get done => """Ferdig""";

  /// ```dart
  /// "Alternativet er i bruk"
  /// ```
  String get remapTitle => """Alternativet er i bruk""";

  /// ```dart
  /// "Fjern det frå desse oppføringane"
  /// ```
  String get remapClear => """Fjern det frå desse oppføringane""";

  /// ```dart
  /// "Flytt det til ${label}"
  /// ```
  String remapMoveTo(String label) => """Flytt det til ${label}""";

  /// ```dart
  /// "${_plural(count, one: '${label} vert brukt av 1 oppføring. Kva skal skje med det?', many: '${label} vert brukt av ${count} oppføringar. Kva skal skje med dei?')}"
  /// ```
  String remapPrompt(int count, String label) =>
      """${_plural(count, one: '${label} vert brukt av 1 oppføring. Kva skal skje med det?', many: '${label} vert brukt av ${count} oppføringar. Kva skal skje med dei?')}""";
}

class TypesCustomFieldsMessagesNn extends TypesCustomFieldsMessages {
  final CustomFieldsMessagesNn _parent;
  const TypesCustomFieldsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Tekst"
  /// ```
  String get text => """Tekst""";

  /// ```dart
  /// "Tal"
  /// ```
  String get number => """Tal""";

  /// ```dart
  /// "Avkryssingsrute"
  /// ```
  String get checkbox => """Avkryssingsrute""";

  /// ```dart
  /// "Dato"
  /// ```
  String get date => """Dato""";

  /// ```dart
  /// "Val"
  /// ```
  String get select => """Val""";
}

class StoresMessagesNn extends StoresMessages {
  final MessagesNn _parent;
  const StoresMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Behandle butikkar"
  /// ```
  String get manageTitle => """Behandle butikkar""";

  /// ```dart
  /// "Ingen butikkar enno."
  /// ```
  String get noStores => """Ingen butikkar enno.""";

  /// ```dart
  /// "${_plural(count, one: '1 butikk', many: '$count butikkar')}"
  /// ```
  String count(int count) =>
      """${_plural(count, one: '1 butikk', many: '$count butikkar')}""";

  /// ```dart
  /// "Butikkar"
  /// ```
  String get itemStoresTitle => """Butikkar""";

  /// ```dart
  /// "Rediger butikk"
  /// ```
  String get editTitle => """Rediger butikk""";

  /// ```dart
  /// "Ny butikk"
  /// ```
  String get addTitle => """Ny butikk""";

  /// ```dart
  /// "Namn"
  /// ```
  String get name => """Namn""";

  /// ```dart
  /// "Ikon"
  /// ```
  String get icon => """Ikon""";

  /// ```dart
  /// "Farge"
  /// ```
  String get color => """Farge""";

  /// ```dart
  /// "Klarte ikkje lagre butikk."
  /// ```
  String get saveFailed => """Klarte ikkje lagre butikk.""";

  /// ```dart
  /// "Klarte ikkje slette butikk."
  /// ```
  String get deleteFailed => """Klarte ikkje slette butikk.""";

  /// ```dart
  /// "Slett butikk?"
  /// ```
  String get deleteConfirm => """Slett butikk?""";

  /// ```dart
  /// "Butikken vil bli fjerna frå alle oppføringar. Dette kan ikkje angrast."
  /// ```
  String get deleteConfirmBody =>
      """Butikken vil bli fjerna frå alle oppføringar. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Merke/kjede"
  /// ```
  String get brand => """Merke/kjede""";

  /// ```dart
  /// "t.d. Meny, IKEA"
  /// ```
  String get brandHint => """t.d. Meny, IKEA""";

  /// ```dart
  /// "Stad"
  /// ```
  String get location => """Stad""";

  /// ```dart
  /// "t.d. Karl Johans gate 22"
  /// ```
  String get locationHint => """t.d. Karl Johans gate 22""";

  /// ```dart
  /// "Opningstider"
  /// ```
  String get openingHours => """Opningstider""";

  /// ```dart
  /// "Rekkjefølgje på gangar"
  /// ```
  String get aisleOrder => """Rekkjefølgje på gangar""";

  /// ```dart
  /// "Rekkjefølgja du går gjennom gangane i denne butikken i"
  /// ```
  String get aisleOrderBody =>
      """Rekkjefølgja du går gjennom gangane i denne butikken i""";

  /// ```dart
  /// "Legg til opningstider"
  /// ```
  String get addOpeningHours => """Legg til opningstider""";

  /// ```dart
  /// "Start"
  /// ```
  String get openingHoursStart => """Start""";

  /// ```dart
  /// "Slutt"
  /// ```
  String get openingHoursEnd => """Slutt""";

  /// ```dart
  /// "Legg til"
  /// ```
  String get openingHoursAdd => """Legg til""";

  /// ```dart
  /// "Kontakt"
  /// ```
  String get contact => """Kontakt""";

  /// ```dart
  /// "t.d. telefonnummer, nettstad, sosiale medier"
  /// ```
  String get contactHint => """t.d. telefonnummer, nettstad, sosiale medier""";

  /// ```dart
  /// "Ansvarleg"
  /// ```
  String get responsible => """Ansvarleg""";

  /// ```dart
  /// "t.d. butikksjef"
  /// ```
  String get responsibleHint => """t.d. butikksjef""";

  /// ```dart
  /// "Notat"
  /// ```
  String get notes => """Notat""";

  /// ```dart
  /// "Andre ting som er verdt å hugse"
  /// ```
  String get notesHint => """Andre ting som er verdt å hugse""";

  /// ```dart
  /// "Ingen detaljar er lagt til enno."
  /// ```
  String get noDetails => """Ingen detaljar er lagt til enno.""";

  /// ```dart
  /// "Rediger"
  /// ```
  String get editAction => """Rediger""";
  SortStoresMessagesNn get sort => SortStoresMessagesNn(this);
}

class SortStoresMessagesNn extends SortStoresMessages {
  final StoresMessagesNn _parent;
  const SortStoresMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Namn A–Å"
  /// ```
  String get nameAZ => """Namn A–Å""";

  /// ```dart
  /// "Namn Å–A"
  /// ```
  String get nameZA => """Namn Å–A""";

  /// ```dart
  /// "Tilpassa"
  /// ```
  String get custom => """Tilpassa""";
}

class LabelsMessagesNn extends LabelsMessages {
  final MessagesNn _parent;
  const LabelsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Behandle etikettar"
  /// ```
  String get manageTitle => """Behandle etikettar""";

  /// ```dart
  /// "Ingen etikettar enno."
  /// ```
  String get noLabels => """Ingen etikettar enno.""";

  /// ```dart
  /// "Rediger etikett"
  /// ```
  String get editTitle => """Rediger etikett""";

  /// ```dart
  /// "Ny etikett"
  /// ```
  String get addTitle => """Ny etikett""";

  /// ```dart
  /// "Namn"
  /// ```
  String get name => """Namn""";

  /// ```dart
  /// "Ikon"
  /// ```
  String get icon => """Ikon""";

  /// ```dart
  /// "Farge"
  /// ```
  String get color => """Farge""";

  /// ```dart
  /// "Klarte ikkje lagre etikett."
  /// ```
  String get saveFailed => """Klarte ikkje lagre etikett.""";

  /// ```dart
  /// "Klarte ikkje slette etikett."
  /// ```
  String get deleteFailed => """Klarte ikkje slette etikett.""";

  /// ```dart
  /// "Slett denne etiketten?"
  /// ```
  String get deleteConfirm => """Slett denne etiketten?""";

  /// ```dart
  /// "Denne etiketten vil bli fjerna frå alle oppføringar. Dette kan ikkje angrast."
  /// ```
  String get deleteConfirmBody =>
      """Denne etiketten vil bli fjerna frå alle oppføringar. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Alle lister (global)"
  /// ```
  String get globalList => """Alle lister (global)""";
  SortLabelsMessagesNn get sort => SortLabelsMessagesNn(this);
}

class SortLabelsMessagesNn extends SortLabelsMessages {
  final LabelsMessagesNn _parent;
  const SortLabelsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Namn A-Z"
  /// ```
  String get nameAZ => """Namn A-Z""";

  /// ```dart
  /// "Namn Z-A"
  /// ```
  String get nameZA => """Namn Z-A""";

  /// ```dart
  /// "Sjølvvald"
  /// ```
  String get custom => """Sjølvvald""";
}

class ChecklistsMessagesNn extends ChecklistsMessages {
  final MessagesNn _parent;
  const ChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Kategoriar"
  /// ```
  String get categories => """Kategoriar""";

  /// ```dart
  /// "Ingen sjekklister enno."
  /// ```
  String get noChecklists => """Ingen sjekklister enno.""";

  /// ```dart
  /// "Ingen oppføringar i denne lista."
  /// ```
  String get noItems => """Ingen oppføringar i denne lista.""";

  /// ```dart
  /// "Ingen oppføringar samsvarer med søket."
  /// ```
  String get noSearchResults => """Ingen oppføringar samsvarer med søket.""";

  /// ```dart
  /// "Skriv for å filtrere…"
  /// ```
  String get searchHint => """Skriv for å filtrere…""";
  SearchChecklistsMessagesNn get search => SearchChecklistsMessagesNn(this);
  BarcodeChecklistsMessagesNn get barcode => BarcodeChecklistsMessagesNn(this);

  /// ```dart
  /// "Alle"
  /// ```
  String get allCategories => """Alle""";

  /// ```dart
  /// "Alle"
  /// ```
  String get allListsChip => """Alle""";

  /// ```dart
  /// "Filter etter liste"
  /// ```
  String get filterByList => """Filter etter liste""";

  /// ```dart
  /// "Filter etter kategori"
  /// ```
  String get filterByCategory => """Filter etter kategori""";
  FiltersChecklistsMessagesNn get filters => FiltersChecklistsMessagesNn(this);

  /// ```dart
  /// "Kunne ikkje laste sjekklister."
  /// ```
  String get failedToLoad => """Kunne ikkje laste sjekklister.""";

  /// ```dart
  /// "Kunne ikkje laste oppføringar."
  /// ```
  String get failedToLoadItems => """Kunne ikkje laste oppføringar.""";

  /// ```dart
  /// "Fullført ($count)"
  /// ```
  String completedCount(int count) => """Fullført ($count)""";

  /// ```dart
  /// "Rediger oppføring"
  /// ```
  String get editItem => """Rediger oppføring""";

  /// ```dart
  /// "Fjern oppføring"
  /// ```
  String get removeItem => """Fjern oppføring""";

  /// ```dart
  /// "Flytt til liste"
  /// ```
  String get moveItem => """Flytt til liste""";

  /// ```dart
  /// "Klarte ikkje flytte oppføring."
  /// ```
  String get moveFailed => """Klarte ikkje flytte oppføring.""";

  /// ```dart
  /// "Kopier til liste"
  /// ```
  String get copyItem => """Kopier til liste""";

  /// ```dart
  /// "Klarte ikkje kopiere oppføring."
  /// ```
  String get copyFailed => """Klarte ikkje kopiere oppføring.""";

  /// ```dart
  /// "Oppføring kopiert"
  /// ```
  String get itemCopied => """Oppføring kopiert""";

  /// ```dart
  /// "Oppføring markert som fullført"
  /// ```
  String get itemMarkedDone => """Oppføring markert som fullført""";

  /// ```dart
  /// "Oppføring fjerna"
  /// ```
  String get itemRemoved => """Oppføring fjerna""";

  /// ```dart
  /// "Angre"
  /// ```
  String get undo => """Angre""";

  /// ```dart
  /// "Vel oppføringar"
  /// ```
  String get selectItems => """Vel oppføringar""";
  TasksSyncChecklistsMessagesNn get tasksSync =>
      TasksSyncChecklistsMessagesNn(this);
  MenuChecklistsMessagesNn get menu => MenuChecklistsMessagesNn(this);
  BatchChecklistsMessagesNn get batch => BatchChecklistsMessagesNn(this);

  /// ```dart
  /// "Sjå papirkorga"
  /// ```
  String get viewTrash => """Sjå papirkorga""";

  /// ```dart
  /// "Gå ut av papirkorga"
  /// ```
  String get exitTrash => """Gå ut av papirkorga""";

  /// ```dart
  /// "Sjå kven som la til kvar oppføring"
  /// ```
  String get showAddedBy => """Sjå kven som la til kvar oppføring""";

  /// ```dart
  /// "Vis eit framgangskort på denne lista"
  /// ```
  String get showProgressHero => """Vis eit framgangskort på denne lista""";

  /// ```dart
  /// "Lagt til av $name"
  /// ```
  String addedBy(String name) => """Lagt til av $name""";

  /// ```dart
  /// "Papirkorg"
  /// ```
  String get trashTitle => """Papirkorg""";

  /// ```dart
  /// "Papirkorga er tom."
  /// ```
  String get noTrashedItems => """Papirkorga er tom.""";

  /// ```dart
  /// "Tøm papirkorga"
  /// ```
  String get emptyTrash => """Tøm papirkorga""";

  /// ```dart
  /// "Tøm papirkorga?"
  /// ```
  String get emptyTrashConfirm => """Tøm papirkorga?""";

  /// ```dart
  /// "Alle oppføringar i papirkorga vil bli sletta permanent. Dette kan ikkje angrast."
  /// ```
  String get emptyTrashConfirmBody =>
      """Alle oppføringar i papirkorga vil bli sletta permanent. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Klarte ikkje tømme papirkorga."
  /// ```
  String get emptyTrashFailed => """Klarte ikkje tømme papirkorga.""";

  /// ```dart
  /// "Gjenopprett"
  /// ```
  String get restoreItem => """Gjenopprett""";

  /// ```dart
  /// "Slett"
  /// ```
  String get permanentlyDeleteItem => """Slett""";

  /// ```dart
  /// "Slett denne oppføringa permanent?"
  /// ```
  String get permanentlyDeleteConfirm =>
      """Slett denne oppføringa permanent?""";

  /// ```dart
  /// "Dette kan ikkje angrast."
  /// ```
  String get permanentlyDeleteConfirmBody => """Dette kan ikkje angrast.""";

  /// ```dart
  /// "Kunne ikkje gjenopprette oppføring."
  /// ```
  String get restoreFailed => """Kunne ikkje gjenopprette oppføring.""";

  /// ```dart
  /// "Klarte ikkje slette oppføring."
  /// ```
  String get permanentlyDeleteFailed => """Klarte ikkje slette oppføring.""";

  /// ```dart
  /// "Oppføring gjenoppretta"
  /// ```
  String get itemRestored => """Oppføring gjenoppretta""";

  /// ```dart
  /// "Vis arkiv"
  /// ```
  String get viewArchive => """Vis arkiv""";

  /// ```dart
  /// "Gå ut av arkiv"
  /// ```
  String get exitArchive => """Gå ut av arkiv""";

  /// ```dart
  /// "Arkiver"
  /// ```
  String get archiveTitle => """Arkiver""";

  /// ```dart
  /// "Ingen kategori"
  /// ```
  String get noCategory => """Ingen kategori""";

  /// ```dart
  /// "Ingen butikk"
  /// ```
  String get noStore => """Ingen butikk""";

  /// ```dart
  /// "Arkivet er tomt."
  /// ```
  String get noArchivedItems => """Arkivet er tomt.""";

  /// ```dart
  /// "Arkiver"
  /// ```
  String get archiveItem => """Arkiver""";

  /// ```dart
  /// "Angre arkivering"
  /// ```
  String get unarchiveItem => """Angre arkivering""";

  /// ```dart
  /// "Klarte ikkje arkivere oppføring"
  /// ```
  String get archiveFailed => """Klarte ikkje arkivere oppføring""";

  /// ```dart
  /// "Kunne ikkje flytte oppføringa ut av arkivet."
  /// ```
  String get unarchiveFailed =>
      """Kunne ikkje flytte oppføringa ut av arkivet.""";

  /// ```dart
  /// "Oppføring arkivert"
  /// ```
  String get itemArchived => """Oppføring arkivert""";

  /// ```dart
  /// "Oppføring flytta frå arkivet"
  /// ```
  String get itemUnarchived => """Oppføring flytta frå arkivet""";

  /// ```dart
  /// "Kunne ikkje laste arkivet."
  /// ```
  String get failedToLoadArchive => """Kunne ikkje laste arkivet.""";

  /// ```dart
  /// "Sletta lister"
  /// ```
  String get viewListsTrash => """Sletta lister""";

  /// ```dart
  /// "Sletta lister"
  /// ```
  String get listsTrashTitle => """Sletta lister""";

  /// ```dart
  /// "Klarte ikkje laste papirkorga."
  /// ```
  String get failedToLoadTrash => """Klarte ikkje laste papirkorga.""";

  /// ```dart
  /// "Ingen sletta lister"
  /// ```
  String get listTrashEmpty => """Ingen sletta lister""";

  /// ```dart
  /// "Kopier lenke"
  /// ```
  String get copyLink => """Kopier lenke""";

  /// ```dart
  /// "Legg til på startskjermen"
  /// ```
  String get addToHomeScreen => """Legg til på startskjermen""";

  /// ```dart
  /// "Klarte ikkje å leggja til snarvegen."
  /// ```
  String get addToHomeScreenFailed =>
      """Klarte ikkje å leggja til snarvegen.""";

  /// ```dart
  /// "Fjern liste"
  /// ```
  String get removeList => """Fjern liste""";

  /// ```dart
  /// "Rediger liste"
  /// ```
  String get editList => """Rediger liste""";

  /// ```dart
  /// "Rediger liste"
  /// ```
  String get editListTitle => """Rediger liste""";

  /// ```dart
  /// "Lagre endringar"
  /// ```
  String get saveListButton => """Lagre endringar""";

  /// ```dart
  /// "Kunne ikkje oppdatere liste."
  /// ```
  String get updateListFailed => """Kunne ikkje oppdatere liste.""";

  /// ```dart
  /// "Fjern liste?"
  /// ```
  String get removeListConfirm => """Fjern liste?""";

  /// ```dart
  /// "Fjern lista «$name»? Du kan gjenopprette den frå papirkorga."
  /// ```
  String removeListConfirmBody(String name) =>
      """Fjern lista «$name»? Du kan gjenopprette den frå papirkorga.""";

  /// ```dart
  /// "Kunne ikkje fjerne liste."
  /// ```
  String get removeListFailed => """Kunne ikkje fjerne liste.""";

  /// ```dart
  /// "Gjenopprett liste"
  /// ```
  String get restoreList => """Gjenopprett liste""";

  /// ```dart
  /// "Slett permanent"
  /// ```
  String get permanentlyDeleteList => """Slett permanent""";

  /// ```dart
  /// "Slette ${_plural(count, one: '1 liste', many: '$count lister')} for godt?"
  /// ```
  String permanentlyDeleteListsConfirm(int count) =>
      """Slette ${_plural(count, one: '1 liste', many: '$count lister')} for godt?""";

  /// ```dart
  /// "Liste fjerna"
  /// ```
  String get listRemoved => """Liste fjerna""";

  /// ```dart
  /// "Arkiverte lister"
  /// ```
  String get archivedLists => """Arkiverte lister""";

  /// ```dart
  /// "Arkiverte lister"
  /// ```
  String get archivedListsTitle => """Arkiverte lister""";

  /// ```dart
  /// "Arkiverte lister dukkar opp her."
  /// ```
  String get archivedListsEmpty => """Arkiverte lister dukkar opp her.""";

  /// ```dart
  /// "Klarte ikkje laste arkiverte lister."
  /// ```
  String get failedToLoadArchivedLists =>
      """Klarte ikkje laste arkiverte lister.""";

  /// ```dart
  /// "Arkiver"
  /// ```
  String get archiveList => """Arkiver""";

  /// ```dart
  /// "Hent ut av arkivet"
  /// ```
  String get unarchiveList => """Hent ut av arkivet""";

  /// ```dart
  /// "Liste arkivert"
  /// ```
  String get listArchived => """Liste arkivert""";

  /// ```dart
  /// "Klarte ikkje arkivere lista."
  /// ```
  String get archiveListFailed => """Klarte ikkje arkivere lista.""";

  /// ```dart
  /// "Klarte ikkje hente lista ut av arkivet."
  /// ```
  String get unarchiveListFailed =>
      """Klarte ikkje hente lista ut av arkivet.""";

  /// ```dart
  /// "Dupliser"
  /// ```
  String get duplicateList => """Dupliser""";

  /// ```dart
  /// "Dupliser liste"
  /// ```
  String get duplicateListTitle => """Dupliser liste""";

  /// ```dart
  /// "Kopi av $name"
  /// ```
  String duplicateListName(String name) => """Kopi av $name""";

  /// ```dart
  /// "Merk alle oppføringar som ikkje fullførte"
  /// ```
  String get duplicateListResetDone =>
      """Merk alle oppføringar som ikkje fullførte""";

  /// ```dart
  /// "Klarte ikkje duplisere lista."
  /// ```
  String get duplicateListFailed => """Klarte ikkje duplisere lista.""";

  /// ```dart
  /// "Ny liste"
  /// ```
  String get createList => """Ny liste""";

  /// ```dart
  /// "Listenamn"
  /// ```
  String get listName => """Listenamn""";

  /// ```dart
  /// "Skildring (valfritt)"
  /// ```
  String get listDescription => """Skildring (valfritt)""";

  /// ```dart
  /// "Ikon"
  /// ```
  String get listIcon => """Ikon""";

  /// ```dart
  /// "Kunne ikkje opprette liste."
  /// ```
  String get createListFailed => """Kunne ikkje opprette liste.""";
  ViewItemChecklistsMessagesNn get viewItem =>
      ViewItemChecklistsMessagesNn(this);
  ItemFormChecklistsMessagesNn get itemForm =>
      ItemFormChecklistsMessagesNn(this);
  SortChecklistsMessagesNn get sort => SortChecklistsMessagesNn(this);

  /// ```dart
  /// "${_plural(count, one: '1 oppføring igjen', many: '$count oppføringar igjen')}"
  /// ```
  String itemsLeft(int count) =>
      """${_plural(count, one: '1 oppføring igjen', many: '$count oppføringar igjen')}""";

  /// ```dart
  /// "Ferdig 🎉"
  /// ```
  String get allDone => """Ferdig 🎉""";

  /// ```dart
  /// "$done av $total fullført"
  /// ```
  String listProgress(int done, int total) => """$done av $total fullført""";

  /// ```dart
  /// "Fullført · $when"
  /// ```
  String completedAt(String when) => """Fullført · $when""";

  /// ```dart
  /// "Sjul framgangskort"
  /// ```
  String get hideProgressHero => """Sjul framgangskort""";

  /// ```dart
  /// "Sorter"
  /// ```
  String get sortTooltip => """Sorter""";

  /// ```dart
  /// "Fullført · $count"
  /// ```
  String doneCount(int count) => """Fullført · $count""";

  /// ```dart
  /// "Estimert sum:"
  /// ```
  String get estimatedTotal => """Estimert sum:""";

  /// ```dart
  /// "Fjern alle avkryssingar"
  /// ```
  String get uncheckAll => """Fjern alle avkryssingar""";

  /// ```dart
  /// "Fjerne avkryssing på alle oppføringar?"
  /// ```
  String get uncheckAllConfirm => """Fjerne avkryssing på alle oppføringar?""";

  /// ```dart
  /// "Alle avkryssa oppføringar i denne lista blir sende tilbake til den aktive lista."
  /// ```
  String get uncheckAllConfirmBody =>
      """Alle avkryssa oppføringar i denne lista blir sende tilbake til den aktive lista.""";

  /// ```dart
  /// "${_plural(count, one: 'Fjerna avkryssing på 1 oppføring', many: 'Fjerna avkryssing på $count oppføringar')}"
  /// ```
  String uncheckedCount(int count) =>
      """${_plural(count, one: 'Fjerna avkryssing på 1 oppføring', many: 'Fjerna avkryssing på $count oppføringar')}""";

  /// ```dart
  /// "Fjern alle"
  /// ```
  String get removeAll => """Fjern alle""";

  /// ```dart
  /// "Fjerne alle avkryssa oppføringar?"
  /// ```
  String get removeAllConfirm => """Fjerne alle avkryssa oppføringar?""";

  /// ```dart
  /// "Kvar avkryssa oppføring i denne lista blir flytta til papirkorga. Du kan gjenoppretta dei etterpå."
  /// ```
  String get removeAllConfirmBody =>
      """Kvar avkryssa oppføring i denne lista blir flytta til papirkorga. Du kan gjenoppretta dei etterpå.""";

  /// ```dart
  /// "${_plural(count, one: 'Fjerna 1 oppføring', many: 'Fjerna $count oppføringar')}"
  /// ```
  String removedCount(int count) =>
      """${_plural(count, one: 'Fjerna 1 oppføring', many: 'Fjerna $count oppføringar')}""";

  /// ```dart
  /// "Arkiver alle"
  /// ```
  String get archiveAll => """Arkiver alle""";

  /// ```dart
  /// "Arkivere alle avkryssa oppføringar?"
  /// ```
  String get archiveAllConfirm => """Arkivere alle avkryssa oppføringar?""";

  /// ```dart
  /// "Kvar avkryssa oppføring i denne lista blir flytta til arkivet. Du kan angre arkiveringa etterpå."
  /// ```
  String get archiveAllConfirmBody =>
      """Kvar avkryssa oppføring i denne lista blir flytta til arkivet. Du kan angre arkiveringa etterpå.""";
  ResetOrderChecklistsMessagesNn get resetOrder =>
      ResetOrderChecklistsMessagesNn(this);

  /// ```dart
  /// "Legg til $name…"
  /// ```
  String addToList(String name) => """Legg til $name…""";

  /// ```dart
  /// "Legg til di fyrste oppføring…"
  /// ```
  String get addFirstItem => """Legg til di fyrste oppføring…""";

  /// ```dart
  /// "Ingenting på denne lista enno"
  /// ```
  String get noItemsTitle => """Ingenting på denne lista enno""";

  /// ```dart
  /// "Legg til di fyrste oppføring under, vel ein kategori, mengdm eller tidsplan ved å bruke brikkene."
  /// ```
  String get noItemsBody =>
      """Legg til di fyrste oppføring under, vel ein kategori, mengdm eller tidsplan ved å bruke brikkene.""";

  /// ```dart
  /// "Ingen sjekklister enno"
  /// ```
  String get noListsTitle => """Ingen sjekklister enno""";

  /// ```dart
  /// "Opprett di fyrste liste for å handtere daglegvarer, oppgåver og andre ting som hushaldninga treng å halde styr på."
  /// ```
  String get noListsBody =>
      """Opprett di fyrste liste for å handtere daglegvarer, oppgåver og andre ting som hushaldninga treng å halde styr på.""";

  /// ```dart
  /// "Opprett di fyrste liste"
  /// ```
  String get createFirstList => """Opprett di fyrste liste""";

  /// ```dart
  /// "Dine sjekklister"
  /// ```
  String get yourChecklists => """Dine sjekklister""";

  /// ```dart
  /// "${_plural(count, one: '1 liste', many: '$count lister')}"
  /// ```
  String listsCount(int count) =>
      """${_plural(count, one: '1 liste', many: '$count lister')}""";

  /// ```dart
  /// "${_plural(count, one: '1 oppføring', many: '$count oppføringar')}"
  /// ```
  String itemsSummary(int count) =>
      """${_plural(count, one: '1 oppføring', many: '$count oppføringar')}""";

  /// ```dart
  /// "Ferdig · 0 igjen"
  /// ```
  String get allDoneSummary => """Ferdig · 0 igjen""";

  /// ```dart
  /// "Ferdig · $when"
  /// ```
  String allDoneSummaryAt(String when) => """Ferdig · $when""";

  /// ```dart
  /// "Ny sjekkliste"
  /// ```
  String get newChecklist => """Ny sjekkliste""";

  /// ```dart
  /// "Opprett liste"
  /// ```
  String get createListButton => """Opprett liste""";

  /// ```dart
  /// "Vis"
  /// ```
  String get view => """Vis""";

  /// ```dart
  /// "Vis"
  /// ```
  String get swipeView => """Vis""";

  /// ```dart
  /// "Rediger"
  /// ```
  String get swipeEdit => """Rediger""";

  /// ```dart
  /// "Flytt"
  /// ```
  String get swipeMove => """Flytt""";

  /// ```dart
  /// "Kopier"
  /// ```
  String get swipeCopy => """Kopier""";

  /// ```dart
  /// "Fjern"
  /// ```
  String get swipeDelete => """Fjern""";

  /// ```dart
  /// "Arkiver"
  /// ```
  String get swipeArchive => """Arkiver""";

  /// ```dart
  /// "Hak av"
  /// ```
  String get swipeCheck => """Hak av""";

  /// ```dart
  /// "Fjern hak"
  /// ```
  String get swipeUncheck => """Fjern hak""";

  /// ```dart
  /// "Framdriftskortet er gøymt"
  /// ```
  String get progressHeroHidden => """Framdriftskortet er gøymt""";

  /// ```dart
  /// "Fleire handlingar"
  /// ```
  String get moreActions => """Fleire handlingar""";

  /// ```dart
  /// "Farge"
  /// ```
  String get listColor => """Farge""";
  ListRecurrenceChecklistsMessagesNn get listRecurrence =>
      ListRecurrenceChecklistsMessagesNn(this);

  /// ```dart
  /// "Listeinnstillingar"
  /// ```
  String get listSettingsTitle => """Listeinnstillingar""";

  /// ```dart
  /// "Innstillingane for denne lista og verdiane nye oppføringar startar med"
  /// ```
  String get listSettingsBody =>
      """Innstillingane for denne lista og verdiane nye oppføringar startar med""";
  PrivacyChecklistsMessagesNn get privacy => PrivacyChecklistsMessagesNn(this);
  ItemDefaultsChecklistsMessagesNn get itemDefaults =>
      ItemDefaultsChecklistsMessagesNn(this);
  ItemTypesChecklistsMessagesNn get itemTypes =>
      ItemTypesChecklistsMessagesNn(this);
  ComposeChecklistsMessagesNn get compose => ComposeChecklistsMessagesNn(this);
  PriceChecklistsMessagesNn get price => PriceChecklistsMessagesNn(this);
  ReuseChecklistsMessagesNn get reuse => ReuseChecklistsMessagesNn(this);

  /// ```dart
  /// "Alle lister"
  /// ```
  String get allLists => """Alle lister""";

  /// ```dart
  /// "Oppføringar frå alle lister"
  /// ```
  String get allListsSubtitle => """Oppføringar frå alle lister""";

  /// ```dart
  /// "Lag oppføring…"
  /// ```
  String get addToAnyList => """Lag oppføring…""";

  /// ```dart
  /// "Kva liste vil du leggje den til?"
  /// ```
  String get pickListTitle => """Kva liste vil du leggje den til?""";
  MarkdownChecklistsMessagesNn get markdown =>
      MarkdownChecklistsMessagesNn(this);
}

class SearchChecklistsMessagesNn extends SearchChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const SearchChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Tøm søket"
  /// ```
  String get clear => """Tøm søket""";

  /// ```dart
  /// "Søkjeval"
  /// ```
  String get options => """Søkjeval""";

  /// ```dart
  /// "Ta med arkiverte"
  /// ```
  String get includeArchived => """Ta med arkiverte""";

  /// ```dart
  /// "Søk i alle listene"
  /// ```
  String get allLists => """Søk i alle listene""";

  /// ```dart
  /// "Søk i alle lagerlistene"
  /// ```
  String get allInventories => """Søk i alle lagerlistene""";

  /// ```dart
  /// "Arkivert"
  /// ```
  String get archived => """Arkivert""";

  /// ```dart
  /// "Ingen treff for ${operator}"
  /// ```
  String noMatch(String operator) => """Ingen treff for ${operator}""";
  OperatorsSearchChecklistsMessagesNn get operators =>
      OperatorsSearchChecklistsMessagesNn(this);
}

class OperatorsSearchChecklistsMessagesNn
    extends OperatorsSearchChecklistsMessages {
  final SearchChecklistsMessagesNn _parent;
  const OperatorsSearchChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "kat"
  /// ```
  String get category => """kat""";

  /// ```dart
  /// "etikett"
  /// ```
  String get label => """etikett""";

  /// ```dart
  /// "butikk"
  /// ```
  String get store => """butikk""";

  /// ```dart
  /// "liste"
  /// ```
  String get list => """liste""";

  /// ```dart
  /// "er"
  /// ```
  String get isKeyword => """er""";

  /// ```dart
  /// "arkivert"
  /// ```
  String get archived => """arkivert""";

  /// ```dart
  /// "ja"
  /// ```
  String get yes => """ja""";

  /// ```dart
  /// "nei"
  /// ```
  String get no => """nei""";
}

class BarcodeChecklistsMessagesNn extends BarcodeChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const BarcodeChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Skann strekkode"
  /// ```
  String get scan => """Skann strekkode""";

  /// ```dart
  /// "Skann strekkode"
  /// ```
  String get scanTitle => """Skann strekkode""";

  /// ```dart
  /// "Rett kameraet mot ein produktstrekkode"
  /// ```
  String get scanInstructions => """Rett kameraet mot ein produktstrekkode""";

  /// ```dart
  /// "Slå lommelykt av/på"
  /// ```
  String get torch => """Slå lommelykt av/på""";

  /// ```dart
  /// "Skriv inn manuelt"
  /// ```
  String get enterManually => """Skriv inn manuelt""";

  /// ```dart
  /// "Skriv inn strekkode"
  /// ```
  String get manualTitle => """Skriv inn strekkode""";

  /// ```dart
  /// "Strekkodenummer"
  /// ```
  String get manualHint => """Strekkodenummer""";

  /// ```dart
  /// "Det ser ikkje ut som ein gyldig strekkode"
  /// ```
  String get invalidBarcode => """Det ser ikkje ut som ein gyldig strekkode""";

  /// ```dart
  /// "Fann ikkje produktinfo for den strekkoden"
  /// ```
  String get notFound => """Fann ikkje produktinfo for den strekkoden""";

  /// ```dart
  /// "Produkt levert av ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} og ${linkStart}Open Products Facts${linkEnd}, eksterne fellesskapsdatabasar som Pantry ikkje eig eller kontrollerer."
  /// ```
  String disclaimer(String linkStart, String linkEnd) =>
      """Produkt levert av ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} og ${linkStart}Open Products Facts${linkEnd}, eksterne fellesskapsdatabasar som Pantry ikkje eig eller kontrollerer.""";
}

class FiltersChecklistsMessagesNn extends FiltersChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const FiltersChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Tøm filtera"
  /// ```
  String get clear => """Tøm filtera""";

  /// ```dart
  /// "Lister"
  /// ```
  String get lists => """Lister""";

  /// ```dart
  /// "Kategoriar"
  /// ```
  String get categories => """Kategoriar""";

  /// ```dart
  /// "Butikkar"
  /// ```
  String get stores => """Butikkar""";

  /// ```dart
  /// "Etikettar"
  /// ```
  String get labels => """Etikettar""";

  /// ```dart
  /// "Alle lister"
  /// ```
  String get allLists => """Alle lister""";

  /// ```dart
  /// "Alle kategoriar"
  /// ```
  String get allCategories => """Alle kategoriar""";

  /// ```dart
  /// "Alle butikkar"
  /// ```
  String get allStores => """Alle butikkar""";

  /// ```dart
  /// "Alle etikettar"
  /// ```
  String get allLabels => """Alle etikettar""";

  /// ```dart
  /// "Ingen kategori"
  /// ```
  String get noCategory => """Ingen kategori""";

  /// ```dart
  /// "Ingen butikkar"
  /// ```
  String get noStores => """Ingen butikkar""";

  /// ```dart
  /// "Ingen etikett"
  /// ```
  String get noLabels => """Ingen etikett""";

  /// ```dart
  /// "Pris"
  /// ```
  String get price => """Pris""";

  /// ```dart
  /// "Kva som helst valuta"
  /// ```
  String get anyCurrency => """Kva som helst valuta""";
}

class TasksSyncChecklistsMessagesNn extends TasksSyncChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const TasksSyncChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Synkroniser med Oppgåver …"
  /// ```
  String get menuAction => """Synkroniser med Oppgåver …""";

  /// ```dart
  /// "Synkroniser med Oppgåver"
  /// ```
  String get title => """Synkroniser med Oppgåver""";

  /// ```dart
  /// "Oppføringane på denne lista dukkar opp i Nextcloud Oppgåver og i alle gjeremålsappar som er kopla til kontoen din. Berre du ser dei; andre medlemmer kan slå dette på for seg sjølve."
  /// ```
  String get hint =>
      """Oppføringane på denne lista dukkar opp i Nextcloud Oppgåver og i alle gjeremålsappar som er kopla til kontoen din. Berre du ser dei; andre medlemmer kan slå dette på for seg sjølve.""";

  /// ```dart
  /// "Oppgåvelista denne lista vart synkronisert til, er borte eller kan ikkje endrast lenger. Vel ei anna."
  /// ```
  String get taskListGone =>
      """Oppgåvelista denne lista vart synkronisert til, er borte eller kan ikkje endrast lenger. Vel ei anna.""";

  /// ```dart
  /// "Oppgåveliste"
  /// ```
  String get taskList => """Oppgåveliste""";

  /// ```dart
  /// "Ny oppgåveliste"
  /// ```
  String get newTaskList => """Ny oppgåveliste""";

  /// ```dart
  /// "Namnet på den nye oppgåvelista"
  /// ```
  String get newName => """Namnet på den nye oppgåvelista""";

  /// ```dart
  /// "Oppføringar som skal synkroniserast"
  /// ```
  String get scope => """Oppføringar som skal synkroniserast""";

  /// ```dart
  /// "Alle oppføringar"
  /// ```
  String get scopeAll => """Alle oppføringar""";

  /// ```dart
  /// "Berre planlagde oppføringar"
  /// ```
  String get scopeScheduled => """Berre planlagde oppføringar""";

  /// ```dart
  /// "Slå på"
  /// ```
  String get turnOn => """Slå på""";

  /// ```dart
  /// "Lagre"
  /// ```
  String get save => """Lagre""";

  /// ```dart
  /// "Avbryt"
  /// ```
  String get cancel => """Avbryt""";

  /// ```dart
  /// "Slå av"
  /// ```
  String get turnOff => """Slå av""";

  /// ```dart
  /// "Tilbake"
  /// ```
  String get back => """Tilbake""";

  /// ```dart
  /// "Kva skal skje med dei synkroniserte oppgåvene?"
  /// ```
  String get offQuestion =>
      """Kva skal skje med dei synkroniserte oppgåvene?""";

  /// ```dart
  /// "Fjern dei synkroniserte oppgåvene"
  /// ```
  String get removeTasks => """Fjern dei synkroniserte oppgåvene""";

  /// ```dart
  /// "Behald dei som vanlege oppgåver"
  /// ```
  String get keepTasks => """Behald dei som vanlege oppgåver""";

  /// ```dart
  /// "Oppgåvene vert fjerna frå Oppgåver. Ei oppgåveliste Pantry laga, vert òg fjerna når ho er tom."
  /// ```
  String get removeTasksHint =>
      """Oppgåvene vert fjerna frå Oppgåver. Ei oppgåveliste Pantry laga, vert òg fjerna når ho er tom.""";

  /// ```dart
  /// "Oppgåvene vert verande i Oppgåver som dine eigne. Endringar i Pantry når dei ikkje lenger, og endringar i dei når ikkje Pantry lenger."
  /// ```
  String get keepTasksHint =>
      """Oppgåvene vert verande i Oppgåver som dine eigne. Endringar i Pantry når dei ikkje lenger, og endringar i dei når ikkje Pantry lenger.""";

  /// ```dart
  /// "Synkronisering med Oppgåver er på"
  /// ```
  String get turnedOn => """Synkronisering med Oppgåver er på""";

  /// ```dart
  /// "Synkronisering med Oppgåver er av"
  /// ```
  String get turnedOff => """Synkronisering med Oppgåver er av""";

  /// ```dart
  /// "Klarte ikkje å laste oppgåvelistene dine."
  /// ```
  String get loadFailed => """Klarte ikkje å laste oppgåvelistene dine.""";

  /// ```dart
  /// "Klarte ikkje å endre synkroniseringa med Oppgåver."
  /// ```
  String get saveFailed =>
      """Klarte ikkje å endre synkroniseringa med Oppgåver.""";

  /// ```dart
  /// "Synkroniser til Oppgåver"
  /// ```
  String get syncToTasks => """Synkroniser til Oppgåver""";

  /// ```dart
  /// "Til Oppgåver"
  /// ```
  String get swipeSyncToTasks => """Til Oppgåver""";

  /// ```dart
  /// "«$name» er tilbake i Oppgåver"
  /// ```
  String relinked(String name) => """«$name» er tilbake i Oppgåver""";

  /// ```dart
  /// "Klarte ikkje å synkronisere oppføringa til Oppgåver."
  /// ```
  String get relinkFailed =>
      """Klarte ikkje å synkronisere oppføringa til Oppgåver.""";
}

class MenuChecklistsMessagesNn extends MenuChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const MenuChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Sortering og vising"
  /// ```
  String get sortAndView => """Sortering og vising""";

  /// ```dart
  /// "Fleire visingsinnstillingar…"
  /// ```
  String get moreDisplaySettings => """Fleire visingsinnstillingar…""";

  /// ```dart
  /// "Administrer"
  /// ```
  String get manage => """Administrer""";

  /// ```dart
  /// "Liste"
  /// ```
  String get list => """Liste""";

  /// ```dart
  /// "Handel"
  /// ```
  String get shopping => """Handel""";

  /// ```dart
  /// "Utviklar"
  /// ```
  String get developer => """Utviklar""";
}

class BatchChecklistsMessagesNn extends BatchChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const BatchChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "${_plural(count, one: '1 vald', many: '$count vald')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 vald', many: '$count vald')}""";

  /// ```dart
  /// "Flytt oppføringar til"
  /// ```
  String get moveTitle => """Flytt oppføringar til""";

  /// ```dart
  /// "Kopier oppføringar til"
  /// ```
  String get copyTitle => """Kopier oppføringar til""";

  /// ```dart
  /// "Vel kategori"
  /// ```
  String get categoryTitle => """Vel kategori""";

  /// ```dart
  /// "Vel butikkar"
  /// ```
  String get storesTitle => """Vel butikkar""";

  /// ```dart
  /// "Vel etikettar"
  /// ```
  String get labelsTitle => """Vel etikettar""";

  /// ```dart
  /// "Ingen kategori"
  /// ```
  String get clearCategory => """Ingen kategori""";

  /// ```dart
  /// "Dei valde oppføringane er på ulike lister som ikkje har felles kategoriar."
  /// ```
  String get noSharedCategories =>
      """Dei valde oppføringane er på ulike lister som ikkje har felles kategoriar.""";

  /// ```dart
  /// "Dei valde oppføringane er på ulike lister som ikkje har felles etikettar."
  /// ```
  String get noSharedLabels =>
      """Dei valde oppføringane er på ulike lister som ikkje har felles etikettar.""";

  /// ```dart
  /// "Flytt"
  /// ```
  String get move => """Flytt""";

  /// ```dart
  /// "Kopier"
  /// ```
  String get copy => """Kopier""";

  /// ```dart
  /// "Kategori"
  /// ```
  String get category => """Kategori""";

  /// ```dart
  /// "Butikkar"
  /// ```
  String get stores => """Butikkar""";

  /// ```dart
  /// "Etikettar"
  /// ```
  String get labels => """Etikettar""";

  /// ```dart
  /// "Slett"
  /// ```
  String get delete => """Slett""";

  /// ```dart
  /// "Arkiver"
  /// ```
  String get archive => """Arkiver""";

  /// ```dart
  /// "Angre arkivering"
  /// ```
  String get unarchive => """Angre arkivering""";

  /// ```dart
  /// "Slett oppføringar?"
  /// ```
  String get deleteConfirmTitle => """Slett oppføringar?""";

  /// ```dart
  /// "${_plural(count, one: 'Slett 1 vald oppføring? Du kan gjenopprette det frå papirkorga.', many: 'Slett $count valde oppføringar? Du kan gjenopprette dei frå papirkorga.')}"
  /// ```
  String deleteConfirmBody(int count) =>
      """${_plural(count, one: 'Slett 1 vald oppføring? Du kan gjenopprette det frå papirkorga.', many: 'Slett $count valde oppføringar? Du kan gjenopprette dei frå papirkorga.')}""";

  /// ```dart
  /// "${_plural(count, one: 'Flytta 1 oppføring', many: 'Flytta $count oppføringar')}"
  /// ```
  String moved(int count) =>
      """${_plural(count, one: 'Flytta 1 oppføring', many: 'Flytta $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Kopiert 1 oppføring', many: 'Kopiert $count oppføringar')}"
  /// ```
  String copied(int count) =>
      """${_plural(count, one: 'Kopiert 1 oppføring', many: 'Kopiert $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Sletta 1 oppføring', many: 'Sletta $count oppføringar')}"
  /// ```
  String deleted(int count) =>
      """${_plural(count, one: 'Sletta 1 oppføring', many: 'Sletta $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Gjenoppretta 1 oppføring', many: 'Gjenoppretta $count oppføringar')}"
  /// ```
  String restored(int count) =>
      """${_plural(count, one: 'Gjenoppretta 1 oppføring', many: 'Gjenoppretta $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Arkiverte 1 oppføring', many: 'Arkiverte $count oppføringar')}"
  /// ```
  String archived(int count) =>
      """${_plural(count, one: 'Arkiverte 1 oppføring', many: 'Arkiverte $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Flytta 1 oppføring frå arkivet', many: 'Flytta $count oppføringar frå arkivet')}"
  /// ```
  String unarchived(int count) =>
      """${_plural(count, one: 'Flytta 1 oppføring frå arkivet', many: 'Flytta $count oppføringar frå arkivet')}""";

  /// ```dart
  /// "${_plural(count, one: 'Oppdaterte 1 oppføring', many: 'Oppdaterte $count oppføringar')}"
  /// ```
  String categorySet(int count) =>
      """${_plural(count, one: 'Oppdaterte 1 oppføring', many: 'Oppdaterte $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Oppdaterte 1 oppføring', many: 'Oppdaterte $count oppføringar')}"
  /// ```
  String storesSet(int count) =>
      """${_plural(count, one: 'Oppdaterte 1 oppføring', many: 'Oppdaterte $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Oppdaterte 1 oppføring', many: 'Oppdaterte $count oppføringar')}"
  /// ```
  String labelsSet(int count) =>
      """${_plural(count, one: 'Oppdaterte 1 oppføring', many: 'Oppdaterte $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Hoppa over 1', many: 'Hoppa over $count')}"
  /// ```
  String skipped(int count) =>
      """${_plural(count, one: 'Hoppa over 1', many: 'Hoppa over $count')}""";

  /// ```dart
  /// "Noko er feil. Prøv igjen."
  /// ```
  String get failed => """Noko er feil. Prøv igjen.""";
}

class ViewItemChecklistsMessagesNn extends ViewItemChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const ViewItemChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Mengd:"
  /// ```
  String get quantity => """Mengd:""";

  /// ```dart
  /// "Kategori:"
  /// ```
  String get category => """Kategori:""";

  /// ```dart
  /// "Tidsplan:"
  /// ```
  String get recurrence => """Tidsplan:""";

  /// ```dart
  /// "Neste gjentaking:"
  /// ```
  String get nextDue => """Neste gjentaking:""";

  /// ```dart
  /// "Neste gjentaking (frå sist fullført):"
  /// ```
  String get nextDueFromCompletion =>
      """Neste gjentaking (frå sist fullført):""";

  /// ```dart
  /// "Forfalt"
  /// ```
  String get overdue => """Forfalt""";

  /// ```dart
  /// "Tal"
  /// ```
  String get quantityLabel => """Tal""";

  /// ```dart
  /// "Gjentaking"
  /// ```
  String get typeLabel => """Gjentaking""";

  /// ```dart
  /// "Pris"
  /// ```
  String get priceLabel => """Pris""";

  /// ```dart
  /// "Strekkode"
  /// ```
  String get barcodeLabel => """Strekkode""";

  /// ```dart
  /// "Skildring"
  /// ```
  String get descriptionLabel => """Skildring""";

  /// ```dart
  /// "Inga skildring lagt til."
  /// ```
  String get noDescription => """Inga skildring lagt til.""";

  /// ```dart
  /// "Lagt til av $name · $time"
  /// ```
  String addedByMeta(String name, String time) =>
      """Lagt til av $name · $time""";

  /// ```dart
  /// "Lagt til av deg · $time"
  /// ```
  String addedByYouMeta(String time) => """Lagt til av deg · $time""";

  /// ```dart
  /// "Lagt til $time"
  /// ```
  String addedMeta(String time) => """Lagt til $time""";

  /// ```dart
  /// "Fullført av $name · $time"
  /// ```
  String doneByMeta(String name, String time) =>
      """Fullført av $name · $time""";

  /// ```dart
  /// "Fullført av deg · $time"
  /// ```
  String doneByYouMeta(String time) => """Fullført av deg · $time""";

  /// ```dart
  /// "Fullført $time"
  /// ```
  String doneMeta(String time) => """Fullført $time""";

  /// ```dart
  /// "nett no"
  /// ```
  String get relJustNow => """nett no""";

  /// ```dart
  /// "i dag"
  /// ```
  String get relToday => """i dag""";

  /// ```dart
  /// "i går"
  /// ```
  String get relYesterday => """i går""";

  /// ```dart
  /// "$n dagar sidan"
  /// ```
  String relDaysAgo(int n) => """$n dagar sidan""";

  /// ```dart
  /// "${_plural(n, one: '1 veke sidan', many: '$n veker sidan')}"
  /// ```
  String relWeeksAgo(int n) =>
      """${_plural(n, one: '1 veke sidan', many: '$n veker sidan')}""";

  /// ```dart
  /// "${_plural(n, one: '1 månad sidan', many: '$n månadar sidan')}"
  /// ```
  String relMonthsAgo(int n) =>
      """${_plural(n, one: '1 månad sidan', many: '$n månadar sidan')}""";

  /// ```dart
  /// "${_plural(n, one: '1 år sidan', many: '$n år sidan')}"
  /// ```
  String relYearsAgo(int n) =>
      """${_plural(n, one: '1 år sidan', many: '$n år sidan')}""";
}

class ItemFormChecklistsMessagesNn extends ItemFormChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const ItemFormChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Legg til oppføring"
  /// ```
  String get addTitle => """Legg til oppføring""";

  /// ```dart
  /// "Legg til detaljar"
  /// ```
  String get addDetails => """Legg til detaljar""";

  /// ```dart
  /// "Rediger oppføring"
  /// ```
  String get editTitle => """Rediger oppføring""";

  /// ```dart
  /// "Namn"
  /// ```
  String get name => """Namn""";

  /// ```dart
  /// "Skildring"
  /// ```
  String get description => """Skildring""";

  /// ```dart
  /// "Tal"
  /// ```
  String get quantity => """Tal""";

  /// ```dart
  /// "Kategori"
  /// ```
  String get category => """Kategori""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get noCategory => """Ingen""";

  /// ```dart
  /// "Ingen kategoriar tilgjengeleg."
  /// ```
  String get noCategories => """Ingen kategoriar tilgjengeleg.""";

  /// ```dart
  /// "Ny kategori"
  /// ```
  String get createCategory => """Ny kategori""";

  /// ```dart
  /// "Namn"
  /// ```
  String get categoryName => """Namn""";

  /// ```dart
  /// "Ikon"
  /// ```
  String get categoryIcon => """Ikon""";

  /// ```dart
  /// "Farge"
  /// ```
  String get categoryColor => """Farge""";

  /// ```dart
  /// "Kategori oppretta."
  /// ```
  String get categoryCreated => """Kategori oppretta.""";

  /// ```dart
  /// "Klarte ikkje opprette kategori."
  /// ```
  String get categoryCreateFailed => """Klarte ikkje opprette kategori.""";

  /// ```dart
  /// "Butikkar"
  /// ```
  String get stores => """Butikkar""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get noStores => """Ingen""";

  /// ```dart
  /// "Ny butikk"
  /// ```
  String get createStore => """Ny butikk""";

  /// ```dart
  /// "Endre"
  /// ```
  String get storesChange => """Endre""";

  /// ```dart
  /// "Vel nokre"
  /// ```
  String get storesPick => """Vel nokre""";

  /// ```dart
  /// "Etikettar"
  /// ```
  String get labels => """Etikettar""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get noLabels => """Ingen""";

  /// ```dart
  /// "Ny etikett"
  /// ```
  String get createLabel => """Ny etikett""";

  /// ```dart
  /// "Endre"
  /// ```
  String get labelsChange => """Endre""";

  /// ```dart
  /// "Vel nokre"
  /// ```
  String get labelsPick => """Vel nokre""";

  /// ```dart
  /// "Gjentek"
  /// ```
  String get repeat => """Gjentek""";

  /// ```dart
  /// "Ein gang"
  /// ```
  String get once => """Ein gang""";

  /// ```dart
  /// "Slett denne oppføringa når den er markert som fullført."
  /// ```
  String get onceDescription =>
      """Slett denne oppføringa når den er markert som fullført.""";

  /// ```dart
  /// "Bilete"
  /// ```
  String get image => """Bilete""";

  /// ```dart
  /// "Strekkode"
  /// ```
  String get barcode => """Strekkode""";

  /// ```dart
  /// "t.d. 0062338016108"
  /// ```
  String get barcodeHint => """t.d. 0062338016108""";

  /// ```dart
  /// "Legg til bilete"
  /// ```
  String get addImage => """Legg til bilete""";

  /// ```dart
  /// "Ta bilete"
  /// ```
  String get takePhoto => """Ta bilete""";

  /// ```dart
  /// "Frå eininga"
  /// ```
  String get fromDevice => """Frå eininga""";

  /// ```dart
  /// "Frå datamaskina"
  /// ```
  String get fromComputer => """Frå datamaskina""";

  /// ```dart
  /// "Frå Nextcloud"
  /// ```
  String get fromNextcloud => """Frå Nextcloud""";

  /// ```dart
  /// "Erstatt"
  /// ```
  String get replaceImage => """Erstatt""";

  /// ```dart
  /// "Fjern"
  /// ```
  String get removeImage => """Fjern""";

  /// ```dart
  /// "Inga tilkopling — biletet blir lagt ved når du er tilkopla att."
  /// ```
  String get imageQueuedOffline =>
      """Inga tilkopling — biletet blir lagt ved når du er tilkopla att.""";

  /// ```dart
  /// "Klarte ikkje slette oppføring."
  /// ```
  String get saveFailed => """Klarte ikkje slette oppføring.""";

  /// ```dart
  /// "Klarte ikkje slette oppføring."
  /// ```
  String get deleteFailed => """Klarte ikkje slette oppføring.""";

  /// ```dart
  /// "Slett denne oppføringa?"
  /// ```
  String get deleteConfirm => """Slett denne oppføringa?""";

  /// ```dart
  /// "Lagre endringar"
  /// ```
  String get save => """Lagre endringar""";

  /// ```dart
  /// "Legg til ei skildring (valfritt)"
  /// ```
  String get descHint => """Legg til ei skildring (valfritt)""";

  /// ```dart
  /// "Endre"
  /// ```
  String get categoryChange => """Endre""";

  /// ```dart
  /// "Vel ein"
  /// ```
  String get categoryPick => """Vel ein""";

  /// ```dart
  /// "Oppføring utan namn"
  /// ```
  String get untitledItem => """Oppføring utan namn""";

  /// ```dart
  /// "Fest oppføring"
  /// ```
  String get typeStaple => """Fest oppføring""";

  /// ```dart
  /// "Ein gang"
  /// ```
  String get typeOnce => """Ein gang""";

  /// ```dart
  /// "Gjentek"
  /// ```
  String get typeRecurring => """Gjentek""";
}

class SortChecklistsMessagesNn extends SortChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const SortChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Nyaste fyrst"
  /// ```
  String get newestFirst => """Nyaste fyrst""";

  /// ```dart
  /// "Eldste fyrst"
  /// ```
  String get oldestFirst => """Eldste fyrst""";

  /// ```dart
  /// "Namn A-Z"
  /// ```
  String get nameAZ => """Namn A-Z""";

  /// ```dart
  /// "Namn Z-A"
  /// ```
  String get nameZA => """Namn Z-A""";

  /// ```dart
  /// "Etter kategori"
  /// ```
  String get category => """Etter kategori""";

  /// ```dart
  /// "Etter butikk"
  /// ```
  String get store => """Etter butikk""";

  /// ```dart
  /// "Sjølvvald"
  /// ```
  String get custom => """Sjølvvald""";
}

class ResetOrderChecklistsMessagesNn extends ResetOrderChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const ResetOrderChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Tilbakestill eigen rekkjefølgje…"
  /// ```
  String get menuLabel => """Tilbakestill eigen rekkjefølgje…""";

  /// ```dart
  /// "Tilbakestill eigen rekkjefølgje til…"
  /// ```
  String get pickTitle => """Tilbakestill eigen rekkjefølgje til…""";

  /// ```dart
  /// "Tilbakestille eigen rekkjefølgje?"
  /// ```
  String get confirmTitle => """Tilbakestille eigen rekkjefølgje?""";

  /// ```dart
  /// "Dette overskriv den noverande eigne rekkjefølgja for denne lista. Du kan omorganisere oppføringane etterpå."
  /// ```
  String get confirmBody =>
      """Dette overskriv den noverande eigne rekkjefølgja for denne lista. Du kan omorganisere oppføringane etterpå.""";

  /// ```dart
  /// "Tilbakestill rekkjefølgje"
  /// ```
  String get action => """Tilbakestill rekkjefølgje""";

  /// ```dart
  /// "Eigen rekkjefølgje tilbakestilt"
  /// ```
  String get success => """Eigen rekkjefølgje tilbakestilt""";

  /// ```dart
  /// "Lagt til-dato"
  /// ```
  String get basisDateAdded => """Lagt til-dato""";

  /// ```dart
  /// "Namn A–Z"
  /// ```
  String get basisNameAsc => """Namn A–Z""";

  /// ```dart
  /// "Namn Z–A"
  /// ```
  String get basisNameDesc => """Namn Z–A""";
}

class ListRecurrenceChecklistsMessagesNn
    extends ListRecurrenceChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const ListRecurrenceChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Standard gjentaking"
  /// ```
  String get label => """Standard gjentaking""";

  /// ```dart
  /// "Hugs den siste"
  /// ```
  String get remember => """Hugs den siste""";

  /// ```dart
  /// "Nye element startar med same gjentaking som det siste elementet som vart lagt til i denne lista."
  /// ```
  String get rememberHint =>
      """Nye element startar med same gjentaking som det siste elementet som vart lagt til i denne lista.""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get none => """Ingen""";

  /// ```dart
  /// "Nye element blir verande på lista etter at dei er markerte som fullførte."
  /// ```
  String get noneHint =>
      """Nye element blir verande på lista etter at dei er markerte som fullførte.""";

  /// ```dart
  /// "Eingongsbruk"
  /// ```
  String get once => """Eingongsbruk""";

  /// ```dart
  /// "Nye element blir fjerna frå lista når dei blir markerte som fullførte."
  /// ```
  String get onceHint =>
      """Nye element blir fjerna frå lista når dei blir markerte som fullførte.""";

  /// ```dart
  /// "Gjentek"
  /// ```
  String get recurring => """Gjentek""";

  /// ```dart
  /// "Nye element kjem tilbake basert på tidsplanen nedanfor."
  /// ```
  String get recurringHint =>
      """Nye element kjem tilbake basert på tidsplanen nedanfor.""";
}

class PrivacyChecklistsMessagesNn extends PrivacyChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const PrivacyChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Privat"
  /// ```
  String get label => """Privat""";

  /// ```dart
  /// "Berre du og dei du deler ho med kan sjå ho. Heller ikkje husadministratorar kan sjå ho."
  /// ```
  String get hint =>
      """Berre du og dei du deler ho med kan sjå ho. Heller ikkje husadministratorar kan sjå ho.""";

  /// ```dart
  /// "Lista blir di. Alle andre mistar tilgangen med mindre du deler ho med dei."
  /// ```
  String get takeoverHint =>
      """Lista blir di. Alle andre mistar tilgangen med mindre du deler ho med dei.""";

  /// ```dart
  /// "Privat: berre eigaren og dei eigaren deler ho med kan sjå ho"
  /// ```
  String get badge =>
      """Privat: berre eigaren og dei eigaren deler ho med kan sjå ho""";

  /// ```dart
  /// "Gje til"
  /// ```
  String get giveTo => """Gje til""";

  /// ```dart
  /// "Vel eit medlem"
  /// ```
  String get giveToPlaceholder => """Vel eit medlem""";

  /// ```dart
  /// "Dei blir eigar. Du mistar tilgangen med mindre dei deler ho med deg."
  /// ```
  String get giveToPrivateHint =>
      """Dei blir eigar. Du mistar tilgangen med mindre dei deler ho med deg.""";

  /// ```dart
  /// "Lista blir privat for dei. Alle andre, du òg, mistar tilgangen med mindre dei deler ho."
  /// ```
  String get giveToHouseHint =>
      """Lista blir privat for dei. Alle andre, du òg, mistar tilgangen med mindre dei deler ho.""";

  /// ```dart
  /// "Ikkje gje ho bort"
  /// ```
  String get keepOwner => """Ikkje gje ho bort""";

  /// ```dart
  /// "Klarte ikkje endre kven som kan sjå denne lista"
  /// ```
  String get changeFailed =>
      """Klarte ikkje endre kven som kan sjå denne lista""";

  /// ```dart
  /// "Klarte ikkje gje bort denne lista"
  /// ```
  String get giveFailed => """Klarte ikkje gje bort denne lista""";

  /// ```dart
  /// "${name} eig no denne lista"
  /// ```
  String given(String name) => """${name} eig no denne lista""";
}

class ItemDefaultsChecklistsMessagesNn extends ItemDefaultsChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const ItemDefaultsChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Standardverdiar for element"
  /// ```
  String get title => """Standardverdiar for element""";

  /// ```dart
  /// "Nye element på denne lista startar med desse verdiane."
  /// ```
  String get intro =>
      """Nye element på denne lista startar med desse verdiane.""";

  /// ```dart
  /// "Berre dei som kan redigere denne lista, kan endre standardverdiane hennar."
  /// ```
  String get readOnly =>
      """Berre dei som kan redigere denne lista, kan endre standardverdiane hennar.""";

  /// ```dart
  /// "Rediger standardverdiar"
  /// ```
  String get edit => """Rediger standardverdiar""";

  /// ```dart
  /// "Ikkje sett"
  /// ```
  String get modeNone => """Ikkje sett""";

  /// ```dart
  /// "Fast"
  /// ```
  String get modeFixed => """Fast""";

  /// ```dart
  /// "Hugs den siste"
  /// ```
  String get modeRemember => """Hugs den siste""";

  /// ```dart
  /// "Standard for feltet"
  /// ```
  String get modeFieldDefault => """Standard for feltet""";

  /// ```dart
  /// "Nye element startar utan verdi."
  /// ```
  String get noneHint => """Nye element startar utan verdi.""";

  /// ```dart
  /// "Nye element startar alltid med verdien nedanfor."
  /// ```
  String get fixedHint =>
      """Nye element startar alltid med verdien nedanfor.""";

  /// ```dart
  /// "Nye element startar med verdien til det siste elementet som vart lagt til i denne lista."
  /// ```
  String get rememberHint =>
      """Nye element startar med verdien til det siste elementet som vart lagt til i denne lista.""";

  /// ```dart
  /// "${field}: sist brukt"
  /// ```
  String lastUsed(String field) => """${field}: sist brukt""";

  /// ```dart
  /// "Brukar standarden for feltet: ${value}"
  /// ```
  String inheritValue(String value) =>
      """Brukar standarden for feltet: ${value}""";

  /// ```dart
  /// "Brukar standarden for feltet, som er tom."
  /// ```
  String get inheritEmpty => """Brukar standarden for feltet, som er tom.""";

  /// ```dart
  /// "${_plural(count, one: 'Om 1 dag', many: 'Om ${count} dagar')}"
  /// ```
  String inDays(int count) =>
      """${_plural(count, one: 'Om 1 dag', many: 'Om ${count} dagar')}""";

  /// ```dart
  /// "${_plural(count, one: '1 felt sett', many: '${count} felt sette')}"
  /// ```
  String fieldsSet(int count) =>
      """${_plural(count, one: '1 felt sett', many: '${count} felt sette')}""";

  /// ```dart
  /// "Kryssa av"
  /// ```
  String get checked => """Kryssa av""";
}

class ItemTypesChecklistsMessagesNn extends ItemTypesChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const ItemTypesChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Gjentaking"
  /// ```
  String get label => """Gjentaking""";

  /// ```dart
  /// "Fest"
  /// ```
  String get staple => """Fest""";

  /// ```dart
  /// "Blir verande på lista etter at du har markert den som fullført"
  /// ```
  String get stapleBody =>
      """Blir verande på lista etter at du har markert den som fullført""";

  /// ```dart
  /// "Eingongsbruk"
  /// ```
  String get onceTime => """Eingongsbruk""";

  /// ```dart
  /// "Fjerna når du fullførar den."
  /// ```
  String get onceTimeBody => """Fjerna når du fullførar den.""";

  /// ```dart
  /// "Gjentek"
  /// ```
  String get recurring => """Gjentek""";

  /// ```dart
  /// "Kjem tilbake basert på ein tidsplan"
  /// ```
  String get recurringBody => """Kjem tilbake basert på ein tidsplan""";

  /// ```dart
  /// "Kvar veke"
  /// ```
  String get weekly => """Kvar veke""";

  /// ```dart
  /// "Kvar $n veke"
  /// ```
  String everyNWeeks(int n) => """Kvar $n veke""";
}

class ComposeChecklistsMessagesNn extends ComposeChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const ComposeChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Opne heile skjemaet"
  /// ```
  String get expand => """Opne heile skjemaet""";

  /// ```dart
  /// "Kategori"
  /// ```
  String get chipCategory => """Kategori""";

  /// ```dart
  /// "Butikkar"
  /// ```
  String get chipStore => """Butikkar""";

  /// ```dart
  /// "Etikettar"
  /// ```
  String get chipLabel => """Etikettar""";

  /// ```dart
  /// "Tal"
  /// ```
  String get chipQuantity => """Tal""";

  /// ```dart
  /// "Gjentaking"
  /// ```
  String get chipType => """Gjentaking""";

  /// ```dart
  /// "Bilete"
  /// ```
  String get chipImage => """Bilete""";

  /// ```dart
  /// "Skildring"
  /// ```
  String get chipDescription => """Skildring""";

  /// ```dart
  /// "Notat, instruksjonar, lenkjer…"
  /// ```
  String get descHint => """Notat, instruksjonar, lenkjer…""";

  /// ```dart
  /// "t.d. 2 l, 500 g"
  /// ```
  String get qtyHint => """t.d. 2 l, 500 g""";

  /// ```dart
  /// "＋ / − endre mengden og behald eininga."
  /// ```
  String get qtyStepperHelp => """＋ / − endre mengden og behald eininga.""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get none => """Ingen""";

  /// ```dart
  /// "Kvar"
  /// ```
  String get every => """Kvar""";

  /// ```dart
  /// "veke"
  /// ```
  String get week => """veke""";

  /// ```dart
  /// "veker"
  /// ```
  String get weeks => """veker""";

  /// ```dart
  /// "Liste"
  /// ```
  String get chipTargetList => """Liste""";

  /// ```dart
  /// "Vel ei liste"
  /// ```
  String get pickTargetList => """Vel ei liste""";

  /// ```dart
  /// "Fleire"
  /// ```
  String get multiple => """Fleire""";

  /// ```dart
  /// "Skil ulike oppføringar ved å lage ei ny linje"
  /// ```
  String get multipleHint =>
      """Skil ulike oppføringar ved å lage ei ny linje""";

  /// ```dart
  /// "Føreslått"
  /// ```
  String get suggested => """Føreslått""";

  /// ```dart
  /// "Fjern forslaget"
  /// ```
  String get dropSuggestion => """Fjern forslaget""";
}

class PriceChecklistsMessagesNn extends PriceChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const PriceChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Pris"
  /// ```
  String get label => """Pris""";

  /// ```dart
  /// "Fast"
  /// ```
  String get set => """Fast""";

  /// ```dart
  /// "Område"
  /// ```
  String get range => """Område""";

  /// ```dart
  /// "Beløp"
  /// ```
  String get amount => """Beløp""";

  /// ```dart
  /// "Min"
  /// ```
  String get min => """Min""";

  /// ```dart
  /// "Maks"
  /// ```
  String get max => """Maks""";

  /// ```dart
  /// "Valuta"
  /// ```
  String get currency => """Valuta""";

  /// ```dart
  /// "Fjern pris"
  /// ```
  String get clear => """Fjern pris""";

  /// ```dart
  /// "Kva som helst butikk"
  /// ```
  String get anyStore => """Kva som helst butikk""";

  /// ```dart
  /// "Butikk"
  /// ```
  String get store => """Butikk""";

  /// ```dart
  /// "Legg til pris"
  /// ```
  String get addPrice => """Legg til pris""";

  /// ```dart
  /// "Fjern pris"
  /// ```
  String get removePrice => """Fjern pris""";
}

class ReuseChecklistsMessagesNn extends ReuseChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const ReuseChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Oppføringa finst allereie"
  /// ```
  String get dialogTitle => """Oppføringa finst allereie""";

  /// ```dart
  /// "Ein oppføring som heiter «$name» finst allereie på denne lista. Vil du bruke denne på nytt i staden for å opprette ein ny?"
  /// ```
  String dialogBody(String name) =>
      """Ein oppføring som heiter «$name» finst allereie på denne lista. Vil du bruke denne på nytt i staden for å opprette ein ny?""";

  /// ```dart
  /// "Gjenbruk"
  /// ```
  String get reuseExisting => """Gjenbruk""";

  /// ```dart
  /// "Legg til likevel"
  /// ```
  String get addAnyway => """Legg til likevel""";

  /// ```dart
  /// "Brukar eksisterande oppføring «$name» på nytt"
  /// ```
  String reusedSnack(String name) =>
      """Brukar eksisterande oppføring «$name» på nytt""";

  /// ```dart
  /// "Allereie i denne lista"
  /// ```
  String get suggestionsHeader => """Allereie i denne lista""";

  /// ```dart
  /// "Arkivert"
  /// ```
  String get archivedBadge => """Arkivert""";

  /// ```dart
  /// "Ei arkivert oppføring som heiter «$name» finst allereie. Vil du bruke ho på nytt i staden for å leggje til ei ny? Ho vert henta ut av arkivet."
  /// ```
  String archivedDialogBody(String name) =>
      """Ei arkivert oppføring som heiter «$name» finst allereie. Vil du bruke ho på nytt i staden for å leggje til ei ny? Ho vert henta ut av arkivet.""";

  /// ```dart
  /// "Brukar arkivert oppføring «$name» på nytt"
  /// ```
  String reusedArchivedSnack(String name) =>
      """Brukar arkivert oppføring «$name» på nytt""";
}

class MarkdownChecklistsMessagesNn extends MarkdownChecklistsMessages {
  final ChecklistsMessagesNn _parent;
  const MarkdownChecklistsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Eksportert $date"
  /// ```
  String exported(String date) => """Eksportert $date""";

  /// ```dart
  /// "Ukategorisert"
  /// ```
  String get uncategorized => """Ukategorisert""";

  /// ```dart
  /// "Eksporter til markdown"
  /// ```
  String get exportTitle => """Eksporter til markdown""";

  /// ```dart
  /// "Importer frå markdown"
  /// ```
  String get importTitle => """Importer frå markdown""";

  /// ```dart
  /// "Importer til"
  /// ```
  String get importToLabel => """Importer til""";

  /// ```dart
  /// "Inkluder fullførte oppføringar"
  /// ```
  String get includeCompleted => """Inkluder fullførte oppføringar""";

  /// ```dart
  /// "Rediger teksten under for å endre den eksporterte lista"
  /// ```
  String get editHint =>
      """Rediger teksten under for å endre den eksporterte lista""";

  /// ```dart
  /// "Kopier"
  /// ```
  String get copy => """Kopier""";

  /// ```dart
  /// "Last ned .md"
  /// ```
  String get download => """Last ned .md""";

  /// ```dart
  /// "Kopiert til utklippstavla"
  /// ```
  String get copied => """Kopiert til utklippstavla""";

  /// ```dart
  /// "Kunne ikkje kopiere til utklippstavla"
  /// ```
  String get copyFailed => """Kunne ikkje kopiere til utklippstavla""";

  /// ```dart
  /// "Lukk"
  /// ```
  String get close => """Lukk""";

  /// ```dart
  /// "Kunne ikkje eksportere fila"
  /// ```
  String get shareFailed => """Kunne ikkje eksportere fila""";

  /// ```dart
  /// "Last opp ei .md-fil"
  /// ```
  String get uploadFile => """Last opp ei .md-fil""";

  /// ```dart
  /// "Lim inn markdown"
  /// ```
  String get pasteLabel => """Lim inn markdown""";

  /// ```dart
  /// "Lim inn ei Markdown-liste her."
  /// ```
  String get pastePlaceholder => """Lim inn ei Markdown-liste her.""";

  /// ```dart
  /// "Fann ingen listeoppføringar i teksten."
  /// ```
  String get noneFound => """Fann ingen listeoppføringar i teksten.""";

  /// ```dart
  /// "Merk alt"
  /// ```
  String get selectAll => """Merk alt""";

  /// ```dart
  /// "Fjern markeringa av alt"
  /// ```
  String get deselectAll => """Fjern markeringa av alt""";

  /// ```dart
  /// "Bruk eksisterande oppføringar i staden for å opprette duplikatar"
  /// ```
  String get reuseExisting =>
      """Bruk eksisterande oppføringar i staden for å opprette duplikatar""";

  /// ```dart
  /// "Standardinnstillingar som blir brukt på kvar oppføring"
  /// ```
  String get defaultFields =>
      """Standardinnstillingar som blir brukt på kvar oppføring""";

  /// ```dart
  /// "${_plural(count, one: 'fant 1 oppføring ', many: 'fant $count oppføringar')}"
  /// ```
  String itemsFound(int count) =>
      """${_plural(count, one: 'fant 1 oppføring ', many: 'fant $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Legg til 1 oppføring', many: 'Legg til $count oppføringar')}"
  /// ```
  String addItems(int count) =>
      """${_plural(count, one: 'Legg til 1 oppføring', many: 'Legg til $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Importert 1 oppføring', many: 'Importert $count oppføringar')}"
  /// ```
  String imported(int count) =>
      """${_plural(count, one: 'Importert 1 oppføring', many: 'Importert $count oppføringar')}""";
}

class ListKindsMessagesNn extends ListKindsMessages {
  final MessagesNn _parent;
  const ListKindsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Dupliser som:"
  /// ```
  String get duplicateAs => """Dupliser som:""";

  /// ```dart
  /// "${_plural(count, one: '1 oppføring vart hoppa over fordi du ikkje har tilgang til å redigere han.', many: '$count oppføringar vart hoppa over fordi du ikkje har tilgang til å redigere dei.')}"
  /// ```
  String itemsSkippedNoEdit(int count) =>
      """${_plural(count, one: '1 oppføring vart hoppa over fordi du ikkje har tilgang til å redigere han.', many: '$count oppføringar vart hoppa over fordi du ikkje har tilgang til å redigere dei.')}""";

  /// ```dart
  /// "${_plural(count, one: 'Klarte ikkje fjerne avkryssinga på 1 oppføring.', many: 'Klarte ikkje fjerne avkryssinga på $count oppføringar.')}"
  /// ```
  String itemsSkippedUncheck(int count) =>
      """${_plural(count, one: 'Klarte ikkje fjerne avkryssinga på 1 oppføring.', many: 'Klarte ikkje fjerne avkryssinga på $count oppføringar.')}""";
  ChecklistListKindsMessagesNn get checklist =>
      ChecklistListKindsMessagesNn(this);
  InventoryListKindsMessagesNn get inventory =>
      InventoryListKindsMessagesNn(this);
  TemplateListKindsMessagesNn get template => TemplateListKindsMessagesNn(this);
}

class ChecklistListKindsMessagesNn extends ChecklistListKindsMessages {
  final ListKindsMessagesNn _parent;
  const ChecklistListKindsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Sjekklister"
  /// ```
  String get title => """Sjekklister""";

  /// ```dart
  /// "Sjekkliste"
  /// ```
  String get name => """Sjekkliste""";

  /// ```dart
  /// "Ny sjekkliste"
  /// ```
  String get newList => """Ny sjekkliste""";

  /// ```dart
  /// "Opprett ei sjekkliste"
  /// ```
  String get createTitle => """Opprett ei sjekkliste""";

  /// ```dart
  /// "Rediger ei sjekkliste"
  /// ```
  String get editTitle => """Rediger ei sjekkliste""";

  /// ```dart
  /// "Dupliser sjekkliste"
  /// ```
  String get duplicateTitle => """Dupliser sjekkliste""";

  /// ```dart
  /// "Klarte ikkje duplisere sjekklista"
  /// ```
  String get duplicateFailed => """Klarte ikkje duplisere sjekklista""";

  /// ```dart
  /// "Handlingar for sjekkliste"
  /// ```
  String get listMenu => """Handlingar for sjekkliste""";

  /// ```dart
  /// "Fjern sjekkliste"
  /// ```
  String get deleteDialogTitle => """Fjern sjekkliste""";

  /// ```dart
  /// "Ingen sjekklister enno"
  /// ```
  String get emptyTitle => """Ingen sjekklister enno""";

  /// ```dart
  /// "Opprett din fyrste sjekkliste for å leggje til oppføringar."
  /// ```
  String get emptyBody =>
      """Opprett din fyrste sjekkliste for å leggje til oppføringar.""";

  /// ```dart
  /// "Papirkorg for sjekklister"
  /// ```
  String get trashTitle => """Papirkorg for sjekklister""";

  /// ```dart
  /// "Sletta sjekklister kjem opp her."
  /// ```
  String get trashEmptyBody => """Sletta sjekklister kjem opp her.""";

  /// ```dart
  /// "Arkiverte sjekklister"
  /// ```
  String get archiveTitle => """Arkiverte sjekklister""";

  /// ```dart
  /// "Ingen arkiverte sjekklister"
  /// ```
  String get archiveEmptyTitle => """Ingen arkiverte sjekklister""";

  /// ```dart
  /// "Arkiverte sjekklister kjem opp her."
  /// ```
  String get archiveEmptyBody => """Arkiverte sjekklister kjem opp her.""";

  /// ```dart
  /// "Dette vil permanent slette alle sjekklister i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast."
  /// ```
  String get emptyTrashBody =>
      """Dette vil permanent slette alle sjekklister i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Sjekkliste gjenoppretta"
  /// ```
  String get listRestored => """Sjekkliste gjenoppretta""";

  /// ```dart
  /// "Sjekkliste flytta til papirkorga"
  /// ```
  String get listMovedToTrash => """Sjekkliste flytta til papirkorga""";

  /// ```dart
  /// "Sjekkliste arkivert"
  /// ```
  String get listArchived => """Sjekkliste arkivert""";

  /// ```dart
  /// "Sjekkliste henta ut av arkivet"
  /// ```
  String get listUnarchived => """Sjekkliste henta ut av arkivet""";
}

class InventoryListKindsMessagesNn extends InventoryListKindsMessages {
  final ListKindsMessagesNn _parent;
  const InventoryListKindsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Lagerlister"
  /// ```
  String get title => """Lagerlister""";

  /// ```dart
  /// "Lagerliste"
  /// ```
  String get name => """Lagerliste""";

  /// ```dart
  /// "Ny lagerliste"
  /// ```
  String get newList => """Ny lagerliste""";

  /// ```dart
  /// "Opprett ei lagerliste"
  /// ```
  String get createTitle => """Opprett ei lagerliste""";

  /// ```dart
  /// "Rediger ei lagerliste"
  /// ```
  String get editTitle => """Rediger ei lagerliste""";

  /// ```dart
  /// "Dupliser lagerliste"
  /// ```
  String get duplicateTitle => """Dupliser lagerliste""";

  /// ```dart
  /// "Klarte ikkje duplisere lagerlista"
  /// ```
  String get duplicateFailed => """Klarte ikkje duplisere lagerlista""";

  /// ```dart
  /// "Handlingar for lagerliste"
  /// ```
  String get listMenu => """Handlingar for lagerliste""";

  /// ```dart
  /// "Fjern lagerliste"
  /// ```
  String get deleteDialogTitle => """Fjern lagerliste""";

  /// ```dart
  /// "Ingen lagerlister enno"
  /// ```
  String get emptyTitle => """Ingen lagerlister enno""";

  /// ```dart
  /// "Opprett din fyrste lagerliste for å leggje til oppføringar."
  /// ```
  String get emptyBody =>
      """Opprett din fyrste lagerliste for å leggje til oppføringar.""";

  /// ```dart
  /// "Papirkorg for lagerlister"
  /// ```
  String get trashTitle => """Papirkorg for lagerlister""";

  /// ```dart
  /// "Sletta lagerlister kjem opp her."
  /// ```
  String get trashEmptyBody => """Sletta lagerlister kjem opp her.""";

  /// ```dart
  /// "Arkiverte lagerlister"
  /// ```
  String get archiveTitle => """Arkiverte lagerlister""";

  /// ```dart
  /// "Ingen arkiverte lagerlister"
  /// ```
  String get archiveEmptyTitle => """Ingen arkiverte lagerlister""";

  /// ```dart
  /// "Arkiverte lagerlister kjem opp her."
  /// ```
  String get archiveEmptyBody => """Arkiverte lagerlister kjem opp her.""";

  /// ```dart
  /// "Dette vil permanent slette alle lagerlister i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast."
  /// ```
  String get emptyTrashBody =>
      """Dette vil permanent slette alle lagerlister i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Lagerliste gjenoppretta"
  /// ```
  String get listRestored => """Lagerliste gjenoppretta""";

  /// ```dart
  /// "Lagerliste flytta til papirkorga"
  /// ```
  String get listMovedToTrash => """Lagerliste flytta til papirkorga""";

  /// ```dart
  /// "Lagerliste arkivert"
  /// ```
  String get listArchived => """Lagerliste arkivert""";

  /// ```dart
  /// "Lagerliste henta ut av arkivet"
  /// ```
  String get listUnarchived => """Lagerliste henta ut av arkivet""";

  /// ```dart
  /// "Alle lagerlister"
  /// ```
  String get allTitle => """Alle lagerlister""";

  /// ```dart
  /// "Oppføringar frå alle lagerlister"
  /// ```
  String get allSubtitle => """Oppføringar frå alle lagerlister""";
}

class TemplateListKindsMessagesNn extends TemplateListKindsMessages {
  final ListKindsMessagesNn _parent;
  const TemplateListKindsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Malar"
  /// ```
  String get title => """Malar""";

  /// ```dart
  /// "Mal"
  /// ```
  String get name => """Mal""";

  /// ```dart
  /// "Ny mal"
  /// ```
  String get newList => """Ny mal""";

  /// ```dart
  /// "Opprett ein mal"
  /// ```
  String get createTitle => """Opprett ein mal""";

  /// ```dart
  /// "Rediger ein mal"
  /// ```
  String get editTitle => """Rediger ein mal""";

  /// ```dart
  /// "Dupliser mal"
  /// ```
  String get duplicateTitle => """Dupliser mal""";

  /// ```dart
  /// "Klarte ikkje duplisere malen"
  /// ```
  String get duplicateFailed => """Klarte ikkje duplisere malen""";

  /// ```dart
  /// "Handlingar for mal"
  /// ```
  String get listMenu => """Handlingar for mal""";

  /// ```dart
  /// "Fjern mal"
  /// ```
  String get deleteDialogTitle => """Fjern mal""";

  /// ```dart
  /// "Ingen malar enno"
  /// ```
  String get emptyTitle => """Ingen malar enno""";

  /// ```dart
  /// "Opprett din fyrste mal for å leggje til oppføringar."
  /// ```
  String get emptyBody =>
      """Opprett din fyrste mal for å leggje til oppføringar.""";

  /// ```dart
  /// "Papirkorg for malar"
  /// ```
  String get trashTitle => """Papirkorg for malar""";

  /// ```dart
  /// "Sletta malar kjem opp her."
  /// ```
  String get trashEmptyBody => """Sletta malar kjem opp her.""";

  /// ```dart
  /// "Arkiverte malar"
  /// ```
  String get archiveTitle => """Arkiverte malar""";

  /// ```dart
  /// "Ingen arkiverte malar"
  /// ```
  String get archiveEmptyTitle => """Ingen arkiverte malar""";

  /// ```dart
  /// "Arkiverte malar kjem opp her."
  /// ```
  String get archiveEmptyBody => """Arkiverte malar kjem opp her.""";

  /// ```dart
  /// "Dette vil permanent slette alle malar i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast."
  /// ```
  String get emptyTrashBody =>
      """Dette vil permanent slette alle malar i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Mal gjenoppretta"
  /// ```
  String get listRestored => """Mal gjenoppretta""";

  /// ```dart
  /// "Mal flytta til papirkorga"
  /// ```
  String get listMovedToTrash => """Mal flytta til papirkorga""";

  /// ```dart
  /// "Mal arkivert"
  /// ```
  String get listArchived => """Mal arkivert""";

  /// ```dart
  /// "Mal henta ut av arkivet"
  /// ```
  String get listUnarchived => """Mal henta ut av arkivet""";
}

class TemplatesMessagesNn extends TemplatesMessages {
  final MessagesNn _parent;
  const TemplatesMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Forslag"
  /// ```
  String get suggestionsHeader => """Forslag""";

  /// ```dart
  /// "Frå malar: $names"
  /// ```
  String fromTemplates(String names) => """Frå malar: $names""";

  /// ```dart
  /// "La til «$name» frå ein mal"
  /// ```
  String addedFromTemplate(String name) => """La til «$name» frå ein mal""";

  /// ```dart
  /// "Klarte ikkje leggje til oppføringa frå malen"
  /// ```
  String get drawFailed => """Klarte ikkje leggje til oppføringa frå malen""";

  /// ```dart
  /// "Malar:"
  /// ```
  String get attachedLabel => """Malar:""";

  /// ```dart
  /// "Ingen malar"
  /// ```
  String get attachedPlaceholder => """Ingen malar""";

  /// ```dart
  /// "Når du skriv inn ei ny oppføring, får du forslag om samsvarande oppføringar frå desse malane."
  /// ```
  String get attachedHint =>
      """Når du skriv inn ei ny oppføring, får du forslag om samsvarande oppføringar frå desse malane.""";

  /// ```dart
  /// "Når du skriv inn ei ny oppføring, får du forslag om samsvarande oppføringar frå desse malane, og frå $names, som alle lister brukar."
  /// ```
  String attachedEveryListHint(String names) =>
      """Når du skriv inn ei ny oppføring, får du forslag om samsvarande oppføringar frå desse malane, og frå $names, som alle lister brukar.""";

  /// ```dart
  /// "Foreslå i:"
  /// ```
  String get suggestInLabel => """Foreslå i:""";

  /// ```dart
  /// "Alle lister"
  /// ```
  String get everyList => """Alle lister""";

  /// ```dart
  /// "Ingen lister"
  /// ```
  String get suggestInPlaceholder => """Ingen lister""";

  /// ```dart
  /// "Når du skriv inn ei ny oppføring i desse listene, får du forslag om samsvarande oppføringar frå denne malen. Vel du «Alle lister», kjem òg lister som vert oppretta seinare med."
  /// ```
  String get suggestInHint =>
      """Når du skriv inn ei ny oppføring i desse listene, får du forslag om samsvarande oppføringar frå denne malen. Vel du «Alle lister», kjem òg lister som vert oppretta seinare med.""";

  /// ```dart
  /// "Legg automatisk til nye oppføringar frå tilknytte lister"
  /// ```
  String get learnItems =>
      """Legg automatisk til nye oppføringar frå tilknytte lister""";

  /// ```dart
  /// "Ei oppføring som vert lagd til i desse listene, vert kopiert til denne malen, med mindre ein mal som er knytt til den lista, alt har ei oppføring med same namn."
  /// ```
  String get learnItemsHint =>
      """Ei oppføring som vert lagd til i desse listene, vert kopiert til denne malen, med mindre ein mal som er knytt til den lista, alt har ei oppføring med same namn.""";

  /// ```dart
  /// "Lær frå lister:"
  /// ```
  String get learnLabel => """Lær frå lister:""";

  /// ```dart
  /// "Ikkje legg til oppføringar frå tilknytte lister"
  /// ```
  String get learnOff => """Ikkje legg til oppføringar frå tilknytte lister""";

  /// ```dart
  /// "Legg til nye oppføringar og hald dei oppdaterte"
  /// ```
  String get updateItems =>
      """Legg til nye oppføringar og hald dei oppdaterte""";

  /// ```dart
  /// "Ei oppføring som vert lagd til i desse listene, vert kopiert til denne malen, og endrar du ho der, endrar det oppføringa med same namn i malen. Kvar liste held på sine eigne hugsa mengder, og mengda på lager i ei lagerliste vert aldri kopiert. Tømde detaljar når aldri malen, og eit bilete vert berre lagt til når oppføringa i malen ikkje har noko. Berre dei som kan redigere denne malen, endrar han på denne måten."
  /// ```
  String get updateItemsHint =>
      """Ei oppføring som vert lagd til i desse listene, vert kopiert til denne malen, og endrar du ho der, endrar det oppføringa med same namn i malen. Kvar liste held på sine eigne hugsa mengder, og mengda på lager i ei lagerliste vert aldri kopiert. Tømde detaljar når aldri malen, og eit bilete vert berre lagt til når oppføringa i malen ikkje har noko. Berre dei som kan redigere denne malen, endrar han på denne måten.""";

  /// ```dart
  /// "Detaljar som skal haldast oppdaterte"
  /// ```
  String get updateFieldsLabel => """Detaljar som skal haldast oppdaterte""";

  /// ```dart
  /// "Alle detaljar"
  /// ```
  String get updateFieldsAll => """Alle detaljar""";

  /// ```dart
  /// "${_plural(count, one: '1 detalj', many: '$count detaljar')}"
  /// ```
  String updateFieldsSome(int count) =>
      """${_plural(count, one: '1 detalj', many: '$count detaljar')}""";
  UpdateFieldsTemplatesMessagesNn get updateFields =>
      UpdateFieldsTemplatesMessagesNn(this);

  /// ```dart
  /// "Oppdater mal"
  /// ```
  String get updateTemplate => """Oppdater mal""";

  /// ```dart
  /// "Vel malen der «$item» skal oppdaterast."
  /// ```
  String updatePickHint(String item) =>
      """Vel malen der «$item» skal oppdaterast.""";

  /// ```dart
  /// "${_plural(count, one: '1 detalj er ulik', many: '$count detaljar er ulike')}"
  /// ```
  String updateDiffering(int count) =>
      """${_plural(count, one: '1 detalj er ulik', many: '$count detaljar er ulike')}""";

  /// ```dart
  /// "Ingenting å endre"
  /// ```
  String get updateNothing => """Ingenting å endre""";

  /// ```dart
  /// "Oppføringa i $template er alt lik denne."
  /// ```
  String updateNothingIn(String template) =>
      """Oppføringa i $template er alt lik denne.""";

  /// ```dart
  /// "Kopier dei avkryssa detaljane i denne oppføringa, slik ho sist vart lagra, til $template."
  /// ```
  String updateSummary(String template) =>
      """Kopier dei avkryssa detaljane i denne oppføringa, slik ho sist vart lagra, til $template.""";

  /// ```dart
  /// "${_plural(count, one: 'Oppdater 1 detalj', many: 'Oppdater $count detaljar')}"
  /// ```
  String updateDetails(int count) =>
      """${_plural(count, one: 'Oppdater 1 detalj', many: 'Oppdater $count detaljar')}""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get updateEmpty => """Ingen""";

  /// ```dart
  /// "Har eit bilete"
  /// ```
  String get updateHasImage => """Har eit bilete""";

  /// ```dart
  /// "$field: $value"
  /// ```
  String updateFieldValue(String field, String value) => """$field: $value""";

  /// ```dart
  /// "Påfyllingspunkt: $value"
  /// ```
  String updateReorderPoint(String value) => """Påfyllingspunkt: $value""";

  /// ```dart
  /// "Oppdaterte $template"
  /// ```
  String updated(String template) => """Oppdaterte $template""";

  /// ```dart
  /// "Kunne ikkje oppdatere malen"
  /// ```
  String get updateFailed => """Kunne ikkje oppdatere malen""";

  /// ```dart
  /// "$list ($kind)"
  /// ```
  String listWithKind(String list, String kind) => """$list ($kind)""";

  /// ```dart
  /// "Klarte ikkje lagre dei tilknytte malane"
  /// ```
  String get attachFailed => """Klarte ikkje lagre dei tilknytte malane""";

  /// ```dart
  /// "Fyll maloppføringar frå desse standardverdiane"
  /// ```
  String get fillLabel => """Fyll maloppføringar frå desse standardverdiane""";

  /// ```dart
  /// "Når ei oppføring vert lagd til frå ein mal, startar dei tomme detaljane med verdiane ovanfor. Kvar person kan overstyre dette i dei personlege innstillingane sine."
  /// ```
  String get fillHint =>
      """Når ei oppføring vert lagd til frå ein mal, startar dei tomme detaljane med verdiane ovanfor. Kvar person kan overstyre dette i dei personlege innstillingane sine.""";

  /// ```dart
  /// "Fyll maloppføringar frå standardverdiane"
  /// ```
  String get fillPrefLabel => """Fyll maloppføringar frå standardverdiane""";

  /// ```dart
  /// "Når du legg til ei oppføring frå ein mal, vert dei tomme detaljane fylte frå standardverdiane til lista. Kvar liste kan slå dette av i standardverdiane sine."
  /// ```
  String get fillPrefHint =>
      """Når du legg til ei oppføring frå ein mal, vert dei tomme detaljane fylte frå standardverdiane til lista. Kvar liste kan slå dette av i standardverdiane sine.""";
  FillPrefNamesTemplatesMessagesNn get fillPrefNames =>
      FillPrefNamesTemplatesMessagesNn(this);

  /// ```dart
  /// "Klarte ikkje lagre innstillinga"
  /// ```
  String get fillPrefFailed => """Klarte ikkje lagre innstillinga""";

  /// ```dart
  /// "Bruk på liste"
  /// ```
  String get applyToList => """Bruk på liste""";

  /// ```dart
  /// "Bruk malen"
  /// ```
  String get applyTemplate => """Bruk malen""";

  /// ```dart
  /// "Knytt til denne lista"
  /// ```
  String get attachedTemplates => """Knytt til denne lista""";

  /// ```dart
  /// "Andre malar"
  /// ```
  String get otherTemplates => """Andre malar""";

  /// ```dart
  /// "Det finst ingen sjekklister eller lagerlister å bruke denne malen på."
  /// ```
  String get noTargets =>
      """Det finst ingen sjekklister eller lagerlister å bruke denne malen på.""";

  /// ```dart
  /// "Denne malen har ingen oppføringar."
  /// ```
  String get noItems => """Denne malen har ingen oppføringar.""";

  /// ```dart
  /// "Allereie på lista"
  /// ```
  String get alreadyOnList => """Allereie på lista""";

  /// ```dart
  /// "Kopier dei avkryssa oppføringane frå $template til $list."
  /// ```
  String reviewSummary(String template, String list) =>
      """Kopier dei avkryssa oppføringane frå $template til $list.""";

  /// ```dart
  /// "${_plural(count, one: 'Bruk 1 oppføring', many: 'Bruk $count oppføringar')}"
  /// ```
  String applyItems(int count) =>
      """${_plural(count, one: 'Bruk 1 oppføring', many: 'Bruk $count oppføringar')}""";

  /// ```dart
  /// "${_plural(count, one: 'La til 1 oppføring i $list', many: 'La til $count oppføringar i $list')}"
  /// ```
  String appliedAdded(int count, String list) =>
      """${_plural(count, one: 'La til 1 oppføring i $list', many: 'La til $count oppføringar i $list')}""";

  /// ```dart
  /// "${_plural(count, one: '1 oppføring var allereie i $list og vart henta fram att', many: '$count oppføringar var allereie i $list og vart henta fram att')}"
  /// ```
  String appliedReused(int count, String list) =>
      """${_plural(count, one: '1 oppføring var allereie i $list og vart henta fram att', many: '$count oppføringar var allereie i $list og vart henta fram att')}""";

  /// ```dart
  /// "$list: $added lagt til, $reused henta fram att"
  /// ```
  String appliedMixed(String list, int added, int reused) =>
      """$list: $added lagt til, $reused henta fram att""";

  /// ```dart
  /// "Klarte ikkje bruke malen"
  /// ```
  String get applyFailed => """Klarte ikkje bruke malen""";

  /// ```dart
  /// "Klarte ikkje laste malane"
  /// ```
  String get loadFailed => """Klarte ikkje laste malane""";

  /// ```dart
  /// "Tilbake"
  /// ```
  String get back => """Tilbake""";
}

class UpdateFieldsTemplatesMessagesNn extends UpdateFieldsTemplatesMessages {
  final TemplatesMessagesNn _parent;
  const UpdateFieldsTemplatesMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Tal"
  /// ```
  String get quantity => """Tal""";

  /// ```dart
  /// "Kategori"
  /// ```
  String get category => """Kategori""";

  /// ```dart
  /// "Skildring"
  /// ```
  String get description => """Skildring""";

  /// ```dart
  /// "Butikkar"
  /// ```
  String get stores => """Butikkar""";

  /// ```dart
  /// "Prisar"
  /// ```
  String get prices => """Prisar""";

  /// ```dart
  /// "Etikettar"
  /// ```
  String get labels => """Etikettar""";

  /// ```dart
  /// "Strekkode"
  /// ```
  String get barcode => """Strekkode""";

  /// ```dart
  /// "Bilete"
  /// ```
  String get image => """Bilete""";

  /// ```dart
  /// "Eigendefinerte felt"
  /// ```
  String get customFields => """Eigendefinerte felt""";

  /// ```dart
  /// "Gjentek"
  /// ```
  String get recurrence => """Gjentek""";

  /// ```dart
  /// "Lagerinnstillingar"
  /// ```
  String get stock => """Lagerinnstillingar""";
}

class FillPrefNamesTemplatesMessagesNn extends FillPrefNamesTemplatesMessages {
  final TemplatesMessagesNn _parent;
  const FillPrefNamesTemplatesMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Følg kvar liste"
  /// ```
  String get list => """Følg kvar liste""";

  /// ```dart
  /// "Fyll alltid"
  /// ```
  String get always => """Fyll alltid""";

  /// ```dart
  /// "Fyll aldri"
  /// ```
  String get never => """Fyll aldri""";
}

class StockMessagesNn extends StockMessages {
  final MessagesNn _parent;
  const StockMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "På lager"
  /// ```
  String get inStock => """På lager""";

  /// ```dart
  /// "Full"
  /// ```
  String get full => """Full""";

  /// ```dart
  /// "Lite"
  /// ```
  String get low => """Lite""";

  /// ```dart
  /// "Tom"
  /// ```
  String get out => """Tom""";

  /// ```dart
  /// "Lite · kjøp $amount"
  /// ```
  String lowBuy(String amount) => """Lite · kjøp $amount""";

  /// ```dart
  /// "Tom · kjøp $amount"
  /// ```
  String outBuy(String amount) => """Tom · kjøp $amount""";

  /// ```dart
  /// "Inkje mål"
  /// ```
  String get noTarget => """Inkje mål""";

  /// ```dart
  /// "Inga mengd"
  /// ```
  String get noAmount => """Inga mengd""";

  /// ```dart
  /// "Gjekk ut $date"
  /// ```
  String expiredOn(String date) => """Gjekk ut $date""";

  /// ```dart
  /// "Gjekk ut $date · kjøp $amount"
  /// ```
  String expiredOnBuy(String date, String amount) =>
      """Gjekk ut $date · kjøp $amount""";

  /// ```dart
  /// "Går ut i dag"
  /// ```
  String get expiresToday => """Går ut i dag""";

  /// ```dart
  /// "Går ut i dag · kjøp $amount"
  /// ```
  String expiresTodayBuy(String amount) => """Går ut i dag · kjøp $amount""";

  /// ```dart
  /// "Går ut i morgon"
  /// ```
  String get expiresTomorrow => """Går ut i morgon""";

  /// ```dart
  /// "Går ut i morgon · kjøp $amount"
  /// ```
  String expiresTomorrowBuy(String amount) =>
      """Går ut i morgon · kjøp $amount""";

  /// ```dart
  /// "${_plural(count, one: 'Går ut om 1 dag', many: 'Går ut om $count dagar')}"
  /// ```
  String expiresInDays(int count) =>
      """${_plural(count, one: 'Går ut om 1 dag', many: 'Går ut om $count dagar')}""";

  /// ```dart
  /// "${_plural(count, one: 'Går ut om 1 dag · kjøp $amount', many: 'Går ut om $count dagar · kjøp $amount')}"
  /// ```
  String expiresInDaysBuy(int count, String amount) =>
      """${_plural(count, one: 'Går ut om 1 dag · kjøp $amount', many: 'Går ut om $count dagar · kjøp $amount')}""";

  /// ```dart
  /// "Haldbar til $date"
  /// ```
  String goodUntil(String date) => """Haldbar til $date""";

  /// ```dart
  /// "$onHand / $target"
  /// ```
  String amount(String onHand, String target) => """$onHand / $target""";

  /// ```dart
  /// "Minsk mengda på lager"
  /// ```
  String get decrease => """Minsk mengda på lager""";

  /// ```dart
  /// "Auk mengda på lager"
  /// ```
  String get increase => """Auk mengda på lager""";

  /// ```dart
  /// "Mengd på lager"
  /// ```
  String get onHandEdit => """Mengd på lager""";

  /// ```dart
  /// "Lagernivå: $level"
  /// ```
  String levelButton(String level) => """Lagernivå: $level""";

  /// ```dart
  /// "${_plural(count, one: '1 oppføring må fyllast på', many: '$count oppføringar må fyllast på')}"
  /// ```
  String needsRestockCount(int count) =>
      """${_plural(count, one: '1 oppføring må fyllast på', many: '$count oppføringar må fyllast på')}""";

  /// ```dart
  /// "Lager"
  /// ```
  String get filter => """Lager""";

  /// ```dart
  /// "Alle oppføringar"
  /// ```
  String get filterAll => """Alle oppføringar""";

  /// ```dart
  /// "Må fyllast på"
  /// ```
  String get filterNeedsRestock => """Må fyllast på""";

  /// ```dart
  /// "På lager"
  /// ```
  String get filterInStock => """På lager""";

  /// ```dart
  /// "Klarte ikkje lagre lagerendringa. Lagerlista viser no det tenaren har."
  /// ```
  String get writeRefused =>
      """Klarte ikkje lagre lagerendringa. Lagerlista viser no det tenaren har.""";
  SettingsStockMessagesNn get settings => SettingsStockMessagesNn(this);
  CardStockMessagesNn get card => CardStockMessagesNn(this);
  ExpiryStockMessagesNn get expiry => ExpiryStockMessagesNn(this);
  ComposeStockMessagesNn get compose => ComposeStockMessagesNn(this);

  /// ```dart
  /// "Denne lagerlista har inga sjekkliste for påfylling, så desse oppføringane blir berre merkte her. Vel ei i innstillingane for lagerlista."
  /// ```
  String get noRestockChecklist =>
      """Denne lagerlista har inga sjekkliste for påfylling, så desse oppføringane blir berre merkte her. Vel ei i innstillingane for lagerlista.""";

  /// ```dart
  /// "Forny utløp → $date"
  /// ```
  String renewChip(String date) => """Forny utløp → $date""";

  /// ```dart
  /// "Forny utløp"
  /// ```
  String get renewAction => """Forny utløp""";

  /// ```dart
  /// "Dagleg lageroversikt"
  /// ```
  String get summaryPref => """Dagleg lageroversikt""";

  /// ```dart
  /// "Ein gong om dagen, kva som nyleg har blitt lite av eller snart går ut i lagerlistene i dette huset."
  /// ```
  String get summaryPrefHint =>
      """Ein gong om dagen, kva som nyleg har blitt lite av eller snart går ut i lagerlistene i dette huset.""";

  /// ```dart
  /// "Klarte ikkje lagre innstillinga for lageroversikta."
  /// ```
  String get summaryPrefFailed =>
      """Klarte ikkje lagre innstillinga for lageroversikta.""";
  LinksStockMessagesNn get links => LinksStockMessagesNn(this);
  RestockStockMessagesNn get restock => RestockStockMessagesNn(this);
}

class SettingsStockMessagesNn extends SettingsStockMessages {
  final StockMessagesNn _parent;
  const SettingsStockMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Innstillingar for lagerlista"
  /// ```
  String get action => """Innstillingar for lagerlista""";

  /// ```dart
  /// "Varsel om utløp og påfyllingslista"
  /// ```
  String get summary => """Varsel om utløp og påfyllingslista""";

  /// ```dart
  /// "Innstillingar for lagerlista"
  /// ```
  String get title => """Innstillingar for lagerlista""";

  /// ```dart
  /// "Namn"
  /// ```
  String get name => """Namn""";

  /// ```dart
  /// "Ikon, farge og deling fungerer som på sjekklister."
  /// ```
  String get nameHint =>
      """Ikon, farge og deling fungerer som på sjekklister.""";

  /// ```dart
  /// "Varsel om utløp"
  /// ```
  String get expiryWarning => """Varsel om utløp""";

  /// ```dart
  /// "Varsle $days dagar før utløp"
  /// ```
  String warnBefore(String days) => """Varsle $days dagar før utløp""";

  /// ```dart
  /// "Dagar før utløp"
  /// ```
  String get daysBefore => """Dagar før utløp""";

  /// ```dart
  /// "Set 0 for å varsle på sjølve utløpsdatoen."
  /// ```
  String get warnHint => """Set 0 for å varsle på sjølve utløpsdatoen.""";

  /// ```dart
  /// "Sjekkliste for påfylling"
  /// ```
  String get restockChecklist => """Sjekkliste for påfylling""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get restockNone => """Ingen""";

  /// ```dart
  /// "Oppføringar som blir lite av eller snart går ut, blir lagde til på denne sjekklista."
  /// ```
  String get restockSetHint =>
      """Oppføringar som blir lite av eller snart går ut, blir lagde til på denne sjekklista.""";

  /// ```dart
  /// "Utan ho blir oppføringar med lite att eller som snart går ut, berre merkte her."
  /// ```
  String get restockUnsetHint =>
      """Utan ho blir oppføringar med lite att eller som snart går ut, berre merkte her.""";

  /// ```dart
  /// "Varsel"
  /// ```
  String get notifications => """Varsel""";

  /// ```dart
  /// "Dagleg lageroversikt"
  /// ```
  String get stockSummary => """Dagleg lageroversikt""";

  /// ```dart
  /// "Ein gong om dagen, fortel medlemene kva som nyleg har blitt lite av eller snart går ut her. Kvart medlem kan òg slå det av i sine eigne innstillingar."
  /// ```
  String get stockSummaryHint =>
      """Ein gong om dagen, fortel medlemene kva som nyleg har blitt lite av eller snart går ut her. Kvart medlem kan òg slå det av i sine eigne innstillingar.""";

  /// ```dart
  /// "Avbryt"
  /// ```
  String get cancel => """Avbryt""";

  /// ```dart
  /// "Lagre"
  /// ```
  String get save => """Lagre""";
}

class CardStockMessagesNn extends CardStockMessages {
  final StockMessagesNn _parent;
  const CardStockMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Lager"
  /// ```
  String get title => """Lager""";

  /// ```dart
  /// "Lagermodus"
  /// ```
  String get mode => """Lagermodus""";

  /// ```dart
  /// "Tal"
  /// ```
  String get count => """Tal""";

  /// ```dart
  /// "Nivå"
  /// ```
  String get level => """Nivå""";

  /// ```dart
  /// "Hald oversikt over kor mange du har, t.d. 4 av 12 egg."
  /// ```
  String get countHint =>
      """Hald oversikt over kor mange du har, t.d. 4 av 12 egg.""";

  /// ```dart
  /// "Hald oversikt som Full, Lite eller Tom, t.d. mjøl eller krydder."
  /// ```
  String get levelHint =>
      """Hald oversikt som Full, Lite eller Tom, t.d. mjøl eller krydder.""";

  /// ```dart
  /// "På lager"
  /// ```
  String get onHand => """På lager""";

  /// ```dart
  /// "t.d. 4"
  /// ```
  String get onHandPlaceholder => """t.d. 4""";

  /// ```dart
  /// "Mål"
  /// ```
  String get target => """Mål""";

  /// ```dart
  /// "t.d. 12 egg"
  /// ```
  String get targetPlaceholder => """t.d. 12 egg""";

  /// ```dart
  /// "Påfyllingspunkt"
  /// ```
  String get reorderPoint => """Påfyllingspunkt""";

  /// ```dart
  /// "t.d. 4"
  /// ```
  String get reorderPlaceholder => """t.d. 4""";

  /// ```dart
  /// "Lagernivå"
  /// ```
  String get stockLevel => """Lagernivå""";

  /// ```dart
  /// "Påfyllingsmengd"
  /// ```
  String get restockAmount => """Påfyllingsmengd""";

  /// ```dart
  /// "t.d. 1 kg-pose"
  /// ```
  String get restockPlaceholder => """t.d. 1 kg-pose""";

  /// ```dart
  /// "Konvertert: nivå $level, påfyllingsmengd "$amount"."
  /// ```
  String convertedLevelAmount(String level, String amount) =>
      """Konvertert: nivå $level, påfyllingsmengd "$amount".""";

  /// ```dart
  /// "Konvertert: nivå $level."
  /// ```
  String convertedLevel(String level) => """Konvertert: nivå $level.""";

  /// ```dart
  /// "Konvertert: på lager "$onHand", mål "$target"."
  /// ```
  String convertedCount(String onHand, String target) =>
      """Konvertert: på lager "$onHand", mål "$target".""";

  /// ```dart
  /// "Konvertert: mål "$target". Skriv inn mengda på lager."
  /// ```
  String convertedTargetOnly(String target) =>
      """Konvertert: mål "$target". Skriv inn mengda på lager.""";

  /// ```dart
  /// "Konvertert til tal. Skriv inn mengda på lager og eit mål."
  /// ```
  String get convertedBlank =>
      """Konvertert til tal. Skriv inn mengda på lager og eit mål.""";

  /// ```dart
  /// "Gått ut: kjøp $amount."
  /// ```
  String statusExpiredBuy(String amount) => """Gått ut: kjøp $amount.""";

  /// ```dart
  /// "Gått ut."
  /// ```
  String get statusExpired => """Gått ut.""";

  /// ```dart
  /// "Går snart ut: kjøp $amount."
  /// ```
  String statusExpiringBuy(String amount) => """Går snart ut: kjøp $amount.""";

  /// ```dart
  /// "Går snart ut."
  /// ```
  String get statusExpiring => """Går snart ut.""";

  /// ```dart
  /// "Lite: kjøp $amount."
  /// ```
  String statusLowBuy(String amount) => """Lite: kjøp $amount.""";

  /// ```dart
  /// "Lite."
  /// ```
  String get statusLow => """Lite.""";

  /// ```dart
  /// "Tom: kjøp $amount."
  /// ```
  String statusOutBuy(String amount) => """Tom: kjøp $amount.""";

  /// ```dart
  /// "Tom."
  /// ```
  String get statusOut => """Tom.""";

  /// ```dart
  /// "Inkje mål: set kor mykje du vil ha, så Pantry veit når det blir lite."
  /// ```
  String get noTargetHint =>
      """Inkje mål: set kor mykje du vil ha, så Pantry veit når det blir lite.""";

  /// ```dart
  /// "Inga mengd: skriv inn kor mykje du har, så Pantry veit når det blir lite."
  /// ```
  String get noAmountHint =>
      """Inga mengd: skriv inn kor mykje du har, så Pantry veit når det blir lite.""";

  /// ```dart
  /// "På lager."
  /// ```
  String get statusInStock => """På lager.""";

  /// ```dart
  /// "Utan vald lagermodus blir standarden til lagerlista brukt."
  /// ```
  String get templateDefaultMode =>
      """Utan vald lagermodus blir standarden til lagerlista brukt.""";

  /// ```dart
  /// "Når han blir lagd i ei lagerliste, startar han full med $amount på lager."
  /// ```
  String templateStartsCount(String amount) =>
      """Når han blir lagd i ei lagerliste, startar han full med $amount på lager.""";

  /// ```dart
  /// "Når han blir lagd i ei lagerliste, startar han som Full og blir fylt på med $amount."
  /// ```
  String templateStartsLevelAmount(String amount) =>
      """Når han blir lagd i ei lagerliste, startar han som Full og blir fylt på med $amount.""";

  /// ```dart
  /// "Når han blir lagd i ei lagerliste, startar han som Full."
  /// ```
  String get templateStartsLevel =>
      """Når han blir lagd i ei lagerliste, startar han som Full.""";

  /// ```dart
  /// "Når han blir lagd i ei lagerliste utan mål, blir han ikkje talt."
  /// ```
  String get templateUncounted =>
      """Når han blir lagd i ei lagerliste utan mål, blir han ikkje talt.""";
}

class ExpiryStockMessagesNn extends ExpiryStockMessages {
  final StockMessagesNn _parent;
  const ExpiryStockMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Utløp"
  /// ```
  String get title => """Utløp""";

  /// ```dart
  /// "Korleis oppføringa går ut"
  /// ```
  String get mode => """Korleis oppføringa går ut""";

  /// ```dart
  /// "Ingen"
  /// ```
  String get none => """Ingen""";

  /// ```dart
  /// "Dato"
  /// ```
  String get date => """Dato""";

  /// ```dart
  /// "Held seg N dagar"
  /// ```
  String get keeps => """Held seg N dagar""";

  /// ```dart
  /// "Utløpsdato"
  /// ```
  String get expiryDate => """Utløpsdato""";

  /// ```dart
  /// "Dagar han held seg"
  /// ```
  String get daysItKeeps => """Dagar han held seg""";

  /// ```dart
  /// "Gjekk ut $date."
  /// ```
  String expiredSummary(String date) => """Gjekk ut $date.""";

  /// ```dart
  /// "Haldbar til $date."
  /// ```
  String goodUntilSummary(String date) => """Haldbar til $date.""";

  /// ```dart
  /// "${_plural(count, one: 'Kvar påfylling fornyar han til 1 dag frå den dagen.', many: 'Kvar påfylling fornyar han til $count dagar frå den dagen.')}"
  /// ```
  String renews(int count) =>
      """${_plural(count, one: 'Kvar påfylling fornyar han til 1 dag frå den dagen.', many: 'Kvar påfylling fornyar han til $count dagar frå den dagen.')}""";

  /// ```dart
  /// "${_plural(count, one: 'Når han blir lagd i ei lagerliste, går han ut 1 dag seinare.', many: 'Når han blir lagd i ei lagerliste, går han ut $count dagar seinare.')}"
  /// ```
  String templateExpires(int count) =>
      """${_plural(count, one: 'Når han blir lagd i ei lagerliste, går han ut 1 dag seinare.', many: 'Når han blir lagd i ei lagerliste, går han ut $count dagar seinare.')}""";

  /// ```dart
  /// "Utløp"
  /// ```
  String get chip => """Utløp""";

  /// ```dart
  /// "Går ut $date"
  /// ```
  String chipExpires(String date) => """Går ut $date""";

  /// ```dart
  /// "Gjekk ut $date"
  /// ```
  String chipExpired(String date) => """Gjekk ut $date""";

  /// ```dart
  /// "${_plural(count, one: 'Held seg 1 dag', many: 'Held seg $count dagar')}"
  /// ```
  String chipKeeps(int count) =>
      """${_plural(count, one: 'Held seg 1 dag', many: 'Held seg $count dagar')}""";
}

class ComposeStockMessagesNn extends ComposeStockMessages {
  final StockMessagesNn _parent;
  const ComposeStockMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Lager"
  /// ```
  String get chip => """Lager""";

  /// ```dart
  /// "Tal"
  /// ```
  String get count => """Tal""";

  /// ```dart
  /// "Nivå"
  /// ```
  String get level => """Nivå""";

  /// ```dart
  /// "Nivå · $amount"
  /// ```
  String levelAmount(String amount) => """Nivå · $amount""";

  /// ```dart
  /// "Mål: $target"
  /// ```
  String targetValue(String target) => """Mål: $target""";

  /// ```dart
  /// "Full når tom"
  /// ```
  String get fullWhenEmpty => """Full når tom""";
}

class LinksStockMessagesNn extends LinksStockMessages {
  final StockMessagesNn _parent;
  const LinksStockMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Handleliste"
  /// ```
  String get caption => """Handleliste""";

  /// ```dart
  /// "Kopla til $row på $list"
  /// ```
  String tooltipLinked(String row, String list) =>
      """Kopla til $row på $list""";

  /// ```dart
  /// "${_plural(count, one: 'Ikkje kopla: 1 treff, vel eitt', many: 'Ikkje kopla: $count treff, vel eitt')}"
  /// ```
  String tooltipNeedsPick(int count) =>
      """${_plural(count, one: 'Ikkje kopla: 1 treff, vel eitt', many: 'Ikkje kopla: $count treff, vel eitt')}""";

  /// ```dart
  /// "Ikkje kopla enno: blir lagd til på handlelista når det blir lite"
  /// ```
  String get tooltipAutoOn =>
      """Ikkje kopla enno: blir lagd til på handlelista når det blir lite""";

  /// ```dart
  /// "Ikkje kopla: blir aldri lagd til på ei handleliste"
  /// ```
  String get tooltipAutoOff =>
      """Ikkje kopla: blir aldri lagd til på ei handleliste""";

  /// ```dart
  /// "$row på $list · $state"
  /// ```
  String rowOnList(String row, String list, String state) =>
      """$row på $list · $state""";

  /// ```dart
  /// "open"
  /// ```
  String get stateOpen => """open""";

  /// ```dart
  /// "kryssa av"
  /// ```
  String get stateChecked => """kryssa av""";

  /// ```dart
  /// "arkivert"
  /// ```
  String get stateArchived => """arkivert""";

  /// ```dart
  /// "i papirkorga"
  /// ```
  String get stateTrashed => """i papirkorga""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String stateQuantity(String quantity) => """× $quantity""";

  /// ```dart
  /// "Kople frå"
  /// ```
  String get unlink => """Kople frå""";

  /// ```dart
  /// "Kva for ein er det?"
  /// ```
  String get whichOne => """Kva for ein er det?""";

  /// ```dart
  /// "$row, $list, $state"
  /// ```
  String candidate(String row, String list, String state) =>
      """$row, $list, $state""";

  /// ```dart
  /// "Legg til på handlelista når det blir lite"
  /// ```
  String get autoLink => """Legg til på handlelista når det blir lite""";

  /// ```dart
  /// "Kople for hand"
  /// ```
  String get linkByHand => """Kople for hand""";

  /// ```dart
  /// "${_plural(count, one: 'Ikkje kopla · 1 treff, vel eitt', many: 'Ikkje kopla · $count treff, vel eitt')}"
  /// ```
  String chipNeedsPick(int count) =>
      """${_plural(count, one: 'Ikkje kopla · 1 treff, vel eitt', many: 'Ikkje kopla · $count treff, vel eitt')}""";

  /// ```dart
  /// "Blir ikkje lagd til på ei handleliste"
  /// ```
  String get chipNotAdded => """Blir ikkje lagd til på ei handleliste""";

  /// ```dart
  /// "Kopla til $row på $list · $state"
  /// ```
  String cardLinked(String row, String list, String state) =>
      """Kopla til $row på $list · $state""";

  /// ```dart
  /// "Kople til ei anna oppføring …"
  /// ```
  String get linkDifferent => """Kople til ei anna oppføring …""";

  /// ```dart
  /// "Når det blir lite av ho eller ho snart går ut, kjem denne oppføringa tilbake på den lista."
  /// ```
  String get linkedHint =>
      """Når det blir lite av ho eller ho snart går ut, kjem denne oppføringa tilbake på den lista.""";

  /// ```dart
  /// "${_plural(count, one: '1 oppføring passar', many: '$count oppføringar passar')}"
  /// ```
  String matches(int count) =>
      """${_plural(count, one: '1 oppføring passar', many: '$count oppføringar passar')}""";

  /// ```dart
  /// "$matches på sjekklista for påfylling. Kva for ei er det?"
  /// ```
  String matchesQuestion(String matches) =>
      """$matches på sjekklista for påfylling. Kva for ei er det?""";

  /// ```dart
  /// "Kople"
  /// ```
  String get link => """Kople""";

  /// ```dart
  /// "Finn eller legg til «$item» på $list når det trengst."
  /// ```
  String autoHintOn(String item, String list) =>
      """Finn eller legg til «$item» på $list når det trengst.""";

  /// ```dart
  /// "Vel ei sjekkliste for påfylling i innstillingane for lagerlista for å finne eller leggje til denne oppføringa der."
  /// ```
  String get autoHintNoChecklist =>
      """Vel ei sjekkliste for påfylling i innstillingane for lagerlista for å finne eller leggje til denne oppføringa der.""";

  /// ```dart
  /// "Denne oppføringa blir berre merkt her når det blir lite av ho."
  /// ```
  String get autoHintOff =>
      """Denne oppføringa blir berre merkt her når det blir lite av ho.""";

  /// ```dart
  /// "Kople til ei oppføring …"
  /// ```
  String get linkToItem => """Kople til ei oppføring …""";

  /// ```dart
  /// "Legg til i ei handleliste …"
  /// ```
  String get addToList => """Legg til i ei handleliste …""";

  /// ```dart
  /// "Kva liste skal ho i?"
  /// ```
  String get addToListTitle => """Kva liste skal ho i?""";

  /// ```dart
  /// "Kunne ikkje leggje til i lista"
  /// ```
  String get addToListFailed => """Kunne ikkje leggje til i lista""";

  /// ```dart
  /// "Kople til ei oppføring på ei sjekkliste"
  /// ```
  String get pickerTitle => """Kople til ei oppføring på ei sjekkliste""";

  /// ```dart
  /// "Oppføring på sjekkliste"
  /// ```
  String get pickerField => """Oppføring på sjekkliste""";

  /// ```dart
  /// "Søk i oppføringar på sjekklister …"
  /// ```
  String get pickerSearch => """Søk i oppføringar på sjekklister …""";

  /// ```dart
  /// "Søkjer …"
  /// ```
  String get pickerSearching => """Søkjer …""";

  /// ```dart
  /// "Fann ingen oppføringar"
  /// ```
  String get pickerEmpty => """Fann ingen oppføringar""";

  /// ```dart
  /// "$row — $list"
  /// ```
  String pickerRow(String row, String list) => """$row — $list""";

  /// ```dart
  /// "arkivert"
  /// ```
  String get pickerArchived => """arkivert""";

  /// ```dart
  /// "Klarte ikkje laste oppføringar. Sjekk tilkoplinga og prøv igjen."
  /// ```
  String get pickerFailed =>
      """Klarte ikkje laste oppføringar. Sjekk tilkoplinga og prøv igjen.""";

  /// ```dart
  /// "Avbryt"
  /// ```
  String get cancel => """Avbryt""";
}

class RestockStockMessagesNn extends RestockStockMessages {
  final StockMessagesNn _parent;
  const RestockStockMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "La til $what på $list"
  /// ```
  String added(String what, String list) => """La til $what på $list""";

  /// ```dart
  /// "Tilbake på $list: $row × $quantity"
  /// ```
  String revivedQuantity(String list, String row, String quantity) =>
      """Tilbake på $list: $row × $quantity""";

  /// ```dart
  /// "Tilbake på $list: $row"
  /// ```
  String revived(String list, String row) => """Tilbake på $list: $row""";

  /// ```dart
  /// "$list: $row no × $quantity"
  /// ```
  String changed(String list, String row, String quantity) =>
      """$list: $row no × $quantity""";

  /// ```dart
  /// "$row på $list er festa på × $quantity"
  /// ```
  String pinnedAt(String row, String list, String quantity) =>
      """$row på $list er festa på × $quantity""";

  /// ```dart
  /// "$row på $list er festa"
  /// ```
  String pinned(String row, String list) => """$row på $list er festa""";

  /// ```dart
  /// "Ikkje lenger nødvendig: $row på $list"
  /// ```
  String recovered(String row, String list) =>
      """Ikkje lenger nødvendig: $row på $list""";

  /// ```dart
  /// "Kopla $item til $row på $list"
  /// ```
  String linked(String item, String row, String list) =>
      """Kopla $item til $row på $list""";

  /// ```dart
  /// "Kopla $item frå $row på $list. Det blir ikkje lagt til på ei handleliste."
  /// ```
  String unlinked(String item, String row, String list) =>
      """Kopla $item frå $row på $list. Det blir ikkje lagt til på ei handleliste.""";

  /// ```dart
  /// "${_plural(count, one: '$item passar med 1 oppføring på $list. Vel ei å kople til.', many: '$item passar med $count oppføringar på $list. Vel ei å kople til.')}"
  /// ```
  String severalMatches(String item, int count, String list) =>
      """${_plural(count, one: '$item passar med 1 oppføring på $list. Vel ei å kople til.', many: '$item passar med $count oppføringar på $list. Vel ei å kople til.')}""";

  /// ```dart
  /// "Fylte på $parts"
  /// ```
  String restocked(String parts) => """Fylte på $parts""";

  /// ```dart
  /// "Bytte ut $parts"
  /// ```
  String replaced(String parts) => """Bytte ut $parts""";

  /// ```dart
  /// "Fylte på $restock, bytte ut $replace"
  /// ```
  String restockedReplaced(String restock, String replace) =>
      """Fylte på $restock, bytte ut $replace""";

  /// ```dart
  /// "Angra: fylte på $parts"
  /// ```
  String undidRestocked(String parts) => """Angra: fylte på $parts""";

  /// ```dart
  /// "Angra: bytte ut $parts"
  /// ```
  String undidReplaced(String parts) => """Angra: bytte ut $parts""";

  /// ```dart
  /// "Angra: fylte på $restock, bytte ut $replace"
  /// ```
  String undidRestockedReplaced(String restock, String replace) =>
      """Angra: fylte på $restock, bytte ut $replace""";

  /// ```dart
  /// "$item ($inventory) +$amount"
  /// ```
  String partAdded(String item, String inventory, String amount) =>
      """$item ($inventory) +$amount""";

  /// ```dart
  /// "$item ($inventory) til Full"
  /// ```
  String partFull(String item, String inventory) =>
      """$item ($inventory) til Full""";

  /// ```dart
  /// "$item ($inventory) ×$amount"
  /// ```
  String partReplaced(String item, String inventory, String amount) =>
      """$item ($inventory) ×$amount""";

  /// ```dart
  /// "$item ($inventory), Full"
  /// ```
  String partReplacedFull(String item, String inventory) =>
      """$item ($inventory), Full""";

  /// ```dart
  /// "$restock · fjern krysset for å angre"
  /// ```
  String uncheckToUndo(String restock) =>
      """$restock · fjern krysset for å angre""";

  /// ```dart
  /// "$item ($inventory)"
  /// ```
  String source(String item, String inventory) => """$item ($inventory)""";

  /// ```dart
  /// "Fyller på $items"
  /// ```
  String restocks(String items) => """Fyller på $items""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String pinnedChip(String quantity) => """× $quantity""";

  /// ```dart
  /// "Festa"
  /// ```
  String get pinnedChipBare => """Festa""";

  /// ```dart
  /// "Festa, så lageret lèt det vere. Trykk for å løysa."
  /// ```
  String get pinnedChipTooltip =>
      """Festa, så lageret lèt det vere. Trykk for å løysa.""";

  /// ```dart
  /// "Ikkje lenger nødvendig"
  /// ```
  String get noLongerNeeded => """Ikkje lenger nødvendig""";
}

class NotesWallMessagesNn extends NotesWallMessages {
  final MessagesNn _parent;
  const NotesWallMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Ingen notat enno"
  /// ```
  String get noNotes => """Ingen notat enno""";

  /// ```dart
  /// "Klarte ikkje laste notat"
  /// ```
  String get failedToLoad => """Klarte ikkje laste notat""";

  /// ```dart
  /// "Klarte ikkje lagre notat."
  /// ```
  String get saveFailed => """Klarte ikkje lagre notat.""";

  /// ```dart
  /// "Klarte ikkje slette notatet."
  /// ```
  String get deleteFailed => """Klarte ikkje slette notatet.""";

  /// ```dart
  /// "Slett dette notatet?"
  /// ```
  String get deleteConfirm => """Slett dette notatet?""";

  /// ```dart
  /// "Slett ${_plural(count, one: 'dette notatet', many: '$count notat')}?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """Slett ${_plural(count, one: 'dette notatet', many: '$count notat')}?""";

  /// ```dart
  /// "${_plural(count, one: 'Notat sletta', many: '$count notat sletta')}"
  /// ```
  String noteRemoved(int count) =>
      """${_plural(count, one: 'Notat sletta', many: '$count notat sletta')}""";

  /// ```dart
  /// "Vel notat"
  /// ```
  String get selectNotes => """Vel notat""";

  /// ```dart
  /// "${_plural(count, one: '1 vald', many: '$count vald')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 vald', many: '$count vald')}""";

  /// ```dart
  /// "Vis papirkorga"
  /// ```
  String get viewTrash => """Vis papirkorga""";

  /// ```dart
  /// "Notatinnstillingar"
  /// ```
  String get noteSettings => """Notatinnstillingar""";

  /// ```dart
  /// "Gå ut av papirkorga"
  /// ```
  String get exitTrash => """Gå ut av papirkorga""";

  /// ```dart
  /// "Papirkorg"
  /// ```
  String get trashTitle => """Papirkorg""";

  /// ```dart
  /// "Papirkorga er tom."
  /// ```
  String get trashEmpty => """Papirkorga er tom.""";

  /// ```dart
  /// "Tøm papirkorga"
  /// ```
  String get emptyTrash => """Tøm papirkorga""";

  /// ```dart
  /// "Tøm papirkorga?"
  /// ```
  String get emptyTrashConfirm => """Tøm papirkorga?""";

  /// ```dart
  /// "Alle notata i papirkorga vil bli sletta permanent. Dette kan ikkje angrast."
  /// ```
  String get emptyTrashConfirmBody =>
      """Alle notata i papirkorga vil bli sletta permanent. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Klarte ikkje tømme papirkorga."
  /// ```
  String get emptyTrashFailed => """Klarte ikkje tømme papirkorga.""";

  /// ```dart
  /// "Klarte ikkje laste papirkorga."
  /// ```
  String get failedToLoadTrash => """Klarte ikkje laste papirkorga.""";

  /// ```dart
  /// "Gjenopprett"
  /// ```
  String get restore => """Gjenopprett""";

  /// ```dart
  /// "Klarte ikkje gjenopprette notat."
  /// ```
  String get restoreFailed => """Klarte ikkje gjenopprette notat.""";

  /// ```dart
  /// "Slett permanent"
  /// ```
  String get permanentlyDelete => """Slett permanent""";

  /// ```dart
  /// "Slett dette notatet permanent?"
  /// ```
  String get permanentlyDeleteConfirm => """Slett dette notatet permanent?""";

  /// ```dart
  /// "Dette kan ikkje angrast."
  /// ```
  String get permanentlyDeleteConfirmBody => """Dette kan ikkje angrast.""";

  /// ```dart
  /// "Nytt notat"
  /// ```
  String get newNote => """Nytt notat""";

  /// ```dart
  /// "Rediger notat"
  /// ```
  String get editNote => """Rediger notat""";

  /// ```dart
  /// "Ulagra endringar"
  /// ```
  String get unsavedChanges => """Ulagra endringar""";

  /// ```dart
  /// "Du har ulagra endringar. Vil du lagre dei?"
  /// ```
  String get unsavedChangesBody =>
      """Du har ulagra endringar. Vil du lagre dei?""";

  /// ```dart
  /// "Forkast"
  /// ```
  String get discard => """Forkast""";

  /// ```dart
  /// "Fortset å redigere"
  /// ```
  String get keepEditing => """Fortset å redigere""";

  /// ```dart
  /// "Fest notat"
  /// ```
  String get pinNote => """Fest notat""";

  /// ```dart
  /// "Fjern festing av notat"
  /// ```
  String get unpinNote => """Fjern festing av notat""";

  /// ```dart
  /// "Importer til liste"
  /// ```
  String get importToList => """Importer til liste""";

  /// ```dart
  /// "Ingen lister tilgjengelege å importere til."
  /// ```
  String get importNoLists => """Ingen lister tilgjengelege å importere til.""";

  /// ```dart
  /// "Synkronisert med ${path}"
  /// ```
  String syncedToFile(String path) => """Synkronisert med ${path}""";

  /// ```dart
  /// "Den synkroniserte fila manglar"
  /// ```
  String get syncedFileMissing => """Den synkroniserte fila manglar""";

  /// ```dart
  /// "Synkronisert ${when}"
  /// ```
  String syncedAt(String when) => """Synkronisert ${when}""";

  /// ```dart
  /// "Synkroniser med ei fil"
  /// ```
  String get startFileSync => """Synkroniser med ei fil""";

  /// ```dart
  /// "Stopp synkronisering med fila"
  /// ```
  String get stopFileSync => """Stopp synkronisering med fila""";

  /// ```dart
  /// "Importer frå Nextcloud"
  /// ```
  String get importFromNextcloud => """Importer frå Nextcloud""";

  /// ```dart
  /// "Synkroniserer med ${path}"
  /// ```
  String syncingWith(String path) => """Synkroniserer med ${path}""";

  /// ```dart
  /// "Slutta å synkronisere med fila"
  /// ```
  String get fileSyncStopped => """Slutta å synkronisere med fila""";

  /// ```dart
  /// "Importerte ${title}"
  /// ```
  String importedNote(String title) => """Importerte ${title}""";

  /// ```dart
  /// "Kunne ikkje starte synkronisering med ei fil."
  /// ```
  String get startFileSyncFailed =>
      """Kunne ikkje starte synkronisering med ei fil.""";

  /// ```dart
  /// "Kunne ikkje stoppe synkroniseringa med fila."
  /// ```
  String get stopFileSyncFailed =>
      """Kunne ikkje stoppe synkroniseringa med fila.""";

  /// ```dart
  /// "Kunne ikkje importere fila."
  /// ```
  String get importFromFileFailed => """Kunne ikkje importere fila.""";

  /// ```dart
  /// "Stoppe synkroniseringa med fila?"
  /// ```
  String get stopFileSyncConfirm => """Stoppe synkroniseringa med fila?""";

  /// ```dart
  /// "Notatet og fila beheld det dei har no, men endringar i den eine kjem ikkje lenger fram til den andre."
  /// ```
  String get stopFileSyncConfirmBody =>
      """Notatet og fila beheld det dei har no, men endringar i den eine kjem ikkje lenger fram til den andre.""";
  FilePickerNotesWallMessagesNn get filePicker =>
      FilePickerNotesWallMessagesNn(this);

  /// ```dart
  /// "Tittel"
  /// ```
  String get title => """Tittel""";

  /// ```dart
  /// "Innhald"
  /// ```
  String get content => """Innhald""";

  /// ```dart
  /// "Farge"
  /// ```
  String get color => """Farge""";
  SortNotesWallMessagesNn get sort => SortNotesWallMessagesNn(this);
}

class FilePickerNotesWallMessagesNn extends FilePickerNotesWallMessages {
  final NotesWallMessagesNn _parent;
  const FilePickerNotesWallMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Vel ei mappe"
  /// ```
  String get chooseFolder => """Vel ei mappe""";

  /// ```dart
  /// "Vel ei fil"
  /// ```
  String get chooseFile => """Vel ei fil""";

  /// ```dart
  /// "Vel denne mappa"
  /// ```
  String get chooseThisFolder => """Vel denne mappa""";

  /// ```dart
  /// "Filer"
  /// ```
  String get root => """Filer""";

  /// ```dart
  /// "Denne mappa er tom."
  /// ```
  String get emptyFolder => """Denne mappa er tom.""";

  /// ```dart
  /// "Ingen tekstfiler i denne mappa."
  /// ```
  String get noTextFiles => """Ingen tekstfiler i denne mappa.""";

  /// ```dart
  /// "Kunne ikkje opne denne mappa."
  /// ```
  String get failedToLoad => """Kunne ikkje opne denne mappa.""";

  /// ```dart
  /// "Du kan ikkje leggje til filer i denne mappa."
  /// ```
  String get folderReadOnly =>
      """Du kan ikkje leggje til filer i denne mappa.""";

  /// ```dart
  /// "Vel eit bilete"
  /// ```
  String get chooseImage => """Vel eit bilete""";

  /// ```dart
  /// "Ingen bilete i denne mappa."
  /// ```
  String get noImages => """Ingen bilete i denne mappa.""";

  /// ```dart
  /// "Lenk til fila"
  /// ```
  String get linkFile => """Lenk til fila""";

  /// ```dart
  /// "Viser fila frå Nextcloud-en din. Lenkja verkar framleis om du endrar namn på fila eller flyttar ho."
  /// ```
  String get linkFileHint =>
      """Viser fila frå Nextcloud-en din. Lenkja verkar framleis om du endrar namn på fila eller flyttar ho.""";

  /// ```dart
  /// "Importer ein kopi"
  /// ```
  String get importCopy => """Importer ein kopi""";

  /// ```dart
  /// "Lagrar ein eigen kopi i Pantry. Endringar i originalen påverkar ikkje kopien."
  /// ```
  String get importCopyHint =>
      """Lagrar ein eigen kopi i Pantry. Endringar i originalen påverkar ikkje kopien.""";
}

class SortNotesWallMessagesNn extends SortNotesWallMessages {
  final NotesWallMessagesNn _parent;
  const SortNotesWallMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Nyaste fyrst"
  /// ```
  String get newestFirst => """Nyaste fyrst""";

  /// ```dart
  /// "Eldste fyrst"
  /// ```
  String get oldestFirst => """Eldste fyrst""";

  /// ```dart
  /// "Tittel A-Z"
  /// ```
  String get titleAZ => """Tittel A-Z""";

  /// ```dart
  /// "Tittel Z-A"
  /// ```
  String get titleZA => """Tittel Z-A""";

  /// ```dart
  /// "Sjølvvald"
  /// ```
  String get custom => """Sjølvvald""";
}

class PhotoBoardMessagesNn extends PhotoBoardMessages {
  final MessagesNn _parent;
  const PhotoBoardMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Søk overalt"
  /// ```
  String get searchEverywhere => """Søk overalt""";

  /// ```dart
  /// "Ingen bilete enno."
  /// ```
  String get noPhotos => """Ingen bilete enno.""";

  /// ```dart
  /// "Klarte ikkje laste bilete."
  /// ```
  String get failedToLoad => """Klarte ikkje laste bilete.""";

  /// ```dart
  /// "Klarte ikkje laste opp bilete."
  /// ```
  String get uploadFailed => """Klarte ikkje laste opp bilete.""";

  /// ```dart
  /// "${_plural(count, one: 'Inga tilkopling — biletet blir lasta opp når du er tilkopla att.', many: 'Inga tilkopling — $count bilete blir lasta opp når du er tilkopla att.')}"
  /// ```
  String queuedOffline(int count) =>
      """${_plural(count, one: 'Inga tilkopling — biletet blir lasta opp når du er tilkopla att.', many: 'Inga tilkopling — $count bilete blir lasta opp når du er tilkopla att.')}""";

  /// ```dart
  /// "Kunne ikkje leggje til fila."
  /// ```
  String get attachFromFilesFailed => """Kunne ikkje leggje til fila.""";

  /// ```dart
  /// "Ventar på tilkopling"
  /// ```
  String get waitingForConnection => """Ventar på tilkopling""";

  /// ```dart
  /// "Klarte ikkje slette bilete"
  /// ```
  String get deleteFailed => """Klarte ikkje slette bilete""";

  /// ```dart
  /// "Slett dette biletet?"
  /// ```
  String get deleteConfirm => """Slett dette biletet?""";

  /// ```dart
  /// "Slett ${_plural(count, one: 'dette bilete', many: '$count bilete')}?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """Slett ${_plural(count, one: 'dette bilete', many: '$count bilete')}?""";

  /// ```dart
  /// "${_plural(count, one: 'Bilete sletta', many: '$count bilete sletta')}"
  /// ```
  String photoRemoved(int count) =>
      """${_plural(count, one: 'Bilete sletta', many: '$count bilete sletta')}""";

  /// ```dart
  /// "Vel bilete"
  /// ```
  String get selectPhotos => """Vel bilete""";

  /// ```dart
  /// "${_plural(count, one: '1 vald', many: '$count vald')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 vald', many: '$count vald')}""";

  /// ```dart
  /// "Vis papirkorga"
  /// ```
  String get viewTrash => """Vis papirkorga""";

  /// ```dart
  /// "Biletinnstillingar"
  /// ```
  String get photoSettings => """Biletinnstillingar""";

  /// ```dart
  /// "Gå ut av papirkorga"
  /// ```
  String get exitTrash => """Gå ut av papirkorga""";

  /// ```dart
  /// "Papirkorg"
  /// ```
  String get trashTitle => """Papirkorg""";

  /// ```dart
  /// "Papirkorga er tom."
  /// ```
  String get trashEmpty => """Papirkorga er tom.""";

  /// ```dart
  /// "Tøm papirkorga"
  /// ```
  String get emptyTrash => """Tøm papirkorga""";

  /// ```dart
  /// "Tøm papirkorga?"
  /// ```
  String get emptyTrashConfirm => """Tøm papirkorga?""";

  /// ```dart
  /// "Alle bielta i papirkorga vil bli sletta permanent. Dette kan ikkje angrast."
  /// ```
  String get emptyTrashConfirmBody =>
      """Alle bielta i papirkorga vil bli sletta permanent. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Klarte ikkje tømme papirkorga."
  /// ```
  String get emptyTrashFailed => """Klarte ikkje tømme papirkorga.""";

  /// ```dart
  /// "Klarte ikkje laste papirkorga."
  /// ```
  String get failedToLoadTrash => """Klarte ikkje laste papirkorga.""";

  /// ```dart
  /// "Gjenopprett"
  /// ```
  String get restore => """Gjenopprett""";

  /// ```dart
  /// "Kunne ikkje gjenopprette bilete."
  /// ```
  String get restoreFailed => """Kunne ikkje gjenopprette bilete.""";

  /// ```dart
  /// "Slett permanent"
  /// ```
  String get permanentlyDelete => """Slett permanent""";

  /// ```dart
  /// "Slett dette biletet permanent?"
  /// ```
  String get permanentlyDeleteConfirm => """Slett dette biletet permanent?""";

  /// ```dart
  /// "Dette kan ikkje angrast."
  /// ```
  String get permanentlyDeleteConfirmBody => """Dette kan ikkje angrast.""";

  /// ```dart
  /// "Slett mappe"
  /// ```
  String get deleteFolder => """Slett mappe""";

  /// ```dart
  /// "Slett denne mappa?"
  /// ```
  String get deleteFolderConfirm => """Slett denne mappa?""";

  /// ```dart
  /// "Flytt bilete til rotmappa."
  /// ```
  String get deleteFolderKeepPhotos => """Flytt bilete til rotmappa.""";

  /// ```dart
  /// "Slett mappa og bilete"
  /// ```
  String get deleteFolderDeleteAll => """Slett mappa og bilete""";

  /// ```dart
  /// "Ny mappe"
  /// ```
  String get newFolder => """Ny mappe""";

  /// ```dart
  /// "Katalognavn"
  /// ```
  String get folderName => """Katalognavn""";

  /// ```dart
  /// "Gi nytt namn til mappe"
  /// ```
  String get renameFolder => """Gi nytt namn til mappe""";

  /// ```dart
  /// "Bilettekst"
  /// ```
  String get caption => """Bilettekst""";

  /// ```dart
  /// "$count"
  /// ```
  String photoCount(int count) => """$count""";
  AddMenuPhotoBoardMessagesNn get addMenu => AddMenuPhotoBoardMessagesNn(this);
  SortPhotoBoardMessagesNn get sort => SortPhotoBoardMessagesNn(this);
}

class AddMenuPhotoBoardMessagesNn extends AddMenuPhotoBoardMessages {
  final PhotoBoardMessagesNn _parent;
  const AddMenuPhotoBoardMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Frå eininga"
  /// ```
  String get fromDevice => """Frå eininga""";

  /// ```dart
  /// "Frå datamaskina"
  /// ```
  String get fromComputer => """Frå datamaskina""";

  /// ```dart
  /// "Ta bilete"
  /// ```
  String get camera => """Ta bilete""";

  /// ```dart
  /// "Frå Nextcloud-filer"
  /// ```
  String get fromFiles => """Frå Nextcloud-filer""";

  /// ```dart
  /// "Ny mappe"
  /// ```
  String get newFolder => """Ny mappe""";
}

class SortPhotoBoardMessagesNn extends SortPhotoBoardMessages {
  final PhotoBoardMessagesNn _parent;
  const SortPhotoBoardMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Mapper fyrst"
  /// ```
  String get foldersFirst => """Mapper fyrst""";

  /// ```dart
  /// "Nyaste fyrst"
  /// ```
  String get newestFirst => """Nyaste fyrst""";

  /// ```dart
  /// "Eldste fyrst"
  /// ```
  String get oldestFirst => """Eldste fyrst""";

  /// ```dart
  /// "Bilettekst A-Z"
  /// ```
  String get captionAZ => """Bilettekst A-Z""";

  /// ```dart
  /// "Bilettekst Z-a"
  /// ```
  String get captionZA => """Bilettekst Z-a""";

  /// ```dart
  /// "Sjølvvald"
  /// ```
  String get custom => """Sjølvvald""";
}

class ShoppingMessagesNn extends ShoppingMessages {
  final MessagesNn _parent;
  const ShoppingMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Start handel"
  /// ```
  String get startShopping => """Start handel""";

  /// ```dart
  /// "Hald fram handelen"
  /// ```
  String get resumeShopping => """Hald fram handelen""";

  /// ```dart
  /// "Handelshistorikk"
  /// ```
  String get shoppingHistory => """Handelshistorikk""";

  /// ```dart
  /// "Hald fram"
  /// ```
  String get resume => """Hald fram""";

  /// ```dart
  /// "Handlar på ${store}"
  /// ```
  String bannerShoppingAt(String store) => """Handlar på ${store}""";

  /// ```dart
  /// "Butikk $index/$total"
  /// ```
  String bannerStoreProgress(int index, int total) =>
      """Butikk $index/$total""";

  /// ```dart
  /// "Handlar no"
  /// ```
  String get bannerShoppingNow => """Handlar no""";

  /// ```dart
  /// "Bli med"
  /// ```
  String get join => """Bli med""";

  /// ```dart
  /// "${name} handlar"
  /// ```
  String bannerHousemateShopping(String name) => """${name} handlar""";

  /// ```dart
  /// "${name} handlar på ${store}"
  /// ```
  String bannerHousemateShoppingAt(String name, String store) =>
      """${name} handlar på ${store}""";

  /// ```dart
  /// "${_plural(count, one: '$name og 1 annan handlar', many: '$name og $count andre handlar')}"
  /// ```
  String bannerHousematesShopping(String name, int count) =>
      """${_plural(count, one: '$name og 1 annan handlar', many: '$name og $count andre handlar')}""";

  /// ```dart
  /// "Bli med på denne handelen?"
  /// ```
  String get joinConfirmTitle => """Bli med på denne handelen?""";

  /// ```dart
  /// "Handelen din blir avslutta og lagra i historikken, og så blir du med ${name}."
  /// ```
  String joinConfirmBody(String name) =>
      """Handelen din blir avslutta og lagra i historikken, og så blir du med ${name}.""";

  /// ```dart
  /// "Avslutt min og bli med"
  /// ```
  String get endMineAndJoin => """Avslutt min og bli med""";

  /// ```dart
  /// "Klarte ikkje å bli med på handelen."
  /// ```
  String get joinFailed => """Klarte ikkje å bli med på handelen.""";

  /// ```dart
  /// "Forlat handelen"
  /// ```
  String get leaveTrip => """Forlat handelen""";

  /// ```dart
  /// "Klarte ikkje å forlate handelen."
  /// ```
  String get leaveTripFailed => """Klarte ikkje å forlate handelen.""";

  /// ```dart
  /// "Start handel"
  /// ```
  String get startTitle => """Start handel""";

  /// ```dart
  /// "Lister å handle"
  /// ```
  String get listsToShop => """Lister å handle""";

  /// ```dart
  /// "Vel alle"
  /// ```
  String get selectAll => """Vel alle""";

  /// ```dart
  /// "Vel ingen"
  /// ```
  String get selectNone => """Vel ingen""";

  /// ```dart
  /// "Ingen lister å handle enno."
  /// ```
  String get noListsToShop => """Ingen lister å handle enno.""";

  /// ```dart
  /// "Handle alt på ein gong"
  /// ```
  String get shopAllStores => """Handle alt på ein gong""";

  /// ```dart
  /// "Dette slår saman alle butikkane til éi fane, så du kan handle alt på ein gong"
  /// ```
  String get shopAllStoresHint =>
      """Dette slår saman alle butikkane til éi fane, så du kan handle alt på ein gong""";

  /// ```dart
  /// "Butikkar"
  /// ```
  String get storesTitle => """Butikkar""";

  /// ```dart
  /// "Slå på eller av butikkane du skal innom, og dra for å setje rekkjefølgja."
  /// ```
  String get storesHint =>
      """Slå på eller av butikkane du skal innom, og dra for å setje rekkjefølgja.""";

  /// ```dart
  /// "Slå på eller av butikkane du handlar for."
  /// ```
  String get storesHintAll => """Slå på eller av butikkane du handlar for.""";

  /// ```dart
  /// "Alle varer"
  /// ```
  String get allItems => """Alle varer""";

  /// ```dart
  /// "Ingen av dei valde listene har varer knytte til ein butikk."
  /// ```
  String get noStoresWithItems =>
      """Ingen av dei valde listene har varer knytte til ein butikk.""";

  /// ```dart
  /// "Ta med varer utan butikk"
  /// ```
  String get includeUnassigned => """Ta med varer utan butikk""";

  /// ```dart
  /// "Varer å handle"
  /// ```
  String get itemsToShop => """Varer å handle""";

  /// ```dart
  /// "${_plural(count, one: 'Alle 1 vare', many: 'Alle $count varer')}"
  /// ```
  String allItemsPicked(int count) =>
      """${_plural(count, one: 'Alle 1 vare', many: 'Alle $count varer')}""";

  /// ```dart
  /// "$picked av $total varer"
  /// ```
  String someItemsPicked(int picked, int total) =>
      """$picked av $total varer""";

  /// ```dart
  /// "Snu om"
  /// ```
  String get selectInvert => """Snu om""";

  /// ```dart
  /// "Dei valde listene har ikkje noko att å handle."
  /// ```
  String get noItemsToShop =>
      """Dei valde listene har ikkje noko att å handle.""";

  /// ```dart
  /// "Vel minst éi vare å handle."
  /// ```
  String get pickAtLeastOneItem => """Vel minst éi vare å handle.""";

  /// ```dart
  /// "Start"
  /// ```
  String get start => """Start""";

  /// ```dart
  /// "Klarte ikkje å starte handelen."
  /// ```
  String get startFailed => """Klarte ikkje å starte handelen.""";

  /// ```dart
  /// "Du har allereie ein handel i gang."
  /// ```
  String get tripInProgress => """Du har allereie ein handel i gang.""";

  /// ```dart
  /// "Du har ein handel i gang i ${house}."
  /// ```
  String tripInProgressElsewhere(String house) =>
      """Du har ein handel i gang i ${house}.""";

  /// ```dart
  /// "Du handlar saman med nokon andre i husstanden."
  /// ```
  String get tripWithHousemate =>
      """Du handlar saman med nokon andre i husstanden.""";

  /// ```dart
  /// "Avslutt førre handel"
  /// ```
  String get endPreviousTrip => """Avslutt førre handel""";

  /// ```dart
  /// "Klarte ikkje å avslutte førre handel."
  /// ```
  String get endPreviousFailed => """Klarte ikkje å avslutte førre handel.""";

  /// ```dart
  /// "$count i korga"
  /// ```
  String inCart(int count) => """$count i korga""";

  /// ```dart
  /// "Skjul handelen for husfellane"
  /// ```
  String get makePrivate => """Skjul handelen for husfellane""";

  /// ```dart
  /// "Vis handelen for husfellane"
  /// ```
  String get makePublic => """Vis handelen for husfellane""";

  /// ```dart
  /// "Privat"
  /// ```
  String get privateBadge => """Privat""";

  /// ```dart
  /// "Neste butikk"
  /// ```
  String get nextStore => """Neste butikk""";

  /// ```dart
  /// "Fullfør"
  /// ```
  String get finish => """Fullfør""";

  /// ```dart
  /// "Fullfør handelen"
  /// ```
  String get finishTrip => """Fullfør handelen""";

  /// ```dart
  /// "Alt kryssa av her"
  /// ```
  String get allCheckedHere => """Alt kryssa av her""";

  /// ```dart
  /// "Gå vidare til neste butikk."
  /// ```
  String get moveOnToNext => """Gå vidare til neste butikk.""";

  /// ```dart
  /// "Alt ferdig"
  /// ```
  String get allDone => """Alt ferdig""";

  /// ```dart
  /// "Alt er i korga."
  /// ```
  String get everythingInCart => """Alt er i korga.""";

  /// ```dart
  /// "Ferdig ($count)"
  /// ```
  String doneToday(int count) => """Ferdig ($count)""";

  /// ```dart
  /// "Ingenting å kjøpe her."
  /// ```
  String get nothingToBuyHere => """Ingenting å kjøpe her.""";

  /// ```dart
  /// "Klarte ikkje å oppdatere vara."
  /// ```
  String get checkFailed => """Klarte ikkje å oppdatere vara.""";

  /// ```dart
  /// "Minsk mengda som er kjøpt"
  /// ```
  String get buyLess => """Minsk mengda som er kjøpt""";

  /// ```dart
  /// "Auk mengda som er kjøpt"
  /// ```
  String get buyMore => """Auk mengda som er kjøpt""";

  /// ```dart
  /// "Klarte ikkje å endre mengda som er kjøpt."
  /// ```
  String get quantityFailed => """Klarte ikkje å endre mengda som er kjøpt.""";

  /// ```dart
  /// "Klarte ikkje å laste varene."
  /// ```
  String get loadItemsFailed => """Klarte ikkje å laste varene.""";

  /// ```dart
  /// "Denne handelen er avslutta."
  /// ```
  String get tripEndedByHousemate => """Denne handelen er avslutta.""";

  /// ```dart
  /// "Avbryt handelen"
  /// ```
  String get cancelTrip => """Avbryt handelen""";

  /// ```dart
  /// "Endre rekkjefølgja på gangane"
  /// ```
  String get reorderAisles => """Endre rekkjefølgja på gangane""";

  /// ```dart
  /// "Avbryte denne handelen?"
  /// ```
  String get cancelTripTitle => """Avbryte denne handelen?""";

  /// ```dart
  /// "Handelen tek slutt for alle som er med. Ingenting som er kryssa av på denne handelen, blir kryssa av på listene dine, og ingen lager blir endra."
  /// ```
  String get cancelTripBody =>
      """Handelen tek slutt for alle som er med. Ingenting som er kryssa av på denne handelen, blir kryssa av på listene dine, og ingen lager blir endra.""";

  /// ```dart
  /// "Handle vidare"
  /// ```
  String get keepShopping => """Handle vidare""";

  /// ```dart
  /// "Handelen er avbroten"
  /// ```
  String get tripCancelled => """Handelen er avbroten""";

  /// ```dart
  /// "Denne handelen var alt avslutta."
  /// ```
  String get tripAlreadyEnded => """Denne handelen var alt avslutta.""";

  /// ```dart
  /// "Klarte ikkje å avbryte handelen."
  /// ```
  String get cancelTripFailed => """Klarte ikkje å avbryte handelen.""";

  /// ```dart
  /// "${_plural(count, one: 'Handlar med 1 annan', many: 'Handlar med $count andre')}"
  /// ```
  String shoppingWith(int count) =>
      """${_plural(count, one: 'Handlar med 1 annan', many: 'Handlar med $count andre')}""";

  /// ```dart
  /// "Fjern frå handleturen"
  /// ```
  String get removeFromTrip => """Fjern frå handleturen""";

  /// ```dart
  /// "Fjerna frå denne handleturen"
  /// ```
  String get removedFromTrip => """Fjerna frå denne handleturen""";

  /// ```dart
  /// "Angre"
  /// ```
  String get undo => """Angre""";

  /// ```dart
  /// "Klarte ikkje å angre."
  /// ```
  String get undoRemoveFailed => """Klarte ikkje å angre.""";

  /// ```dart
  /// "Fjerna ($count)"
  /// ```
  String removedSection(int count) => """Fjerna ($count)""";

  /// ```dart
  /// "Gjenopprett"
  /// ```
  String get restore => """Gjenopprett""";

  /// ```dart
  /// "Klarte ikkje å gjenopprette varen."
  /// ```
  String get restoreFailed => """Klarte ikkje å gjenopprette varen.""";

  /// ```dart
  /// "Oppsummering"
  /// ```
  String get reviewTitle => """Oppsummering""";

  /// ```dart
  /// "Neste butikk"
  /// ```
  String get advanceTitle => """Neste butikk""";

  /// ```dart
  /// "Faktisk betalt"
  /// ```
  String get actualPaid => """Faktisk betalt""";

  /// ```dart
  /// "Totalsum"
  /// ```
  String get grandTotal => """Totalsum""";

  /// ```dart
  /// "${_plural(count, one: '1 vare utan pris', many: '$count varer utan pris')}"
  /// ```
  String itemsWithoutPrice(int count) =>
      """${_plural(count, one: '1 vare utan pris', many: '$count varer utan pris')}""";

  /// ```dart
  /// "${_plural(count, one: '1 vare enno ikkje kryssa av', many: '$count varer enno ikkje kryssa av')}"
  /// ```
  String itemsStillUnchecked(int count) =>
      """${_plural(count, one: '1 vare enno ikkje kryssa av', many: '$count varer enno ikkje kryssa av')}""";

  /// ```dart
  /// "Når du avsluttar handleturen, blir desse varene kryssa av på listene sine."
  /// ```
  String get finishChecksOff =>
      """Når du avsluttar handleturen, blir desse varene kryssa av på listene sine.""";

  /// ```dart
  /// "Kva som helst butikk"
  /// ```
  String get anyStore => """Kva som helst butikk""";

  /// ```dart
  /// "Rediger summane for handelen"
  /// ```
  String get editTotalsTitle => """Rediger summane for handelen""";

  /// ```dart
  /// "Rediger summar"
  /// ```
  String get editTotals => """Rediger summar""";

  /// ```dart
  /// "Ferdig"
  /// ```
  String get doneEditing => """Ferdig""";

  /// ```dart
  /// "Rydd på plass"
  /// ```
  String get putAwayTitle => """Rydd på plass""";

  /// ```dart
  /// "Fyll opp"
  /// ```
  String get putAwayFill => """Fyll opp""";

  /// ```dart
  /// "Fyller oppføringa opp til målet. Trykk for å skrive inn ei mengd i staden."
  /// ```
  String get putAwayFillHint =>
      """Fyller oppføringa opp til målet. Trykk for å skrive inn ei mengd i staden.""";

  /// ```dart
  /// "Flytt til"
  /// ```
  String get putAwayMoveTo => """Flytt til""";

  /// ```dart
  /// "Set òg noko i"
  /// ```
  String get putAwaySplitWith => """Set òg noko i""";

  /// ```dart
  /// "Set i"
  /// ```
  String get putAwayPutIn => """Set i""";

  /// ```dart
  /// "${_plural(count, one: '1 ikkje rydda på plass', many: '$count ikkje rydda på plass')}"
  /// ```
  String putAwayNotPutAwayCount(int count) =>
      """${_plural(count, one: '1 ikkje rydda på plass', many: '$count ikkje rydda på plass')}""";

  /// ```dart
  /// "Kvar $item skal"
  /// ```
  String putAwayItemActions(String item) => """Kvar $item skal""";

  /// ```dart
  /// "Rydd $item på plass"
  /// ```
  String putAwayPlace(String item) => """Rydd $item på plass""";

  /// ```dart
  /// "Fjern frå denne lagerlista"
  /// ```
  String get putAwayRemove => """Fjern frå denne lagerlista""";

  /// ```dart
  /// "Ikkje rydda på plass"
  /// ```
  String get notPutAway => """Ikkje rydda på plass""";

  /// ```dart
  /// "Ukjend lagerliste"
  /// ```
  String get unknownInventory => """Ukjend lagerliste""";

  /// ```dart
  /// "Mengd av $item i $storage"
  /// ```
  String putAwayAmount(String item, String storage) =>
      """Mengd av $item i $storage""";

  /// ```dart
  /// "Påminningar"
  /// ```
  String get remindersTitle => """Påminningar""";

  /// ```dart
  /// "Handter påminningar"
  /// ```
  String get manageReminders => """Handter påminningar""";

  /// ```dart
  /// "Ved start"
  /// ```
  String get reminderGroupStart => """Ved start""";

  /// ```dart
  /// "Mellom butikkar"
  /// ```
  String get reminderGroupAdvance => """Mellom butikkar""";

  /// ```dart
  /// "Ved slutt"
  /// ```
  String get reminderGroupEnd => """Ved slutt""";

  /// ```dart
  /// "Ingen påminningar her enno."
  /// ```
  String get noRemindersHere => """Ingen påminningar her enno.""";

  /// ```dart
  /// "Ingen påminningar for dette steget enno."
  /// ```
  String get noRemindersStep => """Ingen påminningar for dette steget enno.""";

  /// ```dart
  /// "Legg til påminningar"
  /// ```
  String get addReminders => """Legg til påminningar""";

  /// ```dart
  /// "Legg til ei påminning"
  /// ```
  String get addReminderHint => """Legg til ei påminning""";

  /// ```dart
  /// "Når skal ho visast"
  /// ```
  String get reminderWhen => """Når skal ho visast""";

  /// ```dart
  /// "Ved start"
  /// ```
  String get whenOnStart => """Ved start""";

  /// ```dart
  /// "Mellom butikkar"
  /// ```
  String get whenOnStoreAdvance => """Mellom butikkar""";

  /// ```dart
  /// "Ved slutt"
  /// ```
  String get whenOnClose => """Ved slutt""";

  /// ```dart
  /// "Legg til"
  /// ```
  String get add => """Legg til""";

  /// ```dart
  /// "Klarte ikkje å lagre påminninga."
  /// ```
  String get reminderSaveFailed => """Klarte ikkje å lagre påminninga.""";

  /// ```dart
  /// "Klarte ikkje å slette påminninga."
  /// ```
  String get reminderDeleteFailed => """Klarte ikkje å slette påminninga.""";

  /// ```dart
  /// "Handelshistorikk"
  /// ```
  String get historyTitle => """Handelshistorikk""";

  /// ```dart
  /// "Mine"
  /// ```
  String get scopeMine => """Mine""";

  /// ```dart
  /// "Hus"
  /// ```
  String get scopeHouse => """Hus""";

  /// ```dart
  /// "Ingen butikk"
  /// ```
  String get noStorePath => """Ingen butikk""";

  /// ```dart
  /// "${_plural(count, one: '1 vare', many: '$count varer')}"
  /// ```
  String itemsCount(int count) =>
      """${_plural(count, one: '1 vare', many: '$count varer')}""";

  /// ```dart
  /// "Last inn meir"
  /// ```
  String get loadMore => """Last inn meir""";

  /// ```dart
  /// "Ingen handlar enno."
  /// ```
  String get noTripsYet => """Ingen handlar enno.""";

  /// ```dart
  /// "Ingen handlar i dette huset enno."
  /// ```
  String get noHouseTripsYet => """Ingen handlar i dette huset enno.""";

  /// ```dart
  /// "Klarte ikkje å laste historikken."
  /// ```
  String get loadHistoryFailed => """Klarte ikkje å laste historikken.""";

  /// ```dart
  /// "Slett handelen"
  /// ```
  String get deleteTrip => """Slett handelen""";

  /// ```dart
  /// "Slett handelen"
  /// ```
  String get deleteTripTitle => """Slett handelen""";

  /// ```dart
  /// "Denne handelen og summane hennar blir fjerna for godt frå handlehistorikken. Dette kan ikkje angrast."
  /// ```
  String get deleteTripBody =>
      """Denne handelen og summane hennar blir fjerna for godt frå handlehistorikken. Dette kan ikkje angrast.""";

  /// ```dart
  /// "Handletur sletta"
  /// ```
  String get tripDeleted => """Handletur sletta""";

  /// ```dart
  /// "Klarte ikkje å slette handelen."
  /// ```
  String get deleteTripFailed => """Klarte ikkje å slette handelen.""";

  /// ```dart
  /// "Avbroten"
  /// ```
  String get cancelledBadge => """Avbroten""";

  /// ```dart
  /// "Angre handelen"
  /// ```
  String get undoTrip => """Angre handelen""";

  /// ```dart
  /// "Angre denne handelen?"
  /// ```
  String get undoTripTitle => """Angre denne handelen?""";

  /// ```dart
  /// "Alt som vart kryssa av på denne handelen går tilbake på lista si, og det han la til i lagera dine vert teke ut att. Varer som er endra sidan handelen, vert verande som dei er."
  /// ```
  String get undoTripBody =>
      """Alt som vart kryssa av på denne handelen går tilbake på lista si, og det han la til i lagera dine vert teke ut att. Varer som er endra sidan handelen, vert verande som dei er.""";

  /// ```dart
  /// "Handelen er angra"
  /// ```
  String get undoTripDone => """Handelen er angra""";

  /// ```dart
  /// "Denne handelen kan ikkje angrast lenger"
  /// ```
  String get undoTripConflict => """Denne handelen kan ikkje angrast lenger""";

  /// ```dart
  /// "Klarte ikkje å angre handelen."
  /// ```
  String get undoTripFailed => """Klarte ikkje å angre handelen.""";

  /// ```dart
  /// "Nokre varer vart verande som dei var"
  /// ```
  String get undoSkippedTitle => """Nokre varer vart verande som dei var""";

  /// ```dart
  /// "Handelen vart angra, men desse varene vart ikkje sette tilbake:"
  /// ```
  String get undoSkippedBody =>
      """Handelen vart angra, men desse varene vart ikkje sette tilbake:""";

  /// ```dart
  /// "Ei vare"
  /// ```
  String get undoSkippedUnnamed => """Ei vare""";

  /// ```dart
  /// "ho vart endra etter handelen"
  /// ```
  String get undoSkippedChanged => """ho vart endra etter handelen""";

  /// ```dart
  /// "ho vart sletta"
  /// ```
  String get undoSkippedGone => """ho vart sletta""";

  /// ```dart
  /// "Angra"
  /// ```
  String get undoneBadge => """Angra""";

  /// ```dart
  /// "Noko gjekk gale. Prøv igjen."
  /// ```
  String get loadFailed => """Noko gjekk gale. Prøv igjen.""";

  /// ```dart
  /// "Utan kategori"
  /// ```
  String get uncategorized => """Utan kategori""";
}

class ShareMessagesNn extends ShareMessages {
  final MessagesNn _parent;
  const ShareMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Del til Pantry"
  /// ```
  String get title => """Del til Pantry""";

  /// ```dart
  /// "Vel hus"
  /// ```
  String get chooseHouse => """Vel hus""";

  /// ```dart
  /// "Last opp til"
  /// ```
  String get choosePhotoDestination => """Last opp til""";

  /// ```dart
  /// "Fotovegg"
  /// ```
  String get photoBoardRoot => """Fotovegg""";

  /// ```dart
  /// "Ny mappe"
  /// ```
  String get newFolder => """Ny mappe""";

  /// ```dart
  /// "Katalognavn"
  /// ```
  String get newFolderName => """Katalognavn""";

  /// ```dart
  /// "Klarte ikkje opprette mappe."
  /// ```
  String get failedToCreateFolder => """Klarte ikkje opprette mappe.""";

  /// ```dart
  /// "Kunne ikkje opne det delte innhaldet."
  /// ```
  String get failedToOpenShare => """Kunne ikkje opne det delte innhaldet.""";

  /// ```dart
  /// "Ingen hus tilgjengeleg. Opprett eit hus fyrst."
  /// ```
  String get noHouses => """Ingen hus tilgjengeleg. Opprett eit hus fyrst.""";
}

class RecurrenceMessagesNn extends RecurrenceMessages {
  final MessagesNn _parent;
  const RecurrenceMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Gjentaking"
  /// ```
  String get title => """Gjentaking""";

  /// ```dart
  /// "Førehandsval"
  /// ```
  String get presets => """Førehandsval""";

  /// ```dart
  /// "Kvar dag"
  /// ```
  String get daily => """Kvar dag""";

  /// ```dart
  /// "Kvar veke"
  /// ```
  String get weekly => """Kvar veke""";

  /// ```dart
  /// "Månadleg"
  /// ```
  String get monthly => """Månadleg""";

  /// ```dart
  /// "Kvar"
  /// ```
  String get everyLabel => """Kvar""";

  /// ```dart
  /// "Eining"
  /// ```
  String get unit => """Eining""";

  /// ```dart
  /// "dagar"
  /// ```
  String get unitDays => """dagar""";

  /// ```dart
  /// "veker"
  /// ```
  String get unitWeeks => """veker""";

  /// ```dart
  /// "månadar"
  /// ```
  String get unitMonths => """månadar""";

  /// ```dart
  /// "år"
  /// ```
  String get unitYears => """år""";

  /// ```dart
  /// "Gjenta på"
  /// ```
  String get repeatOn => """Gjenta på""";

  /// ```dart
  /// "Dagar i månaden"
  /// ```
  String get monthlyModeDays => """Dagar i månaden""";

  /// ```dart
  /// "Ein vekedag i månaden"
  /// ```
  String get monthlyModeWeekday => """Ein vekedag i månaden""";

  /// ```dart
  /// "Lat stå tomt for å gjenta same dag kvar månad"
  /// ```
  String get monthDaysHint =>
      """Lat stå tomt for å gjenta same dag kvar månad""";

  /// ```dart
  /// "Dato"
  /// ```
  String get yearlyDate => """Dato""";

  /// ```dart
  /// "Lat stå tomt for å gjenta same dato kvart år"
  /// ```
  String get yearlyDateHint =>
      """Lat stå tomt for å gjenta same dato kvart år""";

  /// ```dart
  /// "Vel dato"
  /// ```
  String get pickDate => """Vel dato""";

  /// ```dart
  /// "Sluttar"
  /// ```
  String get ends => """Sluttar""";

  /// ```dart
  /// "Aldri"
  /// ```
  String get never => """Aldri""";

  /// ```dart
  /// "Etter"
  /// ```
  String get after => """Etter""";

  /// ```dart
  /// "gjentakingar"
  /// ```
  String get occurrences => """gjentakingar""";

  /// ```dart
  /// "På dato"
  /// ```
  String get onDate => """På dato""";

  /// ```dart
  /// "Baser intervallet på når oppføringa var markert som fullført"
  /// ```
  String get countFromCompletion =>
      """Baser intervallet på når oppføringa var markert som fullført""";

  /// ```dart
  /// "Tidsplanen er førehandsdefinert: oppføringa kjem tilbake uavhengig av når det var markert som fullført."
  /// ```
  String get countFromCompletionHintOff =>
      """Tidsplanen er førehandsdefinert: oppføringa kjem tilbake uavhengig av når det var markert som fullført.""";

  /// ```dart
  /// "Den neste gjentakinga er basert frå når du markerar oppføringa som fullført, så det kjem alltid tilbake eit fullt intervall etter att det var fullført."
  /// ```
  String get countFromCompletionHintOn =>
      """Den neste gjentakinga er basert frå når du markerar oppføringa som fullført, så det kjem alltid tilbake eit fullt intervall etter att det var fullført.""";

  /// ```dart
  /// "Oppsumering"
  /// ```
  String get summary => """Oppsumering""";

  /// ```dart
  /// "ikkje angitt"
  /// ```
  String get notSet => """ikkje angitt""";

  /// ```dart
  /// "angitt"
  /// ```
  String get set => """angitt""";

  /// ```dart
  /// "Kvar $unit"
  /// ```
  String every(String unit) => """Kvar $unit""";

  /// ```dart
  /// "Kvar $unit"
  /// ```
  String everyButton(String unit) => """Kvar $unit""";

  /// ```dart
  /// "på $days"
  /// ```
  String onDays(String days) => """på $days""";

  /// ```dart
  /// "på $days"
  /// ```
  String onTheDays(String days) => """på $days""";

  /// ```dart
  /// "${_plural(count, one: 'på dag $days', many: 'på dagane $days')}"
  /// ```
  String onMonthDays(int count, String days) =>
      """${_plural(count, one: 'på dag $days', many: 'på dagane $days')}""";

  /// ```dart
  /// "på $date"
  /// ```
  String onYearlyDate(String date) => """på $date""";

  /// ```dart
  /// "$ordinal $day"
  /// ```
  String ordinalDay(String ordinal, String day) => """$ordinal $day""";

  /// ```dart
  /// "${_plural(count, one: 'dag', many: '$count dagar')}"
  /// ```
  String day(int count) =>
      """${_plural(count, one: 'dag', many: '$count dagar')}""";

  /// ```dart
  /// "${_plural(count, one: 'veke', many: '$count veker')}"
  /// ```
  String week(int count) =>
      """${_plural(count, one: 'veke', many: '$count veker')}""";

  /// ```dart
  /// "${_plural(count, one: 'månad', many: '$count månadar')}"
  /// ```
  String month(int count) =>
      """${_plural(count, one: 'månad', many: '$count månadar')}""";

  /// ```dart
  /// "${_plural(count, one: 'år', many: '$count år')}"
  /// ```
  String year(int count) =>
      """${_plural(count, one: 'år', many: '$count år')}""";
  DayNamesRecurrenceMessagesNn get dayNames =>
      DayNamesRecurrenceMessagesNn(this);
  DayAbbrRecurrenceMessagesNn get dayAbbr => DayAbbrRecurrenceMessagesNn(this);
  OrdinalRecurrenceMessagesNn get ordinal => OrdinalRecurrenceMessagesNn(this);
  OrdinalInlineRecurrenceMessagesNn get ordinalInline =>
      OrdinalInlineRecurrenceMessagesNn(this);
}

class DayNamesRecurrenceMessagesNn extends DayNamesRecurrenceMessages {
  final RecurrenceMessagesNn _parent;
  const DayNamesRecurrenceMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Måndag"
  /// ```
  String get monday => """Måndag""";

  /// ```dart
  /// "Tysdag"
  /// ```
  String get tuesday => """Tysdag""";

  /// ```dart
  /// "Onsdag"
  /// ```
  String get wednesday => """Onsdag""";

  /// ```dart
  /// "Torsdag"
  /// ```
  String get thursday => """Torsdag""";

  /// ```dart
  /// "Fredag"
  /// ```
  String get friday => """Fredag""";

  /// ```dart
  /// "Laurdag"
  /// ```
  String get saturday => """Laurdag""";

  /// ```dart
  /// "Sundag"
  /// ```
  String get sunday => """Sundag""";
}

class DayAbbrRecurrenceMessagesNn extends DayAbbrRecurrenceMessages {
  final RecurrenceMessagesNn _parent;
  const DayAbbrRecurrenceMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Må"
  /// ```
  String get mo => """Må""";

  /// ```dart
  /// "Ty"
  /// ```
  String get tu => """Ty""";

  /// ```dart
  /// "On"
  /// ```
  String get we => """On""";

  /// ```dart
  /// "To"
  /// ```
  String get th => """To""";

  /// ```dart
  /// "Fr"
  /// ```
  String get fr => """Fr""";

  /// ```dart
  /// "La"
  /// ```
  String get sa => """La""";

  /// ```dart
  /// "Su"
  /// ```
  String get su => """Su""";
}

class OrdinalRecurrenceMessagesNn extends OrdinalRecurrenceMessages {
  final RecurrenceMessagesNn _parent;
  const OrdinalRecurrenceMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Første"
  /// ```
  String get first => """Første""";

  /// ```dart
  /// "Andre"
  /// ```
  String get second => """Andre""";

  /// ```dart
  /// "Tredje"
  /// ```
  String get third => """Tredje""";

  /// ```dart
  /// "Fjerde"
  /// ```
  String get fourth => """Fjerde""";

  /// ```dart
  /// "Siste"
  /// ```
  String get last => """Siste""";
}

class OrdinalInlineRecurrenceMessagesNn
    extends OrdinalInlineRecurrenceMessages {
  final RecurrenceMessagesNn _parent;
  const OrdinalInlineRecurrenceMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "første"
  /// ```
  String get first => """første""";

  /// ```dart
  /// "andre"
  /// ```
  String get second => """andre""";

  /// ```dart
  /// "tredje"
  /// ```
  String get third => """tredje""";

  /// ```dart
  /// "fjerde"
  /// ```
  String get fourth => """fjerde""";

  /// ```dart
  /// "siste"
  /// ```
  String get last => """siste""";
}

class SyncMessagesNn extends SyncMessages {
  final MessagesNn _parent;
  const SyncMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Fråkobla"
  /// ```
  String get offline => """Fråkobla""";

  /// ```dart
  /// "Synkroniserer endringar…"
  /// ```
  String get syncing => """Synkroniserer endringar…""";

  /// ```dart
  /// "Alle endringar er lagra"
  /// ```
  String get synced => """Alle endringar er lagra""";

  /// ```dart
  /// "${_plural(count, one: '1 endring ventar på synkronisering', many: '${count} endringar venter på synkronisering')}"
  /// ```
  String pendingChanges(int count) =>
      """${_plural(count, one: '1 endring ventar på synkronisering', many: '${count} endringar venter på synkronisering')}""";

  /// ```dart
  /// "Kunne ikkje synkronisere endringar"
  /// ```
  String get syncError => """Kunne ikkje synkronisere endringar""";

  /// ```dart
  /// "Kunne ikkje lagre «${name}»: tenaren avviste endringa (${status})."
  /// ```
  String refusedNamed(String name, int status) =>
      """Kunne ikkje lagre «${name}»: tenaren avviste endringa (${status}).""";

  /// ```dart
  /// "Kunne ikkje lagre ei endring: tenaren avviste ho (${status})."
  /// ```
  String refusedOne(int status) =>
      """Kunne ikkje lagre ei endring: tenaren avviste ho (${status}).""";

  /// ```dart
  /// "Kunne ikkje lagre ${count} endringar: tenaren avviste dei (${status})."
  /// ```
  String refusedMany(int count, int status) =>
      """Kunne ikkje lagre ${count} endringar: tenaren avviste dei (${status}).""";

  /// ```dart
  /// "Kunne ikkje lagre «${name}». Tenaren svarte: ${reason}"
  /// ```
  String refusedNamedSaying(String name, String reason) =>
      """Kunne ikkje lagre «${name}». Tenaren svarte: ${reason}""";

  /// ```dart
  /// "Kunne ikkje lagre ei endring. Tenaren svarte: ${reason}"
  /// ```
  String refusedOneSaying(String reason) =>
      """Kunne ikkje lagre ei endring. Tenaren svarte: ${reason}""";

  /// ```dart
  /// "Kunne ikkje lagre ${count} endringar. Tenaren svarte: ${reason}"
  /// ```
  String refusedManySaying(int count, String reason) =>
      """Kunne ikkje lagre ${count} endringar. Tenaren svarte: ${reason}""";

  /// ```dart
  /// "Kunne ikkje lagre «${name}»: tenaren feila gong på gong."
  /// ```
  String failedNamed(String name) =>
      """Kunne ikkje lagre «${name}»: tenaren feila gong på gong.""";

  /// ```dart
  /// "Kunne ikkje lagre ei endring: tenaren feila gong på gong."
  /// ```
  String get failedOne =>
      """Kunne ikkje lagre ei endring: tenaren feila gong på gong.""";

  /// ```dart
  /// "Kunne ikkje lagre ${count} endringar: tenaren feila gong på gong."
  /// ```
  String failedMany(int count) =>
      """Kunne ikkje lagre ${count} endringar: tenaren feila gong på gong.""";

  /// ```dart
  /// "Prøv igjen no"
  /// ```
  String get retry => """Prøv igjen no""";
}

class MarkdownEditorMessagesNn extends MarkdownEditorMessages {
  final MessagesNn _parent;
  const MarkdownEditorMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Markdown"
  /// ```
  String get editSource => """Markdown""";

  /// ```dart
  /// "Rik tekst"
  /// ```
  String get editRich => """Rik tekst""";

  /// ```dart
  /// "Set inn tabell"
  /// ```
  String get insertTable => """Set inn tabell""";

  /// ```dart
  /// "Kolonnar"
  /// ```
  String get tableColumns => """Kolonnar""";

  /// ```dart
  /// "Rader"
  /// ```
  String get tableRows => """Rader""";

  /// ```dart
  /// "Kolonne $n"
  /// ```
  String tableColumnHeader(int n) => """Kolonne $n""";

  /// ```dart
  /// "Set inn"
  /// ```
  String get insert => """Set inn""";

  /// ```dart
  /// "Legg til rad"
  /// ```
  String get addTableRow => """Legg til rad""";

  /// ```dart
  /// "Legg til kolonne"
  /// ```
  String get addTableColumn => """Legg til kolonne""";

  /// ```dart
  /// "Fjern rad"
  /// ```
  String get removeTableRow => """Fjern rad""";

  /// ```dart
  /// "Fjern kolonne"
  /// ```
  String get removeTableColumn => """Fjern kolonne""";

  /// ```dart
  /// "Slett tabell"
  /// ```
  String get deleteTable => """Slett tabell""";

  /// ```dart
  /// "Rediger tabell"
  /// ```
  String get editTable => """Rediger tabell""";

  /// ```dart
  /// "Ferdig"
  /// ```
  String get doneEditingTable => """Ferdig""";
}

class WearMessagesNn extends WearMessages {
  final MessagesNn _parent;
  const WearMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Innlogga som ${name}"
  /// ```
  String signedInAs(String name) => """Innlogga som ${name}""";

  /// ```dart
  /// "Logg inn på telefonen din"
  /// ```
  String get notSignedIn => """Logg inn på telefonen din""";

  /// ```dart
  /// "Byt liste"
  /// ```
  String get changeList => """Byt liste""";

  /// ```dart
  /// "Runde"
  /// ```
  String get progression => """Runde""";

  /// ```dart
  /// "Ferdig"
  /// ```
  String get done => """Ferdig""";

  /// ```dart
  /// "Fjerna"
  /// ```
  String get skipped => """Fjerna""";

  /// ```dart
  /// "Konto"
  /// ```
  String get account => """Konto""";

  /// ```dart
  /// "Merk som ferdig"
  /// ```
  String get markDone => """Merk som ferdig""";

  /// ```dart
  /// "Merk som ugjort"
  /// ```
  String get markUndone => """Merk som ugjort""";

  /// ```dart
  /// "Tidsplan"
  /// ```
  String get repeats => """Tidsplan""";

  /// ```dart
  /// "Opna på telefonen"
  /// ```
  String get openOnPhone => """Opna på telefonen""";

  /// ```dart
  /// "Sjå på telefonen din"
  /// ```
  String get openedOnPhone => """Sjå på telefonen din""";

  /// ```dart
  /// "Fekk ikkje kontakt med telefonen"
  /// ```
  String get openOnPhoneFailed => """Fekk ikkje kontakt med telefonen""";

  /// ```dart
  /// "Lagt til av"
  /// ```
  String get addedBy => """Lagt til av""";

  /// ```dart
  /// "Lagt til"
  /// ```
  String get added => """Lagt til""";

  /// ```dart
  /// "Oppdatert"
  /// ```
  String get updated => """Oppdatert""";

  /// ```dart
  /// "Oppgåver"
  /// ```
  String get tasks => """Oppgåver""";

  /// ```dart
  /// "$count ventar"
  /// ```
  String queued(int count) => """$count ventar""";

  /// ```dart
  /// "Ingenting å krysse av"
  /// ```
  String get nothingToCheckOff => """Ingenting å krysse av""";

  /// ```dart
  /// "Ingenting er fjerna"
  /// ```
  String get nothingRemoved => """Ingenting er fjerna""";

  /// ```dart
  /// "$count igjen"
  /// ```
  String tasksLeft(int count) => """$count igjen""";

  /// ```dart
  /// "Alt er gjort"
  /// ```
  String get allTasksDone => """Alt er gjort""";

  /// ```dart
  /// "Dette notatet er tomt"
  /// ```
  String get emptyNote => """Dette notatet er tomt""";

  /// ```dart
  /// "Ingen lister her enno"
  /// ```
  String get noLists => """Ingen lister her enno""";

  /// ```dart
  /// "Set opp Pantry"
  /// ```
  String get setupTitle => """Set opp Pantry""";

  /// ```dart
  /// "Logg inn frå telefonen — ingenting å skrive her."
  /// ```
  String get setupBody =>
      """Logg inn frå telefonen — ingenting å skrive her.""";

  /// ```dart
  /// "Inga telefonkopling"
  /// ```
  String get setupNoLink => """Inga telefonkopling""";

  /// ```dart
  /// "Denne klokka når ingen telefon. Pantry treng ein for å logge inn."
  /// ```
  String get setupNoLinkBody =>
      """Denne klokka når ingen telefon. Pantry treng ein for å logge inn.""";

  /// ```dart
  /// "Kople til telefonen din"
  /// ```
  String get setupNoPhone => """Kople til telefonen din""";

  /// ```dart
  /// "Ha telefonen nærare og lat denne skjermen stå open."
  /// ```
  String get setupNoPhoneBody =>
      """Ha telefonen nærare og lat denne skjermen stå open.""";

  /// ```dart
  /// "Logg inn på telefonen først"
  /// ```
  String get setupPhoneSignedOut => """Logg inn på telefonen først""";

  /// ```dart
  /// "Telefonen din er ikkje logga inn i Pantry enno."
  /// ```
  String get setupPhoneSignedOutBody =>
      """Telefonen din er ikkje logga inn i Pantry enno.""";

  /// ```dart
  /// "Hentar listene dine"
  /// ```
  String get setupSyncing => """Hentar listene dine""";

  /// ```dart
  /// "Straks ferdig."
  /// ```
  String get setupSyncingBody => """Straks ferdig.""";

  /// ```dart
  /// "$count ikkje sendt enno"
  /// ```
  String signOutPending(int count) => """$count ikkje sendt enno""";

  /// ```dart
  /// "Send fyrst"
  /// ```
  String get signOutWait => """Send fyrst""";

  /// ```dart
  /// "Sender …"
  /// ```
  String get signOutSending => """Sender …""";

  /// ```dart
  /// "Logg ut likevel"
  /// ```
  String get signOutAnyway => """Logg ut likevel""";

  /// ```dart
  /// "Logge ut?"
  /// ```
  String get signOutTitle => """Logge ut?""";

  /// ```dart
  /// "Denne klokka gløymer huset ditt. Telefonen din er framleis innlogga."
  /// ```
  String get signOutBody =>
      """Denne klokka gløymer huset ditt. Telefonen din er framleis innlogga.""";

  /// ```dart
  /// "Hus"
  /// ```
  String get house => """Hus""";

  /// ```dart
  /// "Ingen hus enno"
  /// ```
  String get noHouses => """Ingen hus enno""";

  /// ```dart
  /// "Viser no ${name}"
  /// ```
  String nowShowing(String name) => """Viser no ${name}""";

  /// ```dart
  /// "Innstillingar"
  /// ```
  String get settings => """Innstillingar""";

  /// ```dart
  /// "Oppdater"
  /// ```
  String get refreshInterval => """Oppdater""";

  /// ```dart
  /// "Av"
  /// ```
  String get refreshOff => """Av""";

  /// ```dart
  /// "$count sekund"
  /// ```
  String refreshSeconds(int count) => """$count sekund""";

  /// ```dart
  /// "$count minutt"
  /// ```
  String refreshMinutes(int count) => """$count minutt""";

  /// ```dart
  /// "Alt er lagra"
  /// ```
  String get allSaved => """Alt er lagra""";

  /// ```dart
  /// "synkronisert ${when}"
  /// ```
  String syncedAgo(String when) => """synkronisert ${when}""";

  /// ```dart
  /// "nettopp"
  /// ```
  String get agoJustNow => """nettopp""";

  /// ```dart
  /// "for $count min sidan"
  /// ```
  String agoMinutes(int count) => """for $count min sidan""";

  /// ```dart
  /// "for $count t sidan"
  /// ```
  String agoHours(int count) => """for $count t sidan""";

  /// ```dart
  /// "for $count d sidan"
  /// ```
  String agoDays(int count) => """for $count d sidan""";

  /// ```dart
  /// "Set opp på nytt"
  /// ```
  String get setUpAgain => """Set opp på nytt""";

  /// ```dart
  /// "Telefonen din må logge inn denne klokka på nytt."
  /// ```
  String get sessionExpiredShort =>
      """Telefonen din må logge inn denne klokka på nytt.""";

  /// ```dart
  /// "Privat handletur"
  /// ```
  String get privateTrip => """Privat handletur""";

  /// ```dart
  /// "Treng ei tilkopling"
  /// ```
  String get needsConnection => """Treng ei tilkopling""";

  /// ```dart
  /// "Tenaren treng Wi-Fi"
  /// ```
  String get needsWifi => """Tenaren treng Wi-Fi""";

  /// ```dart
  /// "Vel ei liste først"
  /// ```
  String get pickAList => """Vel ei liste først""";

  /// ```dart
  /// "$count valde"
  /// ```
  String nSelected(int count) => """$count valde""";

  /// ```dart
  /// "Brikker på denne klokka"
  /// ```
  String get chipsTitle => """Brikker på denne klokka""";

  /// ```dart
  /// "Ingen butikkar enno"
  /// ```
  String get noStoresHere => """Ingen butikkar enno""";

  /// ```dart
  /// "Her no"
  /// ```
  String get hereNow => """Her no""";

  /// ```dart
  /// "Neste: ${store}"
  /// ```
  String nextIs(String store) => """Neste: ${store}""";

  /// ```dart
  /// "Fekk ikkje gå vidare"
  /// ```
  String get advanceFailed => """Fekk ikkje gå vidare""";

  /// ```dart
  /// "Fekk ikkje avslutta handleturen"
  /// ```
  String get finishFailed => """Fekk ikkje avslutta handleturen""";

  /// ```dart
  /// "Start min eigen"
  /// ```
  String get startMyOwn => """Start min eigen""";

  /// ```dart
  /// "$name +$count"
  /// ```
  String plusOthers(String name, int count) => """$name +$count""";

  /// ```dart
  /// "Fekk ikkje bli med"
  /// ```
  String get joinFailed => """Fekk ikkje bli med""";

  /// ```dart
  /// "Delt handletur"
  /// ```
  String get sharedTrip => """Delt handletur""";

  /// ```dart
  /// "Handleturen held fram for dei andre."
  /// ```
  String get leaveTripBody => """Handleturen held fram for dei andre.""";

  /// ```dart
  /// "Fekk ikkje gå ut"
  /// ```
  String get leaveFailed => """Fekk ikkje gå ut""";

  /// ```dart
  /// "Tek slutt for alle. Ingenting avkryssa kjem på listene."
  /// ```
  String get cancelTripBody =>
      """Tek slutt for alle. Ingenting avkryssa kjem på listene.""";

  /// ```dart
  /// "Fekk ikkje avbryte"
  /// ```
  String get cancelFailed => """Fekk ikkje avbryte""";

  /// ```dart
  /// "${_plural(count, one: '1 kjøpt', many: '$count kjøpte')}"
  /// ```
  String boughtTally(int count) =>
      """${_plural(count, one: '1 kjøpt', many: '$count kjøpte')}""";

  /// ```dart
  /// "${_plural(count, one: '1 butikk', many: '$count butikkar')}"
  /// ```
  String storeTally(int count) =>
      """${_plural(count, one: '1 butikk', many: '$count butikkar')}""";

  /// ```dart
  /// "Ikkje sett"
  /// ```
  String get notBilled => """Ikkje sett""";

  /// ```dart
  /// "Valuta"
  /// ```
  String get currency => """Valuta""";

  /// ```dart
  /// "Berre tal"
  /// ```
  String get notANumber => """Berre tal""";

  /// ```dart
  /// "Krone"
  /// ```
  String get crown => """Krone""";

  /// ```dart
  /// "Bla i lista"
  /// ```
  String get crownScrollsList => """Bla i lista""";

  /// ```dart
  /// "Byt side"
  /// ```
  String get crownTurnsPages => """Byt side""";

  /// ```dart
  /// "Angre"
  /// ```
  String get undoWindow => """Angre""";

  /// ```dart
  /// "Av"
  /// ```
  String get undoOff => """Av""";

  /// ```dart
  /// "${_plural(count, one: '1 sekund', many: '$count sekund')}"
  /// ```
  String undoSeconds(int count) =>
      """${_plural(count, one: '1 sekund', many: '$count sekund')}""";

  /// ```dart
  /// "Logg inn med QR"
  /// ```
  String get qrSignIn => """Logg inn med QR""";

  /// ```dart
  /// "Tenaren din"
  /// ```
  String get qrServer => """Tenaren din""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get qrServerHint => """cloud.example.com""";

  /// ```dart
  /// "Vis kode"
  /// ```
  String get qrShowCode => """Vis kode""";

  /// ```dart
  /// "Fekk ikkje kontakt med tenaren"
  /// ```
  String get qrUnreachable => """Fekk ikkje kontakt med tenaren""";

  /// ```dart
  /// "Koden gjekk ut"
  /// ```
  String get qrExpired => """Koden gjekk ut""";

  /// ```dart
  /// "Klarte ikkje å lagre innlogginga på denne klokka"
  /// ```
  String get qrNotSaved =>
      """Klarte ikkje å lagre innlogginga på denne klokka""";

  /// ```dart
  /// "Byrj på nytt"
  /// ```
  String get qrStartOver => """Byrj på nytt""";

  /// ```dart
  /// "${host} sender eit sertifikat denne klokka ikkje kan stadfeste. Stol på det berre om fingeravtrykket er det du ventar."
  /// ```
  String certUntrustedBody(String host) =>
      """${host} sender eit sertifikat denne klokka ikkje kan stadfeste. Stol på det berre om fingeravtrykket er det du ventar.""";

  /// ```dart
  /// "Tenaren er ikkje stadfesta"
  /// ```
  String get certUntrustedShort => """Tenaren er ikkje stadfesta""";

  /// ```dart
  /// "Tenaradressa er endra"
  /// ```
  String get serverMovedShort => """Tenaradressa er endra""";

  /// ```dart
  /// "Stol på sertifikatet"
  /// ```
  String get trustCertificate => """Stol på sertifikatet""";

  /// ```dart
  /// "Stol på det"
  /// ```
  String get certTrust => """Stol på det""";

  /// ```dart
  /// "Fekk ikkje lese sertifikatet til tenaren"
  /// ```
  String get certUnreadable => """Fekk ikkje lese sertifikatet til tenaren""";

  /// ```dart
  /// "Varsel"
  /// ```
  String get notifications => """Varsel""";

  /// ```dart
  /// "Tillate"
  /// ```
  String get notificationsAllowed => """Tillate""";

  /// ```dart
  /// "Blokkerte"
  /// ```
  String get notificationsBlocked => """Blokkerte""";

  /// ```dart
  /// "Handletur"
  /// ```
  String get shoppingTripChip => """Handletur""";

  /// ```dart
  /// "Følg telefonen"
  /// ```
  String get followPhone => """Følg telefonen""";

  /// ```dart
  /// "Aksentfarge"
  /// ```
  String get accent => """Aksentfarge""";

  /// ```dart
  /// "Nextcloud-fargen din"
  /// ```
  String get accentServer => """Nextcloud-fargen din""";

  /// ```dart
  /// "Pantry-fargen"
  /// ```
  String get accentApp => """Pantry-fargen""";

  /// ```dart
  /// "+$amount"
  /// ```
  String stockRaised(String amount) => """+$amount""";

  /// ```dart
  /// "−$amount"
  /// ```
  String stockLowered(String amount) => """−$amount""";

  /// ```dart
  /// "Ferdig med å justere"
  /// ```
  String get stockClose => """Ferdig med å justere""";

  /// ```dart
  /// "Ingenting treng påfyll"
  /// ```
  String get nothingNeedsRestock => """Ingenting treng påfyll""";
}

class WatchMessagesNn extends WatchMessages {
  final MessagesNn _parent;
  const WatchMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Klokke"
  /// ```
  String get title => """Klokke""";

  /// ```dart
  /// "${name} vil logge inn"
  /// ```
  String requestTitle(String name) => """${name} vil logge inn""";

  /// ```dart
  /// "Ho vil bruke kontoen din ${account} på ${server}."
  /// ```
  String requestBody(String account, String server) =>
      """Ho vil bruke kontoen din ${account} på ${server}.""";

  /// ```dart
  /// "Tillat berre dette om klokka er di. Ho får same tilgang til husstanden som denne telefonen."
  /// ```
  String get requestWarning =>
      """Tillat berre dette om klokka er di. Ho får same tilgang til husstanden som denne telefonen.""";

  /// ```dart
  /// "Tillat"
  /// ```
  String get allow => """Tillat""";

  /// ```dart
  /// "Avslå"
  /// ```
  String get deny => """Avslå""";

  /// ```dart
  /// "Loggar inn klokka di"
  /// ```
  String get transferring => """Loggar inn klokka di""";

  /// ```dart
  /// "Lat denne skjermen stå open til det er ferdig."
  /// ```
  String get transferringBody =>
      """Lat denne skjermen stå open til det er ferdig.""";

  /// ```dart
  /// "Klokka di er logga inn"
  /// ```
  String get pairedSnack => """Klokka di er logga inn""";

  /// ```dart
  /// "Fekk ikkje kontakt med klokka"
  /// ```
  String get pairFailedSnack => """Fekk ikkje kontakt med klokka""";

  /// ```dart
  /// "Opna Pantry på klokka og trykk «Opna på telefonen». Førespurnaden dukkar opp her."
  /// ```
  String get waitingBody =>
      """Opna Pantry på klokka og trykk «Opna på telefonen». Førespurnaden dukkar opp her.""";

  /// ```dart
  /// "Klokka di er logga inn og held følgje med denne telefonen."
  /// ```
  String get pairedBody =>
      """Klokka di er logga inn og held følgje med denne telefonen.""";

  /// ```dart
  /// "Logga inn"
  /// ```
  String get pairedStatus => """Logga inn""";

  /// ```dart
  /// "Klokka di"
  /// ```
  String get unnamedWatch => """Klokka di""";

  /// ```dart
  /// "Kople frå klokka"
  /// ```
  String get unpair => """Kople frå klokka""";

  /// ```dart
  /// "Logg ut denne klokka og slutt å synkronisere til henne"
  /// ```
  String get unpairSubtitle =>
      """Logg ut denne klokka og slutt å synkronisere til henne""";

  /// ```dart
  /// "Kople frå denne klokka?"
  /// ```
  String get unpairTitle => """Kople frå denne klokka?""";

  /// ```dart
  /// "Klokka loggar ut og gløymer husstanden din. Du kan setje henne opp att når som helst."
  /// ```
  String get unpairBody =>
      """Klokka loggar ut og gløymer husstanden din. Du kan setje henne opp att når som helst.""";

  /// ```dart
  /// "Varedetaljar på klokka"
  /// ```
  String get chipsTitle => """Varedetaljar på klokka""";

  /// ```dart
  /// "Klokka vel sine eigne varedetaljar, under Brikker på denne klokka i innstillingane hennar. Endrar du dei på denne telefonen, blir klokka ståande som ho er."
  /// ```
  String get chipsBody =>
      """Klokka vel sine eigne varedetaljar, under Brikker på denne klokka i innstillingane hennar. Endrar du dei på denne telefonen, blir klokka ståande som ho er.""";
}

class WatchTipsMessagesNn extends WatchTipsMessages {
  final MessagesNn _parent;
  const WatchTipsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Tips"
  /// ```
  String get section => """Tips""";

  /// ```dart
  /// "Korte gjennomgangar av korleis klokkeappen fungerer på handleddet."
  /// ```
  String get sectionBody =>
      """Korte gjennomgangar av korleis klokkeappen fungerer på handleddet.""";

  /// ```dart
  /// "Steg for steg"
  /// ```
  String get stepsLabel => """Steg for steg""";

  /// ```dart
  /// "Set opp klokka"
  /// ```
  String get pairTitle => """Set opp klokka""";

  /// ```dart
  /// "Logg inn klokka frå denne telefonen"
  /// ```
  String get pairSubtitle => """Logg inn klokka frå denne telefonen""";

  /// ```dart
  /// "Ei klokke er ein dårleg stad å skrive eit passord, så ho lånar innlogginga frå denne telefonen i staden. Ingenting blir skrive på handleddet."
  /// ```
  String get pairBody =>
      """Ei klokke er ein dårleg stad å skrive eit passord, så ho lånar innlogginga frå denne telefonen i staden. Ingenting blir skrive på handleddet.""";

  /// ```dart
  /// "Opna Pantry på klokka. Ho viser ein oppsettsskjerm."
  /// ```
  String get pairStep1 =>
      """Opna Pantry på klokka. Ho viser ein oppsettsskjerm.""";

  /// ```dart
  /// "Trykk «Opna på telefonen». Klokka ber denne telefonen ta over."
  /// ```
  String get pairStep2 =>
      """Trykk «Opna på telefonen». Klokka ber denne telefonen ta over.""";

  /// ```dart
  /// "Lås opp denne telefonen og trykk «Tillat» på førespurnaden som dukkar opp her."
  /// ```
  String get pairStep3 =>
      """Lås opp denne telefonen og trykk «Tillat» på førespurnaden som dukkar opp her.""";

  /// ```dart
  /// "Lat denne skjermen stå open til han seier at klokka er logga inn."
  /// ```
  String get pairStep4 =>
      """Lat denne skjermen stå open til han seier at klokka er logga inn.""";

  /// ```dart
  /// "Ingen telefon for handa? Klokka kan vise ein QR-kode i staden. Skann han med eit kva som helst kamera og fullfør innlogginga i nettlesaren som opnar seg."
  /// ```
  String get pairNote =>
      """Ingen telefon for handa? Klokka kan vise ein QR-kode i staden. Skann han med eit kva som helst kamera og fullfør innlogginga i nettlesaren som opnar seg.""";

  /// ```dart
  /// "Kryss av ting"
  /// ```
  String get itemsTitle => """Kryss av ting""";

  /// ```dart
  /// "Trykk for å krysse av, hald inne for detaljar"
  /// ```
  String get itemsSubtitle =>
      """Trykk for å krysse av, hald inne for detaljar""";

  /// ```dart
  /// "Rada midt på skjermen er den trykket ditt verkar på. Alt du kan gjere med ei vare heng på den rada."
  /// ```
  String get itemsBody =>
      """Rada midt på skjermen er den trykket ditt verkar på. Alt du kan gjere med ei vare heng på den rada.""";

  /// ```dart
  /// "Trykk på den midtre rada for å krysse henne av. Trykk igjen for å hente henne tilbake."
  /// ```
  String get itemsStep1 =>
      """Trykk på den midtre rada for å krysse henne av. Trykk igjen for å hente henne tilbake.""";

  /// ```dart
  /// "Ein ring tømmer seg rundt rada så lenge endringa framleis kan takast tilbake. Trykk ein gong til innanfor det vindauget, så blir ingenting skrive."
  /// ```
  String get itemsStep2 =>
      """Ein ring tømmer seg rundt rada så lenge endringa framleis kan takast tilbake. Trykk ein gong til innanfor det vindauget, så blir ingenting skrive.""";

  /// ```dart
  /// "Hald inne ei rad for å opne henne. Mengd, pris, kategori og notat ligg der, saman med ein knapp som opnar vara på denne telefonen."
  /// ```
  String get itemsStep3 =>
      """Hald inne ei rad for å opne henne. Mengd, pris, kategori og notat ligg der, saman med ein knapp som opnar vara på denne telefonen.""";

  /// ```dart
  /// "Trykkjer du på ei rad som ikkje er i midten, kjem ho berre dit. Det neste trykket er det som verkar, så eit bomskot kostar berre litt rulling."
  /// ```
  String get itemsNote =>
      """Trykkjer du på ei rad som ikkje er i midten, kjem ho berre dit. Det neste trykket er det som verkar, så eit bomskot kostar berre litt rulling.""";

  /// ```dart
  /// "Finn fram"
  /// ```
  String get pagesTitle => """Finn fram""";

  /// ```dart
  /// "Sveip mellom sider, sveip deg ut att"
  /// ```
  String get pagesSubtitle => """Sveip mellom sider, sveip deg ut att""";

  /// ```dart
  /// "Klokkeappen er ei rekkje sider i fullskjerm under éin tittel. Det finst ingen meny å opne."
  /// ```
  String get pagesBody =>
      """Klokkeappen er ei rekkje sider i fullskjerm under éin tittel. Det finst ingen meny å opne.""";

  /// ```dart
  /// "Sveip til sides for å flytte deg mellom lista, fotoveggen, notatveggen og kontosida."
  /// ```
  String get pagesStep1 =>
      """Sveip til sides for å flytte deg mellom lista, fotoveggen, notatveggen og kontosida.""";

  /// ```dart
  /// "Strekane under tittelen seier kor mange sider det er og kva for ei du er på."
  /// ```
  String get pagesStep2 =>
      """Strekane under tittelen seier kor mange sider det er og kva for ei du er på.""";

  /// ```dart
  /// "Sveip inn frå kanten av skjermen for å gå ut att av alt du har opna."
  /// ```
  String get pagesStep3 =>
      """Sveip inn frå kanten av skjermen for å gå ut att av alt du har opna.""";

  /// ```dart
  /// "Tittelen namngjev alltid sida du er på, og linja under namngjev gruppa den midtre rada høyrer til."
  /// ```
  String get pagesNote =>
      """Tittelen namngjev alltid sida du er på, og linja under namngjev gruppa den midtre rada høyrer til.""";

  /// ```dart
  /// "Byt liste"
  /// ```
  String get listsTitle => """Byt liste""";

  /// ```dart
  /// "Trykk på tittelen øvst"
  /// ```
  String get listsSubtitle => """Trykk på tittelen øvst""";

  /// ```dart
  /// "Namnet øvst på skjermen er ein knapp. Eit trykk opnar dei to tinga du ville forlate ei liste for."
  /// ```
  String get listsBody =>
      """Namnet øvst på skjermen er ein knapp. Eit trykk opnar dei to tinga du ville forlate ei liste for.""";

  /// ```dart
  /// "Trykk på listenamnet øvst på skjermen."
  /// ```
  String get listsStep1 => """Trykk på listenamnet øvst på skjermen.""";

  /// ```dart
  /// "To knappar fell ned under han, «Start handel» og «Byt liste»."
  /// ```
  String get listsStep2 =>
      """To knappar fell ned under han, «Start handel» og «Byt liste».""";

  /// ```dart
  /// "Trykk «Byt liste» og vel ei anna, eller «Alle lister» for å sjå alt på ein gong."
  /// ```
  String get listsStep3 =>
      """Trykk «Byt liste» og vel ei anna, eller «Alle lister» for å sjå alt på ein gong.""";

  /// ```dart
  /// "Knappane fell saman av seg sjølve etter nokre sekund, så eit uhell på tittelen kostar ingenting."
  /// ```
  String get listsNote =>
      """Knappane fell saman av seg sjølve etter nokre sekund, så eit uhell på tittelen kostar ingenting.""";

  /// ```dart
  /// "Gå ein handletur"
  /// ```
  String get shoppingTitle => """Gå ein handletur""";

  /// ```dart
  /// "Gå butikkane med telefonen i lomma"
  /// ```
  String get shoppingSubtitle => """Gå butikkane med telefonen i lomma""";

  /// ```dart
  /// "Ein handletur gjer klokka til ein handlefølgjesvein. Sidene blir dei du vil ha i ein gang, og husstanden kan følgje med."
  /// ```
  String get shoppingBody =>
      """Ein handletur gjer klokka til ein handlefølgjesvein. Sidene blir dei du vil ha i ein gang, og husstanden kan følgje med.""";

  /// ```dart
  /// "Trykk på tittelen, så «Start handel». Vel listene, butikkane, og om husfolka ser turen."
  /// ```
  String get shoppingStep1 =>
      """Trykk på tittelen, så «Start handel». Vel listene, butikkane, og om husfolka ser turen.""";

  /// ```dart
  /// "Sidene blir sjølve turen, ei for kor langt han er komen, ei for lista, ei for det kjøpte og ei for det hoppa over."
  /// ```
  String get shoppingStep2 =>
      """Sidene blir sjølve turen, ei for kor langt han er komen, ei for lista, ei for det kjøpte og ei for det hoppa over.""";

  /// ```dart
  /// "Kryss av undervegs. Det du hoppar over landar på si eiga side og går tilbake på lista med eit trykk."
  /// ```
  String get shoppingStep3 =>
      """Kryss av undervegs. Det du hoppar over landar på si eiga side og går tilbake på lista med eit trykk.""";

  /// ```dart
  /// "Når du forlèt ein butikk, spør klokka kva kassa tok, og sender deg vidare til neste."
  /// ```
  String get shoppingStep4 =>
      """Når du forlèt ein butikk, spør klokka kva kassa tok, og sender deg vidare til neste.""";

  /// ```dart
  /// "Etter den siste butikken viser «Fullfør handelen» summen før noko blir avslutta."
  /// ```
  String get shoppingStep5 =>
      """Etter den siste butikken viser «Fullfør handelen» summen før noko blir avslutta.""";

  /// ```dart
  /// "Eit trykk på ein butikk på framdriftssida flyttar turen rett dit, bakover like godt som framover, så ein feilveg er ei retting og ikkje ein ny start."
  /// ```
  String get shoppingNote =>
      """Eit trykk på ein butikk på framdriftssida flyttar turen rett dit, bakover like godt som framover, så ein feilveg er ei retting og ikkje ein ny start.""";

  /// ```dart
  /// "Vri på krona"
  /// ```
  String get crownTitle => """Vri på krona""";

  /// ```dart
  /// "Rull lista, eller bla i sidene"
  /// ```
  String get crownSubtitle => """Rull lista, eller bla i sidene""";

  /// ```dart
  /// "Å vri på krona eller den dreibare ramma rullar lista framfor deg, og held fingeren unna det du les."
  /// ```
  String get crownBody =>
      """Å vri på krona eller den dreibare ramma rullar lista framfor deg, og held fingeren unna det du les.""";

  /// ```dart
  /// "Vri på krona for å gå gjennom lista ei rad om gongen. Rada ho landar på er den eit trykk verkar på."
  /// ```
  String get crownStep1 =>
      """Vri på krona for å gå gjennom lista ei rad om gongen. Rada ho landar på er den eit trykk verkar på.""";

  /// ```dart
  /// "Vil du at ei vriding skal bla i sider i staden, opna «Konto», så «Innstillingar», så «Krone» på klokka."
  /// ```
  String get crownStep2 =>
      """Vil du at ei vriding skal bla i sider i staden, opna «Konto», så «Innstillingar», så «Krone» på klokka.""";

  /// ```dart
  /// "Ei vriding gjer éin ting om gongen. Gjev du krona til sidene, blir lister rulla med fingeren åleine."
  /// ```
  String get crownNote =>
      """Ei vriding gjer éin ting om gongen. Gjev du krona til sidene, blir lister rulla med fingeren åleine.""";

  /// ```dart
  /// "Ho verkar utan dekning"
  /// ```
  String get offlineTitle => """Ho verkar utan dekning""";

  /// ```dart
  /// "Hald fram med å krysse av i kjøledisken"
  /// ```
  String get offlineSubtitle => """Hald fram med å krysse av i kjøledisken""";

  /// ```dart
  /// "Klokka held sin eigen kopi av husstanden, så ho opnar og verkar utan noko som helst i rekkjevidd. Ingen telefon, ingen trådlaus nett, inga dataavtale på klokka."
  /// ```
  String get offlineBody =>
      """Klokka held sin eigen kopi av husstanden, så ho opnar og verkar utan noko som helst i rekkjevidd. Ingen telefon, ingen trådlaus nett, inga dataavtale på klokka.""";

  /// ```dart
  /// "Ein liten prikk øvst på skjermen tyder at alt du har gjort er lagra."
  /// ```
  String get offlineStep1 =>
      """Ein liten prikk øvst på skjermen tyder at alt du har gjort er lagra.""";

  /// ```dart
  /// "Ei sky med eit tal ved sida av tyder at så mange endringar ventar på samband."
  /// ```
  String get offlineStep2 =>
      """Ei sky med eit tal ved sida av tyder at så mange endringar ventar på samband.""";

  /// ```dart
  /// "Dei går ut av seg sjølve i det klokka er innanfor rekkjevidd att. Det er ingenting å trykkje på."
  /// ```
  String get offlineStep3 =>
      """Dei går ut av seg sjølve i det klokka er innanfor rekkjevidd att. Det er ingenting å trykkje på.""";

  /// ```dart
  /// "Ha ei liste eitt sveip unna"
  /// ```
  String get tileTitle => """Ha ei liste eitt sveip unna""";

  /// ```dart
  /// "Legg til Pantry-ruta"
  /// ```
  String get tileSubtitle => """Legg til Pantry-ruta""";

  /// ```dart
  /// "Ruter er skjermane ved sida av urskiva. Pantry gjev ut ei som namngjev listene dine, så ei liste er eitt sveip unna i staden for ein appstart."
  /// ```
  String get tileBody =>
      """Ruter er skjermane ved sida av urskiva. Pantry gjev ut ei som namngjev listene dine, så ei liste er eitt sveip unna i staden for ein appstart.""";

  /// ```dart
  /// "Frå urskiva, sveip til sides til du kjem til rutene."
  /// ```
  String get tileStep1 =>
      """Frå urskiva, sveip til sides til du kjem til rutene.""";

  /// ```dart
  /// "Hald inne, trykk på plussen, og vel Pantry frå lista."
  /// ```
  String get tileStep2 =>
      """Hald inne, trykk på plussen, og vel Pantry frå lista.""";

  /// ```dart
  /// "Trykk på ei liste på ruta for å opne appen rett på henne."
  /// ```
  String get tileStep3 =>
      """Trykk på ei liste på ruta for å opne appen rett på henne.""";
}

class TourMessagesNn extends TourMessages {
  final MessagesNn _parent;
  const TourMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Byt liste her"
  /// ```
  String get switcherTitle => """Byt liste her""";

  /// ```dart
  /// "Trykk på namnet til lista for å gå til ei anna liste, eller for å lage ei ny."
  /// ```
  String get switcherBody =>
      """Trykk på namnet til lista for å gå til ei anna liste, eller for å lage ei ny.""";

  /// ```dart
  /// "Legg til ei oppføring"
  /// ```
  String get composeTitle => """Legg til ei oppføring""";

  /// ```dart
  /// "Skriv noko du treng her og legg det til. Brikkene over set kategori, mengd og meir."
  /// ```
  String get composeBody =>
      """Skriv noko du treng her og legg det til. Brikkene over set kategori, mengd og meir.""";

  /// ```dart
  /// "Alt i éin meny"
  /// ```
  String get menuTitle => """Alt i éin meny""";

  /// ```dart
  /// "Hald inne på oppføringa for å sjå alt du kan gjere med henne."
  /// ```
  String get menuBodyTouch =>
      """Hald inne på oppføringa for å sjå alt du kan gjere med henne.""";

  /// ```dart
  /// "Høgreklikk på oppføringa for å sjå alt du kan gjere med henne."
  /// ```
  String get menuBodyPointer =>
      """Høgreklikk på oppføringa for å sjå alt du kan gjere med henne.""";

  /// ```dart
  /// "Sveip for snarhandlingar"
  /// ```
  String get swipeTitle => """Sveip for snarhandlingar""";

  /// ```dart
  /// "Sveip oppføringa mot høgre for å hake henne av, eller mot venstre for å fjerne eller arkivere henne. Sveip heilt over for å gjere det med ein gong."
  /// ```
  String get swipeBody =>
      """Sveip oppføringa mot høgre for å hake henne av, eller mot venstre for å fjerne eller arkivere henne. Sveip heilt over for å gjere det med ein gong.""";

  /// ```dart
  /// "Snarhandlingar når du peikar"
  /// ```
  String get hoverTitle => """Snarhandlingar når du peikar""";

  /// ```dart
  /// "Peik på oppføringa, så dukkar snarhandlingane opp i hjørnet hennar."
  /// ```
  String get hoverBody =>
      """Peik på oppføringa, så dukkar snarhandlingane opp i hjørnet hennar.""";

  /// ```dart
  /// "Menyen til lista"
  /// ```
  String get listMenuTitle => """Menyen til lista""";

  /// ```dart
  /// "Trykk på ⋮ for sortering og vising, å velje oppføringar, innstillingane til lista, og kategoriane, butikkane og etikettane hennar."
  /// ```
  String get listMenuBody =>
      """Trykk på ⋮ for sortering og vising, å velje oppføringar, innstillingane til lista, og kategoriane, butikkane og etikettane hennar.""";

  /// ```dart
  /// "Tel det du har"
  /// ```
  String get stockStepperTitle => """Tel det du har""";

  /// ```dart
  /// "Trykk på − eller + for å telje ein og ein. Hald inne − når alt er borte, eller hald inne + for å fylle opp att til maks."
  /// ```
  String get stockStepperBody =>
      """Trykk på − eller + for å telje ein og ein. Hald inne − når alt er borte, eller hald inne + for å fylle opp att til maks.""";

  /// ```dart
  /// "Skriv inn ei mengd"
  /// ```
  String get stockAmountTitle => """Skriv inn ei mengd""";

  /// ```dart
  /// "Hald inne mengda for å skrive ho inn for hand."
  /// ```
  String get stockAmountBody =>
      """Hald inne mengda for å skrive ho inn for hand.""";

  /// ```dart
  /// "I vogna?"
  /// ```
  String get tripCheckTitle => """I vogna?""";

  /// ```dart
  /// "Sveip oppføringa mot høgre for å hake henne av."
  /// ```
  String get tripCheckBodyTouch =>
      """Sveip oppføringa mot høgre for å hake henne av.""";

  /// ```dart
  /// "Dra oppføringa mot høgre for å hake henne av."
  /// ```
  String get tripCheckBodyPointer =>
      """Dra oppføringa mot høgre for å hake henne av.""";

  /// ```dart
  /// "Ikkje denne gongen?"
  /// ```
  String get tripDropTitle => """Ikkje denne gongen?""";

  /// ```dart
  /// "Sveip oppføringa mot venstre for å ta henne ut av denne handleturen. Ho blir verande på lista di."
  /// ```
  String get tripDropBodyTouch =>
      """Sveip oppføringa mot venstre for å ta henne ut av denne handleturen. Ho blir verande på lista di.""";

  /// ```dart
  /// "Dra oppføringa mot venstre for å ta henne ut av denne handleturen. Ho blir verande på lista di."
  /// ```
  String get tripDropBodyPointer =>
      """Dra oppføringa mot venstre for å ta henne ut av denne handleturen. Ho blir verande på lista di.""";

  /// ```dart
  /// "Skjønar"
  /// ```
  String get gotIt => """Skjønar""";

  /// ```dart
  /// "Treng du meir enn eit namn?"
  /// ```
  String get expandTitle => """Treng du meir enn eit namn?""";

  /// ```dart
  /// "Utvid leggje til-feltet til det fulle skjemaet for mengd, kategori, notat og meir."
  /// ```
  String get expandBody =>
      """Utvid leggje til-feltet til det fulle skjemaet for mengd, kategori, notat og meir.""";

  /// ```dart
  /// "Alt for denne lista"
  /// ```
  String get gridMenuTitle => """Alt for denne lista""";

  /// ```dart
  /// "Kvar flis er ei gruppe. Trykk på ho for å sjå kva som er i ho, eller for å gjere det med ein gong."
  /// ```
  String get gridMenuBody =>
      """Kvar flis er ei gruppe. Trykk på ho for å sjå kva som er i ho, eller for å gjere det med ein gong.""";

  /// ```dart
  /// "Vel"
  /// ```
  String get selectionTitle => """Vel""";

  /// ```dart
  /// "Trykk på oppføringar for å velje eller fjerne dei. Linja nedst verkar på alt som er valt."
  /// ```
  String get selectionBodyTouch =>
      """Trykk på oppføringar for å velje eller fjerne dei. Linja nedst verkar på alt som er valt.""";

  /// ```dart
  /// "Klikk på oppføringar for å velje eller fjerne dei. Knappane her oppe verkar på alt som er valt."
  /// ```
  String get selectionBodyPointer =>
      """Klikk på oppføringar for å velje eller fjerne dei. Knappane her oppe verkar på alt som er valt.""";

  /// ```dart
  /// "Søket er her nede"
  /// ```
  String get navSearchTitle => """Søket er her nede""";

  /// ```dart
  /// "Søket ligg nedst, innan rekkjevidd for tommelen. Trykk på det for å søkje i denne lista. Du kan velje kva desse knappane held i Innstillingar."
  /// ```
  String get navSearchBody =>
      """Søket ligg nedst, innan rekkjevidd for tommelen. Trykk på det for å søkje i denne lista. Du kan velje kva desse knappane held i Innstillingar.""";

  /// ```dart
  /// "Søk og filtrer"
  /// ```
  String get searchFieldTitle => """Søk og filtrer""";

  /// ```dart
  /// "Skriv ord i kva rekkjefølgje du vil, med eller utan aksentar. Skriv eit filter som etikett:viktig eller butikk:rema og trykk mellomrom for å gjere det til eit filter."
  /// ```
  String get searchFieldBody =>
      """Skriv ord i kva rekkjefølgje du vil, med eller utan aksentar. Skriv eit filter som etikett:viktig eller butikk:rema og trykk mellomrom for å gjere det til eit filter.""";
}

class ImageActionsMessagesNn extends ImageActionsMessages {
  final MessagesNn _parent;
  const ImageActionsMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Last ned"
  /// ```
  String get download => """Last ned""";

  /// ```dart
  /// "Del"
  /// ```
  String get share => """Del""";

  /// ```dart
  /// "Hentar biletet…"
  /// ```
  String get preparing => """Hentar biletet…""";

  /// ```dart
  /// "Biletet er lagra"
  /// ```
  String get saved => """Biletet er lagra""";

  /// ```dart
  /// "Klarte ikkje å lagre biletet"
  /// ```
  String get saveFailed => """Klarte ikkje å lagre biletet""";

  /// ```dart
  /// "Klarte ikkje å dele biletet"
  /// ```
  String get shareFailed => """Klarte ikkje å dele biletet""";
}

class SharingMessagesNn extends SharingMessages {
  final MessagesNn _parent;
  const SharingMessagesNn(this._parent) : super(_parent);

  /// ```dart
  /// "Del med folk"
  /// ```
  String get action => """Del med folk""";

  /// ```dart
  /// "Delt med"
  /// ```
  String get title => """Delt med""";

  /// ```dart
  /// "Folk du deler med, kan sjå dette sjølv om dei elles ikkje kunne. Berre folk i dette huset kan leggjast til."
  /// ```
  String get hint =>
      """Folk du deler med, kan sjå dette sjølv om dei elles ikkje kunne. Berre folk i dette huset kan leggjast til.""";

  /// ```dart
  /// "Vel kven i huset som kan sjå denne lista, og om dei kan endre ho"
  /// ```
  String get listHint =>
      """Vel kven i huset som kan sjå denne lista, og om dei kan endre ho""";

  /// ```dart
  /// "Ikkje delt med nokon"
  /// ```
  String get empty => """Ikkje delt med nokon""";

  /// ```dart
  /// "Legg til ein person"
  /// ```
  String get add => """Legg til ein person""";

  /// ```dart
  /// "Del med"
  /// ```
  String get addTitle => """Del med""";

  /// ```dart
  /// "Ingen andre i huset å dele med"
  /// ```
  String get noOneToAdd => """Ingen andre i huset å dele med""";

  /// ```dart
  /// "Kan sjå"
  /// ```
  String get canView => """Kan sjå""";

  /// ```dart
  /// "Kan endre"
  /// ```
  String get canEdit => """Kan endre""";

  /// ```dart
  /// "Slutt å dele med ${name}"
  /// ```
  String remove(String name) => """Slutt å dele med ${name}""";

  /// ```dart
  /// "Delinga er oppdatert"
  /// ```
  String get saved => """Delinga er oppdatert""";

  /// ```dart
  /// "Klarte ikkje å hente kven dette er delt med"
  /// ```
  String get loadFailed => """Klarte ikkje å hente kven dette er delt med""";

  /// ```dart
  /// "Klarte ikkje å endre kven dette er delt med"
  /// ```
  String get saveFailed => """Klarte ikkje å endre kven dette er delt med""";

  /// ```dart
  /// "Du kan ikkje endre kven dette er delt med"
  /// ```
  String get notAllowed => """Du kan ikkje endre kven dette er delt med""";

  /// ```dart
  /// "Du kan berre dele med folk i dette huset"
  /// ```
  String get notMember => """Du kan berre dele med folk i dette huset""";
}

Map<String, String> get messagesNnMap => {
  """common.scopeFilter""": """Vis""",
  """common.scopeEverything""": """Alt""",
  """common.scopeGlobalOnly""": """Berre globale""",
  """common.appTitle""": """Pantry""",
  """common.add""": """Legg til""",
  """common.cancel""": """Avbryt""",
  """common.delete""": """Slett""",
  """common.save""": """Lagre""",
  """common.retry""": """Prøv på nytt""",
  """common.refresh""": """Oppfrisk""",
  """common.logout""": """Logg ut""",
  """common.loading""": """Lastar...""",
  """common.error""": """Feil""",
  """common.copy""": """Kopier""",
  """common.copied""": """Kopiert""",
  """common.closeDialog""": """Ferdig""",
  """common.dismiss""": """Lukk""",
  """common.remove""": """Fjern""",
  """common.noSearchResults""": """Ingenting passar med søket.""",
  """common.selectAll""": """Vel alle""",
  """common.clearSelection""": """Fjern utvalet""",
  """common.select""": """Vel""",
  """common.search""": """Søk""",
  """common.clear""": """Tøm""",
  """common.more""": """Meir""",
  """common.sort""": """Sorter""",
  """common.permissionDenied""": """Du har ikkje tilgang til å gjere det""",
  """common.noAccessTitle""": """Ingen tilgang""",
  """common.noAccessBody""":
      """Du har ikkje tilgang til noko i dette huset enno. Ein administrator kan gi deg tilgang gjennom Pantry-nettappen.""",
  """common.sessionExpiredTitle""": """Innlogginga har gått ut""",
  """common.sessionExpiredBody""":
      """Tenaren godtek ikkje innlogginga di lenger. Dataa dine er framleis her, og alle endringar ventar til du loggar inn att.""",
  """common.signInAgain""": """Logg inn att""",
  """common.serverMovedTitle""": """Tenaradressa er endra""",
  """common.serverMovedUnknownBody""":
      """Tenaren din sender endringar vidare til ei anna adresse, så dei kan ikkje lagrast. Dei ventar her til du loggar inn att med den gjeldande adressa til tenaren.""",
  """common.useNewAddress""": """Bruk ny adresse""",
  """login.connectToNextcloud""": """Koble til Nextcloud-instansen din""",
  """login.serverUrl""": """Tenaradresse""",
  """login.serverUrlHint""": """sky.example.com""",
  """login.connect""": """Koble til""",
  """login.waitingForAuth""": """Ventar på autentisering...
Fullfør innlogginga i nettlesaren din.""",
  """login.couldNotConnect""":
      """Kunne ikkje koble til tenaren. Sjekk at adressa er korrekt.""",
  """login.loginFailed""": """Innlogginga mislukkast. Prøv igjen.""",
  """login.seeDetails""": """Sjå detaljar""",
  """login.errorDetailsTitle""": """Feildetaljar""",
  """login.untrustedCertTitle""": """Sertifikat ikkje godkjent""",
  """login.untrustedCertWarning""":
      """Berre stol på sertifikatet viss du kjennar att fingeravtrykket. Å stole på eit sertifikat frå nokon uvedkommande kan la ein angripar lese trafikken din.""",
  """login.trustCertificate""": """Stol på sertifikat""",
  """login.certFingerprint""": """SHA-256 fingeravtrykk""",
  """login.certSubject""": """Emne""",
  """login.certIssuer""": """Utstedt av""",
  """login.certValidity""": """Gyldig""",
  """login.useAppPassword""": """Logg inn med eit app-passord i stadenfor""",
  """login.useBrowserLogin""": """Logg inn med nettlesaren i stadenfor""",
  """login.username""": """Brukarnamn""",
  """login.appPassword""": """App passord""",
  """login.appPasswordHelp""":
      """Lag eit app passord i Nextcloud under Innstillingar → Sikkerheit → Einingar & sesjonar. Bruk dette viss nettlesaren ikkje vil opne eller tenaren brukar eit sjølvsignert sertifikat.""",
  """login.appPasswordMissing""": """Skriv inn brukarnamn og app passord.""",
  """login.signIn""": """Logg inn""",
  """login.couldNotReachServer""":
      """Kunne ikkje kople til tenaren. Sjekk adressa og nettverk- eller VPN-tilkoblinga di.""",
  """login.connectionTimeout""":
      """Tenaren tok for lang tid til å svare. Sjekk adressa og nettverk- eller VPN-tilkoblinga di.""",
  """login.couldNotSaveSignIn""":
      """Du er logga inn, men denne eininga klarte ikkje å lagre innlogginga. Tøm lagringa til Pantry i innstillingane på eininga, og logg inn på nytt.""",
  """login.certProbeFailed""":
      """Klarte ikkje å lese sertifikatet til tenaren for å bekrefte det. Tilkoblinga kan vere ustabil, eller tenaren kan vere utilgjengeleg.""",
  """home.noHouses""": """Ingen hus enno.""",
  """home.noHousesBody""":
      """Hus er eit område for hushaldninga di. Opprett ditt fyrste hus for å kunne leggje til lister, bilete og notat.""",
  """home.createHouse""": """Opprett hus""",
  """home.houseName""": """Namn på hus""",
  """home.houseDescription""": """Skildring (valfritt)""",
  """home.createHouseFailed""": """Klarte ikkje opprette hus""",
  """home.failedToLoadHouses""": """Klarte ikkje laste hus""",
  """home.serverAppMissingTitle""": """Pantry er ikkje installert""",
  """home.serverAppMissingBody""":
      """Denne appen er ein klient for Pantry-appen i Nextcloud. Det ser ut til at Pantry ikkje er installert på tenaren din enno. Spør administratoren om dei kan installere den frå Nextcloud app-butikken, eller installer den sjølv viss du har administratortilgang.""",
  """home.openAppStore""": """Opne Nextcloud appar""",
  """home.learnMore""": """Lær meir""",
  """nav.checklists""": """Sjekkliste""",
  """nav.checklist""": """Sjekkliste""",
  """nav.lists""": """Lister""",
  """nav.list""": """Liste""",
  """nav.photoBoard""": """Fotovegg""",
  """nav.notesWall""": """Notatvegg""",
  """widget.chooseListsTitle""": """Vel lister""",
  """widget.chooseListsSubtitle""": """Vel kva lister denne widgeten viser.""",
  """widget.chooseListTitle""": """Vel ei liste""",
  """widget.chooseListSubtitle""": """Vel lista denne widgeten viser.""",
  """widget.noLists""": """Ingen lister tilgjengelege.""",
  """widget.hideCheckbox""": """Gøym avkryssingsboksar""",
  """widget.hideCheckboxBody""":
      """Trykk på ein ting for å krysse han av. Trykk der avkryssingsboksen var for å opne tingen.""",
  """onboarding.next""": """Neste""",
  """onboarding.back""": """Tilbake""",
  """onboarding.skip""": """Hopp over""",
  """onboarding.done""": """Kom i gang""",
  """onboarding.welcomeUpdateTitle""": """Kva er nytt""",
  """onboarding.checklistsRedesignTitle""":
      """Sjekklister har fått ein ny utsjånad""",
  """onboarding.checklistsRedesignBody""":
      """Sjekklistesida har blit bygga opp på nytt med eit reinare oppsett, raskare måtar å leggje til oppføringar og hurtighandlingar på kvar rad. Dei neste sidene tek deg gjennom kva som er nytt.""",
  """onboarding.checklistSelectorTitle""": """Byt lister på toppen""",
  """onboarding.checklistSelectorBody""":
      """Trykk på eit namnet eller ikonet til ei liste på toppen av skjermen for å byte mellom lister eller opprette ei ny liste.""",
  """onboarding.checklistSelectorHint""": """Trykk for å byte lister""",
  """onboarding.mockListGroceries""": """Daglegvarer""",
  """onboarding.mockListHardware""": """Jernvarebutikk""",
  """onboarding.mockListWeekend""": """Helgetur""",
  """onboarding.newListLabel""": """Ny liste""",
  """onboarding.swipeActionsTitle""": """Sveip for snarhandlingar""",
  """onboarding.swipeActionsBody""":
      """Sveip ei oppføring mot høgre for å hake henne av, eller mot venstre for å fjerne eller arkivere henne. Sveip heilt over for å gjere det med ein gong, med Angre rett for handa om det var eit mistak.""",
  """onboarding.swipeActionsHint""": """Sveip mot venstre""",
  """onboarding.swipeActionsHintBack""": """Sveip mot høgre""",
  """onboarding.swipeActionsHintFull""": """Sveip heilt over""",
  """onboarding.contextMenuTitle""": """Alt i éin meny""",
  """onboarding.contextMenuBody""":
      """Hald inne på ei oppføring, ei liste, eit notat eller eit bilete for å sjå alt du kan gjere med det. Med mus høgreklikkar du i staden.""",
  """onboarding.contextMenuHintTouch""": """Hald inne""",
  """onboarding.addItemsTitle""":
      """Ein raskare måte å leggje til oppføringar""",
  """onboarding.addItemsBody""":
      """Trykk på feltet ved bunnen for å skrive inn ei ny oppføring, merk det med ein kategori, mengd, gjentaking eller bilete ved å bruke brikkene over.""",
  """onboarding.mockComposeListName""": """Daglegvarer""",
  """onboarding.progressHeroTitle""": """Skjul framgangskortet""",
  """onboarding.progressHeroBody""":
      """Treng du ikkje framdriftsringen på toppen? Sveip den bort.""",
  """onboarding.progressHeroHint""": """Sveip for å avvise""",
  """onboarding.progressHeroDismissTitle""": """Skjul framgangskortet""",
  """onboarding.progressHeroDismissBody""":
      """Treng du ikkje framdriftsringen på toppen? Trykk på X-en på kortet for å skjule det.""",
  """onboarding.widgetListsTitle""": """Vel lister for skjermelementet""",
  """onboarding.widgetListsBody""":
      """Legg skjermelementet til Pantry på heimskjermen for å sjå kor mange oppføringar som er igjen på kvar liste utan å opne appen.""",
  """onboarding.widgetListsActionLabel""": """Vel lister""",
  """onboarding.widgetListsWidgetTitle""": """Pantry""",
  """onboarding.widgetListsWidgetEmpty""": """Ferdig""",
  """onboarding.pinnedNotesTitle""": """Hald viktige notat på toppen""",
  """onboarding.pinnedNotesBody""":
      """Fest eit notat frå menyen til notatet – hald inne eller høgreklikk – så det blir liggjande øvst på notatveggen, over nyare notat.""",
  """onboarding.mockPinnedNoteTitle""": """Wi-Fi passord""",
  """onboarding.mockPinnedNoteContent""": """Nettverk: Heime
Passord: pantry""",
  """onboarding.mockItemName""": """Tomat""",
  """onboarding.mockItemQuantity""": """x2""",
  """onboarding.mockItemCategory""": """Meieriprodukt""",
  """onboarding.mockHardwareItemName""": """Lyspærer""",
  """onboarding.mockBulkItemThird""": """Mjølk""",
  """onboarding.mockBulkItemFourth""": """Brød""",
  """onboarding.allListsTitle""": """Alt i ei visning""",
  """onboarding.allListsBody""":
      """Opne «Alle lister»-visninga frå listebytaren for å sjå oppføringar frå alle listene dine samla. Når du legg til ein oppføring her vil du bli spurd om kva liste du vil putte det i, det kan du velje frå «Liste»-brikka.""",
  """onboarding.bulkAddTitle""": """Legg til mange oppføringar på ein gang""",
  """onboarding.bulkAddBody""":
      """Slå på «fleire» og tekstfeltet blir til eit felt med fleire linjer, og kvar linje blir sin eigen oppføring. Nyttig når du limar inn eller skriv ned ei heil handleliste.""",
  """onboarding.bulkSelectTitle""":
      """Utfør handlingar på fleire oppføringar om gangen""",
  """onboarding.bulkSelectBody""":
      """Vel «Vel» i menyen til ei oppføring – eller «Vel oppføringar» i listemenyen – for å byrje å velje, og flytt, kopier, set kategori på eller slett alt du valde på ein gong.""",
  """onboarding.barcodeScanTitle""":
      """Skann ein strekkode for å legge til oppføringar""",
  """onboarding.barcodeScanBody""":
      """Trykk på skanneknappen i tilleggsfeltet og rett kameraet mot strekkoden på eit produkt. Pantry slår opp namn, kategori og bilete og fyller dei inn for deg - eller skriv nummeret inn for hand. Den første skanninga av eit produkt gjer oppslaget, etter det er det momentant for alle i huset ditt.""",
  """onboarding.barcodeScanMockName""": """Coca-Cola Zero""",
  """onboarding.barcodeScanMockCategory""": """Drikke""",
  """onboarding.priceTitle""": """Legg til prisar på oppføringane dine""",
  """onboarding.priceBody""":
      """Gje ei kvar oppføring ein pris – eit enkelt beløp eller eit område – i valutaen du vil. Han vert vist som ein brikke på oppføringa, og du kan filtrere lista etter pris for å halde deg innanfor budsjettet.""",
  """onboarding.priceMockName""": """Olivenolje""",
  """onboarding.shoppingIntroTitle""": """Handle butikk for butikk""",
  """onboarding.shoppingIntroBody""":
      """Start ein handletur over listene dine, gå gjennom kvar butikk i rekkjefølgje og kryss av varer undervegs — med ei løpande prissum.""",
  """onboarding.shoppingMockStoreActive""": """Supermarknad""",
  """onboarding.shoppingMockStoreNext""": """Apotek""",
  """onboarding.categoryScopeTitle""": """Kategoriar per liste""",
  """onboarding.categoryScopeBody""":
      """Hald ein kategori på éi liste, eller gjer han global så han dukkar opp på alle listene. Nye kategoriar er globale om du ikkje vel ei liste.""",
  """onboarding.categoryScopeGlobalCaption""": """Synest på alle listene""",
  """onboarding.categoryScopeScopedCaption""":
      """Synest berre på denne lista""",
  """onboarding.customFieldsTitle""": """Dine eigne felt""",
  """onboarding.customFieldsBody""":
      """Hald styr på detaljane som betyr noko for deg — ein utløpsdato, ein gang, ein storleik. Lag eit felt éin gong for heile huset eller for éi liste, så dukkar det opp på kvar vare.""",
  """onboarding.customFieldsMockExpiry""": """Utløp""",
  """onboarding.customFieldsMockExpiryValue""": """12. sep.""",
  """onboarding.customFieldsMockAisle""": """Gang""",
  """onboarding.customFieldsMockAisleValue""": """Meieri""",
  """onboarding.customFieldsTypesCaption""":
      """Vel typen som passar til det du noterer.""",
  """onboarding.watchTitle""": """Pantry på handleddet""",
  """onboarding.watchBody""":
      """Det finst ein Wear OS-app. Listene, notata og fotoveggen din på klokka, heilt utan dekning — og handleturar du kan gå med telefonen i lomma.""",
  """onboarding.joinTripTitle""": """Handle saman""",
  """onboarding.joinTripBody""":
      """Når nokon i huset er ute og handlar, tilbyr eit banner deg handleturen deira i staden for ein til av din eigen. De går han saman — det ein av dykk kryssar av, er borte for den andre.""",
  """onboarding.joinTripMockHousemate""": """Dana""",
  """onboarding.joinTripHow""":
      """Alt i gang med din eigen? Blir du med, blir han først lagra i historikken din. Går du ut av ein handletur du blei med på, held han fram for alle som er att i han.""",
  """onboarding.inventoryTitle""": """Vit kva som er i skapet""",
  """onboarding.inventoryBody""":
      """Lager held styr på kor mykje du har av kvar ting og når det går ut. Tel ned mengdene medan du brukar dei, og Pantry merkjer det som minkar eller snart går ut.""",
  """onboarding.inventoryHow""":
      """Gje eit lager ei påfyllingsliste i innstillingane, så kjem alt som minkar eller går ut på ho av seg sjølv. Kryss det av i butikken, og lageret blir fylt opp att.""",
  """onboarding.inventoryMockEggs""": """Egg""",
  """onboarding.inventoryMockMilk""": """Mjølk""",
  """onboarding.inventoryMockFlour""": """Mjøl""",
  """onboarding.templateTitle""": """Malar for det du alltid kjøper""",
  """onboarding.templateBody""":
      """Ta vare på varene du legg til om att og om att i ein mal. Knyt han til ei liste, så føreslår skriving der varene hans, med alle detaljar.""",
  """onboarding.templateMockName""": """Vekehandel""",
  """onboarding.templateMockTyped""": """Mj""",
  """onboarding.templateMockFirst""": """Mjølk""",
  """onboarding.templateMockSecond""": """Mjøl""",
  """onboarding.smartInputTitle""": """Skriv det slik du seier det""",
  """onboarding.smartInputBody""":
      """Skriv "2 L mjølk", så fyller Pantry inn mengda og føreslår ein kategori ut frå kva hushaldet ditt valde for varen før. Det du skriv eller vel sjølv, går alltid føre.""",
  """onboarding.smartInputMockTyped""": """2 L mjølk""",
  """onboarding.smartInputMockName""": """mjølk""",
  """onboarding.smartInputMockAmount""": """2 L""",
  """onboarding.smartInputMockCategory""": """Meieri""",
  """onboarding.dev.showOnboarding""": """Vis oppstartshjelp""",
  """onboarding.dev.pickLastSeenTitle""": """Førehandsvis kva som er nytt""",
  """onboarding.dev.pickLastSeenBody""":
      """Vel ei plattform og versjonen: du ser nyheitene og omvisingane den som oppdaterer til ho får der.""",
  """onboarding.dev.neverSeen""": """Aldri sett (ny brukar)""",
  """onboarding.dev.platformAndroid""": """Android""",
  """onboarding.dev.platformIphone""": """iPhone""",
  """onboarding.dev.platformDesktop""": """Datamaskin""",
  """onboarding.dev.previewNewUser""": """Heile omvisinga""",
  """onboarding.dev.previewNoPages""": """Ingen nyheiter""",
  """onboarding.dev.forceAllFeatures""": """Tving alle funksjonar på""",
  """onboarding.dev.sendTestNotification""": """Send ein testvarsling""",
  """onboarding.dev.pretendTouch""": """Lat som det er berøring""",
  """notificationsIntro.title""": """Hald deg oppdatert""",
  """notificationsIntro.body""":
      """Pantry kan varsle deg når nokon legg oppføringar til på lister, lastar opp bilete eller legg igjen notat. Varslingar vert henta frå din Nextcloud-tenar - ingenting blir sendt via Google eller andre tredjepartar.""",
  """notificationsIntro.bullet1""": """Varslingar for hushaldningsaktivitet""",
  """notificationsIntro.bullet2""": """Henta direkte frå tenaren""",
  """notificationsIntro.bullet3""": """Fungerer sjølv om appen er lukka""",
  """notificationsIntro.enableButton""": """Slå på varslingar""",
  """notificationsIntro.skipButton""": """Ikkje no""",
  """notificationsIntro.permissionDeniedTitle""": """Tilgang nekta""",
  """notificationsIntro.permissionDeniedBody""":
      """Du kan slå på varslingar seinare i innstillingane til appen. Om eininga di blokkerer varslingane må du endre det i innstillingane til eininga di.""",
  """notificationsIntro.ok""": """Ok""",
  """about.title""": """Om""",
  """about.developer""": """Utviklar""",
  """about.documentation""": """Dokumentasjon""",
  """about.tour""": """Ta omvisinga""",
  """about.tourConfirmBody""":
      """Dette tek deg attende til listene dine og startar omvisinga der. Dei andre tipsa, som dei for lager og handleturar, blir viste att når du kjem til dei.""",
  """about.tourConfirmStart""": """Start omvisinga""",
  """about.whatsNew""": """Kva er nytt""",
  """about.repository""": """Kjeldekode""",
  """about.nextcloudApp""": """Nextcloud-app""",
  """about.privacyPolicy""": """Personvern""",
  """about.feedback""": """Tilbakemelding og problemrapportar""",
  """about.serverVersion""": """Nextcloud tenar""",
  """about.pantryServerVersion""": """Pantry på tenar""",
  """about.versionUnknown""": """Ukjend""",
  """about.buyMeACoffee""": """Kjøp ein kaffi""",
  """settings.title""": """Innstillingar""",
  """settings.searchHint""": """Søk i innstillingane""",
  """settings.searchEmpty""": """Ingen innstillingar passar til søket.""",
  """settings.generalSection""": """Generelt""",
  """settings.generalSectionBody""": """Språk, tema og fargar""",
  """settings.interfaceSection""": """Brukargrensesnitt""",
  """settings.interfaceSectionBody""":
      """Navigasjon, lister, notat og bilete""",
  """settings.houseSection""": """Hushald""",
  """settings.houseSectionBody""":
      """Namn, tider, papirkorg, kategoriar, butikkar og meir""",
  """settings.houseCategories""": """Kategoriar""",
  """settings.houseCategoriesBody""":
      """Grupper oppføringar og vel rekkjefølgja du handlar i""",
  """settings.houseLabels""": """Etikettar""",
  """settings.houseLabelsBody""": """Merk oppføringar på tvers av listene""",
  """settings.houseCustomFields""": """Eigendefinerte felt""",
  """settings.houseCustomFieldsBody""":
      """Ekstra detaljar å halde på oppføringar""",
  """settings.houseStores""": """Butikkar""",
  """settings.houseStoresBody""": """Kvar du handlar og kva du kjøper der""",
  """settings.houseReminders""": """Handlepåminningar""",
  """settings.houseRemindersBody""":
      """Kva du skal hugse når ein handletur byrjar""",
  """settings.houseGeneral""": """Generelt""",
  """settings.houseAdminOnly""":
      """Berre administratorane i huset kan endre dette.""",
  """settings.houseDescriptionTitle""": """Skildring""",
  """settings.houseNoDescription""": """Inga skildring""",
  """settings.houseTimes""": """Tider""",
  """settings.houseTimezone""": """Tidssone""",
  """settings.houseTimezoneBody""":
      """Tidene for gjenopning og påminningar, og når kvar dag byrjar, følgjer denne tidssona.""",
  """settings.houseTimezoneSearch""": """Søk i tidssoner""",
  """settings.houseRecurrenceTime""": """Gjentakande oppføringar opnar att""",
  """settings.houseRecurrenceTimeBody""":
      """Gjentakande oppføringar blir aktuelle att rundt dette klokkeslettet, i tidssona til huset.""",
  """settings.houseRecurrenceTimeBodyServer""":
      """Gjentakande oppføringar blir aktuelle att rundt dette klokkeslettet, i tidssona til tenaren.""",
  """settings.houseFieldReminderTime""": """Datopåminningar""",
  """settings.houseFieldReminderTimeBody""":
      """Påminningar for datofelt blir sende rundt dette klokkeslettet, i tidssona til huset.""",
  """settings.houseFieldReminderTimeBodyServer""":
      """Påminningar for datofelt blir sende rundt dette klokkeslettet, i tidssona til tenaren.""",
  """settings.houseTrash""": """Papirkorg""",
  """settings.houseTrashRetention""": """Ta vare på i papirkorga""",
  """settings.houseTrashRetentionBody""":
      """Kor lenge sletta lister, oppføringar, notat og bilete blir verande i papirkorga før dei er borte for godt.""",
  """settings.houseTrashRetentionForever""": """Til dei blir fjerna""",
  """settings.houseTrashRetentionLabel""": """Dagar""",
  """settings.houseTrashRetentionHint""":
      """Med 0 blir dei verande til du fjernar dei.""",
  """settings.houseTrashRetentionInvalid""":
      """Skriv eit heiltal frå 0 til 3650.""",
  """settings.houseSaveFailed""":
      """Kunne ikkje lagre innstillingane for huset.""",
  """settings.interfaceNavigationSection""": """Navigasjon""",
  """settings.interfaceListsSection""": """Lister""",
  """settings.interfaceItemActionsSection""": """Handlingar på oppføringar""",
  """settings.interfaceAddingSection""": """Leggja til oppføringar""",
  """settings.interfaceNotesSection""": """Notat""",
  """settings.interfacePhotosSection""": """Bilete""",
  """settings.interfaceNavigationPage""": """Navigasjon og menyar""",
  """settings.interfaceNavigationPageBody""":
      """Rekkjefølgja på fanene, knappane nedst og menystil""",
  """settings.interfaceListsPageBody""":
      """Rader, trykk, sveip og å leggje til oppføringar""",
  """settings.interfaceNotesPageBody""":
      """Rekkjefølgje, trykk og langt trykk""",
  """settings.interfacePhotosPageBody""": """Trykk og langt trykk""",
  """settings.interfaceDevicePage""": """Eining""",
  """settings.interfaceDevicePageBody""": """Halde skjermen på""",
  """settings.interfaceDisplaySection""": """Vising""",
  """settings.noteTapAction""": """Trykk på eit notat""",
  """settings.noteTapActionBody""":
      """Kva som skjer når du trykkar på eit notat.""",
  """settings.noteLongPressAction""": """Langt trykk på eit notat""",
  """settings.noteLongPressActionBody""":
      """Kva som skjer når du held inne eit notat utan å dra det.""",
  """settings.photoTapAction""": """Trykk på eit bilete""",
  """settings.photoTapActionBody""":
      """Kva som skjer når du trykkar på eit bilete.""",
  """settings.photoLongPressAction""": """Langt trykk på eit bilete""",
  """settings.photoLongPressActionBody""":
      """Kva som skjer når du held inne eit bilete utan å dra det.""",
  """settings.gestureActionNames.open""": """Opne""",
  """settings.gestureActionNames.edit""": """Rediger""",
  """settings.gestureActionNames.menu""": """Vis handlingar""",
  """settings.gestureActionNames.select""": """Vel""",
  """settings.gestureActionNames.none""": """Ingenting""",
  """settings.mainButton""": """Hovudknapp""",
  """settings.mainButtonBody""": """Den store knappen nedst på skjermen.""",
  """settings.sideButton""": """Sideknapp""",
  """settings.sideButtonBody""":
      """Den vesle knappen over han, innanfor rekkjevidd for tommelen.""",
  """settings.navButtonNames.search""": """Søk""",
  """settings.navButtonNames.none""": """Ingenting""",
  """settings.navButtonNames.addNote""": """Nytt notat""",
  """settings.navButtonNames.addPhoto""": """Legg til bilete""",
  """settings.interfaceFiltersSection""": """Filter""",
  """settings.listFilters""": """Hugs filter""",
  """settings.listFiltersBody""":
      """Om sjekklister og lagerlister held på sine eigne filter.""",
  """settings.listFiltersSeparate""":
      """Skilde for sjekklister og lagerlister""",
  """settings.listFiltersSeparateHint""":
      """Kvar type liste held på filtera du vel på han.""",
  """settings.listFiltersShared""": """Delte av alle lister""",
  """settings.listFiltersSharedHint""":
      """Eit filter du vel, gjeld alle lister.""",
  """settings.defaultItemTapAction""": """Standardhandling for rad""",
  """settings.defaultItemTapActionBody""":
      """Kva som skjer når du trykkar på ei rad.""",
  """settings.itemTapActionNames.done""": """Marker som ferdig""",
  """settings.itemTapActionNames.view""": """Vis""",
  """settings.itemTapActionNames.edit""": """Rediger""",
  """settings.itemTapActionNames.none""": """Ingen""",
  """settings.defaultItemLongPressAction""":
      """Standardhandling for trykk-og-hald""",
  """settings.defaultItemLongPressActionBody""":
      """Kva som skjer når du trykkar og hald nede på ei rad""",
  """settings.itemLongPressActionHints.menu""":
      """Opnar handlingane for oppføringa. Hald inne og dra for å endre rekkjefølgja.""",
  """settings.itemLongPressActionHints.multiselect""":
      """Byrjar å velje oppføringar. Hald inne og dra for å endre rekkjefølgja.""",
  """settings.itemLongPressActionNames.menu""":
      """Vis handlingar/Endre rekkefylgje""",
  """settings.itemLongPressActionNames.multiselect""":
      """Fleirval/Endre rekkefylgje""",
  """settings.itemLongPressActionNames.done""": """Marker som ferdig""",
  """settings.itemLongPressActionNames.view""": """Vis""",
  """settings.itemLongPressActionNames.edit""": """Rediger""",
  """settings.itemLongPressActionNames.none""": """Ingen""",
  """settings.checkboxPosition""": """Posisjon for avkrysningsboks""",
  """settings.checkboxPositionBody""":
      """Kva side av rada avkrysningsboksen kjem opp på""",
  """settings.checkboxPositionNames.start""": """Start""",
  """settings.checkboxPositionNames.end""": """Slutt""",
  """settings.composeBarPosition""": """Plassering av innleggingsfeltet""",
  """settings.composeBarPositionBody""":
      """Kva kant av lista feltet for å leggja til oppføringar ligg mot""",
  """settings.composeBarPositionNames.bottom""": """Nedst""",
  """settings.composeBarPositionNames.top""": """Øvst""",
  """settings.itemView""": """Vising av element""",
  """settings.itemViewBody""":
      """Vis elementa som rader eller som eit rutenett av kort.""",
  """settings.itemViewNames.list""": """Liste""",
  """settings.itemViewNames.cards""": """Kort""",
  """settings.density""": """Listetettleik""",
  """settings.densityBody""":
      """Kor mykje plass kvar oppføring får i listene.""",
  """settings.densityHints.normal""":
      """Romslege rader som er lette å trykkje på.""",
  """settings.densityHints.dense""": """Tettare rader, så fleire får plass.""",
  """settings.densityHints.compact""":
      """Flest mogleg rader på skjermen, med mindre trykkflater.""",
  """settings.densityNames.normal""": """Normal""",
  """settings.densityNames.dense""": """Tett""",
  """settings.densityNames.compact""": """Ekstra tett""",
  """settings.swipeActions""": """Sveiphandlingar""",
  """settings.swipeActionsBody""":
      """Sveip oppføringar til éi av sidene for å vise hurtighandlingar. Når slått av vil handlingane bli flytta til ein menyknapp på kvar oppføring.""",
  """settings.swipeChecklistRight""": """Sveip til høgre i ei sjekkliste""",
  """settings.swipeChecklistLeft""": """Sveip til venstre i ei sjekkliste""",
  """settings.swipeInventoryRight""": """Sveip til høgre i eit lager""",
  """settings.swipeInventoryLeft""": """Sveip til venstre i eit lager""",
  """settings.swipeShoppingRight""": """Sveip til høgre medan du handlar""",
  """settings.swipeSideBody""": """Eit heilt sveip køyrer det med ein gong.""",
  """settings.swipeActionNames.done""": """Hak av""",
  """settings.swipeActionNames.renew""": """Forny""",
  """settings.swipeActionNames.view""": """Vis""",
  """settings.swipeActionNames.edit""": """Rediger""",
  """settings.swipeActionNames.move""": """Flytt""",
  """settings.swipeActionNames.copy""": """Kopier""",
  """settings.swipeActionNames.archive""": """Arkiver""",
  """settings.swipeActionNames.delete""": """Fjern""",
  """settings.swipeActionNames.none""": """Ingenting""",
  """settings.itemActions""": """Handlingar""",
  """settings.itemActionsBody""":
      """Vis hurtighandlingar når du peikar på ei oppføring. Når slått av vil handlingane bli flytta til ein menyknapp på kvar oppføring.""",
  """settings.listMenuStyle""": """Stil på listemenyen""",
  """settings.listMenuStyleBody""":
      """Korleis listemenyen viser handlingane sine: kort etter kategori, eller éi liste med alle handlingane.""",
  """settings.listMenuStyleHints.grid""":
      """Handlingar samla i kort etter kva dei er til.""",
  """settings.listMenuStyleHints.list""":
      """Alle handlingane i éi rulleliste.""",
  """settings.listMenuStyleNames.grid""": """Kort""",
  """settings.listMenuStyleNames.list""": """Liste""",
  """settings.truncateItemNames""": """Forkort lange oppføringsnamn""",
  """settings.truncateItemNamesBody""":
      """Hald kvart oppføringsnamn på ei enkelt linje, som sluttar med ellipse. Når slått av, bryt lange namn over fleire linjer.""",
  """settings.notesCheckedToBottom""": """Flytt avkryssa punkt nedst""",
  """settings.notesCheckedToBottomBody""":
      """Når du kryssar av eit punkt i ei sjekkliste i eit notat, blir det flytt under dei som ikkje er kryssa av. Fjernar du krysset, flyttar det seg opp att.""",
  """settings.keepScreenOnWhileShopping""":
      """Hald skjermen på under handelen""",
  """settings.keepScreenOnWhileShoppingBody""":
      """Skjermen slår seg ikkje av av seg sjølv under ein handel. Av/på-knappen slår han framleis av.""",
  """settings.itemDescription""": """Skildring på oppføringar""",
  """settings.itemDescriptionBody""":
      """Kvar skildringa til ei oppføring blir vist i linja hennar. Ei skildring som er for lang, sluttar med ellipse i begge tilfelle.""",
  """settings.itemDescriptionHints.off""":
      """Eit lite ikon viser at oppføringa har ei skildring. Opne oppføringa for å lese ho.""",
  """settings.itemDescriptionHints.line""":
      """Skildringa står under namnet på oppføringa.""",
  """settings.itemDescriptionHints.chip""":
      """Skildringa står i notatbrikka saman med detaljane til oppføringa.""",
  """settings.itemDescriptionNames.off""": """Berre notatikon""",
  """settings.itemDescriptionNames.line""": """På si eiga linje""",
  """settings.itemDescriptionNames.chip""": """I notatmerkelappen""",
  """settings.reuseExistingItems""":
      """Bruk eksisterande oppføringar på nytt når du leggjer til nye""",
  """settings.reuseExistingItemsBody""":
      """Når du prøver å leggje til ei oppføring som allereie finst, bruk den eksisterande oppføringa på nytt i staden for å lage ei ny oppføring.""",
  """settings.reuseExistingItemsHints.ask""":
      """Spør om du vil bruke oppføringa på nytt eller leggje til ei ny.""",
  """settings.reuseExistingItemsHints.reuse""":
      """Brukar oppføringa som alt er i lista, utan å spørje.""",
  """settings.reuseExistingItemsHints.never""":
      """Legg alltid til ei ny oppføring.""",
  """settings.reuseExistingItemsNames.ask""": """Alltid spør""",
  """settings.reuseExistingItemsNames.reuse""": """Alltid bruk igjen""",
  """settings.reuseExistingItemsNames.never""": """Aldri bruk igjen""",
  """settings.suggestArchivedItems""": """Føreslå arkiverte oppføringar""",
  """settings.smartItemInput""": """Smart innskriving""",
  """settings.smartItemInputBody""":
      """Les mengder som «2 L mjølk» medan du skriv, og føreslå kategorien og mengda som vart brukt før.""",
  """settings.barcodeFillImageBody""":
      """Når du leggjer til ei oppføring, søk òg blant arkiverte oppføringar etter forslag til gjenbruk. Å bruke ei arkivert oppføring på nytt hentar ho ut av arkivet.""",
  """settings.navOrderTitle""": """Navigasjonsrekkefylgje""",
  """settings.navOrderSubtitle""":
      """Endre rekkefylgja på navigasjonsfanene. Den fyrste oppføringa er den som blir vist når du opnar appen.""",
  """settings.navOrderBody""":
      """Dra for å endre rekkefylgja på fanene. Den fyrste synlege oppføringa blir vist når du opnar appen. Slå av delar du ikkje brukar for å skjula fana deira – minst éi må vera på.""",
  """settings.navOrderDefaultHint""": """Blir vist når du opnar appen""",
  """settings.navOrderReset""": """Nullstill""",
  """settings.visibleChipsTitle""": """Varedetaljar""",
  """settings.visibleChipsSubtitle""":
      """Vel kva detaljar som blir viste på kvar vare.""",
  """settings.visibleChipsBody""":
      """Slå av detaljar du ikkje vil ha viste som merkelapp på varelinjene.""",
  """settings.visibleChipsReset""": """Nullstill""",
  """settings.chipNames.category""": """Kategori""",
  """settings.chipNames.store""": """Butikk""",
  """settings.chipNames.label""": """Etikett""",
  """settings.chipNames.quantity""": """Mengd""",
  """settings.chipNames.price""": """Pris""",
  """settings.chipNames.note""": """Skildring""",
  """settings.chipNames.oneTime""": """Eingongs""",
  """settings.chipNames.recurring""": """Gjentakande""",
  """settings.chipNames.list""": """Liste""",
  """settings.language""": """Språk""",
  """settings.systemLanguage""": """Systemstandard""",
  """settings.theme""": """Drakt""",
  """settings.themeNames.system""": """Systemstandard""",
  """settings.themeNames.light""": """Lys""",
  """settings.themeNames.dark""": """Mørk""",
  """settings.useServerThemeColor""": """Bruk Nextcloud-temafarge""",
  """settings.useServerThemeColorBody""":
      """Fargelegg appen med temafargen til Nextcloud-brukaren din. Slå av for å bruke appen sine eigne fargar.""",
  """settings.syncLastHouse""": """Synkroniser ope hus""",
  """settings.syncLastHouseBody""":
      """Opnar huset du sist brukte på ei kva som helst eining, og lèt vev-appen og dei andre einingane dine følgje denne. Slå av for å halde på eit eige hus her.""",
  """settings.notificationsSection""": """Varsel""",
  """settings.notificationsSectionBody""":
      """Varsel og kor ofte det blir sett etter aktivitet""",
  """settings.enableNotifications""": """Slå på varsel""",
  """settings.enableNotificationsBody""":
      """Vis varsel når nokon legg til eller opppdaterer innhald.""",
  """settings.pollInterval""": """Sjå etter ny aktivitet""",
  """settings.pollInterval15m""": """Kvart 15. minutt""",
  """settings.pollInterval30m""": """Kvart 30. minutt""",
  """settings.pollInterval1h""": """Kvar time""",
  """settings.pollInterval2h""": """Kvart 2. time""",
  """settings.pollInterval6h""": """Kvart 6. time""",
  """settings.permissionDenied""":
      """Tilgang til å sende varslar vart ikkje gitt. Slå det på i systeminnstillingane.""",
  """settings.delivery""": """Levering""",
  """settings.deliveryPolling""": """Faste kontrollar""",
  """settings.deliveryUnifiedPush""": """UnifiedPush""",
  """settings.deliveryPollingBody""":
      """Pantry ser etter ny aktivitet på tenaren din med faste mellomrom.""",
  """settings.deliveryNoDistributor""":
      """Ingen UnifiedPush-distributør er tilgjengeleg. Pantry ser etter med faste mellomrom til ein er sett opp.""",
  """settings.deliveryServerUnsupported""":
      """Tenaren din tek ikkje imot web push. Pantry ser etter med faste mellomrom i staden.""",
  """settings.deliveryFailed""":
      """Klarte ikkje å abonnere på push-varslar. Pantry ser etter med faste mellomrom i staden.""",
  """settings.noDistributorTitle""": """Installer ein distributør""",
  """settings.noDistributorBody""":
      """UnifiedPush leverer varslar gjennom ein eigen distributør-app, som ntfy, NextPush eller Sunup. Installer ein, og vel UnifiedPush på nytt.""",
  """settings.chooseDistributor""": """Vel ein distributør""",
  """settings.learnMore""": """Les meir""",
  """settings.serverNoWebPush""":
      """Tenaren din tek ikkje imot web push. Han treng Nextcloud 34 eller nyare, med web push tillate under Administrasjonsinnstillingar → Varslar.""",
  """settings.deliveryEnabled""": """Augneblinksvarsel er slått på.""",
  """settings.pushSetup""": """Set opp UnifiedPush""",
  """settings.pushSetupSubtitle""": """Kva augneblinksvarsel treng""",
  """settings.pushSetupStep1""":
      """Installer ein UnifiedPush-distributør, som ntfy, NextPush eller Sunup.""",
  """settings.pushSetupStep2""":
      """Tenaren treng Nextcloud 34 eller nyare, med web push tillate av ein administrator under Administrasjonsinnstillingar → Varslar.""",
  """settings.pushSetupStep3""":
      """Vel UnifiedPush under Levering, og vel så distributøren din.""",
  """settings.pushSetupNote""":
      """Pantry held fram med å sjekke etter tidsplan til tenaren stadfestar abonnementet.""",
  """settings.refreshSection""": """Automatisk oppdatering""",
  """settings.refreshSectionBody""":
      """Kor ofte kvar skjerm ser etter endringar på tenaren medan du ser på han. Du kan alltid dra ned for å oppdatere manuelt.""",
  """settings.refreshSectionSubtitle""":
      """Kor ofte kvar skjerm ser etter endringar""",
  """settings.checklistRefresh""": """Lister""",
  """settings.notesRefresh""": """Notat""",
  """settings.photosRefresh""": """Bilete""",
  """settings.shoppingRefresh""": """Handlemodus""",
  """settings.refreshOff""": """Av""",
  """settings.refreshInherit""": """Som lister""",
  """settings.refresh15s""": """Kvart 15. sekund""",
  """settings.refresh30s""": """Kvart 30. sekund""",
  """settings.refresh1m""": """Kvart minutt""",
  """settings.refresh2m""": """Kvart 2. minutt""",
  """settings.refresh5m""": """Kvart 5. minutt""",
  """settings.watchSection""": """Klokke""",
  """settings.watchSubtitle""":
      """Kople til ei Wear OS-klokke og logg henne inn""",
  """settings.diagnostics.title""": """Diagnoselogg""",
  """settings.diagnostics.subtitle""":
      """Sjå og del ein anonymisert logg for feilrapportar""",
  """settings.diagnostics.body""":
      """Pantry fører ein kort logg over førespurnader, synkronisering og feil på denne eininga. Tenaradresser, brukarnamn, passord og token blir maskerte, og innhaldet i listene, elementa og notata dine blir aldri registrert. Del han når du rapporterer eit problem.""",
  """settings.diagnostics.thisDevice""": """Denne eininga""",
  """settings.diagnostics.watch""": """Klokke""",
  """settings.diagnostics.problemsOnly""": """Berre problem""",
  """settings.diagnostics.empty""": """Ingenting er logga enno""",
  """settings.diagnostics.copied""": """Loggen er kopiert""",
  """settings.diagnostics.share""": """Del""",
  """settings.diagnostics.shareFailed""": """Klarte ikkje å dele loggen""",
  """settings.diagnostics.clearTitle""": """Tøm loggen?""",
  """settings.diagnostics.clearBody""":
      """Dette slettar alt som er logga på denne eininga så langt.""",
  """settings.diagnostics.watchLoading""": """Spør klokka…""",
  """settings.diagnostics.watchUnavailable""":
      """Fekk ikkje kontakt med klokka. Opne Pantry på klokka og prøv igjen.""",
  """notifications.title""": """Varsel""",
  """notifications.empty""": """Ingen nye varsel.""",
  """notifications.failedToLoad""": """Klart ikkje laste varslingar.""",
  """notifications.dismissAll""": """Avvis alle""",
  """notifications.justNow""": """nett no""",
  """notifications.dismissed""": """Varsel avvist""",
  """categories.manageTitle""": """Behandle kategoriar""",
  """categories.noCategories""": """Ingen kategoriar enno.""",
  """categories.editTitle""": """Rediger kategori""",
  """categories.addTitle""": """Ny kategori""",
  """categories.name""": """Namn""",
  """categories.icon""": """Ikon""",
  """categories.color""": """Farge""",
  """categories.saveFailed""": """Klarte ikkje lagre kategori.""",
  """categories.deleteFailed""": """Klarte ikkje slette kategori.""",
  """categories.deleteConfirm""": """Slett denne kategorien?""",
  """categories.deleteConfirmBody""":
      """Oppføringar i denne kategorien vil verta ukategoriserte. Dette kan ikkje angrast.""",
  """categories.list""": """Liste""",
  """categories.globalList""": """Alle lister (global)""",
  """categories.nameTaken""": """Det finst alt ein kategori med dette namnet""",
  """categories.sort.nameAZ""": """Namn A-Z""",
  """categories.sort.nameZA""": """Namn Z-A""",
  """categories.sort.custom""": """Sjølvvald""",
  """categories.storeOrder.title""": """Rekkjefølgje på gangar""",
  """categories.storeOrder.hint""":
      """Sorter kategoriane i den rekkjefølgja du går gjennom denne butikken. Handlemodus følgjer denne rekkjefølgja medan du er der.""",
  """categories.storeOrder.store""": """Butikk""",
  """categories.storeOrder.noStores""":
      """Ingen butikkar enno. Legg til ein butikk for å gje han si eiga rekkjefølgje.""",
  """categories.storeOrder.dragHandle""": """Dra for å sortere""",
  """categories.storeOrder.useSharedOrder""": """Bruk den delte rekkjefølgja""",
  """categories.storeOrder.loadFailed""":
      """Klarte ikkje laste rekkjefølgja for denne butikken.""",
  """customFields.manageTitle""": """Eigendefinerte felt""",
  """customFields.empty""":
      """Ingen eigendefinerte felt enno. Legg til eitt for å knyte ekstra informasjon til oppføringar.""",
  """customFields.addField""": """Legg til felt""",
  """customFields.addTitle""": """Nytt felt""",
  """customFields.editTitle""": """Rediger felt""",
  """customFields.allLists""": """Alle lister""",
  """customFields.deleteTitle""": """Slett felt""",
  """customFields.deleteConfirm""":
      """Slette dette feltet? Verdiar som alt er sette på oppføringar vert tekne vare på, men gøymde.""",
  """customFields.optionDeleteFailed""":
      """Klarte ikkje fjerne alternativet.""",
  """customFields.types.text""": """Tekst""",
  """customFields.types.number""": """Tal""",
  """customFields.types.checkbox""": """Avkryssingsrute""",
  """customFields.types.date""": """Dato""",
  """customFields.types.select""": """Val""",
  """customFields.name""": """Namn""",
  """customFields.namePlaceholder""": """t.d. Utløp, Gang""",
  """customFields.type""": """Type""",
  """customFields.typeLocked""":
      """Typen kan ikkje endrast etter at feltet er oppretta.""",
  """customFields.scope""": """Omfang""",
  """customFields.hint""": """Hjelpetekst""",
  """customFields.hintPlaceholder""": """Vist som plasshaldar for verdien""",
  """customFields.multiline""": """Fleirlinja tekstområde""",
  """customFields.options""": """Alternativ""",
  """customFields.optionPlaceholder""": """Alternativnamn""",
  """customFields.addOption""": """Legg til alternativ""",
  """customFields.removeOption""": """Fjern alternativ""",
  """customFields.entryMode""": """Datoinntasting""",
  """customFields.dateAbsolute""": """Absolutt""",
  """customFields.dateRelative""": """Relativ""",
  """customFields.defaultOffset""": """Standardforskyving (dagar)""",
  """customFields.defaultOffsetPlaceholder""": """t.d. 7""",
  """customFields.notifyDefault""": """Minn på som standard""",
  """customFields.leadTime""": """Minn på""",
  """customFields.leadOnDay""": """Same dag""",
  """customFields.leadDay1""": """1 dag før""",
  """customFields.leadDay2""": """2 dagar før""",
  """customFields.leadDay3""": """3 dagar før""",
  """customFields.leadWeek1""": """1 veke før""",
  """customFields.overridePolicy""": """Overstyring av påminning""",
  """customFields.overrideFieldOnly""": """Same påminning for kvar oppføring""",
  """customFields.overrideItem""": """Kvar oppføring set si eiga påminning""",
  """customFields.stopWhenDone""":
      """Slutt å minne på når oppføringa er ferdig""",
  """customFields.defaultValue""": """Standardverdi""",
  """customFields.defaultChecked""": """På som standard""",
  """customFields.noDefault""": """Ingen standard""",
  """customFields.noValue""": """Ingen verdi""",
  """customFields.daysFromToday""": """Dagar frå i dag""",
  """customFields.reanchor""": """Forankre datoen på nytt""",
  """customFields.remindMe""": """Minn meg på""",
  """customFields.customReminder""": """Eiga påminning for denne oppføringa""",
  """customFields.useFieldDefault""": """Bruk feltstandarden""",
  """customFields.done""": """Ferdig""",
  """customFields.remapTitle""": """Alternativet er i bruk""",
  """customFields.remapClear""": """Fjern det frå desse oppføringane""",
  """stores.manageTitle""": """Behandle butikkar""",
  """stores.noStores""": """Ingen butikkar enno.""",
  """stores.itemStoresTitle""": """Butikkar""",
  """stores.editTitle""": """Rediger butikk""",
  """stores.addTitle""": """Ny butikk""",
  """stores.name""": """Namn""",
  """stores.icon""": """Ikon""",
  """stores.color""": """Farge""",
  """stores.saveFailed""": """Klarte ikkje lagre butikk.""",
  """stores.deleteFailed""": """Klarte ikkje slette butikk.""",
  """stores.deleteConfirm""": """Slett butikk?""",
  """stores.deleteConfirmBody""":
      """Butikken vil bli fjerna frå alle oppføringar. Dette kan ikkje angrast.""",
  """stores.brand""": """Merke/kjede""",
  """stores.brandHint""": """t.d. Meny, IKEA""",
  """stores.location""": """Stad""",
  """stores.locationHint""": """t.d. Karl Johans gate 22""",
  """stores.openingHours""": """Opningstider""",
  """stores.aisleOrder""": """Rekkjefølgje på gangar""",
  """stores.aisleOrderBody""":
      """Rekkjefølgja du går gjennom gangane i denne butikken i""",
  """stores.addOpeningHours""": """Legg til opningstider""",
  """stores.openingHoursStart""": """Start""",
  """stores.openingHoursEnd""": """Slutt""",
  """stores.openingHoursAdd""": """Legg til""",
  """stores.contact""": """Kontakt""",
  """stores.contactHint""": """t.d. telefonnummer, nettstad, sosiale medier""",
  """stores.responsible""": """Ansvarleg""",
  """stores.responsibleHint""": """t.d. butikksjef""",
  """stores.notes""": """Notat""",
  """stores.notesHint""": """Andre ting som er verdt å hugse""",
  """stores.noDetails""": """Ingen detaljar er lagt til enno.""",
  """stores.editAction""": """Rediger""",
  """stores.sort.nameAZ""": """Namn A–Å""",
  """stores.sort.nameZA""": """Namn Å–A""",
  """stores.sort.custom""": """Tilpassa""",
  """labels.manageTitle""": """Behandle etikettar""",
  """labels.noLabels""": """Ingen etikettar enno.""",
  """labels.editTitle""": """Rediger etikett""",
  """labels.addTitle""": """Ny etikett""",
  """labels.name""": """Namn""",
  """labels.icon""": """Ikon""",
  """labels.color""": """Farge""",
  """labels.saveFailed""": """Klarte ikkje lagre etikett.""",
  """labels.deleteFailed""": """Klarte ikkje slette etikett.""",
  """labels.deleteConfirm""": """Slett denne etiketten?""",
  """labels.deleteConfirmBody""":
      """Denne etiketten vil bli fjerna frå alle oppføringar. Dette kan ikkje angrast.""",
  """labels.list""": """Liste""",
  """labels.globalList""": """Alle lister (global)""",
  """labels.sort.nameAZ""": """Namn A-Z""",
  """labels.sort.nameZA""": """Namn Z-A""",
  """labels.sort.custom""": """Sjølvvald""",
  """checklists.categories""": """Kategoriar""",
  """checklists.noChecklists""": """Ingen sjekklister enno.""",
  """checklists.noItems""": """Ingen oppføringar i denne lista.""",
  """checklists.noSearchResults""":
      """Ingen oppføringar samsvarer med søket.""",
  """checklists.searchHint""": """Skriv for å filtrere…""",
  """checklists.search.clear""": """Tøm søket""",
  """checklists.search.options""": """Søkjeval""",
  """checklists.search.includeArchived""": """Ta med arkiverte""",
  """checklists.search.allLists""": """Søk i alle listene""",
  """checklists.search.allInventories""": """Søk i alle lagerlistene""",
  """checklists.search.archived""": """Arkivert""",
  """checklists.search.operators.category""": """kat""",
  """checklists.search.operators.label""": """etikett""",
  """checklists.search.operators.store""": """butikk""",
  """checklists.search.operators.list""": """liste""",
  """checklists.search.operators.isKeyword""": """er""",
  """checklists.search.operators.archived""": """arkivert""",
  """checklists.search.operators.yes""": """ja""",
  """checklists.search.operators.no""": """nei""",
  """checklists.barcode.scan""": """Skann strekkode""",
  """checklists.barcode.scanTitle""": """Skann strekkode""",
  """checklists.barcode.scanInstructions""":
      """Rett kameraet mot ein produktstrekkode""",
  """checklists.barcode.torch""": """Slå lommelykt av/på""",
  """checklists.barcode.enterManually""": """Skriv inn manuelt""",
  """checklists.barcode.manualTitle""": """Skriv inn strekkode""",
  """checklists.barcode.manualHint""": """Strekkodenummer""",
  """checklists.barcode.invalidBarcode""":
      """Det ser ikkje ut som ein gyldig strekkode""",
  """checklists.barcode.notFound""":
      """Fann ikkje produktinfo for den strekkoden""",
  """checklists.allCategories""": """Alle""",
  """checklists.allListsChip""": """Alle""",
  """checklists.filterByList""": """Filter etter liste""",
  """checklists.filterByCategory""": """Filter etter kategori""",
  """checklists.filters.clear""": """Tøm filtera""",
  """checklists.filters.lists""": """Lister""",
  """checklists.filters.categories""": """Kategoriar""",
  """checklists.filters.stores""": """Butikkar""",
  """checklists.filters.labels""": """Etikettar""",
  """checklists.filters.allLists""": """Alle lister""",
  """checklists.filters.allCategories""": """Alle kategoriar""",
  """checklists.filters.allStores""": """Alle butikkar""",
  """checklists.filters.allLabels""": """Alle etikettar""",
  """checklists.filters.noCategory""": """Ingen kategori""",
  """checklists.filters.noStores""": """Ingen butikkar""",
  """checklists.filters.noLabels""": """Ingen etikett""",
  """checklists.filters.price""": """Pris""",
  """checklists.filters.anyCurrency""": """Kva som helst valuta""",
  """checklists.failedToLoad""": """Kunne ikkje laste sjekklister.""",
  """checklists.failedToLoadItems""": """Kunne ikkje laste oppføringar.""",
  """checklists.editItem""": """Rediger oppføring""",
  """checklists.removeItem""": """Fjern oppføring""",
  """checklists.moveItem""": """Flytt til liste""",
  """checklists.moveFailed""": """Klarte ikkje flytte oppføring.""",
  """checklists.copyItem""": """Kopier til liste""",
  """checklists.copyFailed""": """Klarte ikkje kopiere oppføring.""",
  """checklists.itemCopied""": """Oppføring kopiert""",
  """checklists.itemMarkedDone""": """Oppføring markert som fullført""",
  """checklists.itemRemoved""": """Oppføring fjerna""",
  """checklists.undo""": """Angre""",
  """checklists.selectItems""": """Vel oppføringar""",
  """checklists.tasksSync.menuAction""": """Synkroniser med Oppgåver …""",
  """checklists.tasksSync.title""": """Synkroniser med Oppgåver""",
  """checklists.tasksSync.hint""":
      """Oppføringane på denne lista dukkar opp i Nextcloud Oppgåver og i alle gjeremålsappar som er kopla til kontoen din. Berre du ser dei; andre medlemmer kan slå dette på for seg sjølve.""",
  """checklists.tasksSync.taskListGone""":
      """Oppgåvelista denne lista vart synkronisert til, er borte eller kan ikkje endrast lenger. Vel ei anna.""",
  """checklists.tasksSync.taskList""": """Oppgåveliste""",
  """checklists.tasksSync.newTaskList""": """Ny oppgåveliste""",
  """checklists.tasksSync.newName""": """Namnet på den nye oppgåvelista""",
  """checklists.tasksSync.scope""": """Oppføringar som skal synkroniserast""",
  """checklists.tasksSync.scopeAll""": """Alle oppføringar""",
  """checklists.tasksSync.scopeScheduled""": """Berre planlagde oppføringar""",
  """checklists.tasksSync.turnOn""": """Slå på""",
  """checklists.tasksSync.save""": """Lagre""",
  """checklists.tasksSync.cancel""": """Avbryt""",
  """checklists.tasksSync.turnOff""": """Slå av""",
  """checklists.tasksSync.back""": """Tilbake""",
  """checklists.tasksSync.offQuestion""":
      """Kva skal skje med dei synkroniserte oppgåvene?""",
  """checklists.tasksSync.removeTasks""":
      """Fjern dei synkroniserte oppgåvene""",
  """checklists.tasksSync.keepTasks""": """Behald dei som vanlege oppgåver""",
  """checklists.tasksSync.removeTasksHint""":
      """Oppgåvene vert fjerna frå Oppgåver. Ei oppgåveliste Pantry laga, vert òg fjerna når ho er tom.""",
  """checklists.tasksSync.keepTasksHint""":
      """Oppgåvene vert verande i Oppgåver som dine eigne. Endringar i Pantry når dei ikkje lenger, og endringar i dei når ikkje Pantry lenger.""",
  """checklists.tasksSync.turnedOn""": """Synkronisering med Oppgåver er på""",
  """checklists.tasksSync.turnedOff""": """Synkronisering med Oppgåver er av""",
  """checklists.tasksSync.loadFailed""":
      """Klarte ikkje å laste oppgåvelistene dine.""",
  """checklists.tasksSync.saveFailed""":
      """Klarte ikkje å endre synkroniseringa med Oppgåver.""",
  """checklists.tasksSync.syncToTasks""": """Synkroniser til Oppgåver""",
  """checklists.tasksSync.swipeSyncToTasks""": """Til Oppgåver""",
  """checklists.tasksSync.relinkFailed""":
      """Klarte ikkje å synkronisere oppføringa til Oppgåver.""",
  """checklists.menu.sortAndView""": """Sortering og vising""",
  """checklists.menu.moreDisplaySettings""": """Fleire visingsinnstillingar…""",
  """checklists.menu.manage""": """Administrer""",
  """checklists.menu.list""": """Liste""",
  """checklists.menu.shopping""": """Handel""",
  """checklists.menu.developer""": """Utviklar""",
  """checklists.batch.moveTitle""": """Flytt oppføringar til""",
  """checklists.batch.copyTitle""": """Kopier oppføringar til""",
  """checklists.batch.categoryTitle""": """Vel kategori""",
  """checklists.batch.storesTitle""": """Vel butikkar""",
  """checklists.batch.labelsTitle""": """Vel etikettar""",
  """checklists.batch.clearCategory""": """Ingen kategori""",
  """checklists.batch.noSharedCategories""":
      """Dei valde oppføringane er på ulike lister som ikkje har felles kategoriar.""",
  """checklists.batch.noSharedLabels""":
      """Dei valde oppføringane er på ulike lister som ikkje har felles etikettar.""",
  """checklists.batch.move""": """Flytt""",
  """checklists.batch.copy""": """Kopier""",
  """checklists.batch.category""": """Kategori""",
  """checklists.batch.stores""": """Butikkar""",
  """checklists.batch.labels""": """Etikettar""",
  """checklists.batch.delete""": """Slett""",
  """checklists.batch.archive""": """Arkiver""",
  """checklists.batch.unarchive""": """Angre arkivering""",
  """checklists.batch.deleteConfirmTitle""": """Slett oppføringar?""",
  """checklists.batch.failed""": """Noko er feil. Prøv igjen.""",
  """checklists.viewTrash""": """Sjå papirkorga""",
  """checklists.exitTrash""": """Gå ut av papirkorga""",
  """checklists.showAddedBy""": """Sjå kven som la til kvar oppføring""",
  """checklists.showProgressHero""": """Vis eit framgangskort på denne lista""",
  """checklists.trashTitle""": """Papirkorg""",
  """checklists.noTrashedItems""": """Papirkorga er tom.""",
  """checklists.emptyTrash""": """Tøm papirkorga""",
  """checklists.emptyTrashConfirm""": """Tøm papirkorga?""",
  """checklists.emptyTrashConfirmBody""":
      """Alle oppføringar i papirkorga vil bli sletta permanent. Dette kan ikkje angrast.""",
  """checklists.emptyTrashFailed""": """Klarte ikkje tømme papirkorga.""",
  """checklists.restoreItem""": """Gjenopprett""",
  """checklists.permanentlyDeleteItem""": """Slett""",
  """checklists.permanentlyDeleteConfirm""":
      """Slett denne oppføringa permanent?""",
  """checklists.permanentlyDeleteConfirmBody""": """Dette kan ikkje angrast.""",
  """checklists.restoreFailed""": """Kunne ikkje gjenopprette oppføring.""",
  """checklists.permanentlyDeleteFailed""":
      """Klarte ikkje slette oppføring.""",
  """checklists.itemRestored""": """Oppføring gjenoppretta""",
  """checklists.viewArchive""": """Vis arkiv""",
  """checklists.exitArchive""": """Gå ut av arkiv""",
  """checklists.archiveTitle""": """Arkiver""",
  """checklists.noCategory""": """Ingen kategori""",
  """checklists.noStore""": """Ingen butikk""",
  """checklists.noArchivedItems""": """Arkivet er tomt.""",
  """checklists.archiveItem""": """Arkiver""",
  """checklists.unarchiveItem""": """Angre arkivering""",
  """checklists.archiveFailed""": """Klarte ikkje arkivere oppføring""",
  """checklists.unarchiveFailed""":
      """Kunne ikkje flytte oppføringa ut av arkivet.""",
  """checklists.itemArchived""": """Oppføring arkivert""",
  """checklists.itemUnarchived""": """Oppføring flytta frå arkivet""",
  """checklists.failedToLoadArchive""": """Kunne ikkje laste arkivet.""",
  """checklists.viewListsTrash""": """Sletta lister""",
  """checklists.listsTrashTitle""": """Sletta lister""",
  """checklists.failedToLoadTrash""": """Klarte ikkje laste papirkorga.""",
  """checklists.listTrashEmpty""": """Ingen sletta lister""",
  """checklists.copyLink""": """Kopier lenke""",
  """checklists.addToHomeScreen""": """Legg til på startskjermen""",
  """checklists.addToHomeScreenFailed""":
      """Klarte ikkje å leggja til snarvegen.""",
  """checklists.removeList""": """Fjern liste""",
  """checklists.editList""": """Rediger liste""",
  """checklists.editListTitle""": """Rediger liste""",
  """checklists.saveListButton""": """Lagre endringar""",
  """checklists.updateListFailed""": """Kunne ikkje oppdatere liste.""",
  """checklists.removeListConfirm""": """Fjern liste?""",
  """checklists.removeListFailed""": """Kunne ikkje fjerne liste.""",
  """checklists.restoreList""": """Gjenopprett liste""",
  """checklists.permanentlyDeleteList""": """Slett permanent""",
  """checklists.listRemoved""": """Liste fjerna""",
  """checklists.archivedLists""": """Arkiverte lister""",
  """checklists.archivedListsTitle""": """Arkiverte lister""",
  """checklists.archivedListsEmpty""": """Arkiverte lister dukkar opp her.""",
  """checklists.failedToLoadArchivedLists""":
      """Klarte ikkje laste arkiverte lister.""",
  """checklists.archiveList""": """Arkiver""",
  """checklists.unarchiveList""": """Hent ut av arkivet""",
  """checklists.listArchived""": """Liste arkivert""",
  """checklists.archiveListFailed""": """Klarte ikkje arkivere lista.""",
  """checklists.unarchiveListFailed""":
      """Klarte ikkje hente lista ut av arkivet.""",
  """checklists.duplicateList""": """Dupliser""",
  """checklists.duplicateListTitle""": """Dupliser liste""",
  """checklists.duplicateListResetDone""":
      """Merk alle oppføringar som ikkje fullførte""",
  """checklists.duplicateListFailed""": """Klarte ikkje duplisere lista.""",
  """checklists.createList""": """Ny liste""",
  """checklists.listName""": """Listenamn""",
  """checklists.listDescription""": """Skildring (valfritt)""",
  """checklists.listIcon""": """Ikon""",
  """checklists.createListFailed""": """Kunne ikkje opprette liste.""",
  """checklists.viewItem.quantity""": """Mengd:""",
  """checklists.viewItem.category""": """Kategori:""",
  """checklists.viewItem.recurrence""": """Tidsplan:""",
  """checklists.viewItem.nextDue""": """Neste gjentaking:""",
  """checklists.viewItem.nextDueFromCompletion""":
      """Neste gjentaking (frå sist fullført):""",
  """checklists.viewItem.overdue""": """Forfalt""",
  """checklists.viewItem.quantityLabel""": """Tal""",
  """checklists.viewItem.typeLabel""": """Gjentaking""",
  """checklists.viewItem.priceLabel""": """Pris""",
  """checklists.viewItem.barcodeLabel""": """Strekkode""",
  """checklists.viewItem.descriptionLabel""": """Skildring""",
  """checklists.viewItem.noDescription""": """Inga skildring lagt til.""",
  """checklists.viewItem.relJustNow""": """nett no""",
  """checklists.viewItem.relToday""": """i dag""",
  """checklists.viewItem.relYesterday""": """i går""",
  """checklists.itemForm.addTitle""": """Legg til oppføring""",
  """checklists.itemForm.addDetails""": """Legg til detaljar""",
  """checklists.itemForm.editTitle""": """Rediger oppføring""",
  """checklists.itemForm.name""": """Namn""",
  """checklists.itemForm.description""": """Skildring""",
  """checklists.itemForm.quantity""": """Tal""",
  """checklists.itemForm.category""": """Kategori""",
  """checklists.itemForm.noCategory""": """Ingen""",
  """checklists.itemForm.noCategories""": """Ingen kategoriar tilgjengeleg.""",
  """checklists.itemForm.createCategory""": """Ny kategori""",
  """checklists.itemForm.categoryName""": """Namn""",
  """checklists.itemForm.categoryIcon""": """Ikon""",
  """checklists.itemForm.categoryColor""": """Farge""",
  """checklists.itemForm.categoryCreated""": """Kategori oppretta.""",
  """checklists.itemForm.categoryCreateFailed""":
      """Klarte ikkje opprette kategori.""",
  """checklists.itemForm.stores""": """Butikkar""",
  """checklists.itemForm.noStores""": """Ingen""",
  """checklists.itemForm.createStore""": """Ny butikk""",
  """checklists.itemForm.storesChange""": """Endre""",
  """checklists.itemForm.storesPick""": """Vel nokre""",
  """checklists.itemForm.labels""": """Etikettar""",
  """checklists.itemForm.noLabels""": """Ingen""",
  """checklists.itemForm.createLabel""": """Ny etikett""",
  """checklists.itemForm.labelsChange""": """Endre""",
  """checklists.itemForm.labelsPick""": """Vel nokre""",
  """checklists.itemForm.repeat""": """Gjentek""",
  """checklists.itemForm.once""": """Ein gang""",
  """checklists.itemForm.onceDescription""":
      """Slett denne oppføringa når den er markert som fullført.""",
  """checklists.itemForm.image""": """Bilete""",
  """checklists.itemForm.barcode""": """Strekkode""",
  """checklists.itemForm.barcodeHint""": """t.d. 0062338016108""",
  """checklists.itemForm.addImage""": """Legg til bilete""",
  """checklists.itemForm.takePhoto""": """Ta bilete""",
  """checklists.itemForm.fromDevice""": """Frå eininga""",
  """checklists.itemForm.fromComputer""": """Frå datamaskina""",
  """checklists.itemForm.fromNextcloud""": """Frå Nextcloud""",
  """checklists.itemForm.replaceImage""": """Erstatt""",
  """checklists.itemForm.removeImage""": """Fjern""",
  """checklists.itemForm.imageQueuedOffline""":
      """Inga tilkopling — biletet blir lagt ved når du er tilkopla att.""",
  """checklists.itemForm.saveFailed""": """Klarte ikkje slette oppføring.""",
  """checklists.itemForm.deleteFailed""": """Klarte ikkje slette oppføring.""",
  """checklists.itemForm.deleteConfirm""": """Slett denne oppføringa?""",
  """checklists.itemForm.save""": """Lagre endringar""",
  """checklists.itemForm.descHint""": """Legg til ei skildring (valfritt)""",
  """checklists.itemForm.categoryChange""": """Endre""",
  """checklists.itemForm.categoryPick""": """Vel ein""",
  """checklists.itemForm.untitledItem""": """Oppføring utan namn""",
  """checklists.itemForm.typeStaple""": """Fest oppføring""",
  """checklists.itemForm.typeOnce""": """Ein gang""",
  """checklists.itemForm.typeRecurring""": """Gjentek""",
  """checklists.sort.newestFirst""": """Nyaste fyrst""",
  """checklists.sort.oldestFirst""": """Eldste fyrst""",
  """checklists.sort.nameAZ""": """Namn A-Z""",
  """checklists.sort.nameZA""": """Namn Z-A""",
  """checklists.sort.category""": """Etter kategori""",
  """checklists.sort.store""": """Etter butikk""",
  """checklists.sort.custom""": """Sjølvvald""",
  """checklists.allDone""": """Ferdig 🎉""",
  """checklists.hideProgressHero""": """Sjul framgangskort""",
  """checklists.sortTooltip""": """Sorter""",
  """checklists.estimatedTotal""": """Estimert sum:""",
  """checklists.uncheckAll""": """Fjern alle avkryssingar""",
  """checklists.uncheckAllConfirm""":
      """Fjerne avkryssing på alle oppføringar?""",
  """checklists.uncheckAllConfirmBody""":
      """Alle avkryssa oppføringar i denne lista blir sende tilbake til den aktive lista.""",
  """checklists.removeAll""": """Fjern alle""",
  """checklists.removeAllConfirm""": """Fjerne alle avkryssa oppføringar?""",
  """checklists.removeAllConfirmBody""":
      """Kvar avkryssa oppføring i denne lista blir flytta til papirkorga. Du kan gjenoppretta dei etterpå.""",
  """checklists.archiveAll""": """Arkiver alle""",
  """checklists.archiveAllConfirm""": """Arkivere alle avkryssa oppføringar?""",
  """checklists.archiveAllConfirmBody""":
      """Kvar avkryssa oppføring i denne lista blir flytta til arkivet. Du kan angre arkiveringa etterpå.""",
  """checklists.resetOrder.menuLabel""": """Tilbakestill eigen rekkjefølgje…""",
  """checklists.resetOrder.pickTitle""":
      """Tilbakestill eigen rekkjefølgje til…""",
  """checklists.resetOrder.confirmTitle""":
      """Tilbakestille eigen rekkjefølgje?""",
  """checklists.resetOrder.confirmBody""":
      """Dette overskriv den noverande eigne rekkjefølgja for denne lista. Du kan omorganisere oppføringane etterpå.""",
  """checklists.resetOrder.action""": """Tilbakestill rekkjefølgje""",
  """checklists.resetOrder.success""": """Eigen rekkjefølgje tilbakestilt""",
  """checklists.resetOrder.basisDateAdded""": """Lagt til-dato""",
  """checklists.resetOrder.basisNameAsc""": """Namn A–Z""",
  """checklists.resetOrder.basisNameDesc""": """Namn Z–A""",
  """checklists.addFirstItem""": """Legg til di fyrste oppføring…""",
  """checklists.noItemsTitle""": """Ingenting på denne lista enno""",
  """checklists.noItemsBody""":
      """Legg til di fyrste oppføring under, vel ein kategori, mengdm eller tidsplan ved å bruke brikkene.""",
  """checklists.noListsTitle""": """Ingen sjekklister enno""",
  """checklists.noListsBody""":
      """Opprett di fyrste liste for å handtere daglegvarer, oppgåver og andre ting som hushaldninga treng å halde styr på.""",
  """checklists.createFirstList""": """Opprett di fyrste liste""",
  """checklists.yourChecklists""": """Dine sjekklister""",
  """checklists.allDoneSummary""": """Ferdig · 0 igjen""",
  """checklists.newChecklist""": """Ny sjekkliste""",
  """checklists.createListButton""": """Opprett liste""",
  """checklists.view""": """Vis""",
  """checklists.swipeView""": """Vis""",
  """checklists.swipeEdit""": """Rediger""",
  """checklists.swipeMove""": """Flytt""",
  """checklists.swipeCopy""": """Kopier""",
  """checklists.swipeDelete""": """Fjern""",
  """checklists.swipeArchive""": """Arkiver""",
  """checklists.swipeCheck""": """Hak av""",
  """checklists.swipeUncheck""": """Fjern hak""",
  """checklists.progressHeroHidden""": """Framdriftskortet er gøymt""",
  """checklists.moreActions""": """Fleire handlingar""",
  """checklists.listColor""": """Farge""",
  """checklists.listRecurrence.label""": """Standard gjentaking""",
  """checklists.listRecurrence.remember""": """Hugs den siste""",
  """checklists.listRecurrence.rememberHint""":
      """Nye element startar med same gjentaking som det siste elementet som vart lagt til i denne lista.""",
  """checklists.listRecurrence.none""": """Ingen""",
  """checklists.listRecurrence.noneHint""":
      """Nye element blir verande på lista etter at dei er markerte som fullførte.""",
  """checklists.listRecurrence.once""": """Eingongsbruk""",
  """checklists.listRecurrence.onceHint""":
      """Nye element blir fjerna frå lista når dei blir markerte som fullførte.""",
  """checklists.listRecurrence.recurring""": """Gjentek""",
  """checklists.listRecurrence.recurringHint""":
      """Nye element kjem tilbake basert på tidsplanen nedanfor.""",
  """checklists.listSettingsTitle""": """Listeinnstillingar""",
  """checklists.listSettingsBody""":
      """Innstillingane for denne lista og verdiane nye oppføringar startar med""",
  """checklists.privacy.label""": """Privat""",
  """checklists.privacy.hint""":
      """Berre du og dei du deler ho med kan sjå ho. Heller ikkje husadministratorar kan sjå ho.""",
  """checklists.privacy.takeoverHint""":
      """Lista blir di. Alle andre mistar tilgangen med mindre du deler ho med dei.""",
  """checklists.privacy.badge""":
      """Privat: berre eigaren og dei eigaren deler ho med kan sjå ho""",
  """checklists.privacy.giveTo""": """Gje til""",
  """checklists.privacy.giveToPlaceholder""": """Vel eit medlem""",
  """checklists.privacy.giveToPrivateHint""":
      """Dei blir eigar. Du mistar tilgangen med mindre dei deler ho med deg.""",
  """checklists.privacy.giveToHouseHint""":
      """Lista blir privat for dei. Alle andre, du òg, mistar tilgangen med mindre dei deler ho.""",
  """checklists.privacy.keepOwner""": """Ikkje gje ho bort""",
  """checklists.privacy.changeFailed""":
      """Klarte ikkje endre kven som kan sjå denne lista""",
  """checklists.privacy.giveFailed""": """Klarte ikkje gje bort denne lista""",
  """checklists.itemDefaults.title""": """Standardverdiar for element""",
  """checklists.itemDefaults.intro""":
      """Nye element på denne lista startar med desse verdiane.""",
  """checklists.itemDefaults.readOnly""":
      """Berre dei som kan redigere denne lista, kan endre standardverdiane hennar.""",
  """checklists.itemDefaults.edit""": """Rediger standardverdiar""",
  """checklists.itemDefaults.modeNone""": """Ikkje sett""",
  """checklists.itemDefaults.modeFixed""": """Fast""",
  """checklists.itemDefaults.modeRemember""": """Hugs den siste""",
  """checklists.itemDefaults.modeFieldDefault""": """Standard for feltet""",
  """checklists.itemDefaults.noneHint""": """Nye element startar utan verdi.""",
  """checklists.itemDefaults.fixedHint""":
      """Nye element startar alltid med verdien nedanfor.""",
  """checklists.itemDefaults.rememberHint""":
      """Nye element startar med verdien til det siste elementet som vart lagt til i denne lista.""",
  """checklists.itemDefaults.inheritEmpty""":
      """Brukar standarden for feltet, som er tom.""",
  """checklists.itemDefaults.checked""": """Kryssa av""",
  """checklists.itemTypes.label""": """Gjentaking""",
  """checklists.itemTypes.staple""": """Fest""",
  """checklists.itemTypes.stapleBody""":
      """Blir verande på lista etter at du har markert den som fullført""",
  """checklists.itemTypes.onceTime""": """Eingongsbruk""",
  """checklists.itemTypes.onceTimeBody""": """Fjerna når du fullførar den.""",
  """checklists.itemTypes.recurring""": """Gjentek""",
  """checklists.itemTypes.recurringBody""":
      """Kjem tilbake basert på ein tidsplan""",
  """checklists.itemTypes.weekly""": """Kvar veke""",
  """checklists.compose.expand""": """Opne heile skjemaet""",
  """checklists.compose.chipCategory""": """Kategori""",
  """checklists.compose.chipStore""": """Butikkar""",
  """checklists.compose.chipLabel""": """Etikettar""",
  """checklists.compose.chipQuantity""": """Tal""",
  """checklists.compose.chipType""": """Gjentaking""",
  """checklists.compose.chipImage""": """Bilete""",
  """checklists.compose.chipDescription""": """Skildring""",
  """checklists.compose.descHint""": """Notat, instruksjonar, lenkjer…""",
  """checklists.compose.qtyHint""": """t.d. 2 l, 500 g""",
  """checklists.compose.qtyStepperHelp""":
      """＋ / − endre mengden og behald eininga.""",
  """checklists.compose.none""": """Ingen""",
  """checklists.compose.every""": """Kvar""",
  """checklists.compose.week""": """veke""",
  """checklists.compose.weeks""": """veker""",
  """checklists.compose.chipTargetList""": """Liste""",
  """checklists.compose.pickTargetList""": """Vel ei liste""",
  """checklists.compose.multiple""": """Fleire""",
  """checklists.compose.multipleHint""":
      """Skil ulike oppføringar ved å lage ei ny linje""",
  """checklists.compose.suggested""": """Føreslått""",
  """checklists.compose.dropSuggestion""": """Fjern forslaget""",
  """checklists.price.label""": """Pris""",
  """checklists.price.set""": """Fast""",
  """checklists.price.range""": """Område""",
  """checklists.price.amount""": """Beløp""",
  """checklists.price.min""": """Min""",
  """checklists.price.max""": """Maks""",
  """checklists.price.currency""": """Valuta""",
  """checklists.price.clear""": """Fjern pris""",
  """checklists.price.anyStore""": """Kva som helst butikk""",
  """checklists.price.store""": """Butikk""",
  """checklists.price.addPrice""": """Legg til pris""",
  """checklists.price.removePrice""": """Fjern pris""",
  """checklists.reuse.dialogTitle""": """Oppføringa finst allereie""",
  """checklists.reuse.reuseExisting""": """Gjenbruk""",
  """checklists.reuse.addAnyway""": """Legg til likevel""",
  """checklists.reuse.suggestionsHeader""": """Allereie i denne lista""",
  """checklists.reuse.archivedBadge""": """Arkivert""",
  """checklists.allLists""": """Alle lister""",
  """checklists.allListsSubtitle""": """Oppføringar frå alle lister""",
  """checklists.addToAnyList""": """Lag oppføring…""",
  """checklists.pickListTitle""": """Kva liste vil du leggje den til?""",
  """checklists.markdown.uncategorized""": """Ukategorisert""",
  """checklists.markdown.exportTitle""": """Eksporter til markdown""",
  """checklists.markdown.importTitle""": """Importer frå markdown""",
  """checklists.markdown.importToLabel""": """Importer til""",
  """checklists.markdown.includeCompleted""":
      """Inkluder fullførte oppføringar""",
  """checklists.markdown.editHint""":
      """Rediger teksten under for å endre den eksporterte lista""",
  """checklists.markdown.copy""": """Kopier""",
  """checklists.markdown.download""": """Last ned .md""",
  """checklists.markdown.copied""": """Kopiert til utklippstavla""",
  """checklists.markdown.copyFailed""":
      """Kunne ikkje kopiere til utklippstavla""",
  """checklists.markdown.close""": """Lukk""",
  """checklists.markdown.shareFailed""": """Kunne ikkje eksportere fila""",
  """checklists.markdown.uploadFile""": """Last opp ei .md-fil""",
  """checklists.markdown.pasteLabel""": """Lim inn markdown""",
  """checklists.markdown.pastePlaceholder""":
      """Lim inn ei Markdown-liste her.""",
  """checklists.markdown.noneFound""":
      """Fann ingen listeoppføringar i teksten.""",
  """checklists.markdown.selectAll""": """Merk alt""",
  """checklists.markdown.deselectAll""": """Fjern markeringa av alt""",
  """checklists.markdown.reuseExisting""":
      """Bruk eksisterande oppføringar i staden for å opprette duplikatar""",
  """checklists.markdown.defaultFields""":
      """Standardinnstillingar som blir brukt på kvar oppføring""",
  """listKinds.duplicateAs""": """Dupliser som:""",
  """listKinds.checklist.title""": """Sjekklister""",
  """listKinds.checklist.name""": """Sjekkliste""",
  """listKinds.checklist.newList""": """Ny sjekkliste""",
  """listKinds.checklist.createTitle""": """Opprett ei sjekkliste""",
  """listKinds.checklist.editTitle""": """Rediger ei sjekkliste""",
  """listKinds.checklist.duplicateTitle""": """Dupliser sjekkliste""",
  """listKinds.checklist.duplicateFailed""":
      """Klarte ikkje duplisere sjekklista""",
  """listKinds.checklist.listMenu""": """Handlingar for sjekkliste""",
  """listKinds.checklist.deleteDialogTitle""": """Fjern sjekkliste""",
  """listKinds.checklist.emptyTitle""": """Ingen sjekklister enno""",
  """listKinds.checklist.emptyBody""":
      """Opprett din fyrste sjekkliste for å leggje til oppføringar.""",
  """listKinds.checklist.trashTitle""": """Papirkorg for sjekklister""",
  """listKinds.checklist.trashEmptyBody""":
      """Sletta sjekklister kjem opp her.""",
  """listKinds.checklist.archiveTitle""": """Arkiverte sjekklister""",
  """listKinds.checklist.archiveEmptyTitle""":
      """Ingen arkiverte sjekklister""",
  """listKinds.checklist.archiveEmptyBody""":
      """Arkiverte sjekklister kjem opp her.""",
  """listKinds.checklist.emptyTrashBody""":
      """Dette vil permanent slette alle sjekklister i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast.""",
  """listKinds.checklist.listRestored""": """Sjekkliste gjenoppretta""",
  """listKinds.checklist.listMovedToTrash""":
      """Sjekkliste flytta til papirkorga""",
  """listKinds.checklist.listArchived""": """Sjekkliste arkivert""",
  """listKinds.checklist.listUnarchived""":
      """Sjekkliste henta ut av arkivet""",
  """listKinds.inventory.title""": """Lagerlister""",
  """listKinds.inventory.name""": """Lagerliste""",
  """listKinds.inventory.newList""": """Ny lagerliste""",
  """listKinds.inventory.createTitle""": """Opprett ei lagerliste""",
  """listKinds.inventory.editTitle""": """Rediger ei lagerliste""",
  """listKinds.inventory.duplicateTitle""": """Dupliser lagerliste""",
  """listKinds.inventory.duplicateFailed""":
      """Klarte ikkje duplisere lagerlista""",
  """listKinds.inventory.listMenu""": """Handlingar for lagerliste""",
  """listKinds.inventory.deleteDialogTitle""": """Fjern lagerliste""",
  """listKinds.inventory.emptyTitle""": """Ingen lagerlister enno""",
  """listKinds.inventory.emptyBody""":
      """Opprett din fyrste lagerliste for å leggje til oppføringar.""",
  """listKinds.inventory.trashTitle""": """Papirkorg for lagerlister""",
  """listKinds.inventory.trashEmptyBody""":
      """Sletta lagerlister kjem opp her.""",
  """listKinds.inventory.archiveTitle""": """Arkiverte lagerlister""",
  """listKinds.inventory.archiveEmptyTitle""":
      """Ingen arkiverte lagerlister""",
  """listKinds.inventory.archiveEmptyBody""":
      """Arkiverte lagerlister kjem opp her.""",
  """listKinds.inventory.emptyTrashBody""":
      """Dette vil permanent slette alle lagerlister i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast.""",
  """listKinds.inventory.listRestored""": """Lagerliste gjenoppretta""",
  """listKinds.inventory.listMovedToTrash""":
      """Lagerliste flytta til papirkorga""",
  """listKinds.inventory.listArchived""": """Lagerliste arkivert""",
  """listKinds.inventory.listUnarchived""":
      """Lagerliste henta ut av arkivet""",
  """listKinds.inventory.allTitle""": """Alle lagerlister""",
  """listKinds.inventory.allSubtitle""": """Oppføringar frå alle lagerlister""",
  """listKinds.template.title""": """Malar""",
  """listKinds.template.name""": """Mal""",
  """listKinds.template.newList""": """Ny mal""",
  """listKinds.template.createTitle""": """Opprett ein mal""",
  """listKinds.template.editTitle""": """Rediger ein mal""",
  """listKinds.template.duplicateTitle""": """Dupliser mal""",
  """listKinds.template.duplicateFailed""": """Klarte ikkje duplisere malen""",
  """listKinds.template.listMenu""": """Handlingar for mal""",
  """listKinds.template.deleteDialogTitle""": """Fjern mal""",
  """listKinds.template.emptyTitle""": """Ingen malar enno""",
  """listKinds.template.emptyBody""":
      """Opprett din fyrste mal for å leggje til oppføringar.""",
  """listKinds.template.trashTitle""": """Papirkorg for malar""",
  """listKinds.template.trashEmptyBody""": """Sletta malar kjem opp her.""",
  """listKinds.template.archiveTitle""": """Arkiverte malar""",
  """listKinds.template.archiveEmptyTitle""": """Ingen arkiverte malar""",
  """listKinds.template.archiveEmptyBody""":
      """Arkiverte malar kjem opp her.""",
  """listKinds.template.emptyTrashBody""":
      """Dette vil permanent slette alle malar i papirkorga, saman med alle oppføringane deira. Dette kan ikkje angrast.""",
  """listKinds.template.listRestored""": """Mal gjenoppretta""",
  """listKinds.template.listMovedToTrash""": """Mal flytta til papirkorga""",
  """listKinds.template.listArchived""": """Mal arkivert""",
  """listKinds.template.listUnarchived""": """Mal henta ut av arkivet""",
  """templates.suggestionsHeader""": """Forslag""",
  """templates.drawFailed""":
      """Klarte ikkje leggje til oppføringa frå malen""",
  """templates.attachedLabel""": """Malar:""",
  """templates.attachedPlaceholder""": """Ingen malar""",
  """templates.attachedHint""":
      """Når du skriv inn ei ny oppføring, får du forslag om samsvarande oppføringar frå desse malane.""",
  """templates.suggestInLabel""": """Foreslå i:""",
  """templates.everyList""": """Alle lister""",
  """templates.suggestInPlaceholder""": """Ingen lister""",
  """templates.suggestInHint""":
      """Når du skriv inn ei ny oppføring i desse listene, får du forslag om samsvarande oppføringar frå denne malen. Vel du «Alle lister», kjem òg lister som vert oppretta seinare med.""",
  """templates.learnItems""":
      """Legg automatisk til nye oppføringar frå tilknytte lister""",
  """templates.learnItemsHint""":
      """Ei oppføring som vert lagd til i desse listene, vert kopiert til denne malen, med mindre ein mal som er knytt til den lista, alt har ei oppføring med same namn.""",
  """templates.learnLabel""": """Lær frå lister:""",
  """templates.learnOff""":
      """Ikkje legg til oppføringar frå tilknytte lister""",
  """templates.updateItems""":
      """Legg til nye oppføringar og hald dei oppdaterte""",
  """templates.updateItemsHint""":
      """Ei oppføring som vert lagd til i desse listene, vert kopiert til denne malen, og endrar du ho der, endrar det oppføringa med same namn i malen. Kvar liste held på sine eigne hugsa mengder, og mengda på lager i ei lagerliste vert aldri kopiert. Tømde detaljar når aldri malen, og eit bilete vert berre lagt til når oppføringa i malen ikkje har noko. Berre dei som kan redigere denne malen, endrar han på denne måten.""",
  """templates.updateFieldsLabel""": """Detaljar som skal haldast oppdaterte""",
  """templates.updateFieldsAll""": """Alle detaljar""",
  """templates.updateFields.quantity""": """Tal""",
  """templates.updateFields.category""": """Kategori""",
  """templates.updateFields.description""": """Skildring""",
  """templates.updateFields.stores""": """Butikkar""",
  """templates.updateFields.prices""": """Prisar""",
  """templates.updateFields.labels""": """Etikettar""",
  """templates.updateFields.barcode""": """Strekkode""",
  """templates.updateFields.image""": """Bilete""",
  """templates.updateFields.customFields""": """Eigendefinerte felt""",
  """templates.updateFields.recurrence""": """Gjentek""",
  """templates.updateFields.stock""": """Lagerinnstillingar""",
  """templates.updateTemplate""": """Oppdater mal""",
  """templates.updateNothing""": """Ingenting å endre""",
  """templates.updateEmpty""": """Ingen""",
  """templates.updateHasImage""": """Har eit bilete""",
  """templates.updateFailed""": """Kunne ikkje oppdatere malen""",
  """templates.attachFailed""": """Klarte ikkje lagre dei tilknytte malane""",
  """templates.fillLabel""":
      """Fyll maloppføringar frå desse standardverdiane""",
  """templates.fillHint""":
      """Når ei oppføring vert lagd til frå ein mal, startar dei tomme detaljane med verdiane ovanfor. Kvar person kan overstyre dette i dei personlege innstillingane sine.""",
  """templates.fillPrefLabel""": """Fyll maloppføringar frå standardverdiane""",
  """templates.fillPrefHint""":
      """Når du legg til ei oppføring frå ein mal, vert dei tomme detaljane fylte frå standardverdiane til lista. Kvar liste kan slå dette av i standardverdiane sine.""",
  """templates.fillPrefNames.list""": """Følg kvar liste""",
  """templates.fillPrefNames.always""": """Fyll alltid""",
  """templates.fillPrefNames.never""": """Fyll aldri""",
  """templates.fillPrefFailed""": """Klarte ikkje lagre innstillinga""",
  """templates.applyToList""": """Bruk på liste""",
  """templates.applyTemplate""": """Bruk malen""",
  """templates.attachedTemplates""": """Knytt til denne lista""",
  """templates.otherTemplates""": """Andre malar""",
  """templates.noTargets""":
      """Det finst ingen sjekklister eller lagerlister å bruke denne malen på.""",
  """templates.noItems""": """Denne malen har ingen oppføringar.""",
  """templates.alreadyOnList""": """Allereie på lista""",
  """templates.applyFailed""": """Klarte ikkje bruke malen""",
  """templates.loadFailed""": """Klarte ikkje laste malane""",
  """templates.back""": """Tilbake""",
  """stock.inStock""": """På lager""",
  """stock.full""": """Full""",
  """stock.low""": """Lite""",
  """stock.out""": """Tom""",
  """stock.noTarget""": """Inkje mål""",
  """stock.noAmount""": """Inga mengd""",
  """stock.expiresToday""": """Går ut i dag""",
  """stock.expiresTomorrow""": """Går ut i morgon""",
  """stock.decrease""": """Minsk mengda på lager""",
  """stock.increase""": """Auk mengda på lager""",
  """stock.onHandEdit""": """Mengd på lager""",
  """stock.filter""": """Lager""",
  """stock.filterAll""": """Alle oppføringar""",
  """stock.filterNeedsRestock""": """Må fyllast på""",
  """stock.filterInStock""": """På lager""",
  """stock.writeRefused""":
      """Klarte ikkje lagre lagerendringa. Lagerlista viser no det tenaren har.""",
  """stock.settings.action""": """Innstillingar for lagerlista""",
  """stock.settings.summary""": """Varsel om utløp og påfyllingslista""",
  """stock.settings.title""": """Innstillingar for lagerlista""",
  """stock.settings.name""": """Namn""",
  """stock.settings.nameHint""":
      """Ikon, farge og deling fungerer som på sjekklister.""",
  """stock.settings.expiryWarning""": """Varsel om utløp""",
  """stock.settings.daysBefore""": """Dagar før utløp""",
  """stock.settings.warnHint""":
      """Set 0 for å varsle på sjølve utløpsdatoen.""",
  """stock.settings.restockChecklist""": """Sjekkliste for påfylling""",
  """stock.settings.restockNone""": """Ingen""",
  """stock.settings.restockSetHint""":
      """Oppføringar som blir lite av eller snart går ut, blir lagde til på denne sjekklista.""",
  """stock.settings.restockUnsetHint""":
      """Utan ho blir oppføringar med lite att eller som snart går ut, berre merkte her.""",
  """stock.settings.notifications""": """Varsel""",
  """stock.settings.stockSummary""": """Dagleg lageroversikt""",
  """stock.settings.stockSummaryHint""":
      """Ein gong om dagen, fortel medlemene kva som nyleg har blitt lite av eller snart går ut her. Kvart medlem kan òg slå det av i sine eigne innstillingar.""",
  """stock.settings.cancel""": """Avbryt""",
  """stock.settings.save""": """Lagre""",
  """stock.card.title""": """Lager""",
  """stock.card.mode""": """Lagermodus""",
  """stock.card.count""": """Tal""",
  """stock.card.level""": """Nivå""",
  """stock.card.countHint""":
      """Hald oversikt over kor mange du har, t.d. 4 av 12 egg.""",
  """stock.card.levelHint""":
      """Hald oversikt som Full, Lite eller Tom, t.d. mjøl eller krydder.""",
  """stock.card.onHand""": """På lager""",
  """stock.card.onHandPlaceholder""": """t.d. 4""",
  """stock.card.target""": """Mål""",
  """stock.card.targetPlaceholder""": """t.d. 12 egg""",
  """stock.card.reorderPoint""": """Påfyllingspunkt""",
  """stock.card.reorderPlaceholder""": """t.d. 4""",
  """stock.card.stockLevel""": """Lagernivå""",
  """stock.card.restockAmount""": """Påfyllingsmengd""",
  """stock.card.restockPlaceholder""": """t.d. 1 kg-pose""",
  """stock.card.convertedBlank""":
      """Konvertert til tal. Skriv inn mengda på lager og eit mål.""",
  """stock.card.statusExpired""": """Gått ut.""",
  """stock.card.statusExpiring""": """Går snart ut.""",
  """stock.card.statusLow""": """Lite.""",
  """stock.card.statusOut""": """Tom.""",
  """stock.card.noTargetHint""":
      """Inkje mål: set kor mykje du vil ha, så Pantry veit når det blir lite.""",
  """stock.card.noAmountHint""":
      """Inga mengd: skriv inn kor mykje du har, så Pantry veit når det blir lite.""",
  """stock.card.statusInStock""": """På lager.""",
  """stock.card.templateDefaultMode""":
      """Utan vald lagermodus blir standarden til lagerlista brukt.""",
  """stock.card.templateStartsLevel""":
      """Når han blir lagd i ei lagerliste, startar han som Full.""",
  """stock.card.templateUncounted""":
      """Når han blir lagd i ei lagerliste utan mål, blir han ikkje talt.""",
  """stock.expiry.title""": """Utløp""",
  """stock.expiry.mode""": """Korleis oppføringa går ut""",
  """stock.expiry.none""": """Ingen""",
  """stock.expiry.date""": """Dato""",
  """stock.expiry.keeps""": """Held seg N dagar""",
  """stock.expiry.expiryDate""": """Utløpsdato""",
  """stock.expiry.daysItKeeps""": """Dagar han held seg""",
  """stock.expiry.chip""": """Utløp""",
  """stock.compose.chip""": """Lager""",
  """stock.compose.count""": """Tal""",
  """stock.compose.level""": """Nivå""",
  """stock.compose.fullWhenEmpty""": """Full når tom""",
  """stock.noRestockChecklist""":
      """Denne lagerlista har inga sjekkliste for påfylling, så desse oppføringane blir berre merkte her. Vel ei i innstillingane for lagerlista.""",
  """stock.renewAction""": """Forny utløp""",
  """stock.summaryPref""": """Dagleg lageroversikt""",
  """stock.summaryPrefHint""":
      """Ein gong om dagen, kva som nyleg har blitt lite av eller snart går ut i lagerlistene i dette huset.""",
  """stock.summaryPrefFailed""":
      """Klarte ikkje lagre innstillinga for lageroversikta.""",
  """stock.links.caption""": """Handleliste""",
  """stock.links.tooltipAutoOn""":
      """Ikkje kopla enno: blir lagd til på handlelista når det blir lite""",
  """stock.links.tooltipAutoOff""":
      """Ikkje kopla: blir aldri lagd til på ei handleliste""",
  """stock.links.stateOpen""": """open""",
  """stock.links.stateChecked""": """kryssa av""",
  """stock.links.stateArchived""": """arkivert""",
  """stock.links.stateTrashed""": """i papirkorga""",
  """stock.links.unlink""": """Kople frå""",
  """stock.links.whichOne""": """Kva for ein er det?""",
  """stock.links.autoLink""": """Legg til på handlelista når det blir lite""",
  """stock.links.linkByHand""": """Kople for hand""",
  """stock.links.chipNotAdded""": """Blir ikkje lagd til på ei handleliste""",
  """stock.links.linkDifferent""": """Kople til ei anna oppføring …""",
  """stock.links.linkedHint""":
      """Når det blir lite av ho eller ho snart går ut, kjem denne oppføringa tilbake på den lista.""",
  """stock.links.link""": """Kople""",
  """stock.links.autoHintNoChecklist""":
      """Vel ei sjekkliste for påfylling i innstillingane for lagerlista for å finne eller leggje til denne oppføringa der.""",
  """stock.links.autoHintOff""":
      """Denne oppføringa blir berre merkt her når det blir lite av ho.""",
  """stock.links.linkToItem""": """Kople til ei oppføring …""",
  """stock.links.addToList""": """Legg til i ei handleliste …""",
  """stock.links.addToListTitle""": """Kva liste skal ho i?""",
  """stock.links.addToListFailed""": """Kunne ikkje leggje til i lista""",
  """stock.links.pickerTitle""": """Kople til ei oppføring på ei sjekkliste""",
  """stock.links.pickerField""": """Oppføring på sjekkliste""",
  """stock.links.pickerSearch""": """Søk i oppføringar på sjekklister …""",
  """stock.links.pickerSearching""": """Søkjer …""",
  """stock.links.pickerEmpty""": """Fann ingen oppføringar""",
  """stock.links.pickerArchived""": """arkivert""",
  """stock.links.pickerFailed""":
      """Klarte ikkje laste oppføringar. Sjekk tilkoplinga og prøv igjen.""",
  """stock.links.cancel""": """Avbryt""",
  """stock.restock.pinnedChipBare""": """Festa""",
  """stock.restock.pinnedChipTooltip""":
      """Festa, så lageret lèt det vere. Trykk for å løysa.""",
  """stock.restock.noLongerNeeded""": """Ikkje lenger nødvendig""",
  """notesWall.noNotes""": """Ingen notat enno""",
  """notesWall.failedToLoad""": """Klarte ikkje laste notat""",
  """notesWall.saveFailed""": """Klarte ikkje lagre notat.""",
  """notesWall.deleteFailed""": """Klarte ikkje slette notatet.""",
  """notesWall.deleteConfirm""": """Slett dette notatet?""",
  """notesWall.selectNotes""": """Vel notat""",
  """notesWall.viewTrash""": """Vis papirkorga""",
  """notesWall.noteSettings""": """Notatinnstillingar""",
  """notesWall.exitTrash""": """Gå ut av papirkorga""",
  """notesWall.trashTitle""": """Papirkorg""",
  """notesWall.trashEmpty""": """Papirkorga er tom.""",
  """notesWall.emptyTrash""": """Tøm papirkorga""",
  """notesWall.emptyTrashConfirm""": """Tøm papirkorga?""",
  """notesWall.emptyTrashConfirmBody""":
      """Alle notata i papirkorga vil bli sletta permanent. Dette kan ikkje angrast.""",
  """notesWall.emptyTrashFailed""": """Klarte ikkje tømme papirkorga.""",
  """notesWall.failedToLoadTrash""": """Klarte ikkje laste papirkorga.""",
  """notesWall.restore""": """Gjenopprett""",
  """notesWall.restoreFailed""": """Klarte ikkje gjenopprette notat.""",
  """notesWall.permanentlyDelete""": """Slett permanent""",
  """notesWall.permanentlyDeleteConfirm""":
      """Slett dette notatet permanent?""",
  """notesWall.permanentlyDeleteConfirmBody""": """Dette kan ikkje angrast.""",
  """notesWall.newNote""": """Nytt notat""",
  """notesWall.editNote""": """Rediger notat""",
  """notesWall.unsavedChanges""": """Ulagra endringar""",
  """notesWall.unsavedChangesBody""":
      """Du har ulagra endringar. Vil du lagre dei?""",
  """notesWall.discard""": """Forkast""",
  """notesWall.keepEditing""": """Fortset å redigere""",
  """notesWall.pinNote""": """Fest notat""",
  """notesWall.unpinNote""": """Fjern festing av notat""",
  """notesWall.importToList""": """Importer til liste""",
  """notesWall.importNoLists""":
      """Ingen lister tilgjengelege å importere til.""",
  """notesWall.syncedFileMissing""": """Den synkroniserte fila manglar""",
  """notesWall.startFileSync""": """Synkroniser med ei fil""",
  """notesWall.stopFileSync""": """Stopp synkronisering med fila""",
  """notesWall.importFromNextcloud""": """Importer frå Nextcloud""",
  """notesWall.fileSyncStopped""": """Slutta å synkronisere med fila""",
  """notesWall.startFileSyncFailed""":
      """Kunne ikkje starte synkronisering med ei fil.""",
  """notesWall.stopFileSyncFailed""":
      """Kunne ikkje stoppe synkroniseringa med fila.""",
  """notesWall.importFromFileFailed""": """Kunne ikkje importere fila.""",
  """notesWall.stopFileSyncConfirm""": """Stoppe synkroniseringa med fila?""",
  """notesWall.stopFileSyncConfirmBody""":
      """Notatet og fila beheld det dei har no, men endringar i den eine kjem ikkje lenger fram til den andre.""",
  """notesWall.filePicker.chooseFolder""": """Vel ei mappe""",
  """notesWall.filePicker.chooseFile""": """Vel ei fil""",
  """notesWall.filePicker.chooseThisFolder""": """Vel denne mappa""",
  """notesWall.filePicker.root""": """Filer""",
  """notesWall.filePicker.emptyFolder""": """Denne mappa er tom.""",
  """notesWall.filePicker.noTextFiles""": """Ingen tekstfiler i denne mappa.""",
  """notesWall.filePicker.failedToLoad""": """Kunne ikkje opne denne mappa.""",
  """notesWall.filePicker.folderReadOnly""":
      """Du kan ikkje leggje til filer i denne mappa.""",
  """notesWall.filePicker.chooseImage""": """Vel eit bilete""",
  """notesWall.filePicker.noImages""": """Ingen bilete i denne mappa.""",
  """notesWall.filePicker.linkFile""": """Lenk til fila""",
  """notesWall.filePicker.linkFileHint""":
      """Viser fila frå Nextcloud-en din. Lenkja verkar framleis om du endrar namn på fila eller flyttar ho.""",
  """notesWall.filePicker.importCopy""": """Importer ein kopi""",
  """notesWall.filePicker.importCopyHint""":
      """Lagrar ein eigen kopi i Pantry. Endringar i originalen påverkar ikkje kopien.""",
  """notesWall.title""": """Tittel""",
  """notesWall.content""": """Innhald""",
  """notesWall.color""": """Farge""",
  """notesWall.sort.newestFirst""": """Nyaste fyrst""",
  """notesWall.sort.oldestFirst""": """Eldste fyrst""",
  """notesWall.sort.titleAZ""": """Tittel A-Z""",
  """notesWall.sort.titleZA""": """Tittel Z-A""",
  """notesWall.sort.custom""": """Sjølvvald""",
  """photoBoard.searchEverywhere""": """Søk overalt""",
  """photoBoard.noPhotos""": """Ingen bilete enno.""",
  """photoBoard.failedToLoad""": """Klarte ikkje laste bilete.""",
  """photoBoard.uploadFailed""": """Klarte ikkje laste opp bilete.""",
  """photoBoard.attachFromFilesFailed""": """Kunne ikkje leggje til fila.""",
  """photoBoard.waitingForConnection""": """Ventar på tilkopling""",
  """photoBoard.deleteFailed""": """Klarte ikkje slette bilete""",
  """photoBoard.deleteConfirm""": """Slett dette biletet?""",
  """photoBoard.selectPhotos""": """Vel bilete""",
  """photoBoard.viewTrash""": """Vis papirkorga""",
  """photoBoard.photoSettings""": """Biletinnstillingar""",
  """photoBoard.exitTrash""": """Gå ut av papirkorga""",
  """photoBoard.trashTitle""": """Papirkorg""",
  """photoBoard.trashEmpty""": """Papirkorga er tom.""",
  """photoBoard.emptyTrash""": """Tøm papirkorga""",
  """photoBoard.emptyTrashConfirm""": """Tøm papirkorga?""",
  """photoBoard.emptyTrashConfirmBody""":
      """Alle bielta i papirkorga vil bli sletta permanent. Dette kan ikkje angrast.""",
  """photoBoard.emptyTrashFailed""": """Klarte ikkje tømme papirkorga.""",
  """photoBoard.failedToLoadTrash""": """Klarte ikkje laste papirkorga.""",
  """photoBoard.restore""": """Gjenopprett""",
  """photoBoard.restoreFailed""": """Kunne ikkje gjenopprette bilete.""",
  """photoBoard.permanentlyDelete""": """Slett permanent""",
  """photoBoard.permanentlyDeleteConfirm""":
      """Slett dette biletet permanent?""",
  """photoBoard.permanentlyDeleteConfirmBody""": """Dette kan ikkje angrast.""",
  """photoBoard.deleteFolder""": """Slett mappe""",
  """photoBoard.deleteFolderConfirm""": """Slett denne mappa?""",
  """photoBoard.deleteFolderKeepPhotos""": """Flytt bilete til rotmappa.""",
  """photoBoard.deleteFolderDeleteAll""": """Slett mappa og bilete""",
  """photoBoard.newFolder""": """Ny mappe""",
  """photoBoard.folderName""": """Katalognavn""",
  """photoBoard.renameFolder""": """Gi nytt namn til mappe""",
  """photoBoard.caption""": """Bilettekst""",
  """photoBoard.addMenu.fromDevice""": """Frå eininga""",
  """photoBoard.addMenu.fromComputer""": """Frå datamaskina""",
  """photoBoard.addMenu.camera""": """Ta bilete""",
  """photoBoard.addMenu.fromFiles""": """Frå Nextcloud-filer""",
  """photoBoard.addMenu.newFolder""": """Ny mappe""",
  """photoBoard.sort.foldersFirst""": """Mapper fyrst""",
  """photoBoard.sort.newestFirst""": """Nyaste fyrst""",
  """photoBoard.sort.oldestFirst""": """Eldste fyrst""",
  """photoBoard.sort.captionAZ""": """Bilettekst A-Z""",
  """photoBoard.sort.captionZA""": """Bilettekst Z-a""",
  """photoBoard.sort.custom""": """Sjølvvald""",
  """shopping.startShopping""": """Start handel""",
  """shopping.resumeShopping""": """Hald fram handelen""",
  """shopping.shoppingHistory""": """Handelshistorikk""",
  """shopping.resume""": """Hald fram""",
  """shopping.bannerShoppingNow""": """Handlar no""",
  """shopping.join""": """Bli med""",
  """shopping.joinConfirmTitle""": """Bli med på denne handelen?""",
  """shopping.endMineAndJoin""": """Avslutt min og bli med""",
  """shopping.joinFailed""": """Klarte ikkje å bli med på handelen.""",
  """shopping.leaveTrip""": """Forlat handelen""",
  """shopping.leaveTripFailed""": """Klarte ikkje å forlate handelen.""",
  """shopping.startTitle""": """Start handel""",
  """shopping.listsToShop""": """Lister å handle""",
  """shopping.selectAll""": """Vel alle""",
  """shopping.selectNone""": """Vel ingen""",
  """shopping.noListsToShop""": """Ingen lister å handle enno.""",
  """shopping.shopAllStores""": """Handle alt på ein gong""",
  """shopping.shopAllStoresHint""":
      """Dette slår saman alle butikkane til éi fane, så du kan handle alt på ein gong""",
  """shopping.storesTitle""": """Butikkar""",
  """shopping.storesHint""":
      """Slå på eller av butikkane du skal innom, og dra for å setje rekkjefølgja.""",
  """shopping.storesHintAll""": """Slå på eller av butikkane du handlar for.""",
  """shopping.allItems""": """Alle varer""",
  """shopping.noStoresWithItems""":
      """Ingen av dei valde listene har varer knytte til ein butikk.""",
  """shopping.includeUnassigned""": """Ta med varer utan butikk""",
  """shopping.itemsToShop""": """Varer å handle""",
  """shopping.selectInvert""": """Snu om""",
  """shopping.noItemsToShop""":
      """Dei valde listene har ikkje noko att å handle.""",
  """shopping.pickAtLeastOneItem""": """Vel minst éi vare å handle.""",
  """shopping.start""": """Start""",
  """shopping.startFailed""": """Klarte ikkje å starte handelen.""",
  """shopping.tripInProgress""": """Du har allereie ein handel i gang.""",
  """shopping.tripWithHousemate""":
      """Du handlar saman med nokon andre i husstanden.""",
  """shopping.endPreviousTrip""": """Avslutt førre handel""",
  """shopping.endPreviousFailed""": """Klarte ikkje å avslutte førre handel.""",
  """shopping.makePrivate""": """Skjul handelen for husfellane""",
  """shopping.makePublic""": """Vis handelen for husfellane""",
  """shopping.privateBadge""": """Privat""",
  """shopping.nextStore""": """Neste butikk""",
  """shopping.finish""": """Fullfør""",
  """shopping.finishTrip""": """Fullfør handelen""",
  """shopping.allCheckedHere""": """Alt kryssa av her""",
  """shopping.moveOnToNext""": """Gå vidare til neste butikk.""",
  """shopping.allDone""": """Alt ferdig""",
  """shopping.everythingInCart""": """Alt er i korga.""",
  """shopping.nothingToBuyHere""": """Ingenting å kjøpe her.""",
  """shopping.checkFailed""": """Klarte ikkje å oppdatere vara.""",
  """shopping.buyLess""": """Minsk mengda som er kjøpt""",
  """shopping.buyMore""": """Auk mengda som er kjøpt""",
  """shopping.quantityFailed""":
      """Klarte ikkje å endre mengda som er kjøpt.""",
  """shopping.loadItemsFailed""": """Klarte ikkje å laste varene.""",
  """shopping.tripEndedByHousemate""": """Denne handelen er avslutta.""",
  """shopping.cancelTrip""": """Avbryt handelen""",
  """shopping.reorderAisles""": """Endre rekkjefølgja på gangane""",
  """shopping.cancelTripTitle""": """Avbryte denne handelen?""",
  """shopping.cancelTripBody""":
      """Handelen tek slutt for alle som er med. Ingenting som er kryssa av på denne handelen, blir kryssa av på listene dine, og ingen lager blir endra.""",
  """shopping.keepShopping""": """Handle vidare""",
  """shopping.tripCancelled""": """Handelen er avbroten""",
  """shopping.tripAlreadyEnded""": """Denne handelen var alt avslutta.""",
  """shopping.cancelTripFailed""": """Klarte ikkje å avbryte handelen.""",
  """shopping.removeFromTrip""": """Fjern frå handleturen""",
  """shopping.removedFromTrip""": """Fjerna frå denne handleturen""",
  """shopping.undo""": """Angre""",
  """shopping.undoRemoveFailed""": """Klarte ikkje å angre.""",
  """shopping.restore""": """Gjenopprett""",
  """shopping.restoreFailed""": """Klarte ikkje å gjenopprette varen.""",
  """shopping.reviewTitle""": """Oppsummering""",
  """shopping.advanceTitle""": """Neste butikk""",
  """shopping.actualPaid""": """Faktisk betalt""",
  """shopping.grandTotal""": """Totalsum""",
  """shopping.finishChecksOff""":
      """Når du avsluttar handleturen, blir desse varene kryssa av på listene sine.""",
  """shopping.anyStore""": """Kva som helst butikk""",
  """shopping.editTotalsTitle""": """Rediger summane for handelen""",
  """shopping.editTotals""": """Rediger summar""",
  """shopping.doneEditing""": """Ferdig""",
  """shopping.putAwayTitle""": """Rydd på plass""",
  """shopping.putAwayFill""": """Fyll opp""",
  """shopping.putAwayFillHint""":
      """Fyller oppføringa opp til målet. Trykk for å skrive inn ei mengd i staden.""",
  """shopping.putAwayMoveTo""": """Flytt til""",
  """shopping.putAwaySplitWith""": """Set òg noko i""",
  """shopping.putAwayPutIn""": """Set i""",
  """shopping.putAwayRemove""": """Fjern frå denne lagerlista""",
  """shopping.notPutAway""": """Ikkje rydda på plass""",
  """shopping.unknownInventory""": """Ukjend lagerliste""",
  """shopping.remindersTitle""": """Påminningar""",
  """shopping.manageReminders""": """Handter påminningar""",
  """shopping.reminderGroupStart""": """Ved start""",
  """shopping.reminderGroupAdvance""": """Mellom butikkar""",
  """shopping.reminderGroupEnd""": """Ved slutt""",
  """shopping.noRemindersHere""": """Ingen påminningar her enno.""",
  """shopping.noRemindersStep""":
      """Ingen påminningar for dette steget enno.""",
  """shopping.addReminders""": """Legg til påminningar""",
  """shopping.addReminderHint""": """Legg til ei påminning""",
  """shopping.reminderWhen""": """Når skal ho visast""",
  """shopping.whenOnStart""": """Ved start""",
  """shopping.whenOnStoreAdvance""": """Mellom butikkar""",
  """shopping.whenOnClose""": """Ved slutt""",
  """shopping.add""": """Legg til""",
  """shopping.reminderSaveFailed""": """Klarte ikkje å lagre påminninga.""",
  """shopping.reminderDeleteFailed""": """Klarte ikkje å slette påminninga.""",
  """shopping.historyTitle""": """Handelshistorikk""",
  """shopping.scopeMine""": """Mine""",
  """shopping.scopeHouse""": """Hus""",
  """shopping.noStorePath""": """Ingen butikk""",
  """shopping.loadMore""": """Last inn meir""",
  """shopping.noTripsYet""": """Ingen handlar enno.""",
  """shopping.noHouseTripsYet""": """Ingen handlar i dette huset enno.""",
  """shopping.loadHistoryFailed""": """Klarte ikkje å laste historikken.""",
  """shopping.deleteTrip""": """Slett handelen""",
  """shopping.deleteTripTitle""": """Slett handelen""",
  """shopping.deleteTripBody""":
      """Denne handelen og summane hennar blir fjerna for godt frå handlehistorikken. Dette kan ikkje angrast.""",
  """shopping.tripDeleted""": """Handletur sletta""",
  """shopping.deleteTripFailed""": """Klarte ikkje å slette handelen.""",
  """shopping.cancelledBadge""": """Avbroten""",
  """shopping.undoTrip""": """Angre handelen""",
  """shopping.undoTripTitle""": """Angre denne handelen?""",
  """shopping.undoTripBody""":
      """Alt som vart kryssa av på denne handelen går tilbake på lista si, og det han la til i lagera dine vert teke ut att. Varer som er endra sidan handelen, vert verande som dei er.""",
  """shopping.undoTripDone""": """Handelen er angra""",
  """shopping.undoTripConflict""":
      """Denne handelen kan ikkje angrast lenger""",
  """shopping.undoTripFailed""": """Klarte ikkje å angre handelen.""",
  """shopping.undoSkippedTitle""": """Nokre varer vart verande som dei var""",
  """shopping.undoSkippedBody""":
      """Handelen vart angra, men desse varene vart ikkje sette tilbake:""",
  """shopping.undoSkippedUnnamed""": """Ei vare""",
  """shopping.undoSkippedChanged""": """ho vart endra etter handelen""",
  """shopping.undoSkippedGone""": """ho vart sletta""",
  """shopping.undoneBadge""": """Angra""",
  """shopping.loadFailed""": """Noko gjekk gale. Prøv igjen.""",
  """shopping.uncategorized""": """Utan kategori""",
  """share.title""": """Del til Pantry""",
  """share.chooseHouse""": """Vel hus""",
  """share.choosePhotoDestination""": """Last opp til""",
  """share.photoBoardRoot""": """Fotovegg""",
  """share.newFolder""": """Ny mappe""",
  """share.newFolderName""": """Katalognavn""",
  """share.failedToCreateFolder""": """Klarte ikkje opprette mappe.""",
  """share.failedToOpenShare""": """Kunne ikkje opne det delte innhaldet.""",
  """share.noHouses""": """Ingen hus tilgjengeleg. Opprett eit hus fyrst.""",
  """recurrence.title""": """Gjentaking""",
  """recurrence.presets""": """Førehandsval""",
  """recurrence.daily""": """Kvar dag""",
  """recurrence.weekly""": """Kvar veke""",
  """recurrence.monthly""": """Månadleg""",
  """recurrence.everyLabel""": """Kvar""",
  """recurrence.unit""": """Eining""",
  """recurrence.unitDays""": """dagar""",
  """recurrence.unitWeeks""": """veker""",
  """recurrence.unitMonths""": """månadar""",
  """recurrence.unitYears""": """år""",
  """recurrence.repeatOn""": """Gjenta på""",
  """recurrence.monthlyModeDays""": """Dagar i månaden""",
  """recurrence.monthlyModeWeekday""": """Ein vekedag i månaden""",
  """recurrence.monthDaysHint""":
      """Lat stå tomt for å gjenta same dag kvar månad""",
  """recurrence.yearlyDate""": """Dato""",
  """recurrence.yearlyDateHint""":
      """Lat stå tomt for å gjenta same dato kvart år""",
  """recurrence.pickDate""": """Vel dato""",
  """recurrence.ends""": """Sluttar""",
  """recurrence.never""": """Aldri""",
  """recurrence.after""": """Etter""",
  """recurrence.occurrences""": """gjentakingar""",
  """recurrence.onDate""": """På dato""",
  """recurrence.countFromCompletion""":
      """Baser intervallet på når oppføringa var markert som fullført""",
  """recurrence.countFromCompletionHintOff""":
      """Tidsplanen er førehandsdefinert: oppføringa kjem tilbake uavhengig av når det var markert som fullført.""",
  """recurrence.countFromCompletionHintOn""":
      """Den neste gjentakinga er basert frå når du markerar oppføringa som fullført, så det kjem alltid tilbake eit fullt intervall etter att det var fullført.""",
  """recurrence.summary""": """Oppsumering""",
  """recurrence.notSet""": """ikkje angitt""",
  """recurrence.set""": """angitt""",
  """recurrence.dayNames.monday""": """Måndag""",
  """recurrence.dayNames.tuesday""": """Tysdag""",
  """recurrence.dayNames.wednesday""": """Onsdag""",
  """recurrence.dayNames.thursday""": """Torsdag""",
  """recurrence.dayNames.friday""": """Fredag""",
  """recurrence.dayNames.saturday""": """Laurdag""",
  """recurrence.dayNames.sunday""": """Sundag""",
  """recurrence.dayAbbr.mo""": """Må""",
  """recurrence.dayAbbr.tu""": """Ty""",
  """recurrence.dayAbbr.we""": """On""",
  """recurrence.dayAbbr.th""": """To""",
  """recurrence.dayAbbr.fr""": """Fr""",
  """recurrence.dayAbbr.sa""": """La""",
  """recurrence.dayAbbr.su""": """Su""",
  """recurrence.ordinal.first""": """Første""",
  """recurrence.ordinal.second""": """Andre""",
  """recurrence.ordinal.third""": """Tredje""",
  """recurrence.ordinal.fourth""": """Fjerde""",
  """recurrence.ordinal.last""": """Siste""",
  """recurrence.ordinalInline.first""": """første""",
  """recurrence.ordinalInline.second""": """andre""",
  """recurrence.ordinalInline.third""": """tredje""",
  """recurrence.ordinalInline.fourth""": """fjerde""",
  """recurrence.ordinalInline.last""": """siste""",
  """sync.offline""": """Fråkobla""",
  """sync.syncing""": """Synkroniserer endringar…""",
  """sync.synced""": """Alle endringar er lagra""",
  """sync.syncError""": """Kunne ikkje synkronisere endringar""",
  """sync.failedOne""":
      """Kunne ikkje lagre ei endring: tenaren feila gong på gong.""",
  """sync.retry""": """Prøv igjen no""",
  """markdownEditor.editSource""": """Markdown""",
  """markdownEditor.editRich""": """Rik tekst""",
  """markdownEditor.insertTable""": """Set inn tabell""",
  """markdownEditor.tableColumns""": """Kolonnar""",
  """markdownEditor.tableRows""": """Rader""",
  """markdownEditor.insert""": """Set inn""",
  """markdownEditor.addTableRow""": """Legg til rad""",
  """markdownEditor.addTableColumn""": """Legg til kolonne""",
  """markdownEditor.removeTableRow""": """Fjern rad""",
  """markdownEditor.removeTableColumn""": """Fjern kolonne""",
  """markdownEditor.deleteTable""": """Slett tabell""",
  """markdownEditor.editTable""": """Rediger tabell""",
  """markdownEditor.doneEditingTable""": """Ferdig""",
  """wear.notSignedIn""": """Logg inn på telefonen din""",
  """wear.changeList""": """Byt liste""",
  """wear.progression""": """Runde""",
  """wear.done""": """Ferdig""",
  """wear.skipped""": """Fjerna""",
  """wear.account""": """Konto""",
  """wear.markDone""": """Merk som ferdig""",
  """wear.markUndone""": """Merk som ugjort""",
  """wear.repeats""": """Tidsplan""",
  """wear.openOnPhone""": """Opna på telefonen""",
  """wear.openedOnPhone""": """Sjå på telefonen din""",
  """wear.openOnPhoneFailed""": """Fekk ikkje kontakt med telefonen""",
  """wear.addedBy""": """Lagt til av""",
  """wear.added""": """Lagt til""",
  """wear.updated""": """Oppdatert""",
  """wear.tasks""": """Oppgåver""",
  """wear.nothingToCheckOff""": """Ingenting å krysse av""",
  """wear.nothingRemoved""": """Ingenting er fjerna""",
  """wear.allTasksDone""": """Alt er gjort""",
  """wear.emptyNote""": """Dette notatet er tomt""",
  """wear.noLists""": """Ingen lister her enno""",
  """wear.setupTitle""": """Set opp Pantry""",
  """wear.setupBody""": """Logg inn frå telefonen — ingenting å skrive her.""",
  """wear.setupNoLink""": """Inga telefonkopling""",
  """wear.setupNoLinkBody""":
      """Denne klokka når ingen telefon. Pantry treng ein for å logge inn.""",
  """wear.setupNoPhone""": """Kople til telefonen din""",
  """wear.setupNoPhoneBody""":
      """Ha telefonen nærare og lat denne skjermen stå open.""",
  """wear.setupPhoneSignedOut""": """Logg inn på telefonen først""",
  """wear.setupPhoneSignedOutBody""":
      """Telefonen din er ikkje logga inn i Pantry enno.""",
  """wear.setupSyncing""": """Hentar listene dine""",
  """wear.setupSyncingBody""": """Straks ferdig.""",
  """wear.signOutWait""": """Send fyrst""",
  """wear.signOutSending""": """Sender …""",
  """wear.signOutAnyway""": """Logg ut likevel""",
  """wear.signOutTitle""": """Logge ut?""",
  """wear.signOutBody""":
      """Denne klokka gløymer huset ditt. Telefonen din er framleis innlogga.""",
  """wear.house""": """Hus""",
  """wear.noHouses""": """Ingen hus enno""",
  """wear.settings""": """Innstillingar""",
  """wear.refreshInterval""": """Oppdater""",
  """wear.refreshOff""": """Av""",
  """wear.allSaved""": """Alt er lagra""",
  """wear.agoJustNow""": """nettopp""",
  """wear.setUpAgain""": """Set opp på nytt""",
  """wear.sessionExpiredShort""":
      """Telefonen din må logge inn denne klokka på nytt.""",
  """wear.privateTrip""": """Privat handletur""",
  """wear.needsConnection""": """Treng ei tilkopling""",
  """wear.needsWifi""": """Tenaren treng Wi-Fi""",
  """wear.pickAList""": """Vel ei liste først""",
  """wear.chipsTitle""": """Brikker på denne klokka""",
  """wear.noStoresHere""": """Ingen butikkar enno""",
  """wear.hereNow""": """Her no""",
  """wear.advanceFailed""": """Fekk ikkje gå vidare""",
  """wear.finishFailed""": """Fekk ikkje avslutta handleturen""",
  """wear.startMyOwn""": """Start min eigen""",
  """wear.joinFailed""": """Fekk ikkje bli med""",
  """wear.sharedTrip""": """Delt handletur""",
  """wear.leaveTripBody""": """Handleturen held fram for dei andre.""",
  """wear.leaveFailed""": """Fekk ikkje gå ut""",
  """wear.cancelTripBody""":
      """Tek slutt for alle. Ingenting avkryssa kjem på listene.""",
  """wear.cancelFailed""": """Fekk ikkje avbryte""",
  """wear.notBilled""": """Ikkje sett""",
  """wear.currency""": """Valuta""",
  """wear.notANumber""": """Berre tal""",
  """wear.crown""": """Krone""",
  """wear.crownScrollsList""": """Bla i lista""",
  """wear.crownTurnsPages""": """Byt side""",
  """wear.undoWindow""": """Angre""",
  """wear.undoOff""": """Av""",
  """wear.qrSignIn""": """Logg inn med QR""",
  """wear.qrServer""": """Tenaren din""",
  """wear.qrServerHint""": """cloud.example.com""",
  """wear.qrShowCode""": """Vis kode""",
  """wear.qrUnreachable""": """Fekk ikkje kontakt med tenaren""",
  """wear.qrExpired""": """Koden gjekk ut""",
  """wear.qrNotSaved""": """Klarte ikkje å lagre innlogginga på denne klokka""",
  """wear.qrStartOver""": """Byrj på nytt""",
  """wear.certUntrustedShort""": """Tenaren er ikkje stadfesta""",
  """wear.serverMovedShort""": """Tenaradressa er endra""",
  """wear.trustCertificate""": """Stol på sertifikatet""",
  """wear.certTrust""": """Stol på det""",
  """wear.certUnreadable""": """Fekk ikkje lese sertifikatet til tenaren""",
  """wear.notifications""": """Varsel""",
  """wear.notificationsAllowed""": """Tillate""",
  """wear.notificationsBlocked""": """Blokkerte""",
  """wear.shoppingTripChip""": """Handletur""",
  """wear.followPhone""": """Følg telefonen""",
  """wear.accent""": """Aksentfarge""",
  """wear.accentServer""": """Nextcloud-fargen din""",
  """wear.accentApp""": """Pantry-fargen""",
  """wear.stockClose""": """Ferdig med å justere""",
  """wear.nothingNeedsRestock""": """Ingenting treng påfyll""",
  """watch.title""": """Klokke""",
  """watch.requestWarning""":
      """Tillat berre dette om klokka er di. Ho får same tilgang til husstanden som denne telefonen.""",
  """watch.allow""": """Tillat""",
  """watch.deny""": """Avslå""",
  """watch.transferring""": """Loggar inn klokka di""",
  """watch.transferringBody""":
      """Lat denne skjermen stå open til det er ferdig.""",
  """watch.pairedSnack""": """Klokka di er logga inn""",
  """watch.pairFailedSnack""": """Fekk ikkje kontakt med klokka""",
  """watch.waitingBody""":
      """Opna Pantry på klokka og trykk «Opna på telefonen». Førespurnaden dukkar opp her.""",
  """watch.pairedBody""":
      """Klokka di er logga inn og held følgje med denne telefonen.""",
  """watch.pairedStatus""": """Logga inn""",
  """watch.unnamedWatch""": """Klokka di""",
  """watch.unpair""": """Kople frå klokka""",
  """watch.unpairSubtitle""":
      """Logg ut denne klokka og slutt å synkronisere til henne""",
  """watch.unpairTitle""": """Kople frå denne klokka?""",
  """watch.unpairBody""":
      """Klokka loggar ut og gløymer husstanden din. Du kan setje henne opp att når som helst.""",
  """watch.chipsTitle""": """Varedetaljar på klokka""",
  """watch.chipsBody""":
      """Klokka vel sine eigne varedetaljar, under Brikker på denne klokka i innstillingane hennar. Endrar du dei på denne telefonen, blir klokka ståande som ho er.""",
  """watchTips.section""": """Tips""",
  """watchTips.sectionBody""":
      """Korte gjennomgangar av korleis klokkeappen fungerer på handleddet.""",
  """watchTips.stepsLabel""": """Steg for steg""",
  """watchTips.pairTitle""": """Set opp klokka""",
  """watchTips.pairSubtitle""": """Logg inn klokka frå denne telefonen""",
  """watchTips.pairBody""":
      """Ei klokke er ein dårleg stad å skrive eit passord, så ho lånar innlogginga frå denne telefonen i staden. Ingenting blir skrive på handleddet.""",
  """watchTips.pairStep1""":
      """Opna Pantry på klokka. Ho viser ein oppsettsskjerm.""",
  """watchTips.pairStep2""":
      """Trykk «Opna på telefonen». Klokka ber denne telefonen ta over.""",
  """watchTips.pairStep3""":
      """Lås opp denne telefonen og trykk «Tillat» på førespurnaden som dukkar opp her.""",
  """watchTips.pairStep4""":
      """Lat denne skjermen stå open til han seier at klokka er logga inn.""",
  """watchTips.pairNote""":
      """Ingen telefon for handa? Klokka kan vise ein QR-kode i staden. Skann han med eit kva som helst kamera og fullfør innlogginga i nettlesaren som opnar seg.""",
  """watchTips.itemsTitle""": """Kryss av ting""",
  """watchTips.itemsSubtitle""":
      """Trykk for å krysse av, hald inne for detaljar""",
  """watchTips.itemsBody""":
      """Rada midt på skjermen er den trykket ditt verkar på. Alt du kan gjere med ei vare heng på den rada.""",
  """watchTips.itemsStep1""":
      """Trykk på den midtre rada for å krysse henne av. Trykk igjen for å hente henne tilbake.""",
  """watchTips.itemsStep2""":
      """Ein ring tømmer seg rundt rada så lenge endringa framleis kan takast tilbake. Trykk ein gong til innanfor det vindauget, så blir ingenting skrive.""",
  """watchTips.itemsStep3""":
      """Hald inne ei rad for å opne henne. Mengd, pris, kategori og notat ligg der, saman med ein knapp som opnar vara på denne telefonen.""",
  """watchTips.itemsNote""":
      """Trykkjer du på ei rad som ikkje er i midten, kjem ho berre dit. Det neste trykket er det som verkar, så eit bomskot kostar berre litt rulling.""",
  """watchTips.pagesTitle""": """Finn fram""",
  """watchTips.pagesSubtitle""": """Sveip mellom sider, sveip deg ut att""",
  """watchTips.pagesBody""":
      """Klokkeappen er ei rekkje sider i fullskjerm under éin tittel. Det finst ingen meny å opne.""",
  """watchTips.pagesStep1""":
      """Sveip til sides for å flytte deg mellom lista, fotoveggen, notatveggen og kontosida.""",
  """watchTips.pagesStep2""":
      """Strekane under tittelen seier kor mange sider det er og kva for ei du er på.""",
  """watchTips.pagesStep3""":
      """Sveip inn frå kanten av skjermen for å gå ut att av alt du har opna.""",
  """watchTips.pagesNote""":
      """Tittelen namngjev alltid sida du er på, og linja under namngjev gruppa den midtre rada høyrer til.""",
  """watchTips.listsTitle""": """Byt liste""",
  """watchTips.listsSubtitle""": """Trykk på tittelen øvst""",
  """watchTips.listsBody""":
      """Namnet øvst på skjermen er ein knapp. Eit trykk opnar dei to tinga du ville forlate ei liste for.""",
  """watchTips.listsStep1""": """Trykk på listenamnet øvst på skjermen.""",
  """watchTips.listsStep2""":
      """To knappar fell ned under han, «Start handel» og «Byt liste».""",
  """watchTips.listsStep3""":
      """Trykk «Byt liste» og vel ei anna, eller «Alle lister» for å sjå alt på ein gong.""",
  """watchTips.listsNote""":
      """Knappane fell saman av seg sjølve etter nokre sekund, så eit uhell på tittelen kostar ingenting.""",
  """watchTips.shoppingTitle""": """Gå ein handletur""",
  """watchTips.shoppingSubtitle""": """Gå butikkane med telefonen i lomma""",
  """watchTips.shoppingBody""":
      """Ein handletur gjer klokka til ein handlefølgjesvein. Sidene blir dei du vil ha i ein gang, og husstanden kan følgje med.""",
  """watchTips.shoppingStep1""":
      """Trykk på tittelen, så «Start handel». Vel listene, butikkane, og om husfolka ser turen.""",
  """watchTips.shoppingStep2""":
      """Sidene blir sjølve turen, ei for kor langt han er komen, ei for lista, ei for det kjøpte og ei for det hoppa over.""",
  """watchTips.shoppingStep3""":
      """Kryss av undervegs. Det du hoppar over landar på si eiga side og går tilbake på lista med eit trykk.""",
  """watchTips.shoppingStep4""":
      """Når du forlèt ein butikk, spør klokka kva kassa tok, og sender deg vidare til neste.""",
  """watchTips.shoppingStep5""":
      """Etter den siste butikken viser «Fullfør handelen» summen før noko blir avslutta.""",
  """watchTips.shoppingNote""":
      """Eit trykk på ein butikk på framdriftssida flyttar turen rett dit, bakover like godt som framover, så ein feilveg er ei retting og ikkje ein ny start.""",
  """watchTips.crownTitle""": """Vri på krona""",
  """watchTips.crownSubtitle""": """Rull lista, eller bla i sidene""",
  """watchTips.crownBody""":
      """Å vri på krona eller den dreibare ramma rullar lista framfor deg, og held fingeren unna det du les.""",
  """watchTips.crownStep1""":
      """Vri på krona for å gå gjennom lista ei rad om gongen. Rada ho landar på er den eit trykk verkar på.""",
  """watchTips.crownStep2""":
      """Vil du at ei vriding skal bla i sider i staden, opna «Konto», så «Innstillingar», så «Krone» på klokka.""",
  """watchTips.crownNote""":
      """Ei vriding gjer éin ting om gongen. Gjev du krona til sidene, blir lister rulla med fingeren åleine.""",
  """watchTips.offlineTitle""": """Ho verkar utan dekning""",
  """watchTips.offlineSubtitle""":
      """Hald fram med å krysse av i kjøledisken""",
  """watchTips.offlineBody""":
      """Klokka held sin eigen kopi av husstanden, så ho opnar og verkar utan noko som helst i rekkjevidd. Ingen telefon, ingen trådlaus nett, inga dataavtale på klokka.""",
  """watchTips.offlineStep1""":
      """Ein liten prikk øvst på skjermen tyder at alt du har gjort er lagra.""",
  """watchTips.offlineStep2""":
      """Ei sky med eit tal ved sida av tyder at så mange endringar ventar på samband.""",
  """watchTips.offlineStep3""":
      """Dei går ut av seg sjølve i det klokka er innanfor rekkjevidd att. Det er ingenting å trykkje på.""",
  """watchTips.tileTitle""": """Ha ei liste eitt sveip unna""",
  """watchTips.tileSubtitle""": """Legg til Pantry-ruta""",
  """watchTips.tileBody""":
      """Ruter er skjermane ved sida av urskiva. Pantry gjev ut ei som namngjev listene dine, så ei liste er eitt sveip unna i staden for ein appstart.""",
  """watchTips.tileStep1""":
      """Frå urskiva, sveip til sides til du kjem til rutene.""",
  """watchTips.tileStep2""":
      """Hald inne, trykk på plussen, og vel Pantry frå lista.""",
  """watchTips.tileStep3""":
      """Trykk på ei liste på ruta for å opne appen rett på henne.""",
  """tour.switcherTitle""": """Byt liste her""",
  """tour.switcherBody""":
      """Trykk på namnet til lista for å gå til ei anna liste, eller for å lage ei ny.""",
  """tour.composeTitle""": """Legg til ei oppføring""",
  """tour.composeBody""":
      """Skriv noko du treng her og legg det til. Brikkene over set kategori, mengd og meir.""",
  """tour.menuTitle""": """Alt i éin meny""",
  """tour.menuBodyTouch""":
      """Hald inne på oppføringa for å sjå alt du kan gjere med henne.""",
  """tour.menuBodyPointer""":
      """Høgreklikk på oppføringa for å sjå alt du kan gjere med henne.""",
  """tour.swipeTitle""": """Sveip for snarhandlingar""",
  """tour.swipeBody""":
      """Sveip oppføringa mot høgre for å hake henne av, eller mot venstre for å fjerne eller arkivere henne. Sveip heilt over for å gjere det med ein gong.""",
  """tour.hoverTitle""": """Snarhandlingar når du peikar""",
  """tour.hoverBody""":
      """Peik på oppføringa, så dukkar snarhandlingane opp i hjørnet hennar.""",
  """tour.listMenuTitle""": """Menyen til lista""",
  """tour.listMenuBody""":
      """Trykk på ⋮ for sortering og vising, å velje oppføringar, innstillingane til lista, og kategoriane, butikkane og etikettane hennar.""",
  """tour.stockStepperTitle""": """Tel det du har""",
  """tour.stockStepperBody""":
      """Trykk på − eller + for å telje ein og ein. Hald inne − når alt er borte, eller hald inne + for å fylle opp att til maks.""",
  """tour.stockAmountTitle""": """Skriv inn ei mengd""",
  """tour.stockAmountBody""":
      """Hald inne mengda for å skrive ho inn for hand.""",
  """tour.tripCheckTitle""": """I vogna?""",
  """tour.tripCheckBodyTouch""":
      """Sveip oppføringa mot høgre for å hake henne av.""",
  """tour.tripCheckBodyPointer""":
      """Dra oppføringa mot høgre for å hake henne av.""",
  """tour.tripDropTitle""": """Ikkje denne gongen?""",
  """tour.tripDropBodyTouch""":
      """Sveip oppføringa mot venstre for å ta henne ut av denne handleturen. Ho blir verande på lista di.""",
  """tour.tripDropBodyPointer""":
      """Dra oppføringa mot venstre for å ta henne ut av denne handleturen. Ho blir verande på lista di.""",
  """tour.gotIt""": """Skjønar""",
  """tour.expandTitle""": """Treng du meir enn eit namn?""",
  """tour.expandBody""":
      """Utvid leggje til-feltet til det fulle skjemaet for mengd, kategori, notat og meir.""",
  """tour.gridMenuTitle""": """Alt for denne lista""",
  """tour.gridMenuBody""":
      """Kvar flis er ei gruppe. Trykk på ho for å sjå kva som er i ho, eller for å gjere det med ein gong.""",
  """tour.selectionTitle""": """Vel""",
  """tour.selectionBodyTouch""":
      """Trykk på oppføringar for å velje eller fjerne dei. Linja nedst verkar på alt som er valt.""",
  """tour.selectionBodyPointer""":
      """Klikk på oppføringar for å velje eller fjerne dei. Knappane her oppe verkar på alt som er valt.""",
  """tour.navSearchTitle""": """Søket er her nede""",
  """tour.navSearchBody""":
      """Søket ligg nedst, innan rekkjevidd for tommelen. Trykk på det for å søkje i denne lista. Du kan velje kva desse knappane held i Innstillingar.""",
  """tour.searchFieldTitle""": """Søk og filtrer""",
  """tour.searchFieldBody""":
      """Skriv ord i kva rekkjefølgje du vil, med eller utan aksentar. Skriv eit filter som etikett:viktig eller butikk:rema og trykk mellomrom for å gjere det til eit filter.""",
  """imageActions.download""": """Last ned""",
  """imageActions.share""": """Del""",
  """imageActions.preparing""": """Hentar biletet…""",
  """imageActions.saved""": """Biletet er lagra""",
  """imageActions.saveFailed""": """Klarte ikkje å lagre biletet""",
  """imageActions.shareFailed""": """Klarte ikkje å dele biletet""",
  """sharing.action""": """Del med folk""",
  """sharing.title""": """Delt med""",
  """sharing.hint""":
      """Folk du deler med, kan sjå dette sjølv om dei elles ikkje kunne. Berre folk i dette huset kan leggjast til.""",
  """sharing.listHint""":
      """Vel kven i huset som kan sjå denne lista, og om dei kan endre ho""",
  """sharing.empty""": """Ikkje delt med nokon""",
  """sharing.add""": """Legg til ein person""",
  """sharing.addTitle""": """Del med""",
  """sharing.noOneToAdd""": """Ingen andre i huset å dele med""",
  """sharing.canView""": """Kan sjå""",
  """sharing.canEdit""": """Kan endre""",
  """sharing.saved""": """Delinga er oppdatert""",
  """sharing.loadFailed""": """Klarte ikkje å hente kven dette er delt med""",
  """sharing.saveFailed""": """Klarte ikkje å endre kven dette er delt med""",
  """sharing.notAllowed""": """Du kan ikkje endre kven dette er delt med""",
  """sharing.notMember""": """Du kan berre dele med folk i dette huset""",
};
