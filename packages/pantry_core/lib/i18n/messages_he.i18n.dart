// GENERATED FILE, do not edit!
// ignore_for_file: annotate_overrides, non_constant_identifier_names, prefer_single_quotes, unused_element, unused_field, unnecessary_string_interpolations, unnecessary_brace_in_string_interps
import 'package:i18n/i18n.dart' as i18n;
import 'messages.i18n.dart';

String get _languageCode => 'he';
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

class MessagesHe extends Messages {
  const MessagesHe();
  String get locale => "he";
  String get languageCode => "he";
  CommonMessagesHe get common => CommonMessagesHe(this);
  LoginMessagesHe get login => LoginMessagesHe(this);
  HomeMessagesHe get home => HomeMessagesHe(this);
  NavMessagesHe get nav => NavMessagesHe(this);
  WidgetMessagesHe get widget => WidgetMessagesHe(this);
  OnboardingMessagesHe get onboarding => OnboardingMessagesHe(this);
  NotificationsIntroMessagesHe get notificationsIntro =>
      NotificationsIntroMessagesHe(this);
  AboutMessagesHe get about => AboutMessagesHe(this);
  SettingsMessagesHe get settings => SettingsMessagesHe(this);
  NotificationsMessagesHe get notifications => NotificationsMessagesHe(this);
  CategoriesMessagesHe get categories => CategoriesMessagesHe(this);
  CustomFieldsMessagesHe get customFields => CustomFieldsMessagesHe(this);
  StoresMessagesHe get stores => StoresMessagesHe(this);
  LabelsMessagesHe get labels => LabelsMessagesHe(this);
  ChecklistsMessagesHe get checklists => ChecklistsMessagesHe(this);
  ListKindsMessagesHe get listKinds => ListKindsMessagesHe(this);
  TemplatesMessagesHe get templates => TemplatesMessagesHe(this);
  StockMessagesHe get stock => StockMessagesHe(this);
  NotesWallMessagesHe get notesWall => NotesWallMessagesHe(this);
  PhotoBoardMessagesHe get photoBoard => PhotoBoardMessagesHe(this);
  ShoppingMessagesHe get shopping => ShoppingMessagesHe(this);
  ShareMessagesHe get share => ShareMessagesHe(this);
  RecurrenceMessagesHe get recurrence => RecurrenceMessagesHe(this);
  SyncMessagesHe get sync => SyncMessagesHe(this);
  MarkdownEditorMessagesHe get markdownEditor => MarkdownEditorMessagesHe(this);
  WearMessagesHe get wear => WearMessagesHe(this);
  WatchMessagesHe get watch => WatchMessagesHe(this);
  WatchTipsMessagesHe get watchTips => WatchTipsMessagesHe(this);
  TourMessagesHe get tour => TourMessagesHe(this);
  ImageActionsMessagesHe get imageActions => ImageActionsMessagesHe(this);
  SharingMessagesHe get sharing => SharingMessagesHe(this);
}

class CommonMessagesHe extends CommonMessages {
  final MessagesHe _parent;
  const CommonMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הצגה"
  /// ```
  String get scopeFilter => """הצגה""";

  /// ```dart
  /// "הכול"
  /// ```
  String get scopeEverything => """הכול""";

  /// ```dart
  /// "גלובליים בלבד"
  /// ```
  String get scopeGlobalOnly => """גלובליים בלבד""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get appTitle => """Pantry""";

  /// ```dart
  /// "הוספה"
  /// ```
  String get add => """הוספה""";

  /// ```dart
  /// "ביטול"
  /// ```
  String get cancel => """ביטול""";

  /// ```dart
  /// "מחיקה"
  /// ```
  String get delete => """מחיקה""";

  /// ```dart
  /// "שמירה"
  /// ```
  String get save => """שמירה""";

  /// ```dart
  /// "נסה שוב"
  /// ```
  String get retry => """נסה שוב""";

  /// ```dart
  /// "רענון"
  /// ```
  String get refresh => """רענון""";

  /// ```dart
  /// "התנתקות"
  /// ```
  String get logout => """התנתקות""";

  /// ```dart
  /// "טוען..."
  /// ```
  String get loading => """טוען...""";

  /// ```dart
  /// "שגיאה"
  /// ```
  String get error => """שגיאה""";

  /// ```dart
  /// "העתק"
  /// ```
  String get copy => """העתק""";

  /// ```dart
  /// "הועתק"
  /// ```
  String get copied => """הועתק""";

  /// ```dart
  /// "סיום"
  /// ```
  String get closeDialog => """סיום""";

  /// ```dart
  /// "סגור"
  /// ```
  String get dismiss => """סגור""";

  /// ```dart
  /// "הסר"
  /// ```
  String get remove => """הסר""";

  /// ```dart
  /// "אין תוצאות לחיפוש."
  /// ```
  String get noSearchResults => """אין תוצאות לחיפוש.""";

  /// ```dart
  /// "בחר הכל"
  /// ```
  String get selectAll => """בחר הכל""";

  /// ```dart
  /// "נקה בחירה"
  /// ```
  String get clearSelection => """נקה בחירה""";

  /// ```dart
  /// "בחירה"
  /// ```
  String get select => """בחירה""";

  /// ```dart
  /// "${_plural(count, one: 'נבחר 1', many: 'נבחרו $count')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: 'נבחר 1', many: 'נבחרו $count')}""";

  /// ```dart
  /// "חיפוש"
  /// ```
  String get search => """חיפוש""";

  /// ```dart
  /// "נקה"
  /// ```
  String get clear => """נקה""";

  /// ```dart
  /// "עוד"
  /// ```
  String get more => """עוד""";

  /// ```dart
  /// "מיון"
  /// ```
  String get sort => """מיון""";

  /// ```dart
  /// "אין לך הרשאה לבצע פעולה זו"
  /// ```
  String get permissionDenied => """אין לך הרשאה לבצע פעולה זו""";

  /// ```dart
  /// "אין גישה"
  /// ```
  String get noAccessTitle => """אין גישה""";

  /// ```dart
  /// "עדיין אין לך גישה לשום דבר במשק בית זה. מנהל יכול להעניק לך הרשאות באפליקציית הווב של Pantry."
  /// ```
  String get noAccessBody =>
      """עדיין אין לך גישה לשום דבר במשק בית זה. מנהל יכול להעניק לך הרשאות באפליקציית הווב של Pantry.""";

  /// ```dart
  /// "ההתחברות פגה"
  /// ```
  String get sessionExpiredTitle => """ההתחברות פגה""";

  /// ```dart
  /// "השרת כבר לא מקבל את ההתחברות שלך. הנתונים שלך עדיין כאן, וכל שינוי ימתין עד שתתחבר מחדש."
  /// ```
  String get sessionExpiredBody =>
      """השרת כבר לא מקבל את ההתחברות שלך. הנתונים שלך עדיין כאן, וכל שינוי ימתין עד שתתחבר מחדש.""";

  /// ```dart
  /// "התחברות מחדש"
  /// ```
  String get signInAgain => """התחברות מחדש""";

  /// ```dart
  /// "כתובת השרת השתנתה"
  /// ```
  String get serverMovedTitle => """כתובת השרת השתנתה""";

  /// ```dart
  /// "השרת שלך עונה עכשיו בכתובת ${address}. השינויים שלך ממתינים כאן עד שהאפליקציה תשתמש בכתובת החדשה."
  /// ```
  String serverMovedBody(String address) =>
      """השרת שלך עונה עכשיו בכתובת ${address}. השינויים שלך ממתינים כאן עד שהאפליקציה תשתמש בכתובת החדשה.""";

  /// ```dart
  /// "השרת שלך מפנה שינויים לכתובת אחרת, ולכן אי אפשר לשמור אותם. הם ממתינים כאן עד להתחברות מחדש עם הכתובת הנוכחית של השרת."
  /// ```
  String get serverMovedUnknownBody =>
      """השרת שלך מפנה שינויים לכתובת אחרת, ולכן אי אפשר לשמור אותם. הם ממתינים כאן עד להתחברות מחדש עם הכתובת הנוכחית של השרת.""";

  /// ```dart
  /// "שימוש בכתובת החדשה"
  /// ```
  String get useNewAddress => """שימוש בכתובת החדשה""";
}

class LoginMessagesHe extends LoginMessages {
  final MessagesHe _parent;
  const LoginMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "התחבר לשרת ה-Nextcloud שלך"
  /// ```
  String get connectToNextcloud => """התחבר לשרת ה-Nextcloud שלך""";

  /// ```dart
  /// "כתובת השרת"
  /// ```
  String get serverUrl => """כתובת השרת""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get serverUrlHint => """cloud.example.com""";

  /// ```dart
  /// "התחבר"
  /// ```
  String get connect => """התחבר""";

  /// ```dart
  /// """
  /// ממתין לאימות...
  /// אנא השלם את ההתחברות בדפדפן.
  /// """
  /// ```
  String get waitingForAuth => """ממתין לאימות...
אנא השלם את ההתחברות בדפדפן.""";

  /// ```dart
  /// "לא ניתן להתחבר לשרת. אנא בדוק את הכתובת."
  /// ```
  String get couldNotConnect => """לא ניתן להתחבר לשרת. אנא בדוק את הכתובת.""";

  /// ```dart
  /// "ההתחברות נכשלה. אנא נסה שוב."
  /// ```
  String get loginFailed => """ההתחברות נכשלה. אנא נסה שוב.""";

  /// ```dart
  /// "הצג פרטים"
  /// ```
  String get seeDetails => """הצג פרטים""";

  /// ```dart
  /// "פרטי השגיאה"
  /// ```
  String get errorDetailsTitle => """פרטי השגיאה""";

  /// ```dart
  /// "תעודה לא מהימנה"
  /// ```
  String get untrustedCertTitle => """תעודה לא מהימנה""";

  /// ```dart
  /// "${host} משתמש בתעודה שהמכשיר שלך לא סומך עליה — בדרך כלל מפני שהיא חתומה עצמית. ודא שהטביעה הדיגיטלית תואמת לזו שמנהל השרת שלך נתן לך לפני שתאשר אותה."
  /// ```
  String untrustedCertBody(String host) =>
      """${host} משתמש בתעודה שהמכשיר שלך לא סומך עליה — בדרך כלל מפני שהיא חתומה עצמית. ודא שהטביעה הדיגיטלית תואמת לזו שמנהל השרת שלך נתן לך לפני שתאשר אותה.""";

  /// ```dart
  /// "סמוך על התעודה הזו רק אם אתה מזהה את הטביעה הדיגיטלית. סמיכה על תעודה לא צפויה עלולה לאפשר לתוקף לקרוא את התעבורה שלך."
  /// ```
  String get untrustedCertWarning =>
      """סמוך על התעודה הזו רק אם אתה מזהה את הטביעה הדיגיטלית. סמיכה על תעודה לא צפויה עלולה לאפשר לתוקף לקרוא את התעבורה שלך.""";

  /// ```dart
  /// "סמוך על התעודה"
  /// ```
  String get trustCertificate => """סמוך על התעודה""";

  /// ```dart
  /// "טביעה דיגיטלית SHA-256"
  /// ```
  String get certFingerprint => """טביעה דיגיטלית SHA-256""";

  /// ```dart
  /// "נושא"
  /// ```
  String get certSubject => """נושא""";

  /// ```dart
  /// "מנפיק"
  /// ```
  String get certIssuer => """מנפיק""";

  /// ```dart
  /// "בתוקף"
  /// ```
  String get certValidity => """בתוקף""";

  /// ```dart
  /// "התחברות באמצעות סיסמת יישום"
  /// ```
  String get useAppPassword => """התחברות באמצעות סיסמת יישום""";

  /// ```dart
  /// "התחברות באמצעות הדפדפן"
  /// ```
  String get useBrowserLogin => """התחברות באמצעות הדפדפן""";

  /// ```dart
  /// "שם משתמש"
  /// ```
  String get username => """שם משתמש""";

  /// ```dart
  /// "סיסמת יישום"
  /// ```
  String get appPassword => """סיסמת יישום""";

  /// ```dart
  /// "צרו סיסמת יישום ב‑Nextcloud תחת הגדרות → אבטחה → מכשירים והפעלות. השתמשו בזה אם התחברות הדפדפן לא נפתחת או שהשרת שלכם משתמש באישור בחתימה עצמית."
  /// ```
  String get appPasswordHelp =>
      """צרו סיסמת יישום ב‑Nextcloud תחת הגדרות → אבטחה → מכשירים והפעלות. השתמשו בזה אם התחברות הדפדפן לא נפתחת או שהשרת שלכם משתמש באישור בחתימה עצמית.""";

  /// ```dart
  /// "אנא הזינו שם משתמש וסיסמת יישום."
  /// ```
  String get appPasswordMissing => """אנא הזינו שם משתמש וסיסמת יישום.""";

  /// ```dart
  /// "התחברות"
  /// ```
  String get signIn => """התחברות""";

  /// ```dart
  /// "לא ניתן להגיע לשרת. בדקו את הכתובת ואת חיבור הרשת או ה‑VPN שלכם."
  /// ```
  String get couldNotReachServer =>
      """לא ניתן להגיע לשרת. בדקו את הכתובת ואת חיבור הרשת או ה‑VPN שלכם.""";

  /// ```dart
  /// "השרת לא הגיב בזמן. בדקו את חיבור הרשת או ה‑VPN שלכם ונסו שוב."
  /// ```
  String get connectionTimeout =>
      """השרת לא הגיב בזמן. בדקו את חיבור הרשת או ה‑VPN שלכם ונסו שוב.""";

  /// ```dart
  /// "ההתחברות הצליחה, אבל המכשיר לא הצליח לשמור אותה. נקו את האחסון של Pantry בהגדרות המכשיר והתחברו שוב."
  /// ```
  String get couldNotSaveSignIn =>
      """ההתחברות הצליחה, אבל המכשיר לא הצליח לשמור אותה. נקו את האחסון של Pantry בהגדרות המכשיר והתחברו שוב.""";

  /// ```dart
  /// "לא ניתן היה לקרוא את אישור השרת כדי לאמת אותו. ייתכן שהחיבור אינו יציב או שהשרת אינו זמין."
  /// ```
  String get certProbeFailed =>
      """לא ניתן היה לקרוא את אישור השרת כדי לאמת אותו. ייתכן שהחיבור אינו יציב או שהשרת אינו זמין.""";
}

class HomeMessagesHe extends HomeMessages {
  final MessagesHe _parent;
  const HomeMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "אין בתים עדיין."
  /// ```
  String get noHouses => """אין בתים עדיין.""";

  /// ```dart
  /// "בתים הם מרחבים משותפים למשק הבית שלך. צור את הבית הראשון שלך כדי להתחיל להוסיף רשימות, תמונות והערות."
  /// ```
  String get noHousesBody =>
      """בתים הם מרחבים משותפים למשק הבית שלך. צור את הבית הראשון שלך כדי להתחיל להוסיף רשימות, תמונות והערות.""";

  /// ```dart
  /// "צור בית"
  /// ```
  String get createHouse => """צור בית""";

  /// ```dart
  /// "שם הבית"
  /// ```
  String get houseName => """שם הבית""";

  /// ```dart
  /// "תיאור (אופציונלי)"
  /// ```
  String get houseDescription => """תיאור (אופציונלי)""";

  /// ```dart
  /// "יצירת הבית נכשלה."
  /// ```
  String get createHouseFailed => """יצירת הבית נכשלה.""";

  /// ```dart
  /// "טעינת הבתים נכשלה."
  /// ```
  String get failedToLoadHouses => """טעינת הבתים נכשלה.""";

  /// ```dart
  /// "Pantry לא מותקן"
  /// ```
  String get serverAppMissingTitle => """Pantry לא מותקן""";

  /// ```dart
  /// "אפליקציה זו היא לקוח עבור אפליקציית Pantry ב-Nextcloud. נראה ש-Pantry עדיין לא מותקן בשרת שלך. בקש ממנהל המערכת להתקין אותו מחנות האפליקציות של Nextcloud, או התקן בעצמך אם יש לך הרשאות מנהל."
  /// ```
  String get serverAppMissingBody =>
      """אפליקציה זו היא לקוח עבור אפליקציית Pantry ב-Nextcloud. נראה ש-Pantry עדיין לא מותקן בשרת שלך. בקש ממנהל המערכת להתקין אותו מחנות האפליקציות של Nextcloud, או התקן בעצמך אם יש לך הרשאות מנהל.""";

  /// ```dart
  /// "פתח אפליקציות Nextcloud"
  /// ```
  String get openAppStore => """פתח אפליקציות Nextcloud""";

  /// ```dart
  /// "למד עוד"
  /// ```
  String get learnMore => """למד עוד""";
}

class NavMessagesHe extends NavMessages {
  final MessagesHe _parent;
  const NavMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "רשימות"
  /// ```
  String get checklists => """רשימות""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get checklist => """רשימה""";

  /// ```dart
  /// "רשימות"
  /// ```
  String get lists => """רשימות""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get list => """רשימה""";

  /// ```dart
  /// "לוח תמונות"
  /// ```
  String get photoBoard => """לוח תמונות""";

  /// ```dart
  /// "קיר הערות"
  /// ```
  String get notesWall => """קיר הערות""";
}

class WidgetMessagesHe extends WidgetMessages {
  final MessagesHe _parent;
  const WidgetMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "בחירת רשימות"
  /// ```
  String get chooseListsTitle => """בחירת רשימות""";

  /// ```dart
  /// "בחר אילו רשימות הווידג'ט הזה יציג."
  /// ```
  String get chooseListsSubtitle => """בחר אילו רשימות הווידג'ט הזה יציג.""";

  /// ```dart
  /// "בחירת רשימה"
  /// ```
  String get chooseListTitle => """בחירת רשימה""";

  /// ```dart
  /// "בחר את הרשימה שהווידג'ט הזה יציג."
  /// ```
  String get chooseListSubtitle => """בחר את הרשימה שהווידג'ט הזה יציג.""";

  /// ```dart
  /// "אין רשימות זמינות."
  /// ```
  String get noLists => """אין רשימות זמינות.""";

  /// ```dart
  /// "הסתרת תיבות סימון"
  /// ```
  String get hideCheckbox => """הסתרת תיבות סימון""";

  /// ```dart
  /// "הקש על פריט כדי לסמן אותו. הקש במקום שבו הייתה תיבת הסימון כדי לפתוח את הפריט."
  /// ```
  String get hideCheckboxBody =>
      """הקש על פריט כדי לסמן אותו. הקש במקום שבו הייתה תיבת הסימון כדי לפתוח את הפריט.""";
}

class OnboardingMessagesHe extends OnboardingMessages {
  final MessagesHe _parent;
  const OnboardingMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הבא"
  /// ```
  String get next => """הבא""";

  /// ```dart
  /// "חזור"
  /// ```
  String get back => """חזור""";

  /// ```dart
  /// "דלג"
  /// ```
  String get skip => """דלג""";

  /// ```dart
  /// "בואו נתחיל"
  /// ```
  String get done => """בואו נתחיל""";

  /// ```dart
  /// "שלב ${current} מתוך ${total}"
  /// ```
  String stepLabel(int current, int total) =>
      """שלב ${current} מתוך ${total}""";

  /// ```dart
  /// "מה חדש"
  /// ```
  String get welcomeUpdateTitle => """מה חדש""";

  /// ```dart
  /// "הרשימות בעיצוב חדש"
  /// ```
  String get checklistsRedesignTitle => """הרשימות בעיצוב חדש""";

  /// ```dart
  /// "עמוד הרשימות נבנה מחדש מהיסוד — מבנה נקי יותר, דרך מהירה להוסיף פריטים ופעולות מהירות על כל שורה. הדפים הבאים יסבירו מה חדש."
  /// ```
  String get checklistsRedesignBody =>
      """עמוד הרשימות נבנה מחדש מהיסוד — מבנה נקי יותר, דרך מהירה להוסיף פריטים ופעולות מהירות על כל שורה. הדפים הבאים יסבירו מה חדש.""";

  /// ```dart
  /// "החלף רשימות מלמעלה"
  /// ```
  String get checklistSelectorTitle => """החלף רשימות מלמעלה""";

  /// ```dart
  /// "הקש על שם הרשימה או על הסמל למעלה כדי להחליף בין רשימות או ליצור רשימה חדשה."
  /// ```
  String get checklistSelectorBody =>
      """הקש על שם הרשימה או על הסמל למעלה כדי להחליף בין רשימות או ליצור רשימה חדשה.""";

  /// ```dart
  /// "הקש כדי להחליף רשימות"
  /// ```
  String get checklistSelectorHint => """הקש כדי להחליף רשימות""";

  /// ```dart
  /// "מצרכים"
  /// ```
  String get mockListGroceries => """מצרכים""";

  /// ```dart
  /// "חומרי בניין"
  /// ```
  String get mockListHardware => """חומרי בניין""";

  /// ```dart
  /// "טיול סוף שבוע"
  /// ```
  String get mockListWeekend => """טיול סוף שבוע""";

  /// ```dart
  /// "${count} פריטים"
  /// ```
  String mockItemCountSummary(int count) => """${count} פריטים""";

  /// ```dart
  /// "רשימה חדשה"
  /// ```
  String get newListLabel => """רשימה חדשה""";

  /// ```dart
  /// "החלקה לפעולות מהירות"
  /// ```
  String get swipeActionsTitle => """החלקה לפעולות מהירות""";

  /// ```dart
  /// "החלק פריט שמאלה כדי לסמן אותו, או ימינה כדי להסיר אותו או להעביר אותו לארכיון. החלקה עד הסוף מבצעת את הפעולה מיד, ו״ביטול״ זמין אם זו הייתה טעות."
  /// ```
  String get swipeActionsBody =>
      """החלק פריט שמאלה כדי לסמן אותו, או ימינה כדי להסיר אותו או להעביר אותו לארכיון. החלקה עד הסוף מבצעת את הפעולה מיד, ו״ביטול״ זמין אם זו הייתה טעות.""";

  /// ```dart
  /// "החלק ימינה"
  /// ```
  String get swipeActionsHint => """החלק ימינה""";

  /// ```dart
  /// "החלק שמאלה"
  /// ```
  String get swipeActionsHintBack => """החלק שמאלה""";

  /// ```dart
  /// "החליקו עד הסוף"
  /// ```
  String get swipeActionsHintFull => """החליקו עד הסוף""";

  /// ```dart
  /// "הכול בתפריט אחד"
  /// ```
  String get contextMenuTitle => """הכול בתפריט אחד""";

  /// ```dart
  /// "לחיצה ארוכה על פריט, רשימה, הערה או תמונה מציגה את כל מה שאפשר לעשות איתם. עם עכבר, לחץ לחיצה ימנית."
  /// ```
  String get contextMenuBody =>
      """לחיצה ארוכה על פריט, רשימה, הערה או תמונה מציגה את כל מה שאפשר לעשות איתם. עם עכבר, לחץ לחיצה ימנית.""";

  /// ```dart
  /// "לחיצה ארוכה"
  /// ```
  String get contextMenuHintTouch => """לחיצה ארוכה""";

  /// ```dart
  /// "דרך מהירה יותר להוסיף פריטים"
  /// ```
  String get addItemsTitle => """דרך מהירה יותר להוסיף פריטים""";

  /// ```dart
  /// "הקש על השדה בתחתית כדי להקליד פריט חדש, ואז סמן אותו עם קטגוריה, כמות, חזרתיות או תמונה באמצעות הצ'יפים שמעליו."
  /// ```
  String get addItemsBody =>
      """הקש על השדה בתחתית כדי להקליד פריט חדש, ואז סמן אותו עם קטגוריה, כמות, חזרתיות או תמונה באמצעות הצ'יפים שמעליו.""";

  /// ```dart
  /// "מצרכים"
  /// ```
  String get mockComposeListName => """מצרכים""";

  /// ```dart
  /// "הסתר את כרטיס ההתקדמות"
  /// ```
  String get progressHeroTitle => """הסתר את כרטיס ההתקדמות""";

  /// ```dart
  /// "לא צריך את טבעת ההתקדמות בראש הרשימה? החלק אותה החוצה."
  /// ```
  String get progressHeroBody =>
      """לא צריך את טבעת ההתקדמות בראש הרשימה? החלק אותה החוצה.""";

  /// ```dart
  /// "אפשר להחזיר אותה בכל עת דרך תפריט הרשימה ← ${toggle}."
  /// ```
  String progressHeroBringBack(String toggle) =>
      """אפשר להחזיר אותה בכל עת דרך תפריט הרשימה ← ${toggle}.""";

  /// ```dart
  /// "החלק כדי להסיר"
  /// ```
  String get progressHeroHint => """החלק כדי להסיר""";

  /// ```dart
  /// "הסתר את כרטיס ההתקדמות"
  /// ```
  String get progressHeroDismissTitle => """הסתר את כרטיס ההתקדמות""";

  /// ```dart
  /// "לא צריך את טבעת ההתקדמות למעלה? לחץ על ה-X בכרטיס כדי להסתיר אותו."
  /// ```
  String get progressHeroDismissBody =>
      """לא צריך את טבעת ההתקדמות למעלה? לחץ על ה-X בכרטיס כדי להסתיר אותו.""";

  /// ```dart
  /// "בחר רשימות לווידג'ט"
  /// ```
  String get widgetListsTitle => """בחר רשימות לווידג'ט""";

  /// ```dart
  /// "הוסף את הווידג'ט של Pantry למסך הבית כדי לראות במבט אחד כמה פריטים נותרו בכל רשימה — בלי לפתוח את האפליקציה."
  /// ```
  String get widgetListsBody =>
      """הוסף את הווידג'ט של Pantry למסך הבית כדי לראות במבט אחד כמה פריטים נותרו בכל רשימה — בלי לפתוח את האפליקציה.""";

  /// ```dart
  /// "בעת הוספת ווידג'ט תבחר את הרשימות שלו מיד. הקש על ${action} בווידג'ט כדי לשנות אותן מאוחר יותר, ואפשר להוסיף כמה ווידג'טים שרוצים — כל אחד עם הרשימות שלו."
  /// ```
  String widgetListsHow(String action) =>
      """בעת הוספת ווידג'ט תבחר את הרשימות שלו מיד. הקש על ${action} בווידג'ט כדי לשנות אותן מאוחר יותר, ואפשר להוסיף כמה ווידג'טים שרוצים — כל אחד עם הרשימות שלו.""";

  /// ```dart
  /// "בחר רשימות"
  /// ```
  String get widgetListsActionLabel => """בחר רשימות""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get widgetListsWidgetTitle => """Pantry""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד נותר', many: '${count} נותרו')}"
  /// ```
  String widgetListsWidgetItemsLeft(int count) =>
      """${_plural(count, one: 'פריט אחד נותר', many: '${count} נותרו')}""";

  /// ```dart
  /// "הכל בוצע"
  /// ```
  String get widgetListsWidgetEmpty => """הכל בוצע""";

  /// ```dart
  /// "השאר הערות חשובות בראש הקיר"
  /// ```
  String get pinnedNotesTitle => """השאר הערות חשובות בראש הקיר""";

  /// ```dart
  /// "הצמד הערה מהתפריט שלה — בלחיצה ארוכה או בלחיצה ימנית — כדי שתישאר בראש קיר ההערות, מעל הערות חדשות יותר."
  /// ```
  String get pinnedNotesBody =>
      """הצמד הערה מהתפריט שלה — בלחיצה ארוכה או בלחיצה ימנית — כדי שתישאר בראש קיר ההערות, מעל הערות חדשות יותר.""";

  /// ```dart
  /// "סיסמת Wi-Fi"
  /// ```
  String get mockPinnedNoteTitle => """סיסמת Wi-Fi""";

  /// ```dart
  /// """
  /// רשת: בית
  /// סיסמה: pantry-rocks
  /// """
  /// ```
  String get mockPinnedNoteContent => """רשת: בית
סיסמה: pantry-rocks""";

  /// ```dart
  /// "עגבניות"
  /// ```
  String get mockItemName => """עגבניות""";

  /// ```dart
  /// "x2"
  /// ```
  String get mockItemQuantity => """x2""";

  /// ```dart
  /// "ירקות"
  /// ```
  String get mockItemCategory => """ירקות""";

  /// ```dart
  /// "נורות"
  /// ```
  String get mockHardwareItemName => """נורות""";

  /// ```dart
  /// "חלב"
  /// ```
  String get mockBulkItemThird => """חלב""";

  /// ```dart
  /// "לחם"
  /// ```
  String get mockBulkItemFourth => """לחם""";

  /// ```dart
  /// "הכל בתצוגה אחת"
  /// ```
  String get allListsTitle => """הכל בתצוגה אחת""";

  /// ```dart
  /// "פתח את התצוגה כל הרשימות ממחליף הרשימות כדי לראות פריטים מכל הרשימות ביחד. כשמוסיפים פריט מכאן, הטופס שואל לאיזו רשימה להוסיף אותו — בוחרים אותה מצ'יפ הרשימה."
  /// ```
  String get allListsBody =>
      """פתח את התצוגה כל הרשימות ממחליף הרשימות כדי לראות פריטים מכל הרשימות ביחד. כשמוסיפים פריט מכאן, הטופס שואל לאיזו רשימה להוסיף אותו — בוחרים אותה מצ'יפ הרשימה.""";

  /// ```dart
  /// "הוספת פריטים רבים בבת אחת"
  /// ```
  String get bulkAddTitle => """הוספת פריטים רבים בבת אחת""";

  /// ```dart
  /// "הפעל את מתג מרובה והשדה הופך לתיבת קלט רב-שורתית — כל שורה הופכת לפריט נפרד. נוח כשמדביקים רשימה או רושמים קנייה שלמה בבת אחת."
  /// ```
  String get bulkAddBody =>
      """הפעל את מתג מרובה והשדה הופך לתיבת קלט רב-שורתית — כל שורה הופכת לפריט נפרד. נוח כשמדביקים רשימה או רושמים קנייה שלמה בבת אחת.""";

  /// ```dart
  /// "בצע פעולה על כמה פריטים בבת אחת"
  /// ```
  String get bulkSelectTitle => """בצע פעולה על כמה פריטים בבת אחת""";

  /// ```dart
  /// "בחר ״בחירה״ בתפריט של פריט — או ״בחירת פריטים״ בתפריט הרשימה — כדי להתחיל לבחור, ואז העבר, העתק, קבע קטגוריה או מחק את כל מה שבחרת בבת אחת."
  /// ```
  String get bulkSelectBody =>
      """בחר ״בחירה״ בתפריט של פריט — או ״בחירת פריטים״ בתפריט הרשימה — כדי להתחיל לבחור, ואז העבר, העתק, קבע קטגוריה או מחק את כל מה שבחרת בבת אחת.""";

  /// ```dart
  /// "סרוק ברקוד כדי להוסיף פריטים"
  /// ```
  String get barcodeScanTitle => """סרוק ברקוד כדי להוסיף פריטים""";

  /// ```dart
  /// "הקש על כפתור הסריקה בשורת ההוספה וכוון את המצלמה אל הברקוד של מוצר. Pantry מאתר את השם, הקטגוריה והתמונה וממלא אותם עבורך — או הקלד את המספר ידנית. הסריקה הראשונה של מוצר מבצעת את החיפוש; לאחר מכן זה מיידי עבור כל בני הבית."
  /// ```
  String get barcodeScanBody =>
      """הקש על כפתור הסריקה בשורת ההוספה וכוון את המצלמה אל הברקוד של מוצר. Pantry מאתר את השם, הקטגוריה והתמונה וממלא אותם עבורך — או הקלד את המספר ידנית. הסריקה הראשונה של מוצר מבצעת את החיפוש; לאחר מכן זה מיידי עבור כל בני הבית.""";

  /// ```dart
  /// "Coca-Cola Zero"
  /// ```
  String get barcodeScanMockName => """Coca-Cola Zero""";

  /// ```dart
  /// "משקאות"
  /// ```
  String get barcodeScanMockCategory => """משקאות""";

  /// ```dart
  /// "הוסף מחירים לפריטים שלך"
  /// ```
  String get priceTitle => """הוסף מחירים לפריטים שלך""";

  /// ```dart
  /// "תנו לכל פריט מחיר — סכום יחיד או טווח — במטבע שתבחרו. הוא מוצג כתגית על הפריט, ותוכלו לסנן את הרשימה לפי מחיר כדי לעמוד בתקציב."
  /// ```
  String get priceBody =>
      """תנו לכל פריט מחיר — סכום יחיד או טווח — במטבע שתבחרו. הוא מוצג כתגית על הפריט, ותוכלו לסנן את הרשימה לפי מחיר כדי לעמוד בתקציב.""";

  /// ```dart
  /// "שמן זית"
  /// ```
  String get priceMockName => """שמן זית""";

  /// ```dart
  /// "קונים חנות אחר חנות"
  /// ```
  String get shoppingIntroTitle => """קונים חנות אחר חנות""";

  /// ```dart
  /// "התחילו מסע קניות על הרשימות שלכם, עברו בין החנויות לפי הסדר וסמנו פריטים תוך כדי — עם סכום מחירים מתעדכן."
  /// ```
  String get shoppingIntroBody =>
      """התחילו מסע קניות על הרשימות שלכם, עברו בין החנויות לפי הסדר וסמנו פריטים תוך כדי — עם סכום מחירים מתעדכן.""";

  /// ```dart
  /// "סופרמרקט"
  /// ```
  String get shoppingMockStoreActive => """סופרמרקט""";

  /// ```dart
  /// "בית מרקחת"
  /// ```
  String get shoppingMockStoreNext => """בית מרקחת""";

  /// ```dart
  /// "קטגוריות לכל רשימה"
  /// ```
  String get categoryScopeTitle => """קטגוריות לכל רשימה""";

  /// ```dart
  /// "השאירו קטגוריה ברשימה אחת, או הפכו אותה לגלובלית כך שתופיע בכל הרשימות. קטגוריות חדשות נשארות גלובליות אלא אם בוחרים רשימה."
  /// ```
  String get categoryScopeBody =>
      """השאירו קטגוריה ברשימה אחת, או הפכו אותה לגלובלית כך שתופיע בכל הרשימות. קטגוריות חדשות נשארות גלובליות אלא אם בוחרים רשימה.""";

  /// ```dart
  /// "מופיעה בכל הרשימות"
  /// ```
  String get categoryScopeGlobalCaption => """מופיעה בכל הרשימות""";

  /// ```dart
  /// "מופיעה ברשימה זו בלבד"
  /// ```
  String get categoryScopeScopedCaption => """מופיעה ברשימה זו בלבד""";

  /// ```dart
  /// "שדות משלכם"
  /// ```
  String get customFieldsTitle => """שדות משלכם""";

  /// ```dart
  /// "עקבו אחרי הפרטים שחשובים לכם — תאריך תפוגה, מעבר בסופר, מידה. הגדירו שדה פעם אחת לכל הבית או לרשימה אחת, והוא יופיע בכל פריט."
  /// ```
  String get customFieldsBody =>
      """עקבו אחרי הפרטים שחשובים לכם — תאריך תפוגה, מעבר בסופר, מידה. הגדירו שדה פעם אחת לכל הבית או לרשימה אחת, והוא יופיע בכל פריט.""";

  /// ```dart
  /// "תפוגה"
  /// ```
  String get customFieldsMockExpiry => """תפוגה""";

  /// ```dart
  /// "12 בספט׳"
  /// ```
  String get customFieldsMockExpiryValue => """12 בספט׳""";

  /// ```dart
  /// "מעבר"
  /// ```
  String get customFieldsMockAisle => """מעבר""";

  /// ```dart
  /// "מוצרי חלב"
  /// ```
  String get customFieldsMockAisleValue => """מוצרי חלב""";

  /// ```dart
  /// "בחרו את הסוג שמתאים למה שאתם רושמים."
  /// ```
  String get customFieldsTypesCaption =>
      """בחרו את הסוג שמתאים למה שאתם רושמים.""";

  /// ```dart
  /// "* דורש את Pantry ל-Nextcloud בגרסה ${version}+"
  /// ```
  String serverRequirementNote(String version) =>
      """* דורש את Pantry ל-Nextcloud בגרסה ${version}+""";

  /// ```dart
  /// "Pantry על פרק היד"
  /// ```
  String get watchTitle => """Pantry על פרק היד""";

  /// ```dart
  /// "יש אפליקציה ל־Wear OS. הרשימות, הפתקים ולוח התמונות על השעון, עובדים גם בלי שום קליטה, וקניות שאפשר לעשות כשהטלפון בכיס."
  /// ```
  String get watchBody =>
      """יש אפליקציה ל־Wear OS. הרשימות, הפתקים ולוח התמונות על השעון, עובדים גם בלי שום קליטה, וקניות שאפשר לעשות כשהטלפון בכיס.""";

  /// ```dart
  /// "פתח את Pantry בשעון והוא יתחבר דרך הטלפון הזה. טיפים לשימוש נמצאים ב־${settings} ← ${watch}."
  /// ```
  String watchHowTo(String settings, String watch) =>
      """פתח את Pantry בשעון והוא יתחבר דרך הטלפון הזה. טיפים לשימוש נמצאים ב־${settings} ← ${watch}.""";

  /// ```dart
  /// "לקנות ביחד"
  /// ```
  String get joinTripTitle => """לקנות ביחד""";

  /// ```dart
  /// "כשמישהו בבית יצא לקניות, כרזה מציעה לך להצטרף לקנייה שלו במקום לפתוח עוד אחת משלך. אתם עוברים עליה יחד — מה שאחד מכם מסמן נעלם גם לשני."
  /// ```
  String get joinTripBody =>
      """כשמישהו בבית יצא לקניות, כרזה מציעה לך להצטרף לקנייה שלו במקום לפתוח עוד אחת משלך. אתם עוברים עליה יחד — מה שאחד מכם מסמן נעלם גם לשני.""";

  /// ```dart
  /// "דנה"
  /// ```
  String get joinTripMockHousemate => """דנה""";

  /// ```dart
  /// "כבר באמצע קנייה? ההצטרפות שומרת קודם את הקנייה שלך בהיסטוריה. אם תצא מקנייה שהצטרפת אליה, היא ממשיכה לכל מי שנשאר בה."
  /// ```
  String get joinTripHow =>
      """כבר באמצע קנייה? ההצטרפות שומרת קודם את הקנייה שלך בהיסטוריה. אם תצא מקנייה שהצטרפת אליה, היא ממשיכה לכל מי שנשאר בה.""";

  /// ```dart
  /// "לדעת מה יש בארון"
  /// ```
  String get inventoryTitle => """לדעת מה יש בארון""";

  /// ```dart
  /// "מלאים עוקבים אחרי כמה יש לך מכל דבר ומתי הוא פג תוקף. מורידים כמויות תוך כדי שימוש, ו-Pantry מסמן מה עומד להיגמר או לפוג."
  /// ```
  String get inventoryBody =>
      """מלאים עוקבים אחרי כמה יש לך מכל דבר ומתי הוא פג תוקף. מורידים כמויות תוך כדי שימוש, ו-Pantry מסמן מה עומד להיגמר או לפוג.""";

  /// ```dart
  /// "הגדירו למלאי רשימת השלמה בהגדרות שלו, וכל מה שנגמר או פג תוקף יתווסף אליה. מסמנים אותו בחנות והמלאי מתמלא בחזרה."
  /// ```
  String get inventoryHow =>
      """הגדירו למלאי רשימת השלמה בהגדרות שלו, וכל מה שנגמר או פג תוקף יתווסף אליה. מסמנים אותו בחנות והמלאי מתמלא בחזרה.""";

  /// ```dart
  /// "ביצים"
  /// ```
  String get inventoryMockEggs => """ביצים""";

  /// ```dart
  /// "חלב"
  /// ```
  String get inventoryMockMilk => """חלב""";

  /// ```dart
  /// "קמח"
  /// ```
  String get inventoryMockFlour => """קמח""";

  /// ```dart
  /// "תבניות למה שקונים תמיד"
  /// ```
  String get templateTitle => """תבניות למה שקונים תמיד""";

  /// ```dart
  /// "שמרו בתבנית את הפריטים שאתם מוסיפים שוב ושוב. צרפו אותה לרשימה, והקלדה ברשימה תציע את הפריטים שלה, עם כל הפרטים."
  /// ```
  String get templateBody =>
      """שמרו בתבנית את הפריטים שאתם מוסיפים שוב ושוב. צרפו אותה לרשימה, והקלדה ברשימה תציע את הפריטים שלה, עם כל הפרטים.""";

  /// ```dart
  /// "כדי להעתיק תבנית שלמה בבת אחת, פתחו את התפריט שלה בבורר הרשימות ובחרו ${apply}."
  /// ```
  String templateHow(String apply) =>
      """כדי להעתיק תבנית שלמה בבת אחת, פתחו את התפריט שלה בבורר הרשימות ובחרו ${apply}.""";

  /// ```dart
  /// "קניות שבועיות"
  /// ```
  String get templateMockName => """קניות שבועיות""";

  /// ```dart
  /// "חל"
  /// ```
  String get templateMockTyped => """חל""";

  /// ```dart
  /// "חלב"
  /// ```
  String get templateMockFirst => """חלב""";

  /// ```dart
  /// "חלה"
  /// ```
  String get templateMockSecond => """חלה""";

  /// ```dart
  /// "כתבו כמו שאתם אומרים"
  /// ```
  String get smartInputTitle => """כתבו כמו שאתם אומרים""";

  /// ```dart
  /// "כתבו "2 ליטר חלב" ו־Pantry ימלא את הכמות ויציע קטגוריה לפי מה שבני הבית בחרו בעבר לפריט הזה. מה שאתם מקלידים או בוחרים בעצמכם תמיד קובע."
  /// ```
  String get smartInputBody =>
      """כתבו "2 ליטר חלב" ו־Pantry ימלא את הכמות ויציע קטגוריה לפי מה שבני הבית בחרו בעבר לפריט הזה. מה שאתם מקלידים או בוחרים בעצמכם תמיד קובע.""";

  /// ```dart
  /// "הסירו הצעה שאינכם רוצים עם ה־✕ שלה. כדי להפסיק את ההצעות לגמרי, כבו את ${toggle} ב־${settings} ← ${section} ← ${page}."
  /// ```
  String smartInputHow(
    String settings,
    String section,
    String page,
    String toggle,
  ) =>
      """הסירו הצעה שאינכם רוצים עם ה־✕ שלה. כדי להפסיק את ההצעות לגמרי, כבו את ${toggle} ב־${settings} ← ${section} ← ${page}.""";

  /// ```dart
  /// "2 ליטר חלב"
  /// ```
  String get smartInputMockTyped => """2 ליטר חלב""";

  /// ```dart
  /// "חלב"
  /// ```
  String get smartInputMockName => """חלב""";

  /// ```dart
  /// "2 ליטר"
  /// ```
  String get smartInputMockAmount => """2 ליטר""";

  /// ```dart
  /// "מוצרי חלב"
  /// ```
  String get smartInputMockCategory => """מוצרי חלב""";

  /// ```dart
  /// "* הצעות קטגוריה דורשות את Pantry ל-Nextcloud בגרסה ${version}+"
  /// ```
  String smartInputMemoryNote(String version) =>
      """* הצעות קטגוריה דורשות את Pantry ל-Nextcloud בגרסה ${version}+""";
  DevOnboardingMessagesHe get dev => DevOnboardingMessagesHe(this);
}

class DevOnboardingMessagesHe extends DevOnboardingMessages {
  final OnboardingMessagesHe _parent;
  const DevOnboardingMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הצג היכרות"
  /// ```
  String get showOnboarding => """הצג היכרות""";

  /// ```dart
  /// "תצוגה מקדימה של החדש"
  /// ```
  String get pickLastSeenTitle => """תצוגה מקדימה של החדש""";

  /// ```dart
  /// "בחרו פלטפורמה וגרסה: תראו את החידושים והסיורים שמי שמעדכן אליה מקבל שם."
  /// ```
  String get pickLastSeenBody =>
      """בחרו פלטפורמה וגרסה: תראו את החידושים והסיורים שמי שמעדכן אליה מקבל שם.""";

  /// ```dart
  /// "מעולם לא נצפה (משתמש חדש)"
  /// ```
  String get neverSeen => """מעולם לא נצפה (משתמש חדש)""";

  /// ```dart
  /// "Android"
  /// ```
  String get platformAndroid => """Android""";

  /// ```dart
  /// "iPhone"
  /// ```
  String get platformIphone => """iPhone""";

  /// ```dart
  /// "מחשב"
  /// ```
  String get platformDesktop => """מחשב""";

  /// ```dart
  /// "הסיור המלא"
  /// ```
  String get previewNewUser => """הסיור המלא""";

  /// ```dart
  /// "אין חידושים"
  /// ```
  String get previewNoPages => """אין חידושים""";

  /// ```dart
  /// "${_plural(count, one: 'עמוד חידושים אחד', many: '$count עמודי חידושים')}"
  /// ```
  String previewPages(int count) =>
      """${_plural(count, one: 'עמוד חידושים אחד', many: '$count עמודי חידושים')}""";

  /// ```dart
  /// "${_plural(count, one: 'סיור אחד', many: '$count סיורים')}"
  /// ```
  String previewTours(int count) =>
      """${_plural(count, one: 'סיור אחד', many: '$count סיורים')}""";

  /// ```dart
  /// "הפעל את כל התכונות"
  /// ```
  String get forceAllFeatures => """הפעל את כל התכונות""";

  /// ```dart
  /// "שלח התראת בדיקה"
  /// ```
  String get sendTestNotification => """שלח התראת בדיקה""";

  /// ```dart
  /// "הדמיית מגע"
  /// ```
  String get pretendTouch => """הדמיית מגע""";
}

class NotificationsIntroMessagesHe extends NotificationsIntroMessages {
  final MessagesHe _parent;
  const NotificationsIntroMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הישאר מעודכן"
  /// ```
  String get title => """הישאר מעודכן""";

  /// ```dart
  /// "Pantry יכול להודיע לך כשבני משק הבית מוסיפים פריטים לרשימות, מעלים תמונות או משאירים הערות. ההתראות נשלפות מהשרת שלך — שום דבר לא עובר דרך Google או צדדים שלישיים."
  /// ```
  String get body =>
      """Pantry יכול להודיע לך כשבני משק הבית מוסיפים פריטים לרשימות, מעלים תמונות או משאירים הערות. ההתראות נשלפות מהשרת שלך — שום דבר לא עובר דרך Google או צדדים שלישיים.""";

  /// ```dart
  /// "התראות על פעילות במשק הבית"
  /// ```
  String get bullet1 => """התראות על פעילות במשק הבית""";

  /// ```dart
  /// "נשלפות ישירות מהשרת שלך"
  /// ```
  String get bullet2 => """נשלפות ישירות מהשרת שלך""";

  /// ```dart
  /// "עובד גם כשהאפליקציה סגורה"
  /// ```
  String get bullet3 => """עובד גם כשהאפליקציה סגורה""";

  /// ```dart
  /// "הפעל התראות"
  /// ```
  String get enableButton => """הפעל התראות""";

  /// ```dart
  /// "לא עכשיו"
  /// ```
  String get skipButton => """לא עכשיו""";

  /// ```dart
  /// "ההרשאה נדחתה"
  /// ```
  String get permissionDeniedTitle => """ההרשאה נדחתה""";

  /// ```dart
  /// "תוכל להפעיל התראות מאוחר יותר בהגדרות האפליקציה. אם המכשיר חוסם אותן, תצטרך לאשר אותן קודם בהגדרות המערכת."
  /// ```
  String get permissionDeniedBody =>
      """תוכל להפעיל התראות מאוחר יותר בהגדרות האפליקציה. אם המכשיר חוסם אותן, תצטרך לאשר אותן קודם בהגדרות המערכת.""";

  /// ```dart
  /// "אישור"
  /// ```
  String get ok => """אישור""";
}

class AboutMessagesHe extends AboutMessages {
  final MessagesHe _parent;
  const AboutMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "אודות"
  /// ```
  String get title => """אודות""";

  /// ```dart
  /// "מפתח"
  /// ```
  String get developer => """מפתח""";

  /// ```dart
  /// "תיעוד"
  /// ```
  String get documentation => """תיעוד""";

  /// ```dart
  /// "סיור היכרות"
  /// ```
  String get tour => """סיור היכרות""";

  /// ```dart
  /// "פעולה זו מחזירה אותך לרשימות שלך ומתחילה שם את הסיור. שאר הטיפים, כמו אלה למלאים ולקניות, יוצגו שוב כשתגיע אליהם."
  /// ```
  String get tourConfirmBody =>
      """פעולה זו מחזירה אותך לרשימות שלך ומתחילה שם את הסיור. שאר הטיפים, כמו אלה למלאים ולקניות, יוצגו שוב כשתגיע אליהם.""";

  /// ```dart
  /// "התחלת הסיור"
  /// ```
  String get tourConfirmStart => """התחלת הסיור""";

  /// ```dart
  /// "מה חדש"
  /// ```
  String get whatsNew => """מה חדש""";

  /// ```dart
  /// "קוד מקור"
  /// ```
  String get repository => """קוד מקור""";

  /// ```dart
  /// "אפליקציית Nextcloud"
  /// ```
  String get nextcloudApp => """אפליקציית Nextcloud""";

  /// ```dart
  /// "מדיניות פרטיות"
  /// ```
  String get privacyPolicy => """מדיניות פרטיות""";

  /// ```dart
  /// "משוב ובעיות"
  /// ```
  String get feedback => """משוב ובעיות""";

  /// ```dart
  /// "שרת Nextcloud"
  /// ```
  String get serverVersion => """שרת Nextcloud""";

  /// ```dart
  /// "Pantry בשרת"
  /// ```
  String get pantryServerVersion => """Pantry בשרת""";

  /// ```dart
  /// "לא ידוע"
  /// ```
  String get versionUnknown => """לא ידוע""";

  /// ```dart
  /// "קנו לי קפה"
  /// ```
  String get buyMeACoffee => """קנו לי קפה""";
}

class SettingsMessagesHe extends SettingsMessages {
  final MessagesHe _parent;
  const SettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הגדרות האפליקציה"
  /// ```
  String get title => """הגדרות האפליקציה""";

  /// ```dart
  /// "חיפוש בהגדרות"
  /// ```
  String get searchHint => """חיפוש בהגדרות""";

  /// ```dart
  /// "אין הגדרות שמתאימות לחיפוש."
  /// ```
  String get searchEmpty => """אין הגדרות שמתאימות לחיפוש.""";

  /// ```dart
  /// "כללי"
  /// ```
  String get generalSection => """כללי""";

  /// ```dart
  /// "שפה, ערכת נושא וצבעים"
  /// ```
  String get generalSectionBody => """שפה, ערכת נושא וצבעים""";

  /// ```dart
  /// "ממשק"
  /// ```
  String get interfaceSection => """ממשק""";

  /// ```dart
  /// "ניווט, רשימות, פתקים ותמונות"
  /// ```
  String get interfaceSectionBody => """ניווט, רשימות, פתקים ותמונות""";

  /// ```dart
  /// "בית"
  /// ```
  String get houseSection => """בית""";

  /// ```dart
  /// "שם, שעות, סל מחזור, קטגוריות, חנויות ועוד"
  /// ```
  String get houseSectionBody =>
      """שם, שעות, סל מחזור, קטגוריות, חנויות ועוד""";

  /// ```dart
  /// "משותף לכל מי שב־${house}."
  /// ```
  String houseBody(String house) => """משותף לכל מי שב־${house}.""";

  /// ```dart
  /// "קטגוריות"
  /// ```
  String get houseCategories => """קטגוריות""";

  /// ```dart
  /// "קיבוץ פריטים וקביעת סדר הקנייה"
  /// ```
  String get houseCategoriesBody => """קיבוץ פריטים וקביעת סדר הקנייה""";

  /// ```dart
  /// "תוויות"
  /// ```
  String get houseLabels => """תוויות""";

  /// ```dart
  /// "סימון פריטים בכל הרשימות"
  /// ```
  String get houseLabelsBody => """סימון פריטים בכל הרשימות""";

  /// ```dart
  /// "שדות מותאמים אישית"
  /// ```
  String get houseCustomFields => """שדות מותאמים אישית""";

  /// ```dart
  /// "פרטים נוספים לשמור על פריטים"
  /// ```
  String get houseCustomFieldsBody => """פרטים נוספים לשמור על פריטים""";

  /// ```dart
  /// "חנויות"
  /// ```
  String get houseStores => """חנויות""";

  /// ```dart
  /// "איפה קונים ומה קונים שם"
  /// ```
  String get houseStoresBody => """איפה קונים ומה קונים שם""";

  /// ```dart
  /// "תזכורות קנייה"
  /// ```
  String get houseReminders => """תזכורות קנייה""";

  /// ```dart
  /// "מה לזכור כשמתחילים קנייה"
  /// ```
  String get houseRemindersBody => """מה לזכור כשמתחילים קנייה""";

  /// ```dart
  /// "כללי"
  /// ```
  String get houseGeneral => """כללי""";

  /// ```dart
  /// "רק מנהלי הבית יכולים לשנות את אלה."
  /// ```
  String get houseAdminOnly => """רק מנהלי הבית יכולים לשנות את אלה.""";

  /// ```dart
  /// "תיאור"
  /// ```
  String get houseDescriptionTitle => """תיאור""";

  /// ```dart
  /// "אין תיאור"
  /// ```
  String get houseNoDescription => """אין תיאור""";

  /// ```dart
  /// "שעות"
  /// ```
  String get houseTimes => """שעות""";

  /// ```dart
  /// "אזור זמן"
  /// ```
  String get houseTimezone => """אזור זמן""";

  /// ```dart
  /// "שעות הפתיחה מחדש והתזכורות, ותחילת כל יום, נקבעות לפי אזור הזמן הזה."
  /// ```
  String get houseTimezoneBody =>
      """שעות הפתיחה מחדש והתזכורות, ותחילת כל יום, נקבעות לפי אזור הזמן הזה.""";

  /// ```dart
  /// "חיפוש אזורי זמן"
  /// ```
  String get houseTimezoneSearch => """חיפוש אזורי זמן""";

  /// ```dart
  /// "פריטים חוזרים נפתחים מחדש"
  /// ```
  String get houseRecurrenceTime => """פריטים חוזרים נפתחים מחדש""";

  /// ```dart
  /// "פריטים חוזרים חוזרים להיות פתוחים בסביבות השעה הזו, לפי אזור הזמן של הבית."
  /// ```
  String get houseRecurrenceTimeBody =>
      """פריטים חוזרים חוזרים להיות פתוחים בסביבות השעה הזו, לפי אזור הזמן של הבית.""";

  /// ```dart
  /// "פריטים חוזרים חוזרים להיות פתוחים בסביבות השעה הזו, לפי אזור הזמן של השרת."
  /// ```
  String get houseRecurrenceTimeBodyServer =>
      """פריטים חוזרים חוזרים להיות פתוחים בסביבות השעה הזו, לפי אזור הזמן של השרת.""";

  /// ```dart
  /// "תזכורות תאריך"
  /// ```
  String get houseFieldReminderTime => """תזכורות תאריך""";

  /// ```dart
  /// "תזכורות לשדות תאריך נשלחות בסביבות השעה הזו, לפי אזור הזמן של הבית."
  /// ```
  String get houseFieldReminderTimeBody =>
      """תזכורות לשדות תאריך נשלחות בסביבות השעה הזו, לפי אזור הזמן של הבית.""";

  /// ```dart
  /// "תזכורות לשדות תאריך נשלחות בסביבות השעה הזו, לפי אזור הזמן של השרת."
  /// ```
  String get houseFieldReminderTimeBodyServer =>
      """תזכורות לשדות תאריך נשלחות בסביבות השעה הזו, לפי אזור הזמן של השרת.""";

  /// ```dart
  /// "סל המחזור"
  /// ```
  String get houseTrash => """סל המחזור""";

  /// ```dart
  /// "שמירה בסל המחזור"
  /// ```
  String get houseTrashRetention => """שמירה בסל המחזור""";

  /// ```dart
  /// "כמה זמן רשימות, פריטים, הערות ותמונות שנמחקו נשארים בסל המחזור לפני שהם נמחקים לצמיתות."
  /// ```
  String get houseTrashRetentionBody =>
      """כמה זמן רשימות, פריטים, הערות ותמונות שנמחקו נשארים בסל המחזור לפני שהם נמחקים לצמיתות.""";

  /// ```dart
  /// "${_plural(count, one: 'יום אחד', many: '$count ימים')}"
  /// ```
  String houseTrashRetentionDays(int count) =>
      """${_plural(count, one: 'יום אחד', many: '$count ימים')}""";

  /// ```dart
  /// "עד שיוסרו"
  /// ```
  String get houseTrashRetentionForever => """עד שיוסרו""";

  /// ```dart
  /// "ימים"
  /// ```
  String get houseTrashRetentionLabel => """ימים""";

  /// ```dart
  /// "עם 0 הם נשארים עד שתסיר אותם."
  /// ```
  String get houseTrashRetentionHint => """עם 0 הם נשארים עד שתסיר אותם.""";

  /// ```dart
  /// "יש להזין מספר שלם בין 0 ל-3650."
  /// ```
  String get houseTrashRetentionInvalid =>
      """יש להזין מספר שלם בין 0 ל-3650.""";

  /// ```dart
  /// "לא ניתן היה לשמור את הגדרות הבית."
  /// ```
  String get houseSaveFailed => """לא ניתן היה לשמור את הגדרות הבית.""";

  /// ```dart
  /// "ניווט"
  /// ```
  String get interfaceNavigationSection => """ניווט""";

  /// ```dart
  /// "רשימות"
  /// ```
  String get interfaceListsSection => """רשימות""";

  /// ```dart
  /// "פעולות על פריטים"
  /// ```
  String get interfaceItemActionsSection => """פעולות על פריטים""";

  /// ```dart
  /// "הוספת פריטים"
  /// ```
  String get interfaceAddingSection => """הוספת פריטים""";

  /// ```dart
  /// "פתקים"
  /// ```
  String get interfaceNotesSection => """פתקים""";

  /// ```dart
  /// "תמונות"
  /// ```
  String get interfacePhotosSection => """תמונות""";

  /// ```dart
  /// "ניווט ותפריטים"
  /// ```
  String get interfaceNavigationPage => """ניווט ותפריטים""";

  /// ```dart
  /// "סדר הלשוניות, הכפתורים התחתונים וסגנון התפריט"
  /// ```
  String get interfaceNavigationPageBody =>
      """סדר הלשוניות, הכפתורים התחתונים וסגנון התפריט""";

  /// ```dart
  /// "שורות פריטים, לחיצה, החלקה והוספת פריטים"
  /// ```
  String get interfaceListsPageBody =>
      """שורות פריטים, לחיצה, החלקה והוספת פריטים""";

  /// ```dart
  /// "סדר, לחיצה ולחיצה ארוכה"
  /// ```
  String get interfaceNotesPageBody => """סדר, לחיצה ולחיצה ארוכה""";

  /// ```dart
  /// "לחיצה ולחיצה ארוכה"
  /// ```
  String get interfacePhotosPageBody => """לחיצה ולחיצה ארוכה""";

  /// ```dart
  /// "מכשיר"
  /// ```
  String get interfaceDevicePage => """מכשיר""";

  /// ```dart
  /// "השארת המסך דולק"
  /// ```
  String get interfaceDevicePageBody => """השארת המסך דולק""";

  /// ```dart
  /// "תצוגה"
  /// ```
  String get interfaceDisplaySection => """תצוגה""";

  /// ```dart
  /// "לחיצה על פתק"
  /// ```
  String get noteTapAction => """לחיצה על פתק""";

  /// ```dart
  /// "מה קורה כשלוחצים על פתק."
  /// ```
  String get noteTapActionBody => """מה קורה כשלוחצים על פתק.""";

  /// ```dart
  /// "לחיצה ארוכה על פתק"
  /// ```
  String get noteLongPressAction => """לחיצה ארוכה על פתק""";

  /// ```dart
  /// "מה קורה כשלוחצים לחיצה ארוכה על פתק בלי לגרור אותו."
  /// ```
  String get noteLongPressActionBody =>
      """מה קורה כשלוחצים לחיצה ארוכה על פתק בלי לגרור אותו.""";

  /// ```dart
  /// "לחיצה על תמונה"
  /// ```
  String get photoTapAction => """לחיצה על תמונה""";

  /// ```dart
  /// "מה קורה כשלוחצים על תמונה."
  /// ```
  String get photoTapActionBody => """מה קורה כשלוחצים על תמונה.""";

  /// ```dart
  /// "לחיצה ארוכה על תמונה"
  /// ```
  String get photoLongPressAction => """לחיצה ארוכה על תמונה""";

  /// ```dart
  /// "מה קורה כשלוחצים לחיצה ארוכה על תמונה בלי לגרור אותה."
  /// ```
  String get photoLongPressActionBody =>
      """מה קורה כשלוחצים לחיצה ארוכה על תמונה בלי לגרור אותה.""";
  GestureActionNamesSettingsMessagesHe get gestureActionNames =>
      GestureActionNamesSettingsMessagesHe(this);

  /// ```dart
  /// "כפתור ראשי"
  /// ```
  String get mainButton => """כפתור ראשי""";

  /// ```dart
  /// "הכפתור הגדול בתחתית המסך."
  /// ```
  String get mainButtonBody => """הכפתור הגדול בתחתית המסך.""";

  /// ```dart
  /// "כפתור צדדי"
  /// ```
  String get sideButton => """כפתור צדדי""";

  /// ```dart
  /// "הכפתור הקטן שמעליו, בהישג האגודל."
  /// ```
  String get sideButtonBody => """הכפתור הקטן שמעליו, בהישג האגודל.""";
  NavButtonNamesSettingsMessagesHe get navButtonNames =>
      NavButtonNamesSettingsMessagesHe(this);

  /// ```dart
  /// "סריקת ברקוד"
  /// ```
  String get interfaceBarcodeSection => """סריקת ברקוד""";

  /// ```dart
  /// "סינון"
  /// ```
  String get interfaceFiltersSection => """סינון""";

  /// ```dart
  /// "זכירת מסננים"
  /// ```
  String get listFilters => """זכירת מסננים""";

  /// ```dart
  /// "האם לרשימות ולרשימות המלאי יש מסננים משלהם."
  /// ```
  String get listFiltersBody =>
      """האם לרשימות ולרשימות המלאי יש מסננים משלהם.""";

  /// ```dart
  /// "נפרדים לרשימות ולרשימות מלאי"
  /// ```
  String get listFiltersSeparate => """נפרדים לרשימות ולרשימות מלאי""";

  /// ```dart
  /// "כל סוג רשימה שומר את המסננים שבחרתם בו."
  /// ```
  String get listFiltersSeparateHint =>
      """כל סוג רשימה שומר את המסננים שבחרתם בו.""";

  /// ```dart
  /// "משותפים לכל הרשימות"
  /// ```
  String get listFiltersShared => """משותפים לכל הרשימות""";

  /// ```dart
  /// "מסנן שבוחרים חל על כל הרשימות."
  /// ```
  String get listFiltersSharedHint => """מסנן שבוחרים חל על כל הרשימות.""";

  /// ```dart
  /// "פעולת ברירת מחדל בלחיצה"
  /// ```
  String get defaultItemTapAction => """פעולת ברירת מחדל בלחיצה""";

  /// ```dart
  /// "מה קורה כאשר לוחצים על שורת פריט."
  /// ```
  String get defaultItemTapActionBody =>
      """מה קורה כאשר לוחצים על שורת פריט.""";
  ItemTapActionNamesSettingsMessagesHe get itemTapActionNames =>
      ItemTapActionNamesSettingsMessagesHe(this);

  /// ```dart
  /// "פעולת ברירת מחדל בלחיצה ארוכה"
  /// ```
  String get defaultItemLongPressAction => """פעולת ברירת מחדל בלחיצה ארוכה""";

  /// ```dart
  /// "מה קורה כאשר לוחצים לחיצה ארוכה על שורת פריט."
  /// ```
  String get defaultItemLongPressActionBody =>
      """מה קורה כאשר לוחצים לחיצה ארוכה על שורת פריט.""";
  ItemLongPressActionHintsSettingsMessagesHe get itemLongPressActionHints =>
      ItemLongPressActionHintsSettingsMessagesHe(this);
  ItemLongPressActionNamesSettingsMessagesHe get itemLongPressActionNames =>
      ItemLongPressActionNamesSettingsMessagesHe(this);

  /// ```dart
  /// "מיקום תיבת הסימון"
  /// ```
  String get checkboxPosition => """מיקום תיבת הסימון""";

  /// ```dart
  /// "באיזה צד של השורה תופיע תיבת הסימון."
  /// ```
  String get checkboxPositionBody => """באיזה צד של השורה תופיע תיבת הסימון.""";
  CheckboxPositionNamesSettingsMessagesHe get checkboxPositionNames =>
      CheckboxPositionNamesSettingsMessagesHe(this);

  /// ```dart
  /// "מיקום שורת ההוספה"
  /// ```
  String get composeBarPosition => """מיקום שורת ההוספה""";

  /// ```dart
  /// "באיזה צד של הרשימה תמוקם השורה להוספת פריטים."
  /// ```
  String get composeBarPositionBody =>
      """באיזה צד של הרשימה תמוקם השורה להוספת פריטים.""";
  ComposeBarPositionNamesSettingsMessagesHe get composeBarPositionNames =>
      ComposeBarPositionNamesSettingsMessagesHe(this);

  /// ```dart
  /// "תצוגת פריטים"
  /// ```
  String get itemView => """תצוגת פריטים""";

  /// ```dart
  /// "הצג את הפריטים בשורות או ברשת של כרטיסים."
  /// ```
  String get itemViewBody => """הצג את הפריטים בשורות או ברשת של כרטיסים.""";
  ItemViewNamesSettingsMessagesHe get itemViewNames =>
      ItemViewNamesSettingsMessagesHe(this);

  /// ```dart
  /// "צפיפות הרשימה"
  /// ```
  String get density => """צפיפות הרשימה""";

  /// ```dart
  /// "כמה מקום כל פריט תופס ברשימות שלך."
  /// ```
  String get densityBody => """כמה מקום כל פריט תופס ברשימות שלך.""";
  DensityHintsSettingsMessagesHe get densityHints =>
      DensityHintsSettingsMessagesHe(this);
  DensityNamesSettingsMessagesHe get densityNames =>
      DensityNamesSettingsMessagesHe(this);

  /// ```dart
  /// "פעולות החלקה"
  /// ```
  String get swipeActions => """פעולות החלקה""";

  /// ```dart
  /// "החליקו פריט לאחד הצדדים כדי לראות פעולות מהירות. כשכבוי, הפעולות עוברות לכפתור תפריט בכל פריט."
  /// ```
  String get swipeActionsBody =>
      """החליקו פריט לאחד הצדדים כדי לראות פעולות מהירות. כשכבוי, הפעולות עוברות לכפתור תפריט בכל פריט.""";

  /// ```dart
  /// "החלקה שמאלה על פריט ברשימה"
  /// ```
  String get swipeChecklistRight => """החלקה שמאלה על פריט ברשימה""";

  /// ```dart
  /// "החלקה ימינה על פריט ברשימה"
  /// ```
  String get swipeChecklistLeft => """החלקה ימינה על פריט ברשימה""";

  /// ```dart
  /// "החלקה שמאלה על פריט במלאי"
  /// ```
  String get swipeInventoryRight => """החלקה שמאלה על פריט במלאי""";

  /// ```dart
  /// "החלקה ימינה על פריט במלאי"
  /// ```
  String get swipeInventoryLeft => """החלקה ימינה על פריט במלאי""";

  /// ```dart
  /// "החלקה שמאלה בזמן קנייה"
  /// ```
  String get swipeShoppingRight => """החלקה שמאלה בזמן קנייה""";

  /// ```dart
  /// "החלקה עד הסוף מפעילה את הפעולה מיד."
  /// ```
  String get swipeSideBody => """החלקה עד הסוף מפעילה את הפעולה מיד.""";
  SwipeActionNamesSettingsMessagesHe get swipeActionNames =>
      SwipeActionNamesSettingsMessagesHe(this);

  /// ```dart
  /// "פעולות פריט"
  /// ```
  String get itemActions => """פעולות פריט""";

  /// ```dart
  /// "הצגת פעולות מהירות כשמצביעים על פריט. כשמכובה, הפעולות עוברות לכפתור תפריט בכל פריט."
  /// ```
  String get itemActionsBody =>
      """הצגת פעולות מהירות כשמצביעים על פריט. כשמכובה, הפעולות עוברות לכפתור תפריט בכל פריט.""";

  /// ```dart
  /// "סגנון תפריט הרשימה"
  /// ```
  String get listMenuStyle => """סגנון תפריט הרשימה""";

  /// ```dart
  /// "איך תפריט הרשימה מציג את הפעולות שלו: כרטיסים לפי קטגוריה, או רשימה אחת עם כל הפעולות."
  /// ```
  String get listMenuStyleBody =>
      """איך תפריט הרשימה מציג את הפעולות שלו: כרטיסים לפי קטגוריה, או רשימה אחת עם כל הפעולות.""";
  ListMenuStyleHintsSettingsMessagesHe get listMenuStyleHints =>
      ListMenuStyleHintsSettingsMessagesHe(this);
  ListMenuStyleNamesSettingsMessagesHe get listMenuStyleNames =>
      ListMenuStyleNamesSettingsMessagesHe(this);

  /// ```dart
  /// "קיצור שמות פריטים ארוכים"
  /// ```
  String get truncateItemNames => """קיצור שמות פריטים ארוכים""";

  /// ```dart
  /// "שמירת כל שם פריט בשורה אחת, המסתיימת בשלוש נקודות. כשמכובה, שמות ארוכים נשברים לכמה שורות."
  /// ```
  String get truncateItemNamesBody =>
      """שמירת כל שם פריט בשורה אחת, המסתיימת בשלוש נקודות. כשמכובה, שמות ארוכים נשברים לכמה שורות.""";

  /// ```dart
  /// "העברת פריטים מסומנים לתחתית"
  /// ```
  String get notesCheckedToBottom => """העברת פריטים מסומנים לתחתית""";

  /// ```dart
  /// "כשמסמנים פריט ברשימת סימון בפתק, הוא עובר אל מתחת לפריטים שלא סומנו. ביטול הסימון מחזיר אותו למעלה."
  /// ```
  String get notesCheckedToBottomBody =>
      """כשמסמנים פריט ברשימת סימון בפתק, הוא עובר אל מתחת לפריטים שלא סומנו. ביטול הסימון מחזיר אותו למעלה.""";

  /// ```dart
  /// "השארת המסך דלוק בזמן קניות"
  /// ```
  String get keepScreenOnWhileShopping => """השארת המסך דלוק בזמן קניות""";

  /// ```dart
  /// "המסך לא ייכבה מעצמו במהלך קנייה. כפתור ההפעלה עדיין מכבה אותו."
  /// ```
  String get keepScreenOnWhileShoppingBody =>
      """המסך לא ייכבה מעצמו במהלך קנייה. כפתור ההפעלה עדיין מכבה אותו.""";

  /// ```dart
  /// "תיאור על פריטים"
  /// ```
  String get itemDescription => """תיאור על פריטים""";

  /// ```dart
  /// "היכן מוצג התיאור של פריט בשורה שלו. תיאור ארוך מדי מסתיים בשלוש נקודות בשני המקרים."
  /// ```
  String get itemDescriptionBody =>
      """היכן מוצג התיאור של פריט בשורה שלו. תיאור ארוך מדי מסתיים בשלוש נקודות בשני המקרים.""";
  ItemDescriptionHintsSettingsMessagesHe get itemDescriptionHints =>
      ItemDescriptionHintsSettingsMessagesHe(this);
  ItemDescriptionNamesSettingsMessagesHe get itemDescriptionNames =>
      ItemDescriptionNamesSettingsMessagesHe(this);

  /// ```dart
  /// "שימוש חוזר בפריטים קיימים בעת הוספה"
  /// ```
  String get reuseExistingItems => """שימוש חוזר בפריטים קיימים בעת הוספה""";

  /// ```dart
  /// "כשמנסים להוסיף פריט שכבר קיים ברשימה, השתמש בפריט הקיים."
  /// ```
  String get reuseExistingItemsBody =>
      """כשמנסים להוסיף פריט שכבר קיים ברשימה, השתמש בפריט הקיים.""";
  ReuseExistingItemsHintsSettingsMessagesHe get reuseExistingItemsHints =>
      ReuseExistingItemsHintsSettingsMessagesHe(this);
  ReuseExistingItemsNamesSettingsMessagesHe get reuseExistingItemsNames =>
      ReuseExistingItemsNamesSettingsMessagesHe(this);

  /// ```dart
  /// "הצעת פריטים בארכיון"
  /// ```
  String get suggestArchivedItems => """הצעת פריטים בארכיון""";

  /// ```dart
  /// "בעת הוספת פריט, לחפש הצעות לשימוש חוזר גם בפריטים שבארכיון. שימוש חוזר בפריט מארכיון מוציא אותו מהארכיון."
  /// ```
  String get suggestArchivedItemsBody =>
      """בעת הוספת פריט, לחפש הצעות לשימוש חוזר גם בפריטים שבארכיון. שימוש חוזר בפריט מארכיון מוציא אותו מהארכיון.""";

  /// ```dart
  /// "קלט חכם"
  /// ```
  String get smartItemInput => """קלט חכם""";

  /// ```dart
  /// "זיהוי כמויות כמו ״2 ליטר חלב״ בזמן ההקלדה, והצעת הקטגוריה והכמות שבהן השתמשתם בעבר."
  /// ```
  String get smartItemInputBody =>
      """זיהוי כמויות כמו ״2 ליטר חלב״ בזמן ההקלדה, והצעת הקטגוריה והכמות שבהן השתמשתם בעבר.""";

  /// ```dart
  /// "מילוי השם"
  /// ```
  String get barcodeFillName => """מילוי השם""";

  /// ```dart
  /// "שימוש בשם המוצר מברקוד שנסרק כשם הפריט."
  /// ```
  String get barcodeFillNameBody =>
      """שימוש בשם המוצר מברקוד שנסרק כשם הפריט.""";

  /// ```dart
  /// "מילוי הקטגוריה"
  /// ```
  String get barcodeFillCategory => """מילוי הקטגוריה""";

  /// ```dart
  /// "בחירת הקטגוריה המתאימה ביותר למוצר שנסרק."
  /// ```
  String get barcodeFillCategoryBody =>
      """בחירת הקטגוריה המתאימה ביותר למוצר שנסרק.""";

  /// ```dart
  /// "מילוי התמונה"
  /// ```
  String get barcodeFillImage => """מילוי התמונה""";

  /// ```dart
  /// "צירוף תמונת המוצר מברקוד שנסרק לפריט."
  /// ```
  String get barcodeFillImageBody =>
      """צירוף תמונת המוצר מברקוד שנסרק לפריט.""";

  /// ```dart
  /// "סדר ניווט"
  /// ```
  String get navOrderTitle => """סדר ניווט""";

  /// ```dart
  /// "שינוי הסדר של לשוניות הניווט. הפריט הראשון הוא זה שנפתח עם הפעלת האפליקציה."
  /// ```
  String get navOrderSubtitle =>
      """שינוי הסדר של לשוניות הניווט. הפריט הראשון הוא זה שנפתח עם הפעלת האפליקציה.""";

  /// ```dart
  /// "גרור כדי לשנות את סדר הלשוניות. הקטע הגלוי הראשון נפתח עם הפעלת האפליקציה. כבה כל קטע שאינך משתמש בו כדי להסתיר את הלשונית שלו — לפחות אחד חייב להישאר פעיל."
  /// ```
  String get navOrderBody =>
      """גרור כדי לשנות את סדר הלשוניות. הקטע הגלוי הראשון נפתח עם הפעלת האפליקציה. כבה כל קטע שאינך משתמש בו כדי להסתיר את הלשונית שלו — לפחות אחד חייב להישאר פעיל.""";

  /// ```dart
  /// "נפתח עם הפעלת האפליקציה"
  /// ```
  String get navOrderDefaultHint => """נפתח עם הפעלת האפליקציה""";

  /// ```dart
  /// "איפוס"
  /// ```
  String get navOrderReset => """איפוס""";

  /// ```dart
  /// "פרטי פריט"
  /// ```
  String get visibleChipsTitle => """פרטי פריט""";

  /// ```dart
  /// "בחירת הפרטים שיוצגו בכל פריט."
  /// ```
  String get visibleChipsSubtitle => """בחירת הפרטים שיוצגו בכל פריט.""";

  /// ```dart
  /// "כבה כל פרט שאינך רוצה שיוצג כתגית בשורות הפריטים."
  /// ```
  String get visibleChipsBody =>
      """כבה כל פרט שאינך רוצה שיוצג כתגית בשורות הפריטים.""";

  /// ```dart
  /// "איפוס"
  /// ```
  String get visibleChipsReset => """איפוס""";
  ChipNamesSettingsMessagesHe get chipNames =>
      ChipNamesSettingsMessagesHe(this);

  /// ```dart
  /// "שפה"
  /// ```
  String get language => """שפה""";

  /// ```dart
  /// "ברירת מחדל (שפת המערכת)"
  /// ```
  String get systemLanguage => """ברירת מחדל (שפת המערכת)""";

  /// ```dart
  /// "ערכת נושא"
  /// ```
  String get theme => """ערכת נושא""";
  ThemeNamesSettingsMessagesHe get themeNames =>
      ThemeNamesSettingsMessagesHe(this);

  /// ```dart
  /// "שימוש בצבע ערכת הנושא של Nextcloud"
  /// ```
  String get useServerThemeColor => """שימוש בצבע ערכת הנושא של Nextcloud""";

  /// ```dart
  /// "צביעת האפליקציה בצבע ערכת הנושא של משתמש ה-Nextcloud שלך. כבה כדי להשתמש בצבעים של האפליקציה עצמה."
  /// ```
  String get useServerThemeColorBody =>
      """צביעת האפליקציה בצבע ערכת הנושא של משתמש ה-Nextcloud שלך. כבה כדי להשתמש בצבעים של האפליקציה עצמה.""";

  /// ```dart
  /// "סנכרון הבית הפתוח"
  /// ```
  String get syncLastHouse => """סנכרון הבית הפתוח""";

  /// ```dart
  /// "פתיחת הבית שהשתמשת בו לאחרונה בכל מכשיר, ומתן אפשרות לאפליקציית הרשת ולשאר המכשירים שלך לעקוב אחרי המכשיר הזה. כבה כדי לשמור כאן בית משלך."
  /// ```
  String get syncLastHouseBody =>
      """פתיחת הבית שהשתמשת בו לאחרונה בכל מכשיר, ומתן אפשרות לאפליקציית הרשת ולשאר המכשירים שלך לעקוב אחרי המכשיר הזה. כבה כדי לשמור כאן בית משלך.""";

  /// ```dart
  /// "התראות"
  /// ```
  String get notificationsSection => """התראות""";

  /// ```dart
  /// "התראות וכל כמה זמן לבדוק פעילות"
  /// ```
  String get notificationsSectionBody => """התראות וכל כמה זמן לבדוק פעילות""";

  /// ```dart
  /// "הפעל התראות"
  /// ```
  String get enableNotifications => """הפעל התראות""";

  /// ```dart
  /// "הצג התראות כשבני משק הבית מוסיפים או מעדכנים תוכן."
  /// ```
  String get enableNotificationsBody =>
      """הצג התראות כשבני משק הבית מוסיפים או מעדכנים תוכן.""";

  /// ```dart
  /// "בדוק פעילות חדשה"
  /// ```
  String get pollInterval => """בדוק פעילות חדשה""";

  /// ```dart
  /// "כל 15 דקות"
  /// ```
  String get pollInterval15m => """כל 15 דקות""";

  /// ```dart
  /// "כל 30 דקות"
  /// ```
  String get pollInterval30m => """כל 30 דקות""";

  /// ```dart
  /// "כל שעה"
  /// ```
  String get pollInterval1h => """כל שעה""";

  /// ```dart
  /// "כל שעתיים"
  /// ```
  String get pollInterval2h => """כל שעתיים""";

  /// ```dart
  /// "כל 6 שעות"
  /// ```
  String get pollInterval6h => """כל 6 שעות""";

  /// ```dart
  /// "הרשאת ההתראות נדחתה. הפעל אותה בהגדרות המערכת."
  /// ```
  String get permissionDenied =>
      """הרשאת ההתראות נדחתה. הפעל אותה בהגדרות המערכת.""";

  /// ```dart
  /// "אופן קבלה"
  /// ```
  String get delivery => """אופן קבלה""";

  /// ```dart
  /// "בדיקות תקופתיות"
  /// ```
  String get deliveryPolling => """בדיקות תקופתיות""";

  /// ```dart
  /// "UnifiedPush"
  /// ```
  String get deliveryUnifiedPush => """UnifiedPush""";

  /// ```dart
  /// "Pantry בודקת בשרת שלך פעילות חדשה לפי לוח זמנים."
  /// ```
  String get deliveryPollingBody =>
      """Pantry בודקת בשרת שלך פעילות חדשה לפי לוח זמנים.""";

  /// ```dart
  /// "מתחבר דרך ${distributor}…"
  /// ```
  String deliveryConnecting(String distributor) =>
      """מתחבר דרך ${distributor}…""";

  /// ```dart
  /// "התראות מגיעות מיד דרך ${distributor}."
  /// ```
  String deliveryActive(String distributor) =>
      """התראות מגיעות מיד דרך ${distributor}.""";

  /// ```dart
  /// "אין מפיץ UnifiedPush זמין. Pantry תבדוק לפי לוח זמנים עד שיוגדר מפיץ."
  /// ```
  String get deliveryNoDistributor =>
      """אין מפיץ UnifiedPush זמין. Pantry תבדוק לפי לוח זמנים עד שיוגדר מפיץ.""";

  /// ```dart
  /// "השרת שלך לא תומך ב־web push. Pantry תבדוק לפי לוח זמנים במקום."
  /// ```
  String get deliveryServerUnsupported =>
      """השרת שלך לא תומך ב־web push. Pantry תבדוק לפי לוח זמנים במקום.""";

  /// ```dart
  /// "ההרשמה להתראות push נכשלה. Pantry תבדוק לפי לוח זמנים במקום."
  /// ```
  String get deliveryFailed =>
      """ההרשמה להתראות push נכשלה. Pantry תבדוק לפי לוח זמנים במקום.""";

  /// ```dart
  /// "התקנת מפיץ"
  /// ```
  String get noDistributorTitle => """התקנת מפיץ""";

  /// ```dart
  /// "UnifiedPush מעביר התראות דרך אפליקציית מפיץ נפרדת, כמו ntfy‏, NextPush או Sunup. יש להתקין אחת ולבחור שוב ב־UnifiedPush."
  /// ```
  String get noDistributorBody =>
      """UnifiedPush מעביר התראות דרך אפליקציית מפיץ נפרדת, כמו ntfy‏, NextPush או Sunup. יש להתקין אחת ולבחור שוב ב־UnifiedPush.""";

  /// ```dart
  /// "בחירת מפיץ"
  /// ```
  String get chooseDistributor => """בחירת מפיץ""";

  /// ```dart
  /// "מידע נוסף"
  /// ```
  String get learnMore => """מידע נוסף""";

  /// ```dart
  /// "השרת שלך לא תומך ב־web push. נדרש Nextcloud 34 ומעלה, עם web push מופעל בהגדרות ניהול ← התראות."
  /// ```
  String get serverNoWebPush =>
      """השרת שלך לא תומך ב־web push. נדרש Nextcloud 34 ומעלה, עם web push מופעל בהגדרות ניהול ← התראות.""";

  /// ```dart
  /// "זה לוקח יותר זמן מהרגיל. יש לוודא ש־${distributor} פועלת ומחוברת לשרת שלה."
  /// ```
  String connectingSlow(String distributor) =>
      """זה לוקח יותר זמן מהרגיל. יש לוודא ש־${distributor} פועלת ומחוברת לשרת שלה.""";

  /// ```dart
  /// "התראות מיידיות פעילות."
  /// ```
  String get deliveryEnabled => """התראות מיידיות פעילות.""";

  /// ```dart
  /// "הגדרת UnifiedPush"
  /// ```
  String get pushSetup => """הגדרת UnifiedPush""";

  /// ```dart
  /// "מה נדרש להתראות מיידיות"
  /// ```
  String get pushSetupSubtitle => """מה נדרש להתראות מיידיות""";

  /// ```dart
  /// "יש להתקין אפליקציית מפיץ של UnifiedPush, כמו ntfy‏, NextPush או Sunup."
  /// ```
  String get pushSetupStep1 =>
      """יש להתקין אפליקציית מפיץ של UnifiedPush, כמו ntfy‏, NextPush או Sunup.""";

  /// ```dart
  /// "השרת צריך Nextcloud 34 ומעלה, עם web push שמנהל המערכת אישר בהגדרות ניהול ← התראות."
  /// ```
  String get pushSetupStep2 =>
      """השרת צריך Nextcloud 34 ומעלה, עם web push שמנהל המערכת אישר בהגדרות ניהול ← התראות.""";

  /// ```dart
  /// "יש לבחור UnifiedPush תחת אופן קבלה, ואז את המפיץ."
  /// ```
  String get pushSetupStep3 =>
      """יש לבחור UnifiedPush תחת אופן קבלה, ואז את המפיץ.""";

  /// ```dart
  /// "Pantry ממשיכה לבדוק לפי לוח זמנים עד שהשרת מאשר את המינוי."
  /// ```
  String get pushSetupNote =>
      """Pantry ממשיכה לבדוק לפי לוח זמנים עד שהשרת מאשר את המינוי.""";

  /// ```dart
  /// "רענון אוטומטי"
  /// ```
  String get refreshSection => """רענון אוטומטי""";

  /// ```dart
  /// "כל כמה זמן כל מסך בודק שינויים בשרת בזמן הצפייה. תמיד אפשר למשוך מטה לרענון ידני."
  /// ```
  String get refreshSectionBody =>
      """כל כמה זמן כל מסך בודק שינויים בשרת בזמן הצפייה. תמיד אפשר למשוך מטה לרענון ידני.""";

  /// ```dart
  /// "כל כמה זמן כל מסך בודק אם יש שינויים"
  /// ```
  String get refreshSectionSubtitle =>
      """כל כמה זמן כל מסך בודק אם יש שינויים""";

  /// ```dart
  /// "רשימות"
  /// ```
  String get checklistRefresh => """רשימות""";

  /// ```dart
  /// "פתקים"
  /// ```
  String get notesRefresh => """פתקים""";

  /// ```dart
  /// "תמונות"
  /// ```
  String get photosRefresh => """תמונות""";

  /// ```dart
  /// "מצב קניות"
  /// ```
  String get shoppingRefresh => """מצב קניות""";

  /// ```dart
  /// "כבוי"
  /// ```
  String get refreshOff => """כבוי""";

  /// ```dart
  /// "כמו ברשימות"
  /// ```
  String get refreshInherit => """כמו ברשימות""";

  /// ```dart
  /// "כל 15 שניות"
  /// ```
  String get refresh15s => """כל 15 שניות""";

  /// ```dart
  /// "כל 30 שניות"
  /// ```
  String get refresh30s => """כל 30 שניות""";

  /// ```dart
  /// "כל דקה"
  /// ```
  String get refresh1m => """כל דקה""";

  /// ```dart
  /// "כל 2 דקות"
  /// ```
  String get refresh2m => """כל 2 דקות""";

  /// ```dart
  /// "כל 5 דקות"
  /// ```
  String get refresh5m => """כל 5 דקות""";

  /// ```dart
  /// "שעון"
  /// ```
  String get watchSection => """שעון""";

  /// ```dart
  /// "חיבור שעון Wear OS והתחברות בו"
  /// ```
  String get watchSubtitle => """חיבור שעון Wear OS והתחברות בו""";
  DiagnosticsSettingsMessagesHe get diagnostics =>
      DiagnosticsSettingsMessagesHe(this);
}

class GestureActionNamesSettingsMessagesHe
    extends GestureActionNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const GestureActionNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "פתיחה"
  /// ```
  String get open => """פתיחה""";

  /// ```dart
  /// "עריכה"
  /// ```
  String get edit => """עריכה""";

  /// ```dart
  /// "הצגת פעולות"
  /// ```
  String get menu => """הצגת פעולות""";

  /// ```dart
  /// "בחירה"
  /// ```
  String get select => """בחירה""";

  /// ```dart
  /// "כלום"
  /// ```
  String get none => """כלום""";
}

class NavButtonNamesSettingsMessagesHe extends NavButtonNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const NavButtonNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "חיפוש"
  /// ```
  String get search => """חיפוש""";

  /// ```dart
  /// "כלום"
  /// ```
  String get none => """כלום""";

  /// ```dart
  /// "פתק חדש"
  /// ```
  String get addNote => """פתק חדש""";

  /// ```dart
  /// "הוספת תמונה"
  /// ```
  String get addPhoto => """הוספת תמונה""";
}

class ItemTapActionNamesSettingsMessagesHe
    extends ItemTapActionNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ItemTapActionNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "סמן כהושלם"
  /// ```
  String get done => """סמן כהושלם""";

  /// ```dart
  /// "צפייה"
  /// ```
  String get view => """צפייה""";

  /// ```dart
  /// "עריכה"
  /// ```
  String get edit => """עריכה""";

  /// ```dart
  /// "ללא"
  /// ```
  String get none => """ללא""";
}

class ItemLongPressActionHintsSettingsMessagesHe
    extends ItemLongPressActionHintsSettingsMessages {
  final SettingsMessagesHe _parent;
  const ItemLongPressActionHintsSettingsMessagesHe(this._parent)
    : super(_parent);

  /// ```dart
  /// "פותח את הפעולות של הפריט. החזיקו וגררו כדי לשנות את הסדר."
  /// ```
  String get menu =>
      """פותח את הפעולות של הפריט. החזיקו וגררו כדי לשנות את הסדר.""";

  /// ```dart
  /// "מתחיל בחירה של פריטים. החזיקו וגררו כדי לשנות את הסדר."
  /// ```
  String get multiselect =>
      """מתחיל בחירה של פריטים. החזיקו וגררו כדי לשנות את הסדר.""";
}

class ItemLongPressActionNamesSettingsMessagesHe
    extends ItemLongPressActionNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ItemLongPressActionNamesSettingsMessagesHe(this._parent)
    : super(_parent);

  /// ```dart
  /// "הצגת פעולות/סידור מחדש"
  /// ```
  String get menu => """הצגת פעולות/סידור מחדש""";

  /// ```dart
  /// "בחירה מרובה/סידור מחדש"
  /// ```
  String get multiselect => """בחירה מרובה/סידור מחדש""";

  /// ```dart
  /// "סמן כהושלם"
  /// ```
  String get done => """סמן כהושלם""";

  /// ```dart
  /// "צפייה"
  /// ```
  String get view => """צפייה""";

  /// ```dart
  /// "עריכה"
  /// ```
  String get edit => """עריכה""";

  /// ```dart
  /// "ללא"
  /// ```
  String get none => """ללא""";
}

class CheckboxPositionNamesSettingsMessagesHe
    extends CheckboxPositionNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const CheckboxPositionNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "התחלה"
  /// ```
  String get start => """התחלה""";

  /// ```dart
  /// "סוף"
  /// ```
  String get end => """סוף""";
}

class ComposeBarPositionNamesSettingsMessagesHe
    extends ComposeBarPositionNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ComposeBarPositionNamesSettingsMessagesHe(this._parent)
    : super(_parent);

  /// ```dart
  /// "למטה"
  /// ```
  String get bottom => """למטה""";

  /// ```dart
  /// "למעלה"
  /// ```
  String get top => """למעלה""";
}

class ItemViewNamesSettingsMessagesHe extends ItemViewNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ItemViewNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "רשימה"
  /// ```
  String get list => """רשימה""";

  /// ```dart
  /// "כרטיסים"
  /// ```
  String get cards => """כרטיסים""";
}

class DensityHintsSettingsMessagesHe extends DensityHintsSettingsMessages {
  final SettingsMessagesHe _parent;
  const DensityHintsSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שורות מרווחות שקל ללחוץ עליהן."
  /// ```
  String get normal => """שורות מרווחות שקל ללחוץ עליהן.""";

  /// ```dart
  /// "שורות צפופות יותר, כך שיותר נכנסות למסך."
  /// ```
  String get dense => """שורות צפופות יותר, כך שיותר נכנסות למסך.""";

  /// ```dart
  /// "הכי הרבה שורות על המסך, עם אזורי לחיצה קטנים יותר."
  /// ```
  String get compact =>
      """הכי הרבה שורות על המסך, עם אזורי לחיצה קטנים יותר.""";
}

class DensityNamesSettingsMessagesHe extends DensityNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const DensityNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "רגילה"
  /// ```
  String get normal => """רגילה""";

  /// ```dart
  /// "צפופה"
  /// ```
  String get dense => """צפופה""";

  /// ```dart
  /// "צפופה מאוד"
  /// ```
  String get compact => """צפופה מאוד""";
}

class SwipeActionNamesSettingsMessagesHe
    extends SwipeActionNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const SwipeActionNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "סימון"
  /// ```
  String get done => """סימון""";

  /// ```dart
  /// "חידוש"
  /// ```
  String get renew => """חידוש""";

  /// ```dart
  /// "צפייה"
  /// ```
  String get view => """צפייה""";

  /// ```dart
  /// "עריכה"
  /// ```
  String get edit => """עריכה""";

  /// ```dart
  /// "העברה"
  /// ```
  String get move => """העברה""";

  /// ```dart
  /// "העתקה"
  /// ```
  String get copy => """העתקה""";

  /// ```dart
  /// "העברה לארכיון"
  /// ```
  String get archive => """העברה לארכיון""";

  /// ```dart
  /// "הסרה"
  /// ```
  String get delete => """הסרה""";

  /// ```dart
  /// "כלום"
  /// ```
  String get none => """כלום""";
}

class ListMenuStyleHintsSettingsMessagesHe
    extends ListMenuStyleHintsSettingsMessages {
  final SettingsMessagesHe _parent;
  const ListMenuStyleHintsSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "פעולות מקובצות לכרטיסים לפי מטרתן."
  /// ```
  String get grid => """פעולות מקובצות לכרטיסים לפי מטרתן.""";

  /// ```dart
  /// "כל הפעולות ברשימה נגללת אחת."
  /// ```
  String get list => """כל הפעולות ברשימה נגללת אחת.""";
}

class ListMenuStyleNamesSettingsMessagesHe
    extends ListMenuStyleNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ListMenuStyleNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "כרטיסים"
  /// ```
  String get grid => """כרטיסים""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get list => """רשימה""";
}

class ItemDescriptionHintsSettingsMessagesHe
    extends ItemDescriptionHintsSettingsMessages {
  final SettingsMessagesHe _parent;
  const ItemDescriptionHintsSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "סמל קטן מראה שלפריט יש תיאור. פתחו את הפריט כדי לקרוא אותו."
  /// ```
  String get off =>
      """סמל קטן מראה שלפריט יש תיאור. פתחו את הפריט כדי לקרוא אותו.""";

  /// ```dart
  /// "התיאור מופיע מתחת לשם הפריט."
  /// ```
  String get line => """התיאור מופיע מתחת לשם הפריט.""";

  /// ```dart
  /// "התיאור מופיע בתוך שבב ההערה, בין פרטי הפריט."
  /// ```
  String get chip => """התיאור מופיע בתוך שבב ההערה, בין פרטי הפריט.""";
}

class ItemDescriptionNamesSettingsMessagesHe
    extends ItemDescriptionNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ItemDescriptionNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "סמל פתק בלבד"
  /// ```
  String get off => """סמל פתק בלבד""";

  /// ```dart
  /// "בשורה נפרדת"
  /// ```
  String get line => """בשורה נפרדת""";

  /// ```dart
  /// "בתגית הפתק"
  /// ```
  String get chip => """בתגית הפתק""";
}

class ReuseExistingItemsHintsSettingsMessagesHe
    extends ReuseExistingItemsHintsSettingsMessages {
  final SettingsMessagesHe _parent;
  const ReuseExistingItemsHintsSettingsMessagesHe(this._parent)
    : super(_parent);

  /// ```dart
  /// "שואל אם להשתמש בפריט הקיים או להוסיף חדש."
  /// ```
  String get ask => """שואל אם להשתמש בפריט הקיים או להוסיף חדש.""";

  /// ```dart
  /// "משתמש בפריט שכבר ברשימה בלי לשאול."
  /// ```
  String get reuse => """משתמש בפריט שכבר ברשימה בלי לשאול.""";

  /// ```dart
  /// "תמיד מוסיף פריט חדש."
  /// ```
  String get never => """תמיד מוסיף פריט חדש.""";
}

class ReuseExistingItemsNamesSettingsMessagesHe
    extends ReuseExistingItemsNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ReuseExistingItemsNamesSettingsMessagesHe(this._parent)
    : super(_parent);

  /// ```dart
  /// "תמיד לשאול"
  /// ```
  String get ask => """תמיד לשאול""";

  /// ```dart
  /// "תמיד להשתמש מחדש"
  /// ```
  String get reuse => """תמיד להשתמש מחדש""";

  /// ```dart
  /// "לעולם לא להשתמש מחדש"
  /// ```
  String get never => """לעולם לא להשתמש מחדש""";
}

class ChipNamesSettingsMessagesHe extends ChipNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ChipNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "קטגוריה"
  /// ```
  String get category => """קטגוריה""";

  /// ```dart
  /// "חנות"
  /// ```
  String get store => """חנות""";

  /// ```dart
  /// "תווית"
  /// ```
  String get label => """תווית""";

  /// ```dart
  /// "כמות"
  /// ```
  String get quantity => """כמות""";

  /// ```dart
  /// "מחיר"
  /// ```
  String get price => """מחיר""";

  /// ```dart
  /// "תיאור"
  /// ```
  String get note => """תיאור""";

  /// ```dart
  /// "חד-פעמי"
  /// ```
  String get oneTime => """חד-פעמי""";

  /// ```dart
  /// "חוזר"
  /// ```
  String get recurring => """חוזר""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get list => """רשימה""";
}

class ThemeNamesSettingsMessagesHe extends ThemeNamesSettingsMessages {
  final SettingsMessagesHe _parent;
  const ThemeNamesSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "ברירת מחדל (המערכת)"
  /// ```
  String get system => """ברירת מחדל (המערכת)""";

  /// ```dart
  /// "בהיר"
  /// ```
  String get light => """בהיר""";

  /// ```dart
  /// "כהה"
  /// ```
  String get dark => """כהה""";
}

class DiagnosticsSettingsMessagesHe extends DiagnosticsSettingsMessages {
  final SettingsMessagesHe _parent;
  const DiagnosticsSettingsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "יומני אבחון"
  /// ```
  String get title => """יומני אבחון""";

  /// ```dart
  /// "צפייה ושיתוף של יומן אנונימי לדיווח על תקלות"
  /// ```
  String get subtitle => """צפייה ושיתוף של יומן אנונימי לדיווח על תקלות""";

  /// ```dart
  /// "Pantry שומרת במכשיר הזה יומן קצר של הבקשות, הסנכרונים והשגיאות שלה. כתובות שרת, שמות משתמש, סיסמאות ואסימונים מוסתרים, והתוכן של הרשימות, הפריטים והפתקים לעולם לא נרשם. אפשר לשתף אותו כשמדווחים על בעיה."
  /// ```
  String get body =>
      """Pantry שומרת במכשיר הזה יומן קצר של הבקשות, הסנכרונים והשגיאות שלה. כתובות שרת, שמות משתמש, סיסמאות ואסימונים מוסתרים, והתוכן של הרשימות, הפריטים והפתקים לעולם לא נרשם. אפשר לשתף אותו כשמדווחים על בעיה.""";

  /// ```dart
  /// "המכשיר הזה"
  /// ```
  String get thisDevice => """המכשיר הזה""";

  /// ```dart
  /// "שעון"
  /// ```
  String get watch => """שעון""";

  /// ```dart
  /// "בעיות בלבד"
  /// ```
  String get problemsOnly => """בעיות בלבד""";

  /// ```dart
  /// "עדיין לא נרשם דבר"
  /// ```
  String get empty => """עדיין לא נרשם דבר""";

  /// ```dart
  /// "היומן הועתק"
  /// ```
  String get copied => """היומן הועתק""";

  /// ```dart
  /// "שיתוף"
  /// ```
  String get share => """שיתוף""";

  /// ```dart
  /// "לא ניתן היה לשתף את היומן"
  /// ```
  String get shareFailed => """לא ניתן היה לשתף את היומן""";

  /// ```dart
  /// "לנקות את היומן?"
  /// ```
  String get clearTitle => """לנקות את היומן?""";

  /// ```dart
  /// "פעולה זו מוחקת את כל מה שנרשם במכשיר הזה עד עכשיו."
  /// ```
  String get clearBody =>
      """פעולה זו מוחקת את כל מה שנרשם במכשיר הזה עד עכשיו.""";

  /// ```dart
  /// "פונה לשעון…"
  /// ```
  String get watchLoading => """פונה לשעון…""";

  /// ```dart
  /// "לא ניתן היה להתחבר לשעון. יש לפתוח את Pantry בשעון ולנסות שוב."
  /// ```
  String get watchUnavailable =>
      """לא ניתן היה להתחבר לשעון. יש לפתוח את Pantry בשעון ולנסות שוב.""";
}

class NotificationsMessagesHe extends NotificationsMessages {
  final MessagesHe _parent;
  const NotificationsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "התראות"
  /// ```
  String get title => """התראות""";

  /// ```dart
  /// "אין התראות חדשות."
  /// ```
  String get empty => """אין התראות חדשות.""";

  /// ```dart
  /// "טעינת ההתראות נכשלה."
  /// ```
  String get failedToLoad => """טעינת ההתראות נכשלה.""";

  /// ```dart
  /// "סגור הכל"
  /// ```
  String get dismissAll => """סגור הכל""";

  /// ```dart
  /// "הרגע"
  /// ```
  String get justNow => """הרגע""";

  /// ```dart
  /// "ההתראה נדחתה"
  /// ```
  String get dismissed => """ההתראה נדחתה""";

  /// ```dart
  /// "לפני ${count} ד׳"
  /// ```
  String minutesAgo(int count) => """לפני ${count} ד׳""";

  /// ```dart
  /// "לפני ${count} שע׳"
  /// ```
  String hoursAgo(int count) => """לפני ${count} שע׳""";

  /// ```dart
  /// "לפני ${count} י׳"
  /// ```
  String daysAgo(int count) => """לפני ${count} י׳""";
}

class CategoriesMessagesHe extends CategoriesMessages {
  final MessagesHe _parent;
  const CategoriesMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "ניהול קטגוריות"
  /// ```
  String get manageTitle => """ניהול קטגוריות""";

  /// ```dart
  /// "אין קטגוריות עדיין."
  /// ```
  String get noCategories => """אין קטגוריות עדיין.""";

  /// ```dart
  /// "עריכת קטגוריה"
  /// ```
  String get editTitle => """עריכת קטגוריה""";

  /// ```dart
  /// "קטגוריה חדשה"
  /// ```
  String get addTitle => """קטגוריה חדשה""";

  /// ```dart
  /// "שם"
  /// ```
  String get name => """שם""";

  /// ```dart
  /// "אייקון"
  /// ```
  String get icon => """אייקון""";

  /// ```dart
  /// "צבע"
  /// ```
  String get color => """צבע""";

  /// ```dart
  /// "שמירת הקטגוריה נכשלה."
  /// ```
  String get saveFailed => """שמירת הקטגוריה נכשלה.""";

  /// ```dart
  /// "מחיקת הקטגוריה נכשלה."
  /// ```
  String get deleteFailed => """מחיקת הקטגוריה נכשלה.""";

  /// ```dart
  /// "למחוק את הקטגוריה?"
  /// ```
  String get deleteConfirm => """למחוק את הקטגוריה?""";

  /// ```dart
  /// "פריטים בקטגוריה זו יהפכו ללא קטגוריה. לא ניתן לבטל פעולה זו."
  /// ```
  String get deleteConfirmBody =>
      """פריטים בקטגוריה זו יהפכו ללא קטגוריה. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get list => """רשימה""";

  /// ```dart
  /// "כל הרשימות (גלובלי)"
  /// ```
  String get globalList => """כל הרשימות (גלובלי)""";

  /// ```dart
  /// "כבר קיימת קטגוריה בשם הזה"
  /// ```
  String get nameTaken => """כבר קיימת קטגוריה בשם הזה""";
  SortCategoriesMessagesHe get sort => SortCategoriesMessagesHe(this);
  StoreOrderCategoriesMessagesHe get storeOrder =>
      StoreOrderCategoriesMessagesHe(this);
}

class SortCategoriesMessagesHe extends SortCategoriesMessages {
  final CategoriesMessagesHe _parent;
  const SortCategoriesMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שם א'–ת'"
  /// ```
  String get nameAZ => """שם א'–ת'""";

  /// ```dart
  /// "שם ת'–א'"
  /// ```
  String get nameZA => """שם ת'–א'""";

  /// ```dart
  /// "מותאם אישית"
  /// ```
  String get custom => """מותאם אישית""";
}

class StoreOrderCategoriesMessagesHe extends StoreOrderCategoriesMessages {
  final CategoriesMessagesHe _parent;
  const StoreOrderCategoriesMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "סדר המעברים"
  /// ```
  String get title => """סדר המעברים""";

  /// ```dart
  /// "סדרו את הקטגוריות לפי הסדר שבו אתם עוברים בחנות הזו. מצב קניות יעקוב אחרי הסדר הזה בזמן שאתם שם."
  /// ```
  String get hint =>
      """סדרו את הקטגוריות לפי הסדר שבו אתם עוברים בחנות הזו. מצב קניות יעקוב אחרי הסדר הזה בזמן שאתם שם.""";

  /// ```dart
  /// "חנות"
  /// ```
  String get store => """חנות""";

  /// ```dart
  /// "אין עדיין חנויות. הוסיפו חנות כדי לתת לה סדר משלה."
  /// ```
  String get noStores =>
      """אין עדיין חנויות. הוסיפו חנות כדי לתת לה סדר משלה.""";

  /// ```dart
  /// "גררו כדי לסדר מחדש"
  /// ```
  String get dragHandle => """גררו כדי לסדר מחדש""";

  /// ```dart
  /// "להשתמש בסדר המשותף"
  /// ```
  String get useSharedOrder => """להשתמש בסדר המשותף""";

  /// ```dart
  /// "טעינת הסדר של החנות הזו נכשלה."
  /// ```
  String get loadFailed => """טעינת הסדר של החנות הזו נכשלה.""";
}

class CustomFieldsMessagesHe extends CustomFieldsMessages {
  final MessagesHe _parent;
  const CustomFieldsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שדות מותאמים אישית"
  /// ```
  String get manageTitle => """שדות מותאמים אישית""";

  /// ```dart
  /// "אין עדיין שדות מותאמים אישית. הוסיפו אחד כדי לצרף מידע נוסף לפריטים."
  /// ```
  String get empty =>
      """אין עדיין שדות מותאמים אישית. הוסיפו אחד כדי לצרף מידע נוסף לפריטים.""";

  /// ```dart
  /// "הוספת שדה"
  /// ```
  String get addField => """הוספת שדה""";

  /// ```dart
  /// "שדה חדש"
  /// ```
  String get addTitle => """שדה חדש""";

  /// ```dart
  /// "עריכת שדה"
  /// ```
  String get editTitle => """עריכת שדה""";

  /// ```dart
  /// "כל הרשימות"
  /// ```
  String get allLists => """כל הרשימות""";

  /// ```dart
  /// "מחיקת שדה"
  /// ```
  String get deleteTitle => """מחיקת שדה""";

  /// ```dart
  /// "למחוק את השדה? ערכים שכבר הוגדרו על פריטים נשמרים אך מוסתרים."
  /// ```
  String get deleteConfirm =>
      """למחוק את השדה? ערכים שכבר הוגדרו על פריטים נשמרים אך מוסתרים.""";

  /// ```dart
  /// "הסרת האפשרות נכשלה."
  /// ```
  String get optionDeleteFailed => """הסרת האפשרות נכשלה.""";
  TypesCustomFieldsMessagesHe get types => TypesCustomFieldsMessagesHe(this);

  /// ```dart
  /// "שם"
  /// ```
  String get name => """שם""";

  /// ```dart
  /// "למשל תפוגה, מעבר"
  /// ```
  String get namePlaceholder => """למשל תפוגה, מעבר""";

  /// ```dart
  /// "סוג"
  /// ```
  String get type => """סוג""";

  /// ```dart
  /// "לא ניתן לשנות את הסוג לאחר יצירת השדה."
  /// ```
  String get typeLocked => """לא ניתן לשנות את הסוג לאחר יצירת השדה.""";

  /// ```dart
  /// "היקף"
  /// ```
  String get scope => """היקף""";

  /// ```dart
  /// "טקסט רמז"
  /// ```
  String get hint => """טקסט רמז""";

  /// ```dart
  /// "מוצג כטקסט מציין מקום של הערך"
  /// ```
  String get hintPlaceholder => """מוצג כטקסט מציין מקום של הערך""";

  /// ```dart
  /// "אזור טקסט מרובה שורות"
  /// ```
  String get multiline => """אזור טקסט מרובה שורות""";

  /// ```dart
  /// "אפשרויות"
  /// ```
  String get options => """אפשרויות""";

  /// ```dart
  /// "תווית האפשרות"
  /// ```
  String get optionPlaceholder => """תווית האפשרות""";

  /// ```dart
  /// "הוספת אפשרות"
  /// ```
  String get addOption => """הוספת אפשרות""";

  /// ```dart
  /// "הסרת אפשרות"
  /// ```
  String get removeOption => """הסרת אפשרות""";

  /// ```dart
  /// "הזנת תאריך"
  /// ```
  String get entryMode => """הזנת תאריך""";

  /// ```dart
  /// "מוחלט"
  /// ```
  String get dateAbsolute => """מוחלט""";

  /// ```dart
  /// "יחסי"
  /// ```
  String get dateRelative => """יחסי""";

  /// ```dart
  /// "היסט ברירת מחדל (ימים)"
  /// ```
  String get defaultOffset => """היסט ברירת מחדל (ימים)""";

  /// ```dart
  /// "למשל 7"
  /// ```
  String get defaultOffsetPlaceholder => """למשל 7""";

  /// ```dart
  /// "תזכורת כברירת מחדל"
  /// ```
  String get notifyDefault => """תזכורת כברירת מחדל""";

  /// ```dart
  /// "להזכיר"
  /// ```
  String get leadTime => """להזכיר""";

  /// ```dart
  /// "באותו יום"
  /// ```
  String get leadOnDay => """באותו יום""";

  /// ```dart
  /// "יום לפני"
  /// ```
  String get leadDay1 => """יום לפני""";

  /// ```dart
  /// "יומיים לפני"
  /// ```
  String get leadDay2 => """יומיים לפני""";

  /// ```dart
  /// "3 ימים לפני"
  /// ```
  String get leadDay3 => """3 ימים לפני""";

  /// ```dart
  /// "שבוע לפני"
  /// ```
  String get leadWeek1 => """שבוע לפני""";

  /// ```dart
  /// "עקיפת תזכורת"
  /// ```
  String get overridePolicy => """עקיפת תזכורת""";

  /// ```dart
  /// "אותה תזכורת לכל פריט"
  /// ```
  String get overrideFieldOnly => """אותה תזכורת לכל פריט""";

  /// ```dart
  /// "כל פריט מגדיר תזכורת משלו"
  /// ```
  String get overrideItem => """כל פריט מגדיר תזכורת משלו""";

  /// ```dart
  /// "להפסיק להזכיר כשהפריט הושלם"
  /// ```
  String get stopWhenDone => """להפסיק להזכיר כשהפריט הושלם""";

  /// ```dart
  /// "ערך ברירת מחדל"
  /// ```
  String get defaultValue => """ערך ברירת מחדל""";

  /// ```dart
  /// "מופעל כברירת מחדל"
  /// ```
  String get defaultChecked => """מופעל כברירת מחדל""";

  /// ```dart
  /// "ללא ברירת מחדל"
  /// ```
  String get noDefault => """ללא ברירת מחדל""";

  /// ```dart
  /// "אין ערך"
  /// ```
  String get noValue => """אין ערך""";

  /// ```dart
  /// "ימים מהיום"
  /// ```
  String get daysFromToday => """ימים מהיום""";

  /// ```dart
  /// "יעד ${date}"
  /// ```
  String due(String date) => """יעד ${date}""";

  /// ```dart
  /// "עיגון מחדש של התאריך"
  /// ```
  String get reanchor => """עיגון מחדש של התאריך""";

  /// ```dart
  /// "להזכיר לי"
  /// ```
  String get remindMe => """להזכיר לי""";

  /// ```dart
  /// "תזכורת מותאמת לפריט זה"
  /// ```
  String get customReminder => """תזכורת מותאמת לפריט זה""";

  /// ```dart
  /// "להשתמש בברירת המחדל של השדה"
  /// ```
  String get useFieldDefault => """להשתמש בברירת המחדל של השדה""";

  /// ```dart
  /// "סיום"
  /// ```
  String get done => """סיום""";

  /// ```dart
  /// "האפשרות בשימוש"
  /// ```
  String get remapTitle => """האפשרות בשימוש""";

  /// ```dart
  /// "לנקות אותה מהפריטים האלה"
  /// ```
  String get remapClear => """לנקות אותה מהפריטים האלה""";

  /// ```dart
  /// "להעביר אל ${label}"
  /// ```
  String remapMoveTo(String label) => """להעביר אל ${label}""";

  /// ```dart
  /// "${_plural(count, one: '${label} בשימוש על ידי פריט אחד. מה לעשות איתו?', many: '${label} בשימוש על ידי ${count} פריטים. מה לעשות איתם?')}"
  /// ```
  String remapPrompt(int count, String label) =>
      """${_plural(count, one: '${label} בשימוש על ידי פריט אחד. מה לעשות איתו?', many: '${label} בשימוש על ידי ${count} פריטים. מה לעשות איתם?')}""";
}

class TypesCustomFieldsMessagesHe extends TypesCustomFieldsMessages {
  final CustomFieldsMessagesHe _parent;
  const TypesCustomFieldsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "טקסט"
  /// ```
  String get text => """טקסט""";

  /// ```dart
  /// "מספר"
  /// ```
  String get number => """מספר""";

  /// ```dart
  /// "תיבת סימון"
  /// ```
  String get checkbox => """תיבת סימון""";

  /// ```dart
  /// "תאריך"
  /// ```
  String get date => """תאריך""";

  /// ```dart
  /// "בחירה"
  /// ```
  String get select => """בחירה""";
}

class StoresMessagesHe extends StoresMessages {
  final MessagesHe _parent;
  const StoresMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "ניהול חנויות"
  /// ```
  String get manageTitle => """ניהול חנויות""";

  /// ```dart
  /// "אין חנויות עדיין."
  /// ```
  String get noStores => """אין חנויות עדיין.""";

  /// ```dart
  /// "${_plural(count, one: 'חנות אחת', many: '$count חנויות')}"
  /// ```
  String count(int count) =>
      """${_plural(count, one: 'חנות אחת', many: '$count חנויות')}""";

  /// ```dart
  /// "חנויות"
  /// ```
  String get itemStoresTitle => """חנויות""";

  /// ```dart
  /// "עריכת חנות"
  /// ```
  String get editTitle => """עריכת חנות""";

  /// ```dart
  /// "חנות חדשה"
  /// ```
  String get addTitle => """חנות חדשה""";

  /// ```dart
  /// "שם"
  /// ```
  String get name => """שם""";

  /// ```dart
  /// "סמל"
  /// ```
  String get icon => """סמל""";

  /// ```dart
  /// "צבע"
  /// ```
  String get color => """צבע""";

  /// ```dart
  /// "שמירת החנות נכשלה."
  /// ```
  String get saveFailed => """שמירת החנות נכשלה.""";

  /// ```dart
  /// "מחיקת החנות נכשלה."
  /// ```
  String get deleteFailed => """מחיקת החנות נכשלה.""";

  /// ```dart
  /// "למחוק את החנות הזו?"
  /// ```
  String get deleteConfirm => """למחוק את החנות הזו?""";

  /// ```dart
  /// "החנות תוסר מכל הפריטים. לא ניתן לבטל פעולה זו."
  /// ```
  String get deleteConfirmBody =>
      """החנות תוסר מכל הפריטים. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "מותג/רשת"
  /// ```
  String get brand => """מותג/רשת""";

  /// ```dart
  /// "לדוגמה: שופרסל, IKEA"
  /// ```
  String get brandHint => """לדוגמה: שופרסל, IKEA""";

  /// ```dart
  /// "מיקום"
  /// ```
  String get location => """מיקום""";

  /// ```dart
  /// "לדוגמה: רחוב הרצל 12"
  /// ```
  String get locationHint => """לדוגמה: רחוב הרצל 12""";

  /// ```dart
  /// "שעות פתיחה"
  /// ```
  String get openingHours => """שעות פתיחה""";

  /// ```dart
  /// "סדר המעברים"
  /// ```
  String get aisleOrder => """סדר המעברים""";

  /// ```dart
  /// "הסדר שבו עוברים בין המעברים בחנות הזו"
  /// ```
  String get aisleOrderBody => """הסדר שבו עוברים בין המעברים בחנות הזו""";

  /// ```dart
  /// "הוספת שעות פתיחה"
  /// ```
  String get addOpeningHours => """הוספת שעות פתיחה""";

  /// ```dart
  /// "התחלה"
  /// ```
  String get openingHoursStart => """התחלה""";

  /// ```dart
  /// "סיום"
  /// ```
  String get openingHoursEnd => """סיום""";

  /// ```dart
  /// "הוספה"
  /// ```
  String get openingHoursAdd => """הוספה""";

  /// ```dart
  /// "איש קשר"
  /// ```
  String get contact => """איש קשר""";

  /// ```dart
  /// "לדוגמה: טלפון, אתר, רשתות חברתיות"
  /// ```
  String get contactHint => """לדוגמה: טלפון, אתר, רשתות חברתיות""";

  /// ```dart
  /// "אחראי"
  /// ```
  String get responsible => """אחראי""";

  /// ```dart
  /// "לדוגמה: מנהל החנות"
  /// ```
  String get responsibleHint => """לדוגמה: מנהל החנות""";

  /// ```dart
  /// "הערות"
  /// ```
  String get notes => """הערות""";

  /// ```dart
  /// "כל דבר נוסף שכדאי לזכור"
  /// ```
  String get notesHint => """כל דבר נוסף שכדאי לזכור""";

  /// ```dart
  /// "עדיין לא נוספו פרטים."
  /// ```
  String get noDetails => """עדיין לא נוספו פרטים.""";

  /// ```dart
  /// "עריכה"
  /// ```
  String get editAction => """עריכה""";
  SortStoresMessagesHe get sort => SortStoresMessagesHe(this);
}

class SortStoresMessagesHe extends SortStoresMessages {
  final StoresMessagesHe _parent;
  const SortStoresMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שם א׳–ת׳"
  /// ```
  String get nameAZ => """שם א׳–ת׳""";

  /// ```dart
  /// "שם ת׳–א׳"
  /// ```
  String get nameZA => """שם ת׳–א׳""";

  /// ```dart
  /// "מותאם אישית"
  /// ```
  String get custom => """מותאם אישית""";
}

class LabelsMessagesHe extends LabelsMessages {
  final MessagesHe _parent;
  const LabelsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "ניהול תוויות"
  /// ```
  String get manageTitle => """ניהול תוויות""";

  /// ```dart
  /// "אין תוויות עדיין."
  /// ```
  String get noLabels => """אין תוויות עדיין.""";

  /// ```dart
  /// "עריכת תווית"
  /// ```
  String get editTitle => """עריכת תווית""";

  /// ```dart
  /// "תווית חדשה"
  /// ```
  String get addTitle => """תווית חדשה""";

  /// ```dart
  /// "שם"
  /// ```
  String get name => """שם""";

  /// ```dart
  /// "אייקון"
  /// ```
  String get icon => """אייקון""";

  /// ```dart
  /// "צבע"
  /// ```
  String get color => """צבע""";

  /// ```dart
  /// "שמירת התווית נכשלה."
  /// ```
  String get saveFailed => """שמירת התווית נכשלה.""";

  /// ```dart
  /// "מחיקת התווית נכשלה."
  /// ```
  String get deleteFailed => """מחיקת התווית נכשלה.""";

  /// ```dart
  /// "למחוק את התווית הזו?"
  /// ```
  String get deleteConfirm => """למחוק את התווית הזו?""";

  /// ```dart
  /// "התווית תוסר מכל הפריטים. לא ניתן לבטל פעולה זו."
  /// ```
  String get deleteConfirmBody =>
      """התווית תוסר מכל הפריטים. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get list => """רשימה""";

  /// ```dart
  /// "כל הרשימות (גלובלי)"
  /// ```
  String get globalList => """כל הרשימות (גלובלי)""";
  SortLabelsMessagesHe get sort => SortLabelsMessagesHe(this);
}

class SortLabelsMessagesHe extends SortLabelsMessages {
  final LabelsMessagesHe _parent;
  const SortLabelsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שם א'–ת'"
  /// ```
  String get nameAZ => """שם א'–ת'""";

  /// ```dart
  /// "שם ת'–א'"
  /// ```
  String get nameZA => """שם ת'–א'""";

  /// ```dart
  /// "מותאם אישית"
  /// ```
  String get custom => """מותאם אישית""";
}

class ChecklistsMessagesHe extends ChecklistsMessages {
  final MessagesHe _parent;
  const ChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "קטגוריות"
  /// ```
  String get categories => """קטגוריות""";

  /// ```dart
  /// "אין רשימות עדיין."
  /// ```
  String get noChecklists => """אין רשימות עדיין.""";

  /// ```dart
  /// "אין פריטים ברשימה."
  /// ```
  String get noItems => """אין פריטים ברשימה.""";

  /// ```dart
  /// "אין פריטים תואמים לחיפוש."
  /// ```
  String get noSearchResults => """אין פריטים תואמים לחיפוש.""";

  /// ```dart
  /// "הקלד לסינון..."
  /// ```
  String get searchHint => """הקלד לסינון...""";
  SearchChecklistsMessagesHe get search => SearchChecklistsMessagesHe(this);
  BarcodeChecklistsMessagesHe get barcode => BarcodeChecklistsMessagesHe(this);

  /// ```dart
  /// "הכל"
  /// ```
  String get allCategories => """הכל""";

  /// ```dart
  /// "הכל"
  /// ```
  String get allListsChip => """הכל""";

  /// ```dart
  /// "סינון לפי רשימה"
  /// ```
  String get filterByList => """סינון לפי רשימה""";

  /// ```dart
  /// "סינון לפי קטגוריה"
  /// ```
  String get filterByCategory => """סינון לפי קטגוריה""";
  FiltersChecklistsMessagesHe get filters => FiltersChecklistsMessagesHe(this);

  /// ```dart
  /// "טעינת הרשימות נכשלה."
  /// ```
  String get failedToLoad => """טעינת הרשימות נכשלה.""";

  /// ```dart
  /// "טעינת הפריטים נכשלה."
  /// ```
  String get failedToLoadItems => """טעינת הפריטים נכשלה.""";

  /// ```dart
  /// "הושלמו ($count)"
  /// ```
  String completedCount(int count) => """הושלמו ($count)""";

  /// ```dart
  /// "ערוך פריט"
  /// ```
  String get editItem => """ערוך פריט""";

  /// ```dart
  /// "הסר פריט"
  /// ```
  String get removeItem => """הסר פריט""";

  /// ```dart
  /// "העבר לרשימה"
  /// ```
  String get moveItem => """העבר לרשימה""";

  /// ```dart
  /// "העברת הפריט נכשלה."
  /// ```
  String get moveFailed => """העברת הפריט נכשלה.""";

  /// ```dart
  /// "העתק לרשימה"
  /// ```
  String get copyItem => """העתק לרשימה""";

  /// ```dart
  /// "העתקת הפריט נכשלה."
  /// ```
  String get copyFailed => """העתקת הפריט נכשלה.""";

  /// ```dart
  /// "הפריט הועתק"
  /// ```
  String get itemCopied => """הפריט הועתק""";

  /// ```dart
  /// "הפריט סומן כהושלם"
  /// ```
  String get itemMarkedDone => """הפריט סומן כהושלם""";

  /// ```dart
  /// "הפריט הוסר"
  /// ```
  String get itemRemoved => """הפריט הוסר""";

  /// ```dart
  /// "בטל"
  /// ```
  String get undo => """בטל""";

  /// ```dart
  /// "בחירה"
  /// ```
  String get selectItems => """בחירה""";
  TasksSyncChecklistsMessagesHe get tasksSync =>
      TasksSyncChecklistsMessagesHe(this);
  MenuChecklistsMessagesHe get menu => MenuChecklistsMessagesHe(this);
  BatchChecklistsMessagesHe get batch => BatchChecklistsMessagesHe(this);

  /// ```dart
  /// "הצג אשפה"
  /// ```
  String get viewTrash => """הצג אשפה""";

  /// ```dart
  /// "צא מהאשפה"
  /// ```
  String get exitTrash => """צא מהאשפה""";

  /// ```dart
  /// "הצג מי הוסיף כל פריט"
  /// ```
  String get showAddedBy => """הצג מי הוסיף כל פריט""";

  /// ```dart
  /// "הצג כרטיס התקדמות ברשימה הזו"
  /// ```
  String get showProgressHero => """הצג כרטיס התקדמות ברשימה הזו""";

  /// ```dart
  /// "הוסף על ידי $name"
  /// ```
  String addedBy(String name) => """הוסף על ידי $name""";

  /// ```dart
  /// "אשפה"
  /// ```
  String get trashTitle => """אשפה""";

  /// ```dart
  /// "האשפה ריקה."
  /// ```
  String get noTrashedItems => """האשפה ריקה.""";

  /// ```dart
  /// "רוקן אשפה"
  /// ```
  String get emptyTrash => """רוקן אשפה""";

  /// ```dart
  /// "לרוקן את האשפה?"
  /// ```
  String get emptyTrashConfirm => """לרוקן את האשפה?""";

  /// ```dart
  /// "כל הפריטים באשפה יימחקו לצמיתות. לא ניתן לבטל פעולה זו."
  /// ```
  String get emptyTrashConfirmBody =>
      """כל הפריטים באשפה יימחקו לצמיתות. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "ריקון האשפה נכשל."
  /// ```
  String get emptyTrashFailed => """ריקון האשפה נכשל.""";

  /// ```dart
  /// "שחזר"
  /// ```
  String get restoreItem => """שחזר""";

  /// ```dart
  /// "מחק"
  /// ```
  String get permanentlyDeleteItem => """מחק""";

  /// ```dart
  /// "למחוק את הפריט לצמיתות?"
  /// ```
  String get permanentlyDeleteConfirm => """למחוק את הפריט לצמיתות?""";

  /// ```dart
  /// "לא ניתן לבטל פעולה זו."
  /// ```
  String get permanentlyDeleteConfirmBody => """לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "שחזור הפריט נכשל."
  /// ```
  String get restoreFailed => """שחזור הפריט נכשל.""";

  /// ```dart
  /// "מחיקת הפריט נכשלה."
  /// ```
  String get permanentlyDeleteFailed => """מחיקת הפריט נכשלה.""";

  /// ```dart
  /// "הפריט שוחזר"
  /// ```
  String get itemRestored => """הפריט שוחזר""";

  /// ```dart
  /// "הצג ארכיון"
  /// ```
  String get viewArchive => """הצג ארכיון""";

  /// ```dart
  /// "צא מהארכיון"
  /// ```
  String get exitArchive => """צא מהארכיון""";

  /// ```dart
  /// "ארכיון"
  /// ```
  String get archiveTitle => """ארכיון""";

  /// ```dart
  /// "ללא קטגוריה"
  /// ```
  String get noCategory => """ללא קטגוריה""";

  /// ```dart
  /// "ללא חנות"
  /// ```
  String get noStore => """ללא חנות""";

  /// ```dart
  /// "הארכיון ריק."
  /// ```
  String get noArchivedItems => """הארכיון ריק.""";

  /// ```dart
  /// "העבר לארכיון"
  /// ```
  String get archiveItem => """העבר לארכיון""";

  /// ```dart
  /// "הוצא מהארכיון"
  /// ```
  String get unarchiveItem => """הוצא מהארכיון""";

  /// ```dart
  /// "העברת הפריט לארכיון נכשלה."
  /// ```
  String get archiveFailed => """העברת הפריט לארכיון נכשלה.""";

  /// ```dart
  /// "הוצאת הפריט מהארכיון נכשלה."
  /// ```
  String get unarchiveFailed => """הוצאת הפריט מהארכיון נכשלה.""";

  /// ```dart
  /// "הפריט הועבר לארכיון"
  /// ```
  String get itemArchived => """הפריט הועבר לארכיון""";

  /// ```dart
  /// "הפריט הוצא מהארכיון"
  /// ```
  String get itemUnarchived => """הפריט הוצא מהארכיון""";

  /// ```dart
  /// "טעינת הארכיון נכשלה."
  /// ```
  String get failedToLoadArchive => """טעינת הארכיון נכשלה.""";

  /// ```dart
  /// "רשימות שנמחקו"
  /// ```
  String get viewListsTrash => """רשימות שנמחקו""";

  /// ```dart
  /// "רשימות שנמחקו"
  /// ```
  String get listsTrashTitle => """רשימות שנמחקו""";

  /// ```dart
  /// "טעינת סל המיחזור נכשלה."
  /// ```
  String get failedToLoadTrash => """טעינת סל המיחזור נכשלה.""";

  /// ```dart
  /// "אין רשימות שנמחקו."
  /// ```
  String get listTrashEmpty => """אין רשימות שנמחקו.""";

  /// ```dart
  /// "העתק קישור"
  /// ```
  String get copyLink => """העתק קישור""";

  /// ```dart
  /// "הוסף למסך הבית"
  /// ```
  String get addToHomeScreen => """הוסף למסך הבית""";

  /// ```dart
  /// "לא ניתן היה להוסיף את הקיצור."
  /// ```
  String get addToHomeScreenFailed => """לא ניתן היה להוסיף את הקיצור.""";

  /// ```dart
  /// "הסר רשימה"
  /// ```
  String get removeList => """הסר רשימה""";

  /// ```dart
  /// "ערוך רשימה"
  /// ```
  String get editList => """ערוך רשימה""";

  /// ```dart
  /// "ערוך רשימה"
  /// ```
  String get editListTitle => """ערוך רשימה""";

  /// ```dart
  /// "שמור שינויים"
  /// ```
  String get saveListButton => """שמור שינויים""";

  /// ```dart
  /// "עדכון הרשימה נכשל."
  /// ```
  String get updateListFailed => """עדכון הרשימה נכשל.""";

  /// ```dart
  /// "להסיר את הרשימה?"
  /// ```
  String get removeListConfirm => """להסיר את הרשימה?""";

  /// ```dart
  /// "להסיר את הרשימה "$name"? ניתן לשחזר אותה מסל המיחזור."
  /// ```
  String removeListConfirmBody(String name) =>
      """להסיר את הרשימה "$name"? ניתן לשחזר אותה מסל המיחזור.""";

  /// ```dart
  /// "הסרת הרשימה נכשלה."
  /// ```
  String get removeListFailed => """הסרת הרשימה נכשלה.""";

  /// ```dart
  /// "שחזר רשימה"
  /// ```
  String get restoreList => """שחזר רשימה""";

  /// ```dart
  /// "מחק לצמיתות"
  /// ```
  String get permanentlyDeleteList => """מחק לצמיתות""";

  /// ```dart
  /// "למחוק לצמיתות ${_plural(count, one: 'רשימה אחת', many: '$count רשימות')}?"
  /// ```
  String permanentlyDeleteListsConfirm(int count) =>
      """למחוק לצמיתות ${_plural(count, one: 'רשימה אחת', many: '$count רשימות')}?""";

  /// ```dart
  /// "הרשימה הוסרה"
  /// ```
  String get listRemoved => """הרשימה הוסרה""";

  /// ```dart
  /// "רשימות בארכיון"
  /// ```
  String get archivedLists => """רשימות בארכיון""";

  /// ```dart
  /// "רשימות בארכיון"
  /// ```
  String get archivedListsTitle => """רשימות בארכיון""";

  /// ```dart
  /// "רשימות בארכיון יופיעו כאן."
  /// ```
  String get archivedListsEmpty => """רשימות בארכיון יופיעו כאן.""";

  /// ```dart
  /// "טעינת הרשימות בארכיון נכשלה."
  /// ```
  String get failedToLoadArchivedLists => """טעינת הרשימות בארכיון נכשלה.""";

  /// ```dart
  /// "העבר לארכיון"
  /// ```
  String get archiveList => """העבר לארכיון""";

  /// ```dart
  /// "הוצא מהארכיון"
  /// ```
  String get unarchiveList => """הוצא מהארכיון""";

  /// ```dart
  /// "הרשימה הועברה לארכיון"
  /// ```
  String get listArchived => """הרשימה הועברה לארכיון""";

  /// ```dart
  /// "העברת הרשימה לארכיון נכשלה."
  /// ```
  String get archiveListFailed => """העברת הרשימה לארכיון נכשלה.""";

  /// ```dart
  /// "הוצאת הרשימה מהארכיון נכשלה."
  /// ```
  String get unarchiveListFailed => """הוצאת הרשימה מהארכיון נכשלה.""";

  /// ```dart
  /// "שכפל"
  /// ```
  String get duplicateList => """שכפל""";

  /// ```dart
  /// "שכפל רשימה"
  /// ```
  String get duplicateListTitle => """שכפל רשימה""";

  /// ```dart
  /// "עותק של $name"
  /// ```
  String duplicateListName(String name) => """עותק של $name""";

  /// ```dart
  /// "סמן את כל הפריטים כלא בוצעו"
  /// ```
  String get duplicateListResetDone => """סמן את כל הפריטים כלא בוצעו""";

  /// ```dart
  /// "שכפול הרשימה נכשל."
  /// ```
  String get duplicateListFailed => """שכפול הרשימה נכשל.""";

  /// ```dart
  /// "רשימה חדשה"
  /// ```
  String get createList => """רשימה חדשה""";

  /// ```dart
  /// "שם הרשימה"
  /// ```
  String get listName => """שם הרשימה""";

  /// ```dart
  /// "תיאור (אופציונלי)"
  /// ```
  String get listDescription => """תיאור (אופציונלי)""";

  /// ```dart
  /// "אייקון"
  /// ```
  String get listIcon => """אייקון""";

  /// ```dart
  /// "יצירת הרשימה נכשלה."
  /// ```
  String get createListFailed => """יצירת הרשימה נכשלה.""";
  ViewItemChecklistsMessagesHe get viewItem =>
      ViewItemChecklistsMessagesHe(this);
  ItemFormChecklistsMessagesHe get itemForm =>
      ItemFormChecklistsMessagesHe(this);
  SortChecklistsMessagesHe get sort => SortChecklistsMessagesHe(this);

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד נותר', many: '$count פריטים נותרו')}"
  /// ```
  String itemsLeft(int count) =>
      """${_plural(count, one: 'פריט אחד נותר', many: '$count פריטים נותרו')}""";

  /// ```dart
  /// "הכל בוצע 🎉"
  /// ```
  String get allDone => """הכל בוצע 🎉""";

  /// ```dart
  /// "$done מתוך $total בוצעו"
  /// ```
  String listProgress(int done, int total) => """$done מתוך $total בוצעו""";

  /// ```dart
  /// "הושלמה · $when"
  /// ```
  String completedAt(String when) => """הושלמה · $when""";

  /// ```dart
  /// "הסתר כרטיס התקדמות"
  /// ```
  String get hideProgressHero => """הסתר כרטיס התקדמות""";

  /// ```dart
  /// "מיון"
  /// ```
  String get sortTooltip => """מיון""";

  /// ```dart
  /// "בוצעו · $count"
  /// ```
  String doneCount(int count) => """בוצעו · $count""";

  /// ```dart
  /// "סה״כ משוער:"
  /// ```
  String get estimatedTotal => """סה״כ משוער:""";

  /// ```dart
  /// "בטל סימון להכול"
  /// ```
  String get uncheckAll => """בטל סימון להכול""";

  /// ```dart
  /// "לבטל את הסימון של כל הפריטים?"
  /// ```
  String get uncheckAllConfirm => """לבטל את הסימון של כל הפריטים?""";

  /// ```dart
  /// "כל פריט מסומן ברשימה זו יוחזר לרשימה הפעילה."
  /// ```
  String get uncheckAllConfirmBody =>
      """כל פריט מסומן ברשימה זו יוחזר לרשימה הפעילה.""";

  /// ```dart
  /// "${_plural(count, one: 'בוטל הסימון של פריט אחד', many: 'בוטל הסימון של $count פריטים')}"
  /// ```
  String uncheckedCount(int count) =>
      """${_plural(count, one: 'בוטל הסימון של פריט אחד', many: 'בוטל הסימון של $count פריטים')}""";

  /// ```dart
  /// "להסיר הכול"
  /// ```
  String get removeAll => """להסיר הכול""";

  /// ```dart
  /// "להסיר את כל הפריטים המסומנים?"
  /// ```
  String get removeAllConfirm => """להסיר את כל הפריטים המסומנים?""";

  /// ```dart
  /// "כל פריט מסומן ברשימה זו יועבר לאשפה. אפשר לשחזר אותם לאחר מכן."
  /// ```
  String get removeAllConfirmBody =>
      """כל פריט מסומן ברשימה זו יועבר לאשפה. אפשר לשחזר אותם לאחר מכן.""";

  /// ```dart
  /// "${_plural(count, one: 'הוסר פריט אחד', many: 'הוסרו $count פריטים')}"
  /// ```
  String removedCount(int count) =>
      """${_plural(count, one: 'הוסר פריט אחד', many: 'הוסרו $count פריטים')}""";

  /// ```dart
  /// "העבר הכול לארכיון"
  /// ```
  String get archiveAll => """העבר הכול לארכיון""";

  /// ```dart
  /// "להעביר את כל הפריטים המסומנים לארכיון?"
  /// ```
  String get archiveAllConfirm => """להעביר את כל הפריטים המסומנים לארכיון?""";

  /// ```dart
  /// "כל פריט מסומן ברשימה זו יועבר לארכיון. אפשר להוציא אותם מהארכיון לאחר מכן."
  /// ```
  String get archiveAllConfirmBody =>
      """כל פריט מסומן ברשימה זו יועבר לארכיון. אפשר להוציא אותם מהארכיון לאחר מכן.""";
  ResetOrderChecklistsMessagesHe get resetOrder =>
      ResetOrderChecklistsMessagesHe(this);

  /// ```dart
  /// "הוסף אל $name…"
  /// ```
  String addToList(String name) => """הוסף אל $name…""";

  /// ```dart
  /// "הוסף את הפריט הראשון…"
  /// ```
  String get addFirstItem => """הוסף את הפריט הראשון…""";

  /// ```dart
  /// "אין פריטים ברשימה"
  /// ```
  String get noItemsTitle => """אין פריטים ברשימה""";

  /// ```dart
  /// "הוסף את הפריט הראשון בעזרת השורה למטה — קבע קטגוריה, כמות או לוח זמנים בעזרת הצ׳יפים."
  /// ```
  String get noItemsBody =>
      """הוסף את הפריט הראשון בעזרת השורה למטה — קבע קטגוריה, כמות או לוח זמנים בעזרת הצ׳יפים.""";

  /// ```dart
  /// "אין רשימות עדיין"
  /// ```
  String get noListsTitle => """אין רשימות עדיין""";

  /// ```dart
  /// "צור את הרשימה הראשונה שלך כדי להתחיל לעקוב אחר מצרכים, סידורים, משימות או כל דבר שמשק הבית צריך לזכור."
  /// ```
  String get noListsBody =>
      """צור את הרשימה הראשונה שלך כדי להתחיל לעקוב אחר מצרכים, סידורים, משימות או כל דבר שמשק הבית צריך לזכור.""";

  /// ```dart
  /// "צור את הרשימה הראשונה"
  /// ```
  String get createFirstList => """צור את הרשימה הראשונה""";

  /// ```dart
  /// "הרשימות שלך"
  /// ```
  String get yourChecklists => """הרשימות שלך""";

  /// ```dart
  /// "${_plural(count, one: 'רשימה אחת', many: '$count רשימות')}"
  /// ```
  String listsCount(int count) =>
      """${_plural(count, one: 'רשימה אחת', many: '$count רשימות')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד', many: '$count פריטים')}"
  /// ```
  String itemsSummary(int count) =>
      """${_plural(count, one: 'פריט אחד', many: '$count פריטים')}""";

  /// ```dart
  /// "הכל בוצע · 0 נותרו"
  /// ```
  String get allDoneSummary => """הכל בוצע · 0 נותרו""";

  /// ```dart
  /// "הכל בוצע · $when"
  /// ```
  String allDoneSummaryAt(String when) => """הכל בוצע · $when""";

  /// ```dart
  /// "רשימה חדשה"
  /// ```
  String get newChecklist => """רשימה חדשה""";

  /// ```dart
  /// "צור רשימה"
  /// ```
  String get createListButton => """צור רשימה""";

  /// ```dart
  /// "צפה"
  /// ```
  String get view => """צפה""";

  /// ```dart
  /// "צפייה"
  /// ```
  String get swipeView => """צפייה""";

  /// ```dart
  /// "עריכה"
  /// ```
  String get swipeEdit => """עריכה""";

  /// ```dart
  /// "העברה"
  /// ```
  String get swipeMove => """העברה""";

  /// ```dart
  /// "העתקה"
  /// ```
  String get swipeCopy => """העתקה""";

  /// ```dart
  /// "הסר"
  /// ```
  String get swipeDelete => """הסר""";

  /// ```dart
  /// "העבר לארכיון"
  /// ```
  String get swipeArchive => """העבר לארכיון""";

  /// ```dart
  /// "סימון"
  /// ```
  String get swipeCheck => """סימון""";

  /// ```dart
  /// "ביטול סימון"
  /// ```
  String get swipeUncheck => """ביטול סימון""";

  /// ```dart
  /// "כרטיס ההתקדמות הוסתר"
  /// ```
  String get progressHeroHidden => """כרטיס ההתקדמות הוסתר""";

  /// ```dart
  /// "פעולות נוספות"
  /// ```
  String get moreActions => """פעולות נוספות""";

  /// ```dart
  /// "צבע"
  /// ```
  String get listColor => """צבע""";
  ListRecurrenceChecklistsMessagesHe get listRecurrence =>
      ListRecurrenceChecklistsMessagesHe(this);

  /// ```dart
  /// "הגדרות הרשימה"
  /// ```
  String get listSettingsTitle => """הגדרות הרשימה""";

  /// ```dart
  /// "ההגדרות של הרשימה הזו והערכים שאיתם פריטים חדשים מתחילים"
  /// ```
  String get listSettingsBody =>
      """ההגדרות של הרשימה הזו והערכים שאיתם פריטים חדשים מתחילים""";
  PrivacyChecklistsMessagesHe get privacy => PrivacyChecklistsMessagesHe(this);
  ItemDefaultsChecklistsMessagesHe get itemDefaults =>
      ItemDefaultsChecklistsMessagesHe(this);
  ItemTypesChecklistsMessagesHe get itemTypes =>
      ItemTypesChecklistsMessagesHe(this);
  ComposeChecklistsMessagesHe get compose => ComposeChecklistsMessagesHe(this);
  PriceChecklistsMessagesHe get price => PriceChecklistsMessagesHe(this);
  ReuseChecklistsMessagesHe get reuse => ReuseChecklistsMessagesHe(this);

  /// ```dart
  /// "כל הרשימות"
  /// ```
  String get allLists => """כל הרשימות""";

  /// ```dart
  /// "פריטים מכל הרשימות"
  /// ```
  String get allListsSubtitle => """פריטים מכל הרשימות""";

  /// ```dart
  /// "הוסף פריט…"
  /// ```
  String get addToAnyList => """הוסף פריט…""";

  /// ```dart
  /// "להוסיף לאיזו רשימה?"
  /// ```
  String get pickListTitle => """להוסיף לאיזו רשימה?""";
  MarkdownChecklistsMessagesHe get markdown =>
      MarkdownChecklistsMessagesHe(this);
}

class SearchChecklistsMessagesHe extends SearchChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const SearchChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "נקה חיפוש"
  /// ```
  String get clear => """נקה חיפוש""";

  /// ```dart
  /// "אפשרויות חיפוש"
  /// ```
  String get options => """אפשרויות חיפוש""";

  /// ```dart
  /// "כלול פריטים מהארכיון"
  /// ```
  String get includeArchived => """כלול פריטים מהארכיון""";

  /// ```dart
  /// "חפש בכל הרשימות"
  /// ```
  String get allLists => """חפש בכל הרשימות""";

  /// ```dart
  /// "חפש בכל רשימות המלאי"
  /// ```
  String get allInventories => """חפש בכל רשימות המלאי""";

  /// ```dart
  /// "בארכיון"
  /// ```
  String get archived => """בארכיון""";

  /// ```dart
  /// "אין התאמה עבור ${operator}"
  /// ```
  String noMatch(String operator) => """אין התאמה עבור ${operator}""";
  OperatorsSearchChecklistsMessagesHe get operators =>
      OperatorsSearchChecklistsMessagesHe(this);
}

class OperatorsSearchChecklistsMessagesHe
    extends OperatorsSearchChecklistsMessages {
  final SearchChecklistsMessagesHe _parent;
  const OperatorsSearchChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "קטגוריה"
  /// ```
  String get category => """קטגוריה""";

  /// ```dart
  /// "תווית"
  /// ```
  String get label => """תווית""";

  /// ```dart
  /// "חנות"
  /// ```
  String get store => """חנות""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get list => """רשימה""";

  /// ```dart
  /// "מצב"
  /// ```
  String get isKeyword => """מצב""";

  /// ```dart
  /// "בארכיון"
  /// ```
  String get archived => """בארכיון""";

  /// ```dart
  /// "כן"
  /// ```
  String get yes => """כן""";

  /// ```dart
  /// "לא"
  /// ```
  String get no => """לא""";
}

class BarcodeChecklistsMessagesHe extends BarcodeChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const BarcodeChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "סרוק ברקוד"
  /// ```
  String get scan => """סרוק ברקוד""";

  /// ```dart
  /// "סריקת ברקוד"
  /// ```
  String get scanTitle => """סריקת ברקוד""";

  /// ```dart
  /// "כוון את המצלמה אל ברקוד של מוצר"
  /// ```
  String get scanInstructions => """כוון את המצלמה אל ברקוד של מוצר""";

  /// ```dart
  /// "הפעלת פנס"
  /// ```
  String get torch => """הפעלת פנס""";

  /// ```dart
  /// "הזנה ידנית"
  /// ```
  String get enterManually => """הזנה ידנית""";

  /// ```dart
  /// "הזנת ברקוד"
  /// ```
  String get manualTitle => """הזנת ברקוד""";

  /// ```dart
  /// "מספר ברקוד"
  /// ```
  String get manualHint => """מספר ברקוד""";

  /// ```dart
  /// "זה לא נראה כמו ברקוד תקין"
  /// ```
  String get invalidBarcode => """זה לא נראה כמו ברקוד תקין""";

  /// ```dart
  /// "לא נמצא מידע על מוצר עבור ברקוד זה"
  /// ```
  String get notFound => """לא נמצא מידע על מוצר עבור ברקוד זה""";

  /// ```dart
  /// "המוצרים מסופקים על ידי ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} ו-${linkStart}Open Products Facts${linkEnd}, מסדי נתונים קהילתיים חיצוניים ש-Pantry אינה הבעלים שלהם ואינה שולטת בהם."
  /// ```
  String disclaimer(String linkStart, String linkEnd) =>
      """המוצרים מסופקים על ידי ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} ו-${linkStart}Open Products Facts${linkEnd}, מסדי נתונים קהילתיים חיצוניים ש-Pantry אינה הבעלים שלהם ואינה שולטת בהם.""";
}

class FiltersChecklistsMessagesHe extends FiltersChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const FiltersChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "נקה מסננים"
  /// ```
  String get clear => """נקה מסננים""";

  /// ```dart
  /// "רשימות"
  /// ```
  String get lists => """רשימות""";

  /// ```dart
  /// "קטגוריות"
  /// ```
  String get categories => """קטגוריות""";

  /// ```dart
  /// "חנויות"
  /// ```
  String get stores => """חנויות""";

  /// ```dart
  /// "תוויות"
  /// ```
  String get labels => """תוויות""";

  /// ```dart
  /// "כל הרשימות"
  /// ```
  String get allLists => """כל הרשימות""";

  /// ```dart
  /// "כל הקטגוריות"
  /// ```
  String get allCategories => """כל הקטגוריות""";

  /// ```dart
  /// "כל החנויות"
  /// ```
  String get allStores => """כל החנויות""";

  /// ```dart
  /// "כל התוויות"
  /// ```
  String get allLabels => """כל התוויות""";

  /// ```dart
  /// "ללא קטגוריה"
  /// ```
  String get noCategory => """ללא קטגוריה""";

  /// ```dart
  /// "ללא חנות"
  /// ```
  String get noStores => """ללא חנות""";

  /// ```dart
  /// "ללא תווית"
  /// ```
  String get noLabels => """ללא תווית""";

  /// ```dart
  /// "מחיר"
  /// ```
  String get price => """מחיר""";

  /// ```dart
  /// "כל מטבע"
  /// ```
  String get anyCurrency => """כל מטבע""";
}

class TasksSyncChecklistsMessagesHe extends TasksSyncChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const TasksSyncChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "סנכרון עם משימות …"
  /// ```
  String get menuAction => """סנכרון עם משימות …""";

  /// ```dart
  /// "סנכרון עם משימות"
  /// ```
  String get title => """סנכרון עם משימות""";

  /// ```dart
  /// "פריטים מהרשימה הזו יופיעו ב־Nextcloud משימות ובכל אפליקציית משימות שמחוברת לחשבון שלך. הם גלויים רק לך; חברים אחרים יכולים להפעיל זאת לעצמם."
  /// ```
  String get hint =>
      """פריטים מהרשימה הזו יופיעו ב־Nextcloud משימות ובכל אפליקציית משימות שמחוברת לחשבון שלך. הם גלויים רק לך; חברים אחרים יכולים להפעיל זאת לעצמם.""";

  /// ```dart
  /// "רשימת המשימות שהרשימה הזו סונכרנה אליה נמחקה או שכבר אי אפשר לשנות אותה. יש לבחור רשימה אחרת."
  /// ```
  String get taskListGone =>
      """רשימת המשימות שהרשימה הזו סונכרנה אליה נמחקה או שכבר אי אפשר לשנות אותה. יש לבחור רשימה אחרת.""";

  /// ```dart
  /// "רשימת משימות"
  /// ```
  String get taskList => """רשימת משימות""";

  /// ```dart
  /// "רשימת משימות חדשה"
  /// ```
  String get newTaskList => """רשימת משימות חדשה""";

  /// ```dart
  /// "שם רשימת המשימות החדשה"
  /// ```
  String get newName => """שם רשימת המשימות החדשה""";

  /// ```dart
  /// "פריטים לסנכרון"
  /// ```
  String get scope => """פריטים לסנכרון""";

  /// ```dart
  /// "כל הפריטים"
  /// ```
  String get scopeAll => """כל הפריטים""";

  /// ```dart
  /// "רק פריטים מתוזמנים"
  /// ```
  String get scopeScheduled => """רק פריטים מתוזמנים""";

  /// ```dart
  /// "הפעלה"
  /// ```
  String get turnOn => """הפעלה""";

  /// ```dart
  /// "שמירה"
  /// ```
  String get save => """שמירה""";

  /// ```dart
  /// "ביטול"
  /// ```
  String get cancel => """ביטול""";

  /// ```dart
  /// "כיבוי"
  /// ```
  String get turnOff => """כיבוי""";

  /// ```dart
  /// "חזרה"
  /// ```
  String get back => """חזרה""";

  /// ```dart
  /// "מה לעשות עם המשימות המסונכרנות?"
  /// ```
  String get offQuestion => """מה לעשות עם המשימות המסונכרנות?""";

  /// ```dart
  /// "הסרת המשימות המסונכרנות"
  /// ```
  String get removeTasks => """הסרת המשימות המסונכרנות""";

  /// ```dart
  /// "השארתן כמשימות רגילות"
  /// ```
  String get keepTasks => """השארתן כמשימות רגילות""";

  /// ```dart
  /// "המשימות יוסרו ממשימות. רשימת משימות ש־Pantry יצרה תוסר גם היא כשתתרוקן."
  /// ```
  String get removeTasksHint =>
      """המשימות יוסרו ממשימות. רשימת משימות ש־Pantry יצרה תוסר גם היא כשתתרוקן.""";

  /// ```dart
  /// "המשימות יישארו במשימות כמשימות שלך. שינויים ב־Pantry כבר לא יגיעו אליהן, ושינויים בהן כבר לא יגיעו ל־Pantry."
  /// ```
  String get keepTasksHint =>
      """המשימות יישארו במשימות כמשימות שלך. שינויים ב־Pantry כבר לא יגיעו אליהן, ושינויים בהן כבר לא יגיעו ל־Pantry.""";

  /// ```dart
  /// "הסנכרון עם משימות פעיל"
  /// ```
  String get turnedOn => """הסנכרון עם משימות פעיל""";

  /// ```dart
  /// "הסנכרון עם משימות כבוי"
  /// ```
  String get turnedOff => """הסנכרון עם משימות כבוי""";

  /// ```dart
  /// "לא ניתן לטעון את רשימות המשימות שלך."
  /// ```
  String get loadFailed => """לא ניתן לטעון את רשימות המשימות שלך.""";

  /// ```dart
  /// "לא ניתן לעדכן את הסנכרון עם משימות."
  /// ```
  String get saveFailed => """לא ניתן לעדכן את הסנכרון עם משימות.""";

  /// ```dart
  /// "סנכרון למשימות"
  /// ```
  String get syncToTasks => """סנכרון למשימות""";

  /// ```dart
  /// "למשימות"
  /// ```
  String get swipeSyncToTasks => """למשימות""";

  /// ```dart
  /// ""$name" חזר למשימות שלך"
  /// ```
  String relinked(String name) => """"$name" חזר למשימות שלך""";

  /// ```dart
  /// "לא ניתן לסנכרן את הפריט למשימות."
  /// ```
  String get relinkFailed => """לא ניתן לסנכרן את הפריט למשימות.""";
}

class MenuChecklistsMessagesHe extends MenuChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const MenuChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "מיון ותצוגה"
  /// ```
  String get sortAndView => """מיון ותצוגה""";

  /// ```dart
  /// "הגדרות תצוגה נוספות…"
  /// ```
  String get moreDisplaySettings => """הגדרות תצוגה נוספות…""";

  /// ```dart
  /// "ניהול"
  /// ```
  String get manage => """ניהול""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get list => """רשימה""";

  /// ```dart
  /// "קניות"
  /// ```
  String get shopping => """קניות""";

  /// ```dart
  /// "מפתחים"
  /// ```
  String get developer => """מפתחים""";
}

class BatchChecklistsMessagesHe extends BatchChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const BatchChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד נבחר', many: '$count נבחרו')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: 'פריט אחד נבחר', many: '$count נבחרו')}""";

  /// ```dart
  /// "העברת פריטים אל"
  /// ```
  String get moveTitle => """העברת פריטים אל""";

  /// ```dart
  /// "העתקת פריטים אל"
  /// ```
  String get copyTitle => """העתקת פריטים אל""";

  /// ```dart
  /// "הגדרת קטגוריה"
  /// ```
  String get categoryTitle => """הגדרת קטגוריה""";

  /// ```dart
  /// "הגדרת חנויות"
  /// ```
  String get storesTitle => """הגדרת חנויות""";

  /// ```dart
  /// "הגדרת תוויות"
  /// ```
  String get labelsTitle => """הגדרת תוויות""";

  /// ```dart
  /// "ללא קטגוריה"
  /// ```
  String get clearCategory => """ללא קטגוריה""";

  /// ```dart
  /// "הפריטים שנבחרו נמצאים ברשימות שונות שאין להן קטגוריות משותפות."
  /// ```
  String get noSharedCategories =>
      """הפריטים שנבחרו נמצאים ברשימות שונות שאין להן קטגוריות משותפות.""";

  /// ```dart
  /// "הפריטים שנבחרו נמצאים ברשימות שונות שאין להן תוויות משותפות."
  /// ```
  String get noSharedLabels =>
      """הפריטים שנבחרו נמצאים ברשימות שונות שאין להן תוויות משותפות.""";

  /// ```dart
  /// "העבר"
  /// ```
  String get move => """העבר""";

  /// ```dart
  /// "העתק"
  /// ```
  String get copy => """העתק""";

  /// ```dart
  /// "קטגוריה"
  /// ```
  String get category => """קטגוריה""";

  /// ```dart
  /// "חנויות"
  /// ```
  String get stores => """חנויות""";

  /// ```dart
  /// "תוויות"
  /// ```
  String get labels => """תוויות""";

  /// ```dart
  /// "מחק"
  /// ```
  String get delete => """מחק""";

  /// ```dart
  /// "העבר לארכיון"
  /// ```
  String get archive => """העבר לארכיון""";

  /// ```dart
  /// "הוצא מהארכיון"
  /// ```
  String get unarchive => """הוצא מהארכיון""";

  /// ```dart
  /// "למחוק פריטים?"
  /// ```
  String get deleteConfirmTitle => """למחוק פריטים?""";

  /// ```dart
  /// "${_plural(count, one: 'למחוק פריט אחד שנבחר? ניתן לשחזר אותו מהאשפה.', many: 'למחוק $count פריטים שנבחרו? ניתן לשחזר אותם מהאשפה.')}"
  /// ```
  String deleteConfirmBody(int count) =>
      """${_plural(count, one: 'למחוק פריט אחד שנבחר? ניתן לשחזר אותו מהאשפה.', many: 'למחוק $count פריטים שנבחרו? ניתן לשחזר אותם מהאשפה.')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד הועבר', many: '$count פריטים הועברו')}"
  /// ```
  String moved(int count) =>
      """${_plural(count, one: 'פריט אחד הועבר', many: '$count פריטים הועברו')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד הועתק', many: '$count פריטים הועתקו')}"
  /// ```
  String copied(int count) =>
      """${_plural(count, one: 'פריט אחד הועתק', many: '$count פריטים הועתקו')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד נמחק', many: '$count פריטים נמחקו')}"
  /// ```
  String deleted(int count) =>
      """${_plural(count, one: 'פריט אחד נמחק', many: '$count פריטים נמחקו')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד שוחזר', many: '$count פריטים שוחזרו')}"
  /// ```
  String restored(int count) =>
      """${_plural(count, one: 'פריט אחד שוחזר', many: '$count פריטים שוחזרו')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד הועבר לארכיון', many: '$count פריטים הועברו לארכיון')}"
  /// ```
  String archived(int count) =>
      """${_plural(count, one: 'פריט אחד הועבר לארכיון', many: '$count פריטים הועברו לארכיון')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד הוצא מהארכיון', many: '$count פריטים הוצאו מהארכיון')}"
  /// ```
  String unarchived(int count) =>
      """${_plural(count, one: 'פריט אחד הוצא מהארכיון', many: '$count פריטים הוצאו מהארכיון')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד עודכן', many: '$count פריטים עודכנו')}"
  /// ```
  String categorySet(int count) =>
      """${_plural(count, one: 'פריט אחד עודכן', many: '$count פריטים עודכנו')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד עודכן', many: '$count פריטים עודכנו')}"
  /// ```
  String storesSet(int count) =>
      """${_plural(count, one: 'פריט אחד עודכן', many: '$count פריטים עודכנו')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד עודכן', many: '$count פריטים עודכנו')}"
  /// ```
  String labelsSet(int count) =>
      """${_plural(count, one: 'פריט אחד עודכן', many: '$count פריטים עודכנו')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד דולג', many: '$count דולגו')}"
  /// ```
  String skipped(int count) =>
      """${_plural(count, one: 'פריט אחד דולג', many: '$count דולגו')}""";

  /// ```dart
  /// "משהו השתבש. נסה שוב."
  /// ```
  String get failed => """משהו השתבש. נסה שוב.""";
}

class ViewItemChecklistsMessagesHe extends ViewItemChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const ViewItemChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "כמות:"
  /// ```
  String get quantity => """כמות:""";

  /// ```dart
  /// "קטגוריה:"
  /// ```
  String get category => """קטגוריה:""";

  /// ```dart
  /// "חזרה:"
  /// ```
  String get recurrence => """חזרה:""";

  /// ```dart
  /// "מועד הבא:"
  /// ```
  String get nextDue => """מועד הבא:""";

  /// ```dart
  /// "מועד הבא (מהשלמה):"
  /// ```
  String get nextDueFromCompletion => """מועד הבא (מהשלמה):""";

  /// ```dart
  /// "באיחור"
  /// ```
  String get overdue => """באיחור""";

  /// ```dart
  /// "כמות"
  /// ```
  String get quantityLabel => """כמות""";

  /// ```dart
  /// "חזרתיות"
  /// ```
  String get typeLabel => """חזרתיות""";

  /// ```dart
  /// "מחיר"
  /// ```
  String get priceLabel => """מחיר""";

  /// ```dart
  /// "ברקוד"
  /// ```
  String get barcodeLabel => """ברקוד""";

  /// ```dart
  /// "תיאור"
  /// ```
  String get descriptionLabel => """תיאור""";

  /// ```dart
  /// "לא נוסף תיאור."
  /// ```
  String get noDescription => """לא נוסף תיאור.""";

  /// ```dart
  /// "נוסף על-ידי $name · $time"
  /// ```
  String addedByMeta(String name, String time) =>
      """נוסף על-ידי $name · $time""";

  /// ```dart
  /// "נוסף על-ידך · $time"
  /// ```
  String addedByYouMeta(String time) => """נוסף על-ידך · $time""";

  /// ```dart
  /// "נוסף $time"
  /// ```
  String addedMeta(String time) => """נוסף $time""";

  /// ```dart
  /// "הושלם על-ידי $name · $time"
  /// ```
  String doneByMeta(String name, String time) =>
      """הושלם על-ידי $name · $time""";

  /// ```dart
  /// "הושלם על-ידך · $time"
  /// ```
  String doneByYouMeta(String time) => """הושלם על-ידך · $time""";

  /// ```dart
  /// "הושלם $time"
  /// ```
  String doneMeta(String time) => """הושלם $time""";

  /// ```dart
  /// "ממש עכשיו"
  /// ```
  String get relJustNow => """ממש עכשיו""";

  /// ```dart
  /// "היום"
  /// ```
  String get relToday => """היום""";

  /// ```dart
  /// "אתמול"
  /// ```
  String get relYesterday => """אתמול""";

  /// ```dart
  /// "לפני $n ימים"
  /// ```
  String relDaysAgo(int n) => """לפני $n ימים""";

  /// ```dart
  /// "${_plural(n, one: 'לפני שבוע', many: 'לפני $n שבועות')}"
  /// ```
  String relWeeksAgo(int n) =>
      """${_plural(n, one: 'לפני שבוע', many: 'לפני $n שבועות')}""";

  /// ```dart
  /// "${_plural(n, one: 'לפני חודש', many: 'לפני $n חודשים')}"
  /// ```
  String relMonthsAgo(int n) =>
      """${_plural(n, one: 'לפני חודש', many: 'לפני $n חודשים')}""";

  /// ```dart
  /// "${_plural(n, one: 'לפני שנה', many: 'לפני $n שנים')}"
  /// ```
  String relYearsAgo(int n) =>
      """${_plural(n, one: 'לפני שנה', many: 'לפני $n שנים')}""";
}

class ItemFormChecklistsMessagesHe extends ItemFormChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const ItemFormChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הוסף פריט"
  /// ```
  String get addTitle => """הוסף פריט""";

  /// ```dart
  /// "הוספת פרטים"
  /// ```
  String get addDetails => """הוספת פרטים""";

  /// ```dart
  /// "ערוך פריט"
  /// ```
  String get editTitle => """ערוך פריט""";

  /// ```dart
  /// "שם הפריט"
  /// ```
  String get name => """שם הפריט""";

  /// ```dart
  /// "תיאור"
  /// ```
  String get description => """תיאור""";

  /// ```dart
  /// "כמות"
  /// ```
  String get quantity => """כמות""";

  /// ```dart
  /// "קטגוריה"
  /// ```
  String get category => """קטגוריה""";

  /// ```dart
  /// "ללא"
  /// ```
  String get noCategory => """ללא""";

  /// ```dart
  /// "אין קטגוריות זמינות."
  /// ```
  String get noCategories => """אין קטגוריות זמינות.""";

  /// ```dart
  /// "קטגוריה חדשה"
  /// ```
  String get createCategory => """קטגוריה חדשה""";

  /// ```dart
  /// "שם"
  /// ```
  String get categoryName => """שם""";

  /// ```dart
  /// "אייקון"
  /// ```
  String get categoryIcon => """אייקון""";

  /// ```dart
  /// "צבע"
  /// ```
  String get categoryColor => """צבע""";

  /// ```dart
  /// "הקטגוריה נוצרה."
  /// ```
  String get categoryCreated => """הקטגוריה נוצרה.""";

  /// ```dart
  /// "יצירת הקטגוריה נכשלה."
  /// ```
  String get categoryCreateFailed => """יצירת הקטגוריה נכשלה.""";

  /// ```dart
  /// "חנויות"
  /// ```
  String get stores => """חנויות""";

  /// ```dart
  /// "ללא"
  /// ```
  String get noStores => """ללא""";

  /// ```dart
  /// "חנות חדשה"
  /// ```
  String get createStore => """חנות חדשה""";

  /// ```dart
  /// "שינוי"
  /// ```
  String get storesChange => """שינוי""";

  /// ```dart
  /// "בחירה"
  /// ```
  String get storesPick => """בחירה""";

  /// ```dart
  /// "תוויות"
  /// ```
  String get labels => """תוויות""";

  /// ```dart
  /// "ללא"
  /// ```
  String get noLabels => """ללא""";

  /// ```dart
  /// "תווית חדשה"
  /// ```
  String get createLabel => """תווית חדשה""";

  /// ```dart
  /// "שינוי"
  /// ```
  String get labelsChange => """שינוי""";

  /// ```dart
  /// "בחירה"
  /// ```
  String get labelsPick => """בחירה""";

  /// ```dart
  /// "חזרה"
  /// ```
  String get repeat => """חזרה""";

  /// ```dart
  /// "פעם אחת"
  /// ```
  String get once => """פעם אחת""";

  /// ```dart
  /// "מחק את הפריט ברגע שהוא מסומן כבוצע."
  /// ```
  String get onceDescription => """מחק את הפריט ברגע שהוא מסומן כבוצע.""";

  /// ```dart
  /// "תמונה"
  /// ```
  String get image => """תמונה""";

  /// ```dart
  /// "ברקוד"
  /// ```
  String get barcode => """ברקוד""";

  /// ```dart
  /// "לדוגמה 0062338016108"
  /// ```
  String get barcodeHint => """לדוגמה 0062338016108""";

  /// ```dart
  /// "הוסף תמונה"
  /// ```
  String get addImage => """הוסף תמונה""";

  /// ```dart
  /// "צלם תמונה"
  /// ```
  String get takePhoto => """צלם תמונה""";

  /// ```dart
  /// "מהמכשיר"
  /// ```
  String get fromDevice => """מהמכשיר""";

  /// ```dart
  /// "מהמחשב"
  /// ```
  String get fromComputer => """מהמחשב""";

  /// ```dart
  /// "מ-Nextcloud"
  /// ```
  String get fromNextcloud => """מ-Nextcloud""";

  /// ```dart
  /// "החלף"
  /// ```
  String get replaceImage => """החלף""";

  /// ```dart
  /// "הסר"
  /// ```
  String get removeImage => """הסר""";

  /// ```dart
  /// "אין חיבור — התמונה תצורף כשהחיבור יחזור."
  /// ```
  String get imageQueuedOffline =>
      """אין חיבור — התמונה תצורף כשהחיבור יחזור.""";

  /// ```dart
  /// "שמירת הפריט נכשלה."
  /// ```
  String get saveFailed => """שמירת הפריט נכשלה.""";

  /// ```dart
  /// "מחיקת הפריט נכשלה."
  /// ```
  String get deleteFailed => """מחיקת הפריט נכשלה.""";

  /// ```dart
  /// "למחוק את הפריט?"
  /// ```
  String get deleteConfirm => """למחוק את הפריט?""";

  /// ```dart
  /// "שמור שינויים"
  /// ```
  String get save => """שמור שינויים""";

  /// ```dart
  /// "הוסף תיאור (אופציונלי)"
  /// ```
  String get descHint => """הוסף תיאור (אופציונלי)""";

  /// ```dart
  /// "שנה"
  /// ```
  String get categoryChange => """שנה""";

  /// ```dart
  /// "בחר אחת"
  /// ```
  String get categoryPick => """בחר אחת""";

  /// ```dart
  /// "פריט ללא שם"
  /// ```
  String get untitledItem => """פריט ללא שם""";

  /// ```dart
  /// "פריט קבוע"
  /// ```
  String get typeStaple => """פריט קבוע""";

  /// ```dart
  /// "פריט חד-פעמי"
  /// ```
  String get typeOnce => """פריט חד-פעמי""";

  /// ```dart
  /// "חוזר"
  /// ```
  String get typeRecurring => """חוזר""";
}

class SortChecklistsMessagesHe extends SortChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const SortChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "החדש ביותר"
  /// ```
  String get newestFirst => """החדש ביותר""";

  /// ```dart
  /// "הישן ביותר"
  /// ```
  String get oldestFirst => """הישן ביותר""";

  /// ```dart
  /// "שם א–ת"
  /// ```
  String get nameAZ => """שם א–ת""";

  /// ```dart
  /// "שם ת–א"
  /// ```
  String get nameZA => """שם ת–א""";

  /// ```dart
  /// "לפי קטגוריה"
  /// ```
  String get category => """לפי קטגוריה""";

  /// ```dart
  /// "לפי חנות"
  /// ```
  String get store => """לפי חנות""";

  /// ```dart
  /// "מותאם אישית"
  /// ```
  String get custom => """מותאם אישית""";
}

class ResetOrderChecklistsMessagesHe extends ResetOrderChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const ResetOrderChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "איפוס סדר מותאם…"
  /// ```
  String get menuLabel => """איפוס סדר מותאם…""";

  /// ```dart
  /// "איפוס הסדר המותאם לפי…"
  /// ```
  String get pickTitle => """איפוס הסדר המותאם לפי…""";

  /// ```dart
  /// "לאפס את הסדר המותאם?"
  /// ```
  String get confirmTitle => """לאפס את הסדר המותאם?""";

  /// ```dart
  /// "פעולה זו תדרוס את הסדר המותאם הנוכחי של רשימה זו. ניתן לסדר מחדש את הפריטים לאחר מכן."
  /// ```
  String get confirmBody =>
      """פעולה זו תדרוס את הסדר המותאם הנוכחי של רשימה זו. ניתן לסדר מחדש את הפריטים לאחר מכן.""";

  /// ```dart
  /// "איפוס סדר"
  /// ```
  String get action => """איפוס סדר""";

  /// ```dart
  /// "הסדר המותאם אופס"
  /// ```
  String get success => """הסדר המותאם אופס""";

  /// ```dart
  /// "תאריך הוספה"
  /// ```
  String get basisDateAdded => """תאריך הוספה""";

  /// ```dart
  /// "שם א׳–ת׳"
  /// ```
  String get basisNameAsc => """שם א׳–ת׳""";

  /// ```dart
  /// "שם ת׳–א׳"
  /// ```
  String get basisNameDesc => """שם ת׳–א׳""";
}

class ListRecurrenceChecklistsMessagesHe
    extends ListRecurrenceChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const ListRecurrenceChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "חזרתיות ברירת מחדל"
  /// ```
  String get label => """חזרתיות ברירת מחדל""";

  /// ```dart
  /// "לזכור את האחרון"
  /// ```
  String get remember => """לזכור את האחרון""";

  /// ```dart
  /// "פריטים חדשים מתחילים עם אותה חזרתיות כמו הפריט האחרון שנוסף לרשימה הזו."
  /// ```
  String get rememberHint =>
      """פריטים חדשים מתחילים עם אותה חזרתיות כמו הפריט האחרון שנוסף לרשימה הזו.""";

  /// ```dart
  /// "ללא"
  /// ```
  String get none => """ללא""";

  /// ```dart
  /// "פריטים חדשים נשארים ברשימה אחרי שמסמנים אותם כבוצעו."
  /// ```
  String get noneHint =>
      """פריטים חדשים נשארים ברשימה אחרי שמסמנים אותם כבוצעו.""";

  /// ```dart
  /// "חד-פעמי"
  /// ```
  String get once => """חד-פעמי""";

  /// ```dart
  /// "פריטים חדשים מוסרים מהרשימה ברגע שמסמנים אותם כבוצעו."
  /// ```
  String get onceHint =>
      """פריטים חדשים מוסרים מהרשימה ברגע שמסמנים אותם כבוצעו.""";

  /// ```dart
  /// "חוזר"
  /// ```
  String get recurring => """חוזר""";

  /// ```dart
  /// "פריטים חדשים חוזרים לפי לוח הזמנים שלמטה."
  /// ```
  String get recurringHint => """פריטים חדשים חוזרים לפי לוח הזמנים שלמטה.""";
}

class PrivacyChecklistsMessagesHe extends PrivacyChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const PrivacyChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "פרטית"
  /// ```
  String get label => """פרטית""";

  /// ```dart
  /// "רק את/ה והאנשים שתשתף/י איתם יכולים לראות אותה. גם מנהלי הבית לא יכולים לראות אותה."
  /// ```
  String get hint =>
      """רק את/ה והאנשים שתשתף/י איתם יכולים לראות אותה. גם מנהלי הבית לא יכולים לראות אותה.""";

  /// ```dart
  /// "הרשימה תהיה שלך. כל השאר יאבדו גישה אלא אם תשתף/י אותה איתם."
  /// ```
  String get takeoverHint =>
      """הרשימה תהיה שלך. כל השאר יאבדו גישה אלא אם תשתף/י אותה איתם.""";

  /// ```dart
  /// "פרטית: רק הבעלים והאנשים שהם משתפים איתם יכולים לראות אותה"
  /// ```
  String get badge =>
      """פרטית: רק הבעלים והאנשים שהם משתפים איתם יכולים לראות אותה""";

  /// ```dart
  /// "העבר ל"
  /// ```
  String get giveTo => """העבר ל""";

  /// ```dart
  /// "בחר/י חבר/ה בבית"
  /// ```
  String get giveToPlaceholder => """בחר/י חבר/ה בבית""";

  /// ```dart
  /// "הם יהפכו לבעלים. תאבד/י גישה אלא אם ישתפו אותה איתך."
  /// ```
  String get giveToPrivateHint =>
      """הם יהפכו לבעלים. תאבד/י גישה אלא אם ישתפו אותה איתך.""";

  /// ```dart
  /// "הרשימה תהפוך לפרטית שלהם. כל השאר, כולל אותך, יאבדו גישה אלא אם ישתפו אותה."
  /// ```
  String get giveToHouseHint =>
      """הרשימה תהפוך לפרטית שלהם. כל השאר, כולל אותך, יאבדו גישה אלא אם ישתפו אותה.""";

  /// ```dart
  /// "אל תעביר/י"
  /// ```
  String get keepOwner => """אל תעביר/י""";

  /// ```dart
  /// "לא ניתן לשנות מי יכול לראות את הרשימה"
  /// ```
  String get changeFailed => """לא ניתן לשנות מי יכול לראות את הרשימה""";

  /// ```dart
  /// "לא ניתן להעביר את הרשימה"
  /// ```
  String get giveFailed => """לא ניתן להעביר את הרשימה""";

  /// ```dart
  /// "הרשימה שייכת עכשיו ל${name}"
  /// ```
  String given(String name) => """הרשימה שייכת עכשיו ל${name}""";
}

class ItemDefaultsChecklistsMessagesHe extends ItemDefaultsChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const ItemDefaultsChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "ברירות מחדל לפריטים"
  /// ```
  String get title => """ברירות מחדל לפריטים""";

  /// ```dart
  /// "פריטים חדשים ברשימה הזו מתחילים עם הערכים האלה."
  /// ```
  String get intro => """פריטים חדשים ברשימה הזו מתחילים עם הערכים האלה.""";

  /// ```dart
  /// "רק מי שיכולים לערוך את הרשימה הזו יכולים לשנות את ברירות המחדל שלה."
  /// ```
  String get readOnly =>
      """רק מי שיכולים לערוך את הרשימה הזו יכולים לשנות את ברירות המחדל שלה.""";

  /// ```dart
  /// "עריכת ברירות מחדל לפריטים"
  /// ```
  String get edit => """עריכת ברירות מחדל לפריטים""";

  /// ```dart
  /// "לא מוגדר"
  /// ```
  String get modeNone => """לא מוגדר""";

  /// ```dart
  /// "קבוע"
  /// ```
  String get modeFixed => """קבוע""";

  /// ```dart
  /// "לזכור את האחרון"
  /// ```
  String get modeRemember => """לזכור את האחרון""";

  /// ```dart
  /// "ברירת המחדל של השדה"
  /// ```
  String get modeFieldDefault => """ברירת המחדל של השדה""";

  /// ```dart
  /// "פריטים חדשים מתחילים בלי ערך."
  /// ```
  String get noneHint => """פריטים חדשים מתחילים בלי ערך.""";

  /// ```dart
  /// "פריטים חדשים תמיד מתחילים עם הערך שלמטה."
  /// ```
  String get fixedHint => """פריטים חדשים תמיד מתחילים עם הערך שלמטה.""";

  /// ```dart
  /// "פריטים חדשים מתחילים עם הערך של הפריט האחרון שנוסף לרשימה הזו."
  /// ```
  String get rememberHint =>
      """פריטים חדשים מתחילים עם הערך של הפריט האחרון שנוסף לרשימה הזו.""";

  /// ```dart
  /// "${field}: אחרון בשימוש"
  /// ```
  String lastUsed(String field) => """${field}: אחרון בשימוש""";

  /// ```dart
  /// "משתמש בברירת המחדל של השדה: ${value}"
  /// ```
  String inheritValue(String value) =>
      """משתמש בברירת המחדל של השדה: ${value}""";

  /// ```dart
  /// "משתמש בברירת המחדל של השדה, שהיא ריקה."
  /// ```
  String get inheritEmpty => """משתמש בברירת המחדל של השדה, שהיא ריקה.""";

  /// ```dart
  /// "${_plural(count, one: 'בעוד יום', many: 'בעוד ${count} ימים')}"
  /// ```
  String inDays(int count) =>
      """${_plural(count, one: 'בעוד יום', many: 'בעוד ${count} ימים')}""";

  /// ```dart
  /// "${_plural(count, one: 'שדה אחד מוגדר', many: '${count} שדות מוגדרים')}"
  /// ```
  String fieldsSet(int count) =>
      """${_plural(count, one: 'שדה אחד מוגדר', many: '${count} שדות מוגדרים')}""";

  /// ```dart
  /// "מסומן"
  /// ```
  String get checked => """מסומן""";
}

class ItemTypesChecklistsMessagesHe extends ItemTypesChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const ItemTypesChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "חזרתיות"
  /// ```
  String get label => """חזרתיות""";

  /// ```dart
  /// "קבוע"
  /// ```
  String get staple => """קבוע""";

  /// ```dart
  /// "נשאר ברשימה אחרי שמסמנים אותו כבוצע"
  /// ```
  String get stapleBody => """נשאר ברשימה אחרי שמסמנים אותו כבוצע""";

  /// ```dart
  /// "חד-פעמי"
  /// ```
  String get onceTime => """חד-פעמי""";

  /// ```dart
  /// "מוסר מהרשימה ברגע שמסמנים אותו כבוצע"
  /// ```
  String get onceTimeBody => """מוסר מהרשימה ברגע שמסמנים אותו כבוצע""";

  /// ```dart
  /// "חוזר"
  /// ```
  String get recurring => """חוזר""";

  /// ```dart
  /// "חוזר ברשימה לפי לוח זמנים"
  /// ```
  String get recurringBody => """חוזר ברשימה לפי לוח זמנים""";

  /// ```dart
  /// "שבועי"
  /// ```
  String get weekly => """שבועי""";

  /// ```dart
  /// "כל $n שבועות"
  /// ```
  String everyNWeeks(int n) => """כל $n שבועות""";
}

class ComposeChecklistsMessagesHe extends ComposeChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const ComposeChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "פתיחת הטופס המלא"
  /// ```
  String get expand => """פתיחת הטופס המלא""";

  /// ```dart
  /// "קטגוריה"
  /// ```
  String get chipCategory => """קטגוריה""";

  /// ```dart
  /// "חנויות"
  /// ```
  String get chipStore => """חנויות""";

  /// ```dart
  /// "תוויות"
  /// ```
  String get chipLabel => """תוויות""";

  /// ```dart
  /// "כמות"
  /// ```
  String get chipQuantity => """כמות""";

  /// ```dart
  /// "חזרתיות"
  /// ```
  String get chipType => """חזרתיות""";

  /// ```dart
  /// "תמונה"
  /// ```
  String get chipImage => """תמונה""";

  /// ```dart
  /// "תיאור"
  /// ```
  String get chipDescription => """תיאור""";

  /// ```dart
  /// "הערות, הוראות, קישורים…"
  /// ```
  String get descHint => """הערות, הוראות, קישורים…""";

  /// ```dart
  /// "למשל 2 ליטר, 500 ג׳"
  /// ```
  String get qtyHint => """למשל 2 ליטר, 500 ג׳""";

  /// ```dart
  /// "＋ / − משנים את המספר ושומרים על היחידה."
  /// ```
  String get qtyStepperHelp => """＋ / − משנים את המספר ושומרים על היחידה.""";

  /// ```dart
  /// "ללא"
  /// ```
  String get none => """ללא""";

  /// ```dart
  /// "כל"
  /// ```
  String get every => """כל""";

  /// ```dart
  /// "שבוע"
  /// ```
  String get week => """שבוע""";

  /// ```dart
  /// "שבועות"
  /// ```
  String get weeks => """שבועות""";

  /// ```dart
  /// "רשימה"
  /// ```
  String get chipTargetList => """רשימה""";

  /// ```dart
  /// "בחר רשימה"
  /// ```
  String get pickTargetList => """בחר רשימה""";

  /// ```dart
  /// "מרובה"
  /// ```
  String get multiple => """מרובה""";

  /// ```dart
  /// "הפרד פריטים בשורות חדשות"
  /// ```
  String get multipleHint => """הפרד פריטים בשורות חדשות""";

  /// ```dart
  /// "מוצע"
  /// ```
  String get suggested => """מוצע""";

  /// ```dart
  /// "הסרת ההצעה"
  /// ```
  String get dropSuggestion => """הסרת ההצעה""";
}

class PriceChecklistsMessagesHe extends PriceChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const PriceChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "מחיר"
  /// ```
  String get label => """מחיר""";

  /// ```dart
  /// "קבוע"
  /// ```
  String get set => """קבוע""";

  /// ```dart
  /// "טווח"
  /// ```
  String get range => """טווח""";

  /// ```dart
  /// "סכום"
  /// ```
  String get amount => """סכום""";

  /// ```dart
  /// "מינ׳"
  /// ```
  String get min => """מינ׳""";

  /// ```dart
  /// "מקס׳"
  /// ```
  String get max => """מקס׳""";

  /// ```dart
  /// "מטבע"
  /// ```
  String get currency => """מטבע""";

  /// ```dart
  /// "נקה מחיר"
  /// ```
  String get clear => """נקה מחיר""";

  /// ```dart
  /// "כל חנות"
  /// ```
  String get anyStore => """כל חנות""";

  /// ```dart
  /// "חנות"
  /// ```
  String get store => """חנות""";

  /// ```dart
  /// "הוספת מחיר"
  /// ```
  String get addPrice => """הוספת מחיר""";

  /// ```dart
  /// "הסרת מחיר"
  /// ```
  String get removePrice => """הסרת מחיר""";
}

class ReuseChecklistsMessagesHe extends ReuseChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const ReuseChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הפריט כבר קיים"
  /// ```
  String get dialogTitle => """הפריט כבר קיים""";

  /// ```dart
  /// "פריט בשם "$name" כבר קיים ברשימה. להשתמש בו במקום להוסיף פריט חדש?"
  /// ```
  String dialogBody(String name) =>
      """פריט בשם "$name" כבר קיים ברשימה. להשתמש בו במקום להוסיף פריט חדש?""";

  /// ```dart
  /// "השתמש בקיים"
  /// ```
  String get reuseExisting => """השתמש בקיים""";

  /// ```dart
  /// "הוסף בכל זאת"
  /// ```
  String get addAnyway => """הוסף בכל זאת""";

  /// ```dart
  /// "נעשה שימוש חוזר בפריט “$name”"
  /// ```
  String reusedSnack(String name) => """נעשה שימוש חוזר בפריט “$name”""";

  /// ```dart
  /// "כבר ברשימה הזו"
  /// ```
  String get suggestionsHeader => """כבר ברשימה הזו""";

  /// ```dart
  /// "בארכיון"
  /// ```
  String get archivedBadge => """בארכיון""";

  /// ```dart
  /// "פריט בארכיון בשם "$name" כבר קיים. להשתמש בו במקום להוסיף פריט חדש? הוא יוצא מהארכיון."
  /// ```
  String archivedDialogBody(String name) =>
      """פריט בארכיון בשם "$name" כבר קיים. להשתמש בו במקום להוסיף פריט חדש? הוא יוצא מהארכיון.""";

  /// ```dart
  /// "נעשה שימוש חוזר בפריט מהארכיון “$name”"
  /// ```
  String reusedArchivedSnack(String name) =>
      """נעשה שימוש חוזר בפריט מהארכיון “$name”""";
}

class MarkdownChecklistsMessagesHe extends MarkdownChecklistsMessages {
  final ChecklistsMessagesHe _parent;
  const MarkdownChecklistsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "יוצא בתאריך $date"
  /// ```
  String exported(String date) => """יוצא בתאריך $date""";

  /// ```dart
  /// "ללא קטגוריה"
  /// ```
  String get uncategorized => """ללא קטגוריה""";

  /// ```dart
  /// "ייצוא ל-Markdown"
  /// ```
  String get exportTitle => """ייצוא ל-Markdown""";

  /// ```dart
  /// "ייבוא מ-Markdown"
  /// ```
  String get importTitle => """ייבוא מ-Markdown""";

  /// ```dart
  /// "ייבוא אל"
  /// ```
  String get importToLabel => """ייבוא אל""";

  /// ```dart
  /// "לכלול פריטים שהושלמו"
  /// ```
  String get includeCompleted => """לכלול פריטים שהושלמו""";

  /// ```dart
  /// "ערכו את הטקסט למטה כדי לשנות את הרשימה המיוצאת"
  /// ```
  String get editHint => """ערכו את הטקסט למטה כדי לשנות את הרשימה המיוצאת""";

  /// ```dart
  /// "העתקה"
  /// ```
  String get copy => """העתקה""";

  /// ```dart
  /// "הורדת .md"
  /// ```
  String get download => """הורדת .md""";

  /// ```dart
  /// "הועתק ללוח"
  /// ```
  String get copied => """הועתק ללוח""";

  /// ```dart
  /// "לא ניתן להעתיק ללוח"
  /// ```
  String get copyFailed => """לא ניתן להעתיק ללוח""";

  /// ```dart
  /// "סגירה"
  /// ```
  String get close => """סגירה""";

  /// ```dart
  /// "לא ניתן לייצא את הקובץ"
  /// ```
  String get shareFailed => """לא ניתן לייצא את הקובץ""";

  /// ```dart
  /// "העלאת קובץ .md"
  /// ```
  String get uploadFile => """העלאת קובץ .md""";

  /// ```dart
  /// "הדבקת Markdown"
  /// ```
  String get pasteLabel => """הדבקת Markdown""";

  /// ```dart
  /// "הדביקו כאן רשימת Markdown…"
  /// ```
  String get pastePlaceholder => """הדביקו כאן רשימת Markdown…""";

  /// ```dart
  /// "לא נמצאו פריטי רשימה בטקסט."
  /// ```
  String get noneFound => """לא נמצאו פריטי רשימה בטקסט.""";

  /// ```dart
  /// "בחירת הכול"
  /// ```
  String get selectAll => """בחירת הכול""";

  /// ```dart
  /// "ביטול בחירת הכול"
  /// ```
  String get deselectAll => """ביטול בחירת הכול""";

  /// ```dart
  /// "שימוש חוזר בפריטים קיימים במקום הוספת כפילויות"
  /// ```
  String get reuseExisting =>
      """שימוש חוזר בפריטים קיימים במקום הוספת כפילויות""";

  /// ```dart
  /// "ערכים שיחולו על כל פריט מיובא"
  /// ```
  String get defaultFields => """ערכים שיחולו על כל פריט מיובא""";

  /// ```dart
  /// "${_plural(count, one: 'נמצא פריט אחד', many: 'נמצאו $count פריטים')}"
  /// ```
  String itemsFound(int count) =>
      """${_plural(count, one: 'נמצא פריט אחד', many: 'נמצאו $count פריטים')}""";

  /// ```dart
  /// "${_plural(count, one: 'הוספת פריט אחד', many: 'הוספת $count פריטים')}"
  /// ```
  String addItems(int count) =>
      """${_plural(count, one: 'הוספת פריט אחד', many: 'הוספת $count פריטים')}""";

  /// ```dart
  /// "${_plural(count, one: 'יובא פריט אחד', many: 'יובאו $count פריטים')}"
  /// ```
  String imported(int count) =>
      """${_plural(count, one: 'יובא פריט אחד', many: 'יובאו $count פריטים')}""";
}

class ListKindsMessagesHe extends ListKindsMessages {
  final MessagesHe _parent;
  const ListKindsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שכפל בתור:"
  /// ```
  String get duplicateAs => """שכפל בתור:""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד דולג כי אין לך הרשאה לערוך אותו.', many: '$count פריטים דולגו כי אין לך הרשאה לערוך אותם.')}"
  /// ```
  String itemsSkippedNoEdit(int count) =>
      """${_plural(count, one: 'פריט אחד דולג כי אין לך הרשאה לערוך אותו.', many: '$count פריטים דולגו כי אין לך הרשאה לערוך אותם.')}""";

  /// ```dart
  /// "${_plural(count, one: 'לא ניתן היה לבטל את הסימון של פריט אחד.', many: 'לא ניתן היה לבטל את הסימון של $count פריטים.')}"
  /// ```
  String itemsSkippedUncheck(int count) =>
      """${_plural(count, one: 'לא ניתן היה לבטל את הסימון של פריט אחד.', many: 'לא ניתן היה לבטל את הסימון של $count פריטים.')}""";
  ChecklistListKindsMessagesHe get checklist =>
      ChecklistListKindsMessagesHe(this);
  InventoryListKindsMessagesHe get inventory =>
      InventoryListKindsMessagesHe(this);
  TemplateListKindsMessagesHe get template => TemplateListKindsMessagesHe(this);
}

class ChecklistListKindsMessagesHe extends ChecklistListKindsMessages {
  final ListKindsMessagesHe _parent;
  const ChecklistListKindsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "רשימות סימון"
  /// ```
  String get title => """רשימות סימון""";

  /// ```dart
  /// "רשימת סימון"
  /// ```
  String get name => """רשימת סימון""";

  /// ```dart
  /// "רשימת סימון חדשה"
  /// ```
  String get newList => """רשימת סימון חדשה""";

  /// ```dart
  /// "צוררשימת סימון"
  /// ```
  String get createTitle => """צוררשימת סימון""";

  /// ```dart
  /// "ערוךרשימת סימון"
  /// ```
  String get editTitle => """ערוךרשימת סימון""";

  /// ```dart
  /// "שכפל רשימת סימון"
  /// ```
  String get duplicateTitle => """שכפל רשימת סימון""";

  /// ```dart
  /// "לא ניתן היה לשכפל את רשימת הסימון"
  /// ```
  String get duplicateFailed => """לא ניתן היה לשכפל את רשימת הסימון""";

  /// ```dart
  /// "פעולות רשימת סימון"
  /// ```
  String get listMenu => """פעולות רשימת סימון""";

  /// ```dart
  /// "הסררשימת סימון"
  /// ```
  String get deleteDialogTitle => """הסררשימת סימון""";

  /// ```dart
  /// "אין רשימות סימון עדיין"
  /// ```
  String get emptyTitle => """אין רשימות סימון עדיין""";

  /// ```dart
  /// "צור את רשימת הסימון הראשונה שלך כדי להתחיל להוסיף פריטים."
  /// ```
  String get emptyBody =>
      """צור את רשימת הסימון הראשונה שלך כדי להתחיל להוסיף פריטים.""";

  /// ```dart
  /// "אשפת רשימות סימון"
  /// ```
  String get trashTitle => """אשפת רשימות סימון""";

  /// ```dart
  /// "רשימות סימון שנמחקו יופיעו כאן."
  /// ```
  String get trashEmptyBody => """רשימות סימון שנמחקו יופיעו כאן.""";

  /// ```dart
  /// "רשימות סימון בארכיון"
  /// ```
  String get archiveTitle => """רשימות סימון בארכיון""";

  /// ```dart
  /// "אין רשימות סימון בארכיון"
  /// ```
  String get archiveEmptyTitle => """אין רשימות סימון בארכיון""";

  /// ```dart
  /// "רשימות סימון שהועברו לארכיון יופיעו כאן."
  /// ```
  String get archiveEmptyBody => """רשימות סימון שהועברו לארכיון יופיעו כאן.""";

  /// ```dart
  /// "פעולה זו תמחק לצמיתות את כל רשימות הסימון שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו."
  /// ```
  String get emptyTrashBody =>
      """פעולה זו תמחק לצמיתות את כל רשימות הסימון שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "רשימת הסימון שוחזרה"
  /// ```
  String get listRestored => """רשימת הסימון שוחזרה""";

  /// ```dart
  /// "רשימת הסימון הועברה לאשפה"
  /// ```
  String get listMovedToTrash => """רשימת הסימון הועברה לאשפה""";

  /// ```dart
  /// "רשימת הסימון הועברה לארכיון"
  /// ```
  String get listArchived => """רשימת הסימון הועברה לארכיון""";

  /// ```dart
  /// "רשימת הסימון הוצאה מהארכיון"
  /// ```
  String get listUnarchived => """רשימת הסימון הוצאה מהארכיון""";
}

class InventoryListKindsMessagesHe extends InventoryListKindsMessages {
  final ListKindsMessagesHe _parent;
  const InventoryListKindsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "רשימות מלאי"
  /// ```
  String get title => """רשימות מלאי""";

  /// ```dart
  /// "רשימת מלאי"
  /// ```
  String get name => """רשימת מלאי""";

  /// ```dart
  /// "רשימת מלאי חדשה"
  /// ```
  String get newList => """רשימת מלאי חדשה""";

  /// ```dart
  /// "צוררשימת מלאי"
  /// ```
  String get createTitle => """צוררשימת מלאי""";

  /// ```dart
  /// "ערוךרשימת מלאי"
  /// ```
  String get editTitle => """ערוךרשימת מלאי""";

  /// ```dart
  /// "שכפלרשימת מלאי"
  /// ```
  String get duplicateTitle => """שכפלרשימת מלאי""";

  /// ```dart
  /// "לא ניתן היה לשכפל את רשימת המלאי"
  /// ```
  String get duplicateFailed => """לא ניתן היה לשכפל את רשימת המלאי""";

  /// ```dart
  /// "פעולות רשימת מלאי"
  /// ```
  String get listMenu => """פעולות רשימת מלאי""";

  /// ```dart
  /// "הסררשימת מלאי"
  /// ```
  String get deleteDialogTitle => """הסררשימת מלאי""";

  /// ```dart
  /// "אין רשימות מלאי עדיין"
  /// ```
  String get emptyTitle => """אין רשימות מלאי עדיין""";

  /// ```dart
  /// "צור את רשימת המלאי הראשונה שלך כדי להתחיל להוסיף פריטים."
  /// ```
  String get emptyBody =>
      """צור את רשימת המלאי הראשונה שלך כדי להתחיל להוסיף פריטים.""";

  /// ```dart
  /// "אשפת רשימות מלאי"
  /// ```
  String get trashTitle => """אשפת רשימות מלאי""";

  /// ```dart
  /// "רשימות מלאי שנמחקו יופיעו כאן."
  /// ```
  String get trashEmptyBody => """רשימות מלאי שנמחקו יופיעו כאן.""";

  /// ```dart
  /// "רשימות מלאי בארכיון"
  /// ```
  String get archiveTitle => """רשימות מלאי בארכיון""";

  /// ```dart
  /// "אין רשימות מלאי בארכיון"
  /// ```
  String get archiveEmptyTitle => """אין רשימות מלאי בארכיון""";

  /// ```dart
  /// "רשימות מלאי שהועברו לארכיון יופיעו כאן."
  /// ```
  String get archiveEmptyBody => """רשימות מלאי שהועברו לארכיון יופיעו כאן.""";

  /// ```dart
  /// "פעולה זו תמחק לצמיתות את כל רשימות המלאי שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו."
  /// ```
  String get emptyTrashBody =>
      """פעולה זו תמחק לצמיתות את כל רשימות המלאי שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "רשימת המלאי שוחזרה"
  /// ```
  String get listRestored => """רשימת המלאי שוחזרה""";

  /// ```dart
  /// "רשימת המלאי הועברה לאשפה"
  /// ```
  String get listMovedToTrash => """רשימת המלאי הועברה לאשפה""";

  /// ```dart
  /// "רשימת המלאי הועברה לארכיון"
  /// ```
  String get listArchived => """רשימת המלאי הועברה לארכיון""";

  /// ```dart
  /// "רשימת המלאי הוצאה מהארכיון"
  /// ```
  String get listUnarchived => """רשימת המלאי הוצאה מהארכיון""";

  /// ```dart
  /// "כל רשימות המלאי"
  /// ```
  String get allTitle => """כל רשימות המלאי""";

  /// ```dart
  /// "פריטים מכל רשימות המלאי"
  /// ```
  String get allSubtitle => """פריטים מכל רשימות המלאי""";
}

class TemplateListKindsMessagesHe extends TemplateListKindsMessages {
  final ListKindsMessagesHe _parent;
  const TemplateListKindsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "תבניות"
  /// ```
  String get title => """תבניות""";

  /// ```dart
  /// "תבנית"
  /// ```
  String get name => """תבנית""";

  /// ```dart
  /// "תבנית חדשה"
  /// ```
  String get newList => """תבנית חדשה""";

  /// ```dart
  /// "צורתבנית"
  /// ```
  String get createTitle => """צורתבנית""";

  /// ```dart
  /// "ערוךתבנית"
  /// ```
  String get editTitle => """ערוךתבנית""";

  /// ```dart
  /// "שכפלתבנית"
  /// ```
  String get duplicateTitle => """שכפלתבנית""";

  /// ```dart
  /// "לא ניתן היה לשכפל את התבנית"
  /// ```
  String get duplicateFailed => """לא ניתן היה לשכפל את התבנית""";

  /// ```dart
  /// "פעולות תבנית"
  /// ```
  String get listMenu => """פעולות תבנית""";

  /// ```dart
  /// "הסרתבנית"
  /// ```
  String get deleteDialogTitle => """הסרתבנית""";

  /// ```dart
  /// "אין תבניות עדיין"
  /// ```
  String get emptyTitle => """אין תבניות עדיין""";

  /// ```dart
  /// "צור את התבנית הראשונה שלך כדי להתחיל להוסיף פריטים."
  /// ```
  String get emptyBody =>
      """צור את התבנית הראשונה שלך כדי להתחיל להוסיף פריטים.""";

  /// ```dart
  /// "אשפת תבניות"
  /// ```
  String get trashTitle => """אשפת תבניות""";

  /// ```dart
  /// "תבניות שנמחקו יופיעו כאן."
  /// ```
  String get trashEmptyBody => """תבניות שנמחקו יופיעו כאן.""";

  /// ```dart
  /// "תבניות בארכיון"
  /// ```
  String get archiveTitle => """תבניות בארכיון""";

  /// ```dart
  /// "אין תבניות בארכיון"
  /// ```
  String get archiveEmptyTitle => """אין תבניות בארכיון""";

  /// ```dart
  /// "תבניות שהועברו לארכיון יופיעו כאן."
  /// ```
  String get archiveEmptyBody => """תבניות שהועברו לארכיון יופיעו כאן.""";

  /// ```dart
  /// "פעולה זו תמחק לצמיתות את כל התבניות שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו."
  /// ```
  String get emptyTrashBody =>
      """פעולה זו תמחק לצמיתות את כל התבניות שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "התבנית שוחזרה"
  /// ```
  String get listRestored => """התבנית שוחזרה""";

  /// ```dart
  /// "התבנית הועברה לאשפה"
  /// ```
  String get listMovedToTrash => """התבנית הועברה לאשפה""";

  /// ```dart
  /// "התבנית הועברה לארכיון"
  /// ```
  String get listArchived => """התבנית הועברה לארכיון""";

  /// ```dart
  /// "התבנית הוצאה מהארכיון"
  /// ```
  String get listUnarchived => """התבנית הוצאה מהארכיון""";
}

class TemplatesMessagesHe extends TemplatesMessages {
  final MessagesHe _parent;
  const TemplatesMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הצעות"
  /// ```
  String get suggestionsHeader => """הצעות""";

  /// ```dart
  /// "מתבניות: $names"
  /// ```
  String fromTemplates(String names) => """מתבניות: $names""";

  /// ```dart
  /// ""$name" נוסף מתבנית"
  /// ```
  String addedFromTemplate(String name) => """"$name" נוסף מתבנית""";

  /// ```dart
  /// "לא ניתן היה להוסיף את הפריט מהתבנית"
  /// ```
  String get drawFailed => """לא ניתן היה להוסיף את הפריט מהתבנית""";

  /// ```dart
  /// "תבניות:"
  /// ```
  String get attachedLabel => """תבניות:""";

  /// ```dart
  /// "אין תבניות"
  /// ```
  String get attachedPlaceholder => """אין תבניות""";

  /// ```dart
  /// "הקלדת פריט חדש מציעה פריטים תואמים מהתבניות האלה."
  /// ```
  String get attachedHint =>
      """הקלדת פריט חדש מציעה פריטים תואמים מהתבניות האלה.""";

  /// ```dart
  /// "הקלדת פריט חדש מציעה פריטים תואמים מהתבניות האלה, וגם מ־$names, שמשמשות את כל הרשימות."
  /// ```
  String attachedEveryListHint(String names) =>
      """הקלדת פריט חדש מציעה פריטים תואמים מהתבניות האלה, וגם מ־$names, שמשמשות את כל הרשימות.""";

  /// ```dart
  /// "הצעה ברשימות:"
  /// ```
  String get suggestInLabel => """הצעה ברשימות:""";

  /// ```dart
  /// "כל הרשימות"
  /// ```
  String get everyList => """כל הרשימות""";

  /// ```dart
  /// "אין רשימות"
  /// ```
  String get suggestInPlaceholder => """אין רשימות""";

  /// ```dart
  /// "הקלדת פריט חדש ברשימות האלה מציעה פריטים תואמים מהתבנית הזו. בחירה ב"כל הרשימות" כוללת גם רשימות שייווצרו בהמשך."
  /// ```
  String get suggestInHint =>
      """הקלדת פריט חדש ברשימות האלה מציעה פריטים תואמים מהתבנית הזו. בחירה ב"כל הרשימות" כוללת גם רשימות שייווצרו בהמשך.""";

  /// ```dart
  /// "הוספה אוטומטית של פריטים חדשים מהרשימות המקושרות"
  /// ```
  String get learnItems =>
      """הוספה אוטומטית של פריטים חדשים מהרשימות המקושרות""";

  /// ```dart
  /// "פריט שנוסף לרשימות האלה מועתק לתבנית הזו, אלא אם לתבנית שמקושרת לאותה רשימה כבר יש פריט באותו שם."
  /// ```
  String get learnItemsHint =>
      """פריט שנוסף לרשימות האלה מועתק לתבנית הזו, אלא אם לתבנית שמקושרת לאותה רשימה כבר יש פריט באותו שם.""";

  /// ```dart
  /// "למידה מהרשימות:"
  /// ```
  String get learnLabel => """למידה מהרשימות:""";

  /// ```dart
  /// "לא להוסיף פריטים מהרשימות המקושרות"
  /// ```
  String get learnOff => """לא להוסיף פריטים מהרשימות המקושרות""";

  /// ```dart
  /// "הוספת פריטים חדשים ועדכונם"
  /// ```
  String get updateItems => """הוספת פריטים חדשים ועדכונם""";

  /// ```dart
  /// "פריט שנוסף לרשימות האלה מועתק לתבנית הזו, ושינוי שלו שם משנה את הפריט בתבנית שיש לו אותו שם. כל רשימה שומרת על הכמויות שהיא זוכרת, והכמות שבמלאי של רשימת מלאי לעולם לא מועתקת. פרטים שנמחקו לא מגיעים לתבנית, ותמונה נוספת רק כשלפריט בתבנית אין תמונה. רק מי שיכול לערוך את התבנית הזו משנה אותה כך."
  /// ```
  String get updateItemsHint =>
      """פריט שנוסף לרשימות האלה מועתק לתבנית הזו, ושינוי שלו שם משנה את הפריט בתבנית שיש לו אותו שם. כל רשימה שומרת על הכמויות שהיא זוכרת, והכמות שבמלאי של רשימת מלאי לעולם לא מועתקת. פרטים שנמחקו לא מגיעים לתבנית, ותמונה נוספת רק כשלפריט בתבנית אין תמונה. רק מי שיכול לערוך את התבנית הזו משנה אותה כך.""";

  /// ```dart
  /// "פרטים לעדכון"
  /// ```
  String get updateFieldsLabel => """פרטים לעדכון""";

  /// ```dart
  /// "כל הפרטים"
  /// ```
  String get updateFieldsAll => """כל הפרטים""";

  /// ```dart
  /// "${_plural(count, one: 'פרט אחד', many: '$count פרטים')}"
  /// ```
  String updateFieldsSome(int count) =>
      """${_plural(count, one: 'פרט אחד', many: '$count פרטים')}""";
  UpdateFieldsTemplatesMessagesHe get updateFields =>
      UpdateFieldsTemplatesMessagesHe(this);

  /// ```dart
  /// "עדכון תבנית"
  /// ```
  String get updateTemplate => """עדכון תבנית""";

  /// ```dart
  /// "בחירת התבנית שבה יעודכן „$item"."
  /// ```
  String updatePickHint(String item) => """בחירת התבנית שבה יעודכן „$item".""";

  /// ```dart
  /// "${_plural(count, one: 'פרט אחד שונה', many: '$count פרטים שונים')}"
  /// ```
  String updateDiffering(int count) =>
      """${_plural(count, one: 'פרט אחד שונה', many: '$count פרטים שונים')}""";

  /// ```dart
  /// "אין מה לשנות"
  /// ```
  String get updateNothing => """אין מה לשנות""";

  /// ```dart
  /// "הפריט בתבנית $template כבר זהה לפריט הזה."
  /// ```
  String updateNothingIn(String template) =>
      """הפריט בתבנית $template כבר זהה לפריט הזה.""";

  /// ```dart
  /// "העתקת הפרטים המסומנים של הפריט הזה, כפי שנשמר לאחרונה, אל $template."
  /// ```
  String updateSummary(String template) =>
      """העתקת הפרטים המסומנים של הפריט הזה, כפי שנשמר לאחרונה, אל $template.""";

  /// ```dart
  /// "${_plural(count, one: 'עדכון פרט אחד', many: 'עדכון $count פרטים')}"
  /// ```
  String updateDetails(int count) =>
      """${_plural(count, one: 'עדכון פרט אחד', many: 'עדכון $count פרטים')}""";

  /// ```dart
  /// "אין"
  /// ```
  String get updateEmpty => """אין""";

  /// ```dart
  /// "יש תמונה"
  /// ```
  String get updateHasImage => """יש תמונה""";

  /// ```dart
  /// "$field: $value"
  /// ```
  String updateFieldValue(String field, String value) => """$field: $value""";

  /// ```dart
  /// "סף הזמנה מחדש: $value"
  /// ```
  String updateReorderPoint(String value) => """סף הזמנה מחדש: $value""";

  /// ```dart
  /// "התבנית $template עודכנה"
  /// ```
  String updated(String template) => """התבנית $template עודכנה""";

  /// ```dart
  /// "לא ניתן לעדכן את התבנית"
  /// ```
  String get updateFailed => """לא ניתן לעדכן את התבנית""";

  /// ```dart
  /// "$list ($kind)"
  /// ```
  String listWithKind(String list, String kind) => """$list ($kind)""";

  /// ```dart
  /// "לא ניתן היה לשמור את התבניות המצורפות"
  /// ```
  String get attachFailed => """לא ניתן היה לשמור את התבניות המצורפות""";

  /// ```dart
  /// "מילוי פריטי תבנית מברירות המחדל האלה"
  /// ```
  String get fillLabel => """מילוי פריטי תבנית מברירות המחדל האלה""";

  /// ```dart
  /// "כשפריט נוסף מתבנית, הפרטים שהוא משאיר ריקים מתחילים עם הערכים שלמעלה. כל אחד יכול לשנות זאת בהגדרות האישיות שלו."
  /// ```
  String get fillHint =>
      """כשפריט נוסף מתבנית, הפרטים שהוא משאיר ריקים מתחילים עם הערכים שלמעלה. כל אחד יכול לשנות זאת בהגדרות האישיות שלו.""";

  /// ```dart
  /// "מילוי פריטי תבנית מברירות המחדל לפריטים"
  /// ```
  String get fillPrefLabel => """מילוי פריטי תבנית מברירות המחדל לפריטים""";

  /// ```dart
  /// "כשמוסיפים פריט מתבנית, הפרטים שהוא משאיר ריקים מתמלאים מברירות המחדל לפריטים של הרשימה. כל רשימה יכולה לכבות זאת בברירות המחדל לפריטים שלה."
  /// ```
  String get fillPrefHint =>
      """כשמוסיפים פריט מתבנית, הפרטים שהוא משאיר ריקים מתמלאים מברירות המחדל לפריטים של הרשימה. כל רשימה יכולה לכבות זאת בברירות המחדל לפריטים שלה.""";
  FillPrefNamesTemplatesMessagesHe get fillPrefNames =>
      FillPrefNamesTemplatesMessagesHe(this);

  /// ```dart
  /// "לא ניתן היה לשמור את ההגדרה"
  /// ```
  String get fillPrefFailed => """לא ניתן היה לשמור את ההגדרה""";

  /// ```dart
  /// "החלה על רשימה"
  /// ```
  String get applyToList => """החלה על רשימה""";

  /// ```dart
  /// "החלת תבנית"
  /// ```
  String get applyTemplate => """החלת תבנית""";

  /// ```dart
  /// "מצורפות לרשימה הזו"
  /// ```
  String get attachedTemplates => """מצורפות לרשימה הזו""";

  /// ```dart
  /// "תבניות אחרות"
  /// ```
  String get otherTemplates => """תבניות אחרות""";

  /// ```dart
  /// "אין רשימות סימון או רשימות מלאי שאפשר להחיל עליהן את התבנית הזו."
  /// ```
  String get noTargets =>
      """אין רשימות סימון או רשימות מלאי שאפשר להחיל עליהן את התבנית הזו.""";

  /// ```dart
  /// "אין פריטים בתבנית הזו."
  /// ```
  String get noItems => """אין פריטים בתבנית הזו.""";

  /// ```dart
  /// "כבר ברשימה"
  /// ```
  String get alreadyOnList => """כבר ברשימה""";

  /// ```dart
  /// "העתקת הפריטים המסומנים מ־$template אל $list."
  /// ```
  String reviewSummary(String template, String list) =>
      """העתקת הפריטים המסומנים מ־$template אל $list.""";

  /// ```dart
  /// "${_plural(count, one: 'החלת פריט אחד', many: 'החלת $count פריטים')}"
  /// ```
  String applyItems(int count) =>
      """${_plural(count, one: 'החלת פריט אחד', many: 'החלת $count פריטים')}""";

  /// ```dart
  /// "${_plural(count, one: 'נוסף פריט אחד אל $list', many: 'נוספו $count פריטים אל $list')}"
  /// ```
  String appliedAdded(int count, String list) =>
      """${_plural(count, one: 'נוסף פריט אחד אל $list', many: 'נוספו $count פריטים אל $list')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד כבר היה ב־$list והוחזר', many: '$count פריטים כבר היו ב־$list והוחזרו')}"
  /// ```
  String appliedReused(int count, String list) =>
      """${_plural(count, one: 'פריט אחד כבר היה ב־$list והוחזר', many: '$count פריטים כבר היו ב־$list והוחזרו')}""";

  /// ```dart
  /// "$list: $added נוספו, $reused הוחזרו"
  /// ```
  String appliedMixed(String list, int added, int reused) =>
      """$list: $added נוספו, $reused הוחזרו""";

  /// ```dart
  /// "לא ניתן היה להחיל את התבנית"
  /// ```
  String get applyFailed => """לא ניתן היה להחיל את התבנית""";

  /// ```dart
  /// "לא ניתן היה לטעון את התבניות"
  /// ```
  String get loadFailed => """לא ניתן היה לטעון את התבניות""";

  /// ```dart
  /// "חזרה"
  /// ```
  String get back => """חזרה""";
}

class UpdateFieldsTemplatesMessagesHe extends UpdateFieldsTemplatesMessages {
  final TemplatesMessagesHe _parent;
  const UpdateFieldsTemplatesMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "כמות"
  /// ```
  String get quantity => """כמות""";

  /// ```dart
  /// "קטגוריה"
  /// ```
  String get category => """קטגוריה""";

  /// ```dart
  /// "תיאור"
  /// ```
  String get description => """תיאור""";

  /// ```dart
  /// "חנויות"
  /// ```
  String get stores => """חנויות""";

  /// ```dart
  /// "מחירים"
  /// ```
  String get prices => """מחירים""";

  /// ```dart
  /// "תוויות"
  /// ```
  String get labels => """תוויות""";

  /// ```dart
  /// "ברקוד"
  /// ```
  String get barcode => """ברקוד""";

  /// ```dart
  /// "תמונה"
  /// ```
  String get image => """תמונה""";

  /// ```dart
  /// "שדות מותאמים אישית"
  /// ```
  String get customFields => """שדות מותאמים אישית""";

  /// ```dart
  /// "חזרה"
  /// ```
  String get recurrence => """חזרה""";

  /// ```dart
  /// "הגדרות מלאי"
  /// ```
  String get stock => """הגדרות מלאי""";
}

class FillPrefNamesTemplatesMessagesHe extends FillPrefNamesTemplatesMessages {
  final TemplatesMessagesHe _parent;
  const FillPrefNamesTemplatesMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "לפי כל רשימה"
  /// ```
  String get list => """לפי כל רשימה""";

  /// ```dart
  /// "תמיד למלא"
  /// ```
  String get always => """תמיד למלא""";

  /// ```dart
  /// "אף פעם לא למלא"
  /// ```
  String get never => """אף פעם לא למלא""";
}

class StockMessagesHe extends StockMessages {
  final MessagesHe _parent;
  const StockMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "במלאי"
  /// ```
  String get inStock => """במלאי""";

  /// ```dart
  /// "מלא"
  /// ```
  String get full => """מלא""";

  /// ```dart
  /// "נמוך"
  /// ```
  String get low => """נמוך""";

  /// ```dart
  /// "אזל"
  /// ```
  String get out => """אזל""";

  /// ```dart
  /// "נמוך · לקנות $amount"
  /// ```
  String lowBuy(String amount) => """נמוך · לקנות $amount""";

  /// ```dart
  /// "אזל · לקנות $amount"
  /// ```
  String outBuy(String amount) => """אזל · לקנות $amount""";

  /// ```dart
  /// "אין יעד"
  /// ```
  String get noTarget => """אין יעד""";

  /// ```dart
  /// "אין כמות"
  /// ```
  String get noAmount => """אין כמות""";

  /// ```dart
  /// "פג תוקף ב-$date"
  /// ```
  String expiredOn(String date) => """פג תוקף ב-$date""";

  /// ```dart
  /// "פג תוקף ב-$date · לקנות $amount"
  /// ```
  String expiredOnBuy(String date, String amount) =>
      """פג תוקף ב-$date · לקנות $amount""";

  /// ```dart
  /// "פג תוקף היום"
  /// ```
  String get expiresToday => """פג תוקף היום""";

  /// ```dart
  /// "פג תוקף היום · לקנות $amount"
  /// ```
  String expiresTodayBuy(String amount) => """פג תוקף היום · לקנות $amount""";

  /// ```dart
  /// "פג תוקף מחר"
  /// ```
  String get expiresTomorrow => """פג תוקף מחר""";

  /// ```dart
  /// "פג תוקף מחר · לקנות $amount"
  /// ```
  String expiresTomorrowBuy(String amount) => """פג תוקף מחר · לקנות $amount""";

  /// ```dart
  /// "${_plural(count, one: 'פג תוקף בעוד יום אחד', many: 'פג תוקף בעוד $count ימים')}"
  /// ```
  String expiresInDays(int count) =>
      """${_plural(count, one: 'פג תוקף בעוד יום אחד', many: 'פג תוקף בעוד $count ימים')}""";

  /// ```dart
  /// "${_plural(count, one: 'פג תוקף בעוד יום אחד · לקנות $amount', many: 'פג תוקף בעוד $count ימים · לקנות $amount')}"
  /// ```
  String expiresInDaysBuy(int count, String amount) =>
      """${_plural(count, one: 'פג תוקף בעוד יום אחד · לקנות $amount', many: 'פג תוקף בעוד $count ימים · לקנות $amount')}""";

  /// ```dart
  /// "בתוקף עד $date"
  /// ```
  String goodUntil(String date) => """בתוקף עד $date""";

  /// ```dart
  /// "$onHand / $target"
  /// ```
  String amount(String onHand, String target) => """$onHand / $target""";

  /// ```dart
  /// "הפחתת הכמות הקיימת"
  /// ```
  String get decrease => """הפחתת הכמות הקיימת""";

  /// ```dart
  /// "הגדלת הכמות הקיימת"
  /// ```
  String get increase => """הגדלת הכמות הקיימת""";

  /// ```dart
  /// "כמות קיימת"
  /// ```
  String get onHandEdit => """כמות קיימת""";

  /// ```dart
  /// "רמת מלאי: $level"
  /// ```
  String levelButton(String level) => """רמת מלאי: $level""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד צריך חידוש מלאי', many: '$count פריטים צריכים חידוש מלאי')}"
  /// ```
  String needsRestockCount(int count) =>
      """${_plural(count, one: 'פריט אחד צריך חידוש מלאי', many: '$count פריטים צריכים חידוש מלאי')}""";

  /// ```dart
  /// "מלאי"
  /// ```
  String get filter => """מלאי""";

  /// ```dart
  /// "כל הפריטים"
  /// ```
  String get filterAll => """כל הפריטים""";

  /// ```dart
  /// "צריך חידוש מלאי"
  /// ```
  String get filterNeedsRestock => """צריך חידוש מלאי""";

  /// ```dart
  /// "במלאי"
  /// ```
  String get filterInStock => """במלאי""";

  /// ```dart
  /// "לא ניתן היה לשמור את שינוי המלאי. רשימת המלאי מציגה כעת את מה שיש בשרת."
  /// ```
  String get writeRefused =>
      """לא ניתן היה לשמור את שינוי המלאי. רשימת המלאי מציגה כעת את מה שיש בשרת.""";
  SettingsStockMessagesHe get settings => SettingsStockMessagesHe(this);
  CardStockMessagesHe get card => CardStockMessagesHe(this);
  ExpiryStockMessagesHe get expiry => ExpiryStockMessagesHe(this);
  ComposeStockMessagesHe get compose => ComposeStockMessagesHe(this);

  /// ```dart
  /// "לרשימת המלאי הזו אין רשימת סימון לחידוש מלאי, ולכן הפריטים האלה רק מסומנים כאן. אפשר לבחור אחת בהגדרות רשימת המלאי."
  /// ```
  String get noRestockChecklist =>
      """לרשימת המלאי הזו אין רשימת סימון לחידוש מלאי, ולכן הפריטים האלה רק מסומנים כאן. אפשר לבחור אחת בהגדרות רשימת המלאי.""";

  /// ```dart
  /// "חידוש תפוגה ← $date"
  /// ```
  String renewChip(String date) => """חידוש תפוגה ← $date""";

  /// ```dart
  /// "חידוש תפוגה"
  /// ```
  String get renewAction => """חידוש תפוגה""";

  /// ```dart
  /// "סיכום מלאי יומי"
  /// ```
  String get summaryPref => """סיכום מלאי יומי""";

  /// ```dart
  /// "פעם ביום, מה נגמר או התחיל להתקרב לתפוגה ברשימות המלאי של הבית הזה."
  /// ```
  String get summaryPrefHint =>
      """פעם ביום, מה נגמר או התחיל להתקרב לתפוגה ברשימות המלאי של הבית הזה.""";

  /// ```dart
  /// "לא ניתן היה לשמור את הגדרת סיכום המלאי."
  /// ```
  String get summaryPrefFailed => """לא ניתן היה לשמור את הגדרת סיכום המלאי.""";
  LinksStockMessagesHe get links => LinksStockMessagesHe(this);
  RestockStockMessagesHe get restock => RestockStockMessagesHe(this);
}

class SettingsStockMessagesHe extends SettingsStockMessages {
  final StockMessagesHe _parent;
  const SettingsStockMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הגדרות רשימת המלאי"
  /// ```
  String get action => """הגדרות רשימת המלאי""";

  /// ```dart
  /// "התראות תפוגה ורשימת ההשלמה"
  /// ```
  String get summary => """התראות תפוגה ורשימת ההשלמה""";

  /// ```dart
  /// "הגדרות רשימת המלאי"
  /// ```
  String get title => """הגדרות רשימת המלאי""";

  /// ```dart
  /// "שם"
  /// ```
  String get name => """שם""";

  /// ```dart
  /// "סמל, צבע ושיתוף פועלים כמו ברשימות סימון."
  /// ```
  String get nameHint => """סמל, צבע ושיתוף פועלים כמו ברשימות סימון.""";

  /// ```dart
  /// "התראת תפוגה"
  /// ```
  String get expiryWarning => """התראת תפוגה""";

  /// ```dart
  /// "התראה $days ימים לפני התפוגה"
  /// ```
  String warnBefore(String days) => """התראה $days ימים לפני התפוגה""";

  /// ```dart
  /// "ימים לפני התפוגה"
  /// ```
  String get daysBefore => """ימים לפני התפוגה""";

  /// ```dart
  /// "יש להזין 0 כדי לקבל התראה ביום התפוגה עצמו."
  /// ```
  String get warnHint => """יש להזין 0 כדי לקבל התראה ביום התפוגה עצמו.""";

  /// ```dart
  /// "רשימת סימון לחידוש מלאי"
  /// ```
  String get restockChecklist => """רשימת סימון לחידוש מלאי""";

  /// ```dart
  /// "ללא"
  /// ```
  String get restockNone => """ללא""";

  /// ```dart
  /// "פריטים שנגמרים או מתקרבים לתפוגה נוספים לרשימת הסימון הזו."
  /// ```
  String get restockSetHint =>
      """פריטים שנגמרים או מתקרבים לתפוגה נוספים לרשימת הסימון הזו.""";

  /// ```dart
  /// "בלעדיה, פריטים נמוכים או שמתקרבים לתפוגה רק מסומנים כאן."
  /// ```
  String get restockUnsetHint =>
      """בלעדיה, פריטים נמוכים או שמתקרבים לתפוגה רק מסומנים כאן.""";

  /// ```dart
  /// "התראות"
  /// ```
  String get notifications => """התראות""";

  /// ```dart
  /// "סיכום מלאי יומי"
  /// ```
  String get stockSummary => """סיכום מלאי יומי""";

  /// ```dart
  /// "פעם ביום, לספר לחברים מה נגמר או התחיל להתקרב לתפוגה כאן. כל חבר יכול גם לכבות זאת בהגדרות האישיות."
  /// ```
  String get stockSummaryHint =>
      """פעם ביום, לספר לחברים מה נגמר או התחיל להתקרב לתפוגה כאן. כל חבר יכול גם לכבות זאת בהגדרות האישיות.""";

  /// ```dart
  /// "ביטול"
  /// ```
  String get cancel => """ביטול""";

  /// ```dart
  /// "שמירה"
  /// ```
  String get save => """שמירה""";
}

class CardStockMessagesHe extends CardStockMessages {
  final StockMessagesHe _parent;
  const CardStockMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "מלאי"
  /// ```
  String get title => """מלאי""";

  /// ```dart
  /// "מצב מלאי"
  /// ```
  String get mode => """מצב מלאי""";

  /// ```dart
  /// "כמות"
  /// ```
  String get count => """כמות""";

  /// ```dart
  /// "רמה"
  /// ```
  String get level => """רמה""";

  /// ```dart
  /// "מעקב אחר כמה יש לך, למשל 4 מתוך 12 ביצים."
  /// ```
  String get countHint => """מעקב אחר כמה יש לך, למשל 4 מתוך 12 ביצים.""";

  /// ```dart
  /// "מעקב כמלא, נמוך או אזל, למשל קמח או תבלינים."
  /// ```
  String get levelHint => """מעקב כמלא, נמוך או אזל, למשל קמח או תבלינים.""";

  /// ```dart
  /// "קיים"
  /// ```
  String get onHand => """קיים""";

  /// ```dart
  /// "למשל 4"
  /// ```
  String get onHandPlaceholder => """למשל 4""";

  /// ```dart
  /// "יעד"
  /// ```
  String get target => """יעד""";

  /// ```dart
  /// "למשל 12 ביצים"
  /// ```
  String get targetPlaceholder => """למשל 12 ביצים""";

  /// ```dart
  /// "סף הזמנה מחדש"
  /// ```
  String get reorderPoint => """סף הזמנה מחדש""";

  /// ```dart
  /// "למשל 4"
  /// ```
  String get reorderPlaceholder => """למשל 4""";

  /// ```dart
  /// "רמת מלאי"
  /// ```
  String get stockLevel => """רמת מלאי""";

  /// ```dart
  /// "כמות לחידוש"
  /// ```
  String get restockAmount => """כמות לחידוש""";

  /// ```dart
  /// "למשל שקית של 1 ק״ג"
  /// ```
  String get restockPlaceholder => """למשל שקית של 1 ק״ג""";

  /// ```dart
  /// "הומר: רמה $level, כמות לחידוש "$amount"."
  /// ```
  String convertedLevelAmount(String level, String amount) =>
      """הומר: רמה $level, כמות לחידוש "$amount".""";

  /// ```dart
  /// "הומר: רמה $level."
  /// ```
  String convertedLevel(String level) => """הומר: רמה $level.""";

  /// ```dart
  /// "הומר: קיים "$onHand", יעד "$target"."
  /// ```
  String convertedCount(String onHand, String target) =>
      """הומר: קיים "$onHand", יעד "$target".""";

  /// ```dart
  /// "הומר: יעד "$target". יש להזין את הכמות הקיימת."
  /// ```
  String convertedTargetOnly(String target) =>
      """הומר: יעד "$target". יש להזין את הכמות הקיימת.""";

  /// ```dart
  /// "הומר לכמות. יש להזין את הכמות הקיימת ויעד."
  /// ```
  String get convertedBlank => """הומר לכמות. יש להזין את הכמות הקיימת ויעד.""";

  /// ```dart
  /// "פג תוקף: לקנות $amount."
  /// ```
  String statusExpiredBuy(String amount) => """פג תוקף: לקנות $amount.""";

  /// ```dart
  /// "פג תוקף."
  /// ```
  String get statusExpired => """פג תוקף.""";

  /// ```dart
  /// "תוקף עומד לפוג: לקנות $amount."
  /// ```
  String statusExpiringBuy(String amount) =>
      """תוקף עומד לפוג: לקנות $amount.""";

  /// ```dart
  /// "תוקף עומד לפוג."
  /// ```
  String get statusExpiring => """תוקף עומד לפוג.""";

  /// ```dart
  /// "נמוך: לקנות $amount."
  /// ```
  String statusLowBuy(String amount) => """נמוך: לקנות $amount.""";

  /// ```dart
  /// "נמוך."
  /// ```
  String get statusLow => """נמוך.""";

  /// ```dart
  /// "אזל: לקנות $amount."
  /// ```
  String statusOutBuy(String amount) => """אזל: לקנות $amount.""";

  /// ```dart
  /// "אזל."
  /// ```
  String get statusOut => """אזל.""";

  /// ```dart
  /// "אין יעד: יש להגדיר כמה רוצים שיהיה, כדי ש־Pantry ידע מתי זה עומד להיגמר."
  /// ```
  String get noTargetHint =>
      """אין יעד: יש להגדיר כמה רוצים שיהיה, כדי ש־Pantry ידע מתי זה עומד להיגמר.""";

  /// ```dart
  /// "אין כמות: יש להזין כמה יש, כדי ש־Pantry ידע מתי זה עומד להיגמר."
  /// ```
  String get noAmountHint =>
      """אין כמות: יש להזין כמה יש, כדי ש־Pantry ידע מתי זה עומד להיגמר.""";

  /// ```dart
  /// "במלאי."
  /// ```
  String get statusInStock => """במלאי.""";

  /// ```dart
  /// "כשלא נבחר מצב מלאי, נעשה שימוש בברירת המחדל של רשימת המלאי."
  /// ```
  String get templateDefaultMode =>
      """כשלא נבחר מצב מלאי, נעשה שימוש בברירת המחדל של רשימת המלאי.""";

  /// ```dart
  /// "כשהוא נוסף לרשימת מלאי, הוא מתחיל מלא עם $amount קיים."
  /// ```
  String templateStartsCount(String amount) =>
      """כשהוא נוסף לרשימת מלאי, הוא מתחיל מלא עם $amount קיים.""";

  /// ```dart
  /// "כשהוא נוסף לרשימת מלאי, הוא מתחיל במצב מלא ומתחדש ב-$amount."
  /// ```
  String templateStartsLevelAmount(String amount) =>
      """כשהוא נוסף לרשימת מלאי, הוא מתחיל במצב מלא ומתחדש ב-$amount.""";

  /// ```dart
  /// "כשהוא נוסף לרשימת מלאי, הוא מתחיל במצב מלא."
  /// ```
  String get templateStartsLevel =>
      """כשהוא נוסף לרשימת מלאי, הוא מתחיל במצב מלא.""";

  /// ```dart
  /// "כשהוא נוסף לרשימת מלאי ללא יעד, הוא לא נספר."
  /// ```
  String get templateUncounted =>
      """כשהוא נוסף לרשימת מלאי ללא יעד, הוא לא נספר.""";
}

class ExpiryStockMessagesHe extends ExpiryStockMessages {
  final StockMessagesHe _parent;
  const ExpiryStockMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "תפוגה"
  /// ```
  String get title => """תפוגה""";

  /// ```dart
  /// "איך פג תוקף הפריט"
  /// ```
  String get mode => """איך פג תוקף הפריט""";

  /// ```dart
  /// "ללא"
  /// ```
  String get none => """ללא""";

  /// ```dart
  /// "תאריך"
  /// ```
  String get date => """תאריך""";

  /// ```dart
  /// "נשמר N ימים"
  /// ```
  String get keeps => """נשמר N ימים""";

  /// ```dart
  /// "תאריך תפוגה"
  /// ```
  String get expiryDate => """תאריך תפוגה""";

  /// ```dart
  /// "ימים שהוא נשמר"
  /// ```
  String get daysItKeeps => """ימים שהוא נשמר""";

  /// ```dart
  /// "פג תוקף ב-$date."
  /// ```
  String expiredSummary(String date) => """פג תוקף ב-$date.""";

  /// ```dart
  /// "בתוקף עד $date."
  /// ```
  String goodUntilSummary(String date) => """בתוקף עד $date.""";

  /// ```dart
  /// "${_plural(count, one: 'כל חידוש מלאי מאריך את התוקף ליום אחד מאותו יום.', many: 'כל חידוש מלאי מאריך את התוקף ל-$count ימים מאותו יום.')}"
  /// ```
  String renews(int count) =>
      """${_plural(count, one: 'כל חידוש מלאי מאריך את התוקף ליום אחד מאותו יום.', many: 'כל חידוש מלאי מאריך את התוקף ל-$count ימים מאותו יום.')}""";

  /// ```dart
  /// "${_plural(count, one: 'כשהוא נוסף לרשימת מלאי, תוקפו פג יום אחד לאחר מכן.', many: 'כשהוא נוסף לרשימת מלאי, תוקפו פג $count ימים לאחר מכן.')}"
  /// ```
  String templateExpires(int count) =>
      """${_plural(count, one: 'כשהוא נוסף לרשימת מלאי, תוקפו פג יום אחד לאחר מכן.', many: 'כשהוא נוסף לרשימת מלאי, תוקפו פג $count ימים לאחר מכן.')}""";

  /// ```dart
  /// "תפוגה"
  /// ```
  String get chip => """תפוגה""";

  /// ```dart
  /// "יפוג ב-$date"
  /// ```
  String chipExpires(String date) => """יפוג ב-$date""";

  /// ```dart
  /// "פג תוקף ב-$date"
  /// ```
  String chipExpired(String date) => """פג תוקף ב-$date""";

  /// ```dart
  /// "${_plural(count, one: 'נשמר יום אחד', many: 'נשמר $count ימים')}"
  /// ```
  String chipKeeps(int count) =>
      """${_plural(count, one: 'נשמר יום אחד', many: 'נשמר $count ימים')}""";
}

class ComposeStockMessagesHe extends ComposeStockMessages {
  final StockMessagesHe _parent;
  const ComposeStockMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "מלאי"
  /// ```
  String get chip => """מלאי""";

  /// ```dart
  /// "כמות"
  /// ```
  String get count => """כמות""";

  /// ```dart
  /// "רמה"
  /// ```
  String get level => """רמה""";

  /// ```dart
  /// "רמה · $amount"
  /// ```
  String levelAmount(String amount) => """רמה · $amount""";

  /// ```dart
  /// "יעד: $target"
  /// ```
  String targetValue(String target) => """יעד: $target""";

  /// ```dart
  /// "מלא כשריק"
  /// ```
  String get fullWhenEmpty => """מלא כשריק""";
}

class LinksStockMessagesHe extends LinksStockMessages {
  final StockMessagesHe _parent;
  const LinksStockMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "רשימת קניות"
  /// ```
  String get caption => """רשימת קניות""";

  /// ```dart
  /// "מקושר ל$row ב$list"
  /// ```
  String tooltipLinked(String row, String list) => """מקושר ל$row ב$list""";

  /// ```dart
  /// "${_plural(count, one: 'לא מקושר: התאמה אחת, יש לבחור', many: 'לא מקושר: $count התאמות, יש לבחור אחת')}"
  /// ```
  String tooltipNeedsPick(int count) =>
      """${_plural(count, one: 'לא מקושר: התאמה אחת, יש לבחור', many: 'לא מקושר: $count התאמות, יש לבחור אחת')}""";

  /// ```dart
  /// "עדיין לא מקושר: יתווסף לרשימת הקניות כשיהיה נמוך"
  /// ```
  String get tooltipAutoOn =>
      """עדיין לא מקושר: יתווסף לרשימת הקניות כשיהיה נמוך""";

  /// ```dart
  /// "לא מקושר: לעולם לא יתווסף לרשימת קניות"
  /// ```
  String get tooltipAutoOff => """לא מקושר: לעולם לא יתווסף לרשימת קניות""";

  /// ```dart
  /// "$row ב$list · $state"
  /// ```
  String rowOnList(String row, String list, String state) =>
      """$row ב$list · $state""";

  /// ```dart
  /// "פתוח"
  /// ```
  String get stateOpen => """פתוח""";

  /// ```dart
  /// "מסומן"
  /// ```
  String get stateChecked => """מסומן""";

  /// ```dart
  /// "בארכיון"
  /// ```
  String get stateArchived => """בארכיון""";

  /// ```dart
  /// "בסל המחזור"
  /// ```
  String get stateTrashed => """בסל המחזור""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String stateQuantity(String quantity) => """× $quantity""";

  /// ```dart
  /// "ביטול קישור"
  /// ```
  String get unlink => """ביטול קישור""";

  /// ```dart
  /// "איזה מהם?"
  /// ```
  String get whichOne => """איזה מהם?""";

  /// ```dart
  /// "$row, $list, $state"
  /// ```
  String candidate(String row, String list, String state) =>
      """$row, $list, $state""";

  /// ```dart
  /// "להוסיף לרשימת הקניות כשנמוך"
  /// ```
  String get autoLink => """להוסיף לרשימת הקניות כשנמוך""";

  /// ```dart
  /// "קישור ידני"
  /// ```
  String get linkByHand => """קישור ידני""";

  /// ```dart
  /// "${_plural(count, one: 'לא מקושר · התאמה אחת, יש לבחור', many: 'לא מקושר · $count התאמות, יש לבחור אחת')}"
  /// ```
  String chipNeedsPick(int count) =>
      """${_plural(count, one: 'לא מקושר · התאמה אחת, יש לבחור', many: 'לא מקושר · $count התאמות, יש לבחור אחת')}""";

  /// ```dart
  /// "לא מתווסף לרשימת קניות"
  /// ```
  String get chipNotAdded => """לא מתווסף לרשימת קניות""";

  /// ```dart
  /// "מקושר ל$row ב$list · $state"
  /// ```
  String cardLinked(String row, String list, String state) =>
      """מקושר ל$row ב$list · $state""";

  /// ```dart
  /// "קישור לפריט אחר …"
  /// ```
  String get linkDifferent => """קישור לפריט אחר …""";

  /// ```dart
  /// "כשהפריט נגמר או מתקרב לתפוגה, הוא חוזר לרשימה הזו."
  /// ```
  String get linkedHint =>
      """כשהפריט נגמר או מתקרב לתפוגה, הוא חוזר לרשימה הזו.""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד מתאים', many: '$count פריטים מתאימים')}"
  /// ```
  String matches(int count) =>
      """${_plural(count, one: 'פריט אחד מתאים', many: '$count פריטים מתאימים')}""";

  /// ```dart
  /// "$matches ברשימת הסימון לחידוש מלאי. איזה מהם זה?"
  /// ```
  String matchesQuestion(String matches) =>
      """$matches ברשימת הסימון לחידוש מלאי. איזה מהם זה?""";

  /// ```dart
  /// "קישור"
  /// ```
  String get link => """קישור""";

  /// ```dart
  /// "מוצא או מוסיף את "$item" ב$list כשצריך."
  /// ```
  String autoHintOn(String item, String list) =>
      """מוצא או מוסיף את "$item" ב$list כשצריך.""";

  /// ```dart
  /// "יש לבחור רשימת סימון לחידוש מלאי בהגדרות רשימת המלאי כדי למצוא או להוסיף שם את הפריט."
  /// ```
  String get autoHintNoChecklist =>
      """יש לבחור רשימת סימון לחידוש מלאי בהגדרות רשימת המלאי כדי למצוא או להוסיף שם את הפריט.""";

  /// ```dart
  /// "הפריט הזה רק מסומן כאן כשהוא נמוך."
  /// ```
  String get autoHintOff => """הפריט הזה רק מסומן כאן כשהוא נמוך.""";

  /// ```dart
  /// "קישור לפריט …"
  /// ```
  String get linkToItem => """קישור לפריט …""";

  /// ```dart
  /// "הוספה לרשימת קניות …"
  /// ```
  String get addToList => """הוספה לרשימת קניות …""";

  /// ```dart
  /// "לאיזו רשימה להוסיף?"
  /// ```
  String get addToListTitle => """לאיזו רשימה להוסיף?""";

  /// ```dart
  /// "לא ניתן היה להוסיף לרשימה"
  /// ```
  String get addToListFailed => """לא ניתן היה להוסיף לרשימה""";

  /// ```dart
  /// "קישור לפריט ברשימת סימון"
  /// ```
  String get pickerTitle => """קישור לפריט ברשימת סימון""";

  /// ```dart
  /// "פריט ברשימת סימון"
  /// ```
  String get pickerField => """פריט ברשימת סימון""";

  /// ```dart
  /// "חיפוש פריטים ברשימות סימון …"
  /// ```
  String get pickerSearch => """חיפוש פריטים ברשימות סימון …""";

  /// ```dart
  /// "מחפש …"
  /// ```
  String get pickerSearching => """מחפש …""";

  /// ```dart
  /// "לא נמצאו פריטים"
  /// ```
  String get pickerEmpty => """לא נמצאו פריטים""";

  /// ```dart
  /// "$row — $list"
  /// ```
  String pickerRow(String row, String list) => """$row — $list""";

  /// ```dart
  /// "בארכיון"
  /// ```
  String get pickerArchived => """בארכיון""";

  /// ```dart
  /// "לא ניתן היה לטעון פריטים. יש לבדוק את החיבור ולנסות שוב."
  /// ```
  String get pickerFailed =>
      """לא ניתן היה לטעון פריטים. יש לבדוק את החיבור ולנסות שוב.""";

  /// ```dart
  /// "ביטול"
  /// ```
  String get cancel => """ביטול""";
}

class RestockStockMessagesHe extends RestockStockMessages {
  final StockMessagesHe _parent;
  const RestockStockMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "$what נוסף ל$list"
  /// ```
  String added(String what, String list) => """$what נוסף ל$list""";

  /// ```dart
  /// "שוב ב$list: $row × $quantity"
  /// ```
  String revivedQuantity(String list, String row, String quantity) =>
      """שוב ב$list: $row × $quantity""";

  /// ```dart
  /// "שוב ב$list: $row"
  /// ```
  String revived(String list, String row) => """שוב ב$list: $row""";

  /// ```dart
  /// "$list: $row עכשיו × $quantity"
  /// ```
  String changed(String list, String row, String quantity) =>
      """$list: $row עכשיו × $quantity""";

  /// ```dart
  /// "$row ב$list מוצמד על × $quantity"
  /// ```
  String pinnedAt(String row, String list, String quantity) =>
      """$row ב$list מוצמד על × $quantity""";

  /// ```dart
  /// "$row ב$list מוצמד"
  /// ```
  String pinned(String row, String list) => """$row ב$list מוצמד""";

  /// ```dart
  /// "כבר לא נחוץ: $row ב$list"
  /// ```
  String recovered(String row, String list) => """כבר לא נחוץ: $row ב$list""";

  /// ```dart
  /// "$item קושר ל$row ב$list"
  /// ```
  String linked(String item, String row, String list) =>
      """$item קושר ל$row ב$list""";

  /// ```dart
  /// "הקישור של $item ל$row ב$list בוטל. הוא לא יתווסף לרשימת קניות."
  /// ```
  String unlinked(String item, String row, String list) =>
      """הקישור של $item ל$row ב$list בוטל. הוא לא יתווסף לרשימת קניות.""";

  /// ```dart
  /// "${_plural(count, one: '$item מתאים לפריט אחד ב$list. יש לבחור אחד לקישור.', many: '$item מתאים ל-$count פריטים ב$list. יש לבחור אחד לקישור.')}"
  /// ```
  String severalMatches(String item, int count, String list) =>
      """${_plural(count, one: '$item מתאים לפריט אחד ב$list. יש לבחור אחד לקישור.', many: '$item מתאים ל-$count פריטים ב$list. יש לבחור אחד לקישור.')}""";

  /// ```dart
  /// "חודש מלאי: $parts"
  /// ```
  String restocked(String parts) => """חודש מלאי: $parts""";

  /// ```dart
  /// "הוחלף: $parts"
  /// ```
  String replaced(String parts) => """הוחלף: $parts""";

  /// ```dart
  /// "חודש מלאי: $restock; הוחלף: $replace"
  /// ```
  String restockedReplaced(String restock, String replace) =>
      """חודש מלאי: $restock; הוחלף: $replace""";

  /// ```dart
  /// "בוטל: חידוש מלאי $parts"
  /// ```
  String undidRestocked(String parts) => """בוטל: חידוש מלאי $parts""";

  /// ```dart
  /// "בוטל: החלפה $parts"
  /// ```
  String undidReplaced(String parts) => """בוטל: החלפה $parts""";

  /// ```dart
  /// "בוטל: חידוש מלאי $restock; החלפה $replace"
  /// ```
  String undidRestockedReplaced(String restock, String replace) =>
      """בוטל: חידוש מלאי $restock; החלפה $replace""";

  /// ```dart
  /// "$item ($inventory) +$amount"
  /// ```
  String partAdded(String item, String inventory, String amount) =>
      """$item ($inventory) +$amount""";

  /// ```dart
  /// "$item ($inventory) למלא"
  /// ```
  String partFull(String item, String inventory) =>
      """$item ($inventory) למלא""";

  /// ```dart
  /// "$item ($inventory) ×$amount"
  /// ```
  String partReplaced(String item, String inventory, String amount) =>
      """$item ($inventory) ×$amount""";

  /// ```dart
  /// "$item ($inventory), מלא"
  /// ```
  String partReplacedFull(String item, String inventory) =>
      """$item ($inventory), מלא""";

  /// ```dart
  /// "$restock · ביטול הסימון יבטל"
  /// ```
  String uncheckToUndo(String restock) => """$restock · ביטול הסימון יבטל""";

  /// ```dart
  /// "$item ($inventory)"
  /// ```
  String source(String item, String inventory) => """$item ($inventory)""";

  /// ```dart
  /// "מחדש מלאי: $items"
  /// ```
  String restocks(String items) => """מחדש מלאי: $items""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String pinnedChip(String quantity) => """× $quantity""";

  /// ```dart
  /// "מוצמד"
  /// ```
  String get pinnedChipBare => """מוצמד""";

  /// ```dart
  /// "מוצמד, המלאי לא משנה אותו. הקשה מבטלת את ההצמדה."
  /// ```
  String get pinnedChipTooltip =>
      """מוצמד, המלאי לא משנה אותו. הקשה מבטלת את ההצמדה.""";

  /// ```dart
  /// "כבר לא נחוץ"
  /// ```
  String get noLongerNeeded => """כבר לא נחוץ""";
}

class NotesWallMessagesHe extends NotesWallMessages {
  final MessagesHe _parent;
  const NotesWallMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "אין הערות עדיין."
  /// ```
  String get noNotes => """אין הערות עדיין.""";

  /// ```dart
  /// "טעינת ההערות נכשלה."
  /// ```
  String get failedToLoad => """טעינת ההערות נכשלה.""";

  /// ```dart
  /// "שמירת ההערה נכשלה."
  /// ```
  String get saveFailed => """שמירת ההערה נכשלה.""";

  /// ```dart
  /// "מחיקת ההערה נכשלה."
  /// ```
  String get deleteFailed => """מחיקת ההערה נכשלה.""";

  /// ```dart
  /// "למחוק את ההערה?"
  /// ```
  String get deleteConfirm => """למחוק את ההערה?""";

  /// ```dart
  /// "למחוק ${_plural(count, one: 'הערה זו', many: '$count הערות')}?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """למחוק ${_plural(count, one: 'הערה זו', many: '$count הערות')}?""";

  /// ```dart
  /// "${_plural(count, one: 'הערה נמחקה', many: '$count הערות נמחקו')}"
  /// ```
  String noteRemoved(int count) =>
      """${_plural(count, one: 'הערה נמחקה', many: '$count הערות נמחקו')}""";

  /// ```dart
  /// "בחירת הערות"
  /// ```
  String get selectNotes => """בחירת הערות""";

  /// ```dart
  /// "${_plural(count, one: 'הערה אחת נבחרה', many: '$count נבחרו')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: 'הערה אחת נבחרה', many: '$count נבחרו')}""";

  /// ```dart
  /// "הצג סל מיחזור"
  /// ```
  String get viewTrash => """הצג סל מיחזור""";

  /// ```dart
  /// "הגדרות פתקים"
  /// ```
  String get noteSettings => """הגדרות פתקים""";

  /// ```dart
  /// "צא מסל המיחזור"
  /// ```
  String get exitTrash => """צא מסל המיחזור""";

  /// ```dart
  /// "סל מיחזור"
  /// ```
  String get trashTitle => """סל מיחזור""";

  /// ```dart
  /// "סל המיחזור ריק."
  /// ```
  String get trashEmpty => """סל המיחזור ריק.""";

  /// ```dart
  /// "רוקן סל מיחזור"
  /// ```
  String get emptyTrash => """רוקן סל מיחזור""";

  /// ```dart
  /// "לרוקן את סל המיחזור?"
  /// ```
  String get emptyTrashConfirm => """לרוקן את סל המיחזור?""";

  /// ```dart
  /// "כל ההערות בסל המיחזור יימחקו לצמיתות. לא ניתן לבטל פעולה זו."
  /// ```
  String get emptyTrashConfirmBody =>
      """כל ההערות בסל המיחזור יימחקו לצמיתות. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "ריקון סל המיחזור נכשל."
  /// ```
  String get emptyTrashFailed => """ריקון סל המיחזור נכשל.""";

  /// ```dart
  /// "טעינת סל המיחזור נכשלה."
  /// ```
  String get failedToLoadTrash => """טעינת סל המיחזור נכשלה.""";

  /// ```dart
  /// "שחזר"
  /// ```
  String get restore => """שחזר""";

  /// ```dart
  /// "שחזור ההערה נכשל."
  /// ```
  String get restoreFailed => """שחזור ההערה נכשל.""";

  /// ```dart
  /// "מחק לצמיתות"
  /// ```
  String get permanentlyDelete => """מחק לצמיתות""";

  /// ```dart
  /// "למחוק את ההערה לצמיתות?"
  /// ```
  String get permanentlyDeleteConfirm => """למחוק את ההערה לצמיתות?""";

  /// ```dart
  /// "לא ניתן לבטל פעולה זו."
  /// ```
  String get permanentlyDeleteConfirmBody => """לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "הערה חדשה"
  /// ```
  String get newNote => """הערה חדשה""";

  /// ```dart
  /// "עריכת הערה"
  /// ```
  String get editNote => """עריכת הערה""";

  /// ```dart
  /// "שינויים שלא נשמרו"
  /// ```
  String get unsavedChanges => """שינויים שלא נשמרו""";

  /// ```dart
  /// "יש לך שינויים שלא נשמרו. לשמור אותם?"
  /// ```
  String get unsavedChangesBody => """יש לך שינויים שלא נשמרו. לשמור אותם?""";

  /// ```dart
  /// "התעלם"
  /// ```
  String get discard => """התעלם""";

  /// ```dart
  /// "המשך עריכה"
  /// ```
  String get keepEditing => """המשך עריכה""";

  /// ```dart
  /// "הצמדת הערה"
  /// ```
  String get pinNote => """הצמדת הערה""";

  /// ```dart
  /// "ביטול הצמדה"
  /// ```
  String get unpinNote => """ביטול הצמדה""";

  /// ```dart
  /// "ייבוא לרשימה"
  /// ```
  String get importToList => """ייבוא לרשימה""";

  /// ```dart
  /// "אין רשימות זמינות לייבוא."
  /// ```
  String get importNoLists => """אין רשימות זמינות לייבוא.""";

  /// ```dart
  /// "מסונכרן עם ${path}"
  /// ```
  String syncedToFile(String path) => """מסונכרן עם ${path}""";

  /// ```dart
  /// "הקובץ המסונכרן חסר"
  /// ```
  String get syncedFileMissing => """הקובץ המסונכרן חסר""";

  /// ```dart
  /// "סונכרן ${when}"
  /// ```
  String syncedAt(String when) => """סונכרן ${when}""";

  /// ```dart
  /// "סנכרון עם קובץ"
  /// ```
  String get startFileSync => """סנכרון עם קובץ""";

  /// ```dart
  /// "הפסקת סנכרון עם הקובץ"
  /// ```
  String get stopFileSync => """הפסקת סנכרון עם הקובץ""";

  /// ```dart
  /// "ייבוא מ-Nextcloud"
  /// ```
  String get importFromNextcloud => """ייבוא מ-Nextcloud""";

  /// ```dart
  /// "מסונכרן עם ${path}"
  /// ```
  String syncingWith(String path) => """מסונכרן עם ${path}""";

  /// ```dart
  /// "הסנכרון עם הקובץ הופסק"
  /// ```
  String get fileSyncStopped => """הסנכרון עם הקובץ הופסק""";

  /// ```dart
  /// "${title} יובאה"
  /// ```
  String importedNote(String title) => """${title} יובאה""";

  /// ```dart
  /// "לא ניתן להתחיל סנכרון עם קובץ."
  /// ```
  String get startFileSyncFailed => """לא ניתן להתחיל סנכרון עם קובץ.""";

  /// ```dart
  /// "לא ניתן להפסיק את הסנכרון עם הקובץ."
  /// ```
  String get stopFileSyncFailed => """לא ניתן להפסיק את הסנכרון עם הקובץ.""";

  /// ```dart
  /// "לא ניתן לייבא את הקובץ."
  /// ```
  String get importFromFileFailed => """לא ניתן לייבא את הקובץ.""";

  /// ```dart
  /// "להפסיק את הסנכרון עם הקובץ?"
  /// ```
  String get stopFileSyncConfirm => """להפסיק את הסנכרון עם הקובץ?""";

  /// ```dart
  /// "ההערה והקובץ ישמרו את התוכן הנוכחי, אבל שינויים באחד לא יגיעו עוד לשני."
  /// ```
  String get stopFileSyncConfirmBody =>
      """ההערה והקובץ ישמרו את התוכן הנוכחי, אבל שינויים באחד לא יגיעו עוד לשני.""";
  FilePickerNotesWallMessagesHe get filePicker =>
      FilePickerNotesWallMessagesHe(this);

  /// ```dart
  /// "כותרת"
  /// ```
  String get title => """כותרת""";

  /// ```dart
  /// "תוכן"
  /// ```
  String get content => """תוכן""";

  /// ```dart
  /// "צבע"
  /// ```
  String get color => """צבע""";
  SortNotesWallMessagesHe get sort => SortNotesWallMessagesHe(this);
}

class FilePickerNotesWallMessagesHe extends FilePickerNotesWallMessages {
  final NotesWallMessagesHe _parent;
  const FilePickerNotesWallMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "בחירת תיקייה"
  /// ```
  String get chooseFolder => """בחירת תיקייה""";

  /// ```dart
  /// "בחירת קובץ"
  /// ```
  String get chooseFile => """בחירת קובץ""";

  /// ```dart
  /// "בחירת תיקייה זו"
  /// ```
  String get chooseThisFolder => """בחירת תיקייה זו""";

  /// ```dart
  /// "קבצים"
  /// ```
  String get root => """קבצים""";

  /// ```dart
  /// "התיקייה ריקה."
  /// ```
  String get emptyFolder => """התיקייה ריקה.""";

  /// ```dart
  /// "אין קובצי טקסט בתיקייה זו."
  /// ```
  String get noTextFiles => """אין קובצי טקסט בתיקייה זו.""";

  /// ```dart
  /// "לא ניתן לפתוח את התיקייה."
  /// ```
  String get failedToLoad => """לא ניתן לפתוח את התיקייה.""";

  /// ```dart
  /// "אין לך הרשאה להוסיף קבצים לתיקייה זו."
  /// ```
  String get folderReadOnly => """אין לך הרשאה להוסיף קבצים לתיקייה זו.""";

  /// ```dart
  /// "בחר תמונה"
  /// ```
  String get chooseImage => """בחר תמונה""";

  /// ```dart
  /// "אין תמונות בתיקייה הזו."
  /// ```
  String get noImages => """אין תמונות בתיקייה הזו.""";

  /// ```dart
  /// "קישור לקובץ"
  /// ```
  String get linkFile => """קישור לקובץ""";

  /// ```dart
  /// "מציג את הקובץ מה-Nextcloud שלך. ממשיך לעבוד גם אם תשנה את שמו או תעביר אותו."
  /// ```
  String get linkFileHint =>
      """מציג את הקובץ מה-Nextcloud שלך. ממשיך לעבוד גם אם תשנה את שמו או תעביר אותו.""";

  /// ```dart
  /// "ייבוא עותק"
  /// ```
  String get importCopy => """ייבוא עותק""";

  /// ```dart
  /// "שומר עותק נפרד ב-Pantry. שינויים בקובץ המקורי לא ישפיעו עליו."
  /// ```
  String get importCopyHint =>
      """שומר עותק נפרד ב-Pantry. שינויים בקובץ המקורי לא ישפיעו עליו.""";
}

class SortNotesWallMessagesHe extends SortNotesWallMessages {
  final NotesWallMessagesHe _parent;
  const SortNotesWallMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "החדש ביותר"
  /// ```
  String get newestFirst => """החדש ביותר""";

  /// ```dart
  /// "הישן ביותר"
  /// ```
  String get oldestFirst => """הישן ביותר""";

  /// ```dart
  /// "כותרת א–ת"
  /// ```
  String get titleAZ => """כותרת א–ת""";

  /// ```dart
  /// "כותרת ת–א"
  /// ```
  String get titleZA => """כותרת ת–א""";

  /// ```dart
  /// "מותאם אישית"
  /// ```
  String get custom => """מותאם אישית""";
}

class PhotoBoardMessagesHe extends PhotoBoardMessages {
  final MessagesHe _parent;
  const PhotoBoardMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "חפש בכל מקום"
  /// ```
  String get searchEverywhere => """חפש בכל מקום""";

  /// ```dart
  /// "אין תמונות עדיין."
  /// ```
  String get noPhotos => """אין תמונות עדיין.""";

  /// ```dart
  /// "טעינת התמונות נכשלה."
  /// ```
  String get failedToLoad => """טעינת התמונות נכשלה.""";

  /// ```dart
  /// "העלאת התמונה נכשלה."
  /// ```
  String get uploadFailed => """העלאת התמונה נכשלה.""";

  /// ```dart
  /// "${_plural(count, one: 'אין חיבור — התמונה תועלה כשהחיבור יחזור.', many: 'אין חיבור — $count תמונות יועלו כשהחיבור יחזור.')}"
  /// ```
  String queuedOffline(int count) =>
      """${_plural(count, one: 'אין חיבור — התמונה תועלה כשהחיבור יחזור.', many: 'אין חיבור — $count תמונות יועלו כשהחיבור יחזור.')}""";

  /// ```dart
  /// "לא ניתן להוסיף את הקובץ."
  /// ```
  String get attachFromFilesFailed => """לא ניתן להוסיף את הקובץ.""";

  /// ```dart
  /// "ממתין לחיבור"
  /// ```
  String get waitingForConnection => """ממתין לחיבור""";

  /// ```dart
  /// "מחיקת התמונה נכשלה."
  /// ```
  String get deleteFailed => """מחיקת התמונה נכשלה.""";

  /// ```dart
  /// "למחוק את התמונה?"
  /// ```
  String get deleteConfirm => """למחוק את התמונה?""";

  /// ```dart
  /// "למחוק ${_plural(count, one: 'תמונה זו', many: '$count תמונות')}?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """למחוק ${_plural(count, one: 'תמונה זו', many: '$count תמונות')}?""";

  /// ```dart
  /// "${_plural(count, one: 'תמונה נמחקה', many: '$count תמונות נמחקו')}"
  /// ```
  String photoRemoved(int count) =>
      """${_plural(count, one: 'תמונה נמחקה', many: '$count תמונות נמחקו')}""";

  /// ```dart
  /// "בחירת תמונות"
  /// ```
  String get selectPhotos => """בחירת תמונות""";

  /// ```dart
  /// "${_plural(count, one: 'תמונה אחת נבחרה', many: '$count נבחרו')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: 'תמונה אחת נבחרה', many: '$count נבחרו')}""";

  /// ```dart
  /// "הצג סל מיחזור"
  /// ```
  String get viewTrash => """הצג סל מיחזור""";

  /// ```dart
  /// "הגדרות תמונות"
  /// ```
  String get photoSettings => """הגדרות תמונות""";

  /// ```dart
  /// "צא מסל המיחזור"
  /// ```
  String get exitTrash => """צא מסל המיחזור""";

  /// ```dart
  /// "סל מיחזור"
  /// ```
  String get trashTitle => """סל מיחזור""";

  /// ```dart
  /// "סל המיחזור ריק."
  /// ```
  String get trashEmpty => """סל המיחזור ריק.""";

  /// ```dart
  /// "רוקן סל מיחזור"
  /// ```
  String get emptyTrash => """רוקן סל מיחזור""";

  /// ```dart
  /// "לרוקן את סל המיחזור?"
  /// ```
  String get emptyTrashConfirm => """לרוקן את סל המיחזור?""";

  /// ```dart
  /// "כל התמונות בסל המיחזור יימחקו לצמיתות. לא ניתן לבטל פעולה זו."
  /// ```
  String get emptyTrashConfirmBody =>
      """כל התמונות בסל המיחזור יימחקו לצמיתות. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "ריקון סל המיחזור נכשל."
  /// ```
  String get emptyTrashFailed => """ריקון סל המיחזור נכשל.""";

  /// ```dart
  /// "טעינת סל המיחזור נכשלה."
  /// ```
  String get failedToLoadTrash => """טעינת סל המיחזור נכשלה.""";

  /// ```dart
  /// "שחזר"
  /// ```
  String get restore => """שחזר""";

  /// ```dart
  /// "שחזור התמונה נכשל."
  /// ```
  String get restoreFailed => """שחזור התמונה נכשל.""";

  /// ```dart
  /// "מחק לצמיתות"
  /// ```
  String get permanentlyDelete => """מחק לצמיתות""";

  /// ```dart
  /// "למחוק את התמונה לצמיתות?"
  /// ```
  String get permanentlyDeleteConfirm => """למחוק את התמונה לצמיתות?""";

  /// ```dart
  /// "לא ניתן לבטל פעולה זו."
  /// ```
  String get permanentlyDeleteConfirmBody => """לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "מחק תיקייה"
  /// ```
  String get deleteFolder => """מחק תיקייה""";

  /// ```dart
  /// "למחוק את התיקייה?"
  /// ```
  String get deleteFolderConfirm => """למחוק את התיקייה?""";

  /// ```dart
  /// "העבר תמונות לשורש"
  /// ```
  String get deleteFolderKeepPhotos => """העבר תמונות לשורש""";

  /// ```dart
  /// "מחק תיקייה ותמונות"
  /// ```
  String get deleteFolderDeleteAll => """מחק תיקייה ותמונות""";

  /// ```dart
  /// "תיקייה חדשה"
  /// ```
  String get newFolder => """תיקייה חדשה""";

  /// ```dart
  /// "שם התיקייה"
  /// ```
  String get folderName => """שם התיקייה""";

  /// ```dart
  /// "שנה שם תיקייה"
  /// ```
  String get renameFolder => """שנה שם תיקייה""";

  /// ```dart
  /// "כיתוב"
  /// ```
  String get caption => """כיתוב""";

  /// ```dart
  /// "$count"
  /// ```
  String photoCount(int count) => """$count""";
  AddMenuPhotoBoardMessagesHe get addMenu => AddMenuPhotoBoardMessagesHe(this);
  SortPhotoBoardMessagesHe get sort => SortPhotoBoardMessagesHe(this);
}

class AddMenuPhotoBoardMessagesHe extends AddMenuPhotoBoardMessages {
  final PhotoBoardMessagesHe _parent;
  const AddMenuPhotoBoardMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "מהמכשיר"
  /// ```
  String get fromDevice => """מהמכשיר""";

  /// ```dart
  /// "מהמחשב"
  /// ```
  String get fromComputer => """מהמחשב""";

  /// ```dart
  /// "צילום תמונה"
  /// ```
  String get camera => """צילום תמונה""";

  /// ```dart
  /// "מקבצי Nextcloud"
  /// ```
  String get fromFiles => """מקבצי Nextcloud""";

  /// ```dart
  /// "תיקייה חדשה"
  /// ```
  String get newFolder => """תיקייה חדשה""";
}

class SortPhotoBoardMessagesHe extends SortPhotoBoardMessages {
  final PhotoBoardMessagesHe _parent;
  const SortPhotoBoardMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "תיקיות קודם"
  /// ```
  String get foldersFirst => """תיקיות קודם""";

  /// ```dart
  /// "החדש ביותר"
  /// ```
  String get newestFirst => """החדש ביותר""";

  /// ```dart
  /// "הישן ביותר"
  /// ```
  String get oldestFirst => """הישן ביותר""";

  /// ```dart
  /// "כיתוב א–ת"
  /// ```
  String get captionAZ => """כיתוב א–ת""";

  /// ```dart
  /// "כיתוב ת–א"
  /// ```
  String get captionZA => """כיתוב ת–א""";

  /// ```dart
  /// "מותאם אישית"
  /// ```
  String get custom => """מותאם אישית""";
}

class ShoppingMessagesHe extends ShoppingMessages {
  final MessagesHe _parent;
  const ShoppingMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "התחלת קניות"
  /// ```
  String get startShopping => """התחלת קניות""";

  /// ```dart
  /// "המשך קניות"
  /// ```
  String get resumeShopping => """המשך קניות""";

  /// ```dart
  /// "היסטוריית קניות"
  /// ```
  String get shoppingHistory => """היסטוריית קניות""";

  /// ```dart
  /// "המשך"
  /// ```
  String get resume => """המשך""";

  /// ```dart
  /// "קונים ב-${store}"
  /// ```
  String bannerShoppingAt(String store) => """קונים ב-${store}""";

  /// ```dart
  /// "חנות $index/$total"
  /// ```
  String bannerStoreProgress(int index, int total) => """חנות $index/$total""";

  /// ```dart
  /// "קונים עכשיו"
  /// ```
  String get bannerShoppingNow => """קונים עכשיו""";

  /// ```dart
  /// "הצטרפות"
  /// ```
  String get join => """הצטרפות""";

  /// ```dart
  /// "${name} בקניות"
  /// ```
  String bannerHousemateShopping(String name) => """${name} בקניות""";

  /// ```dart
  /// "${name} בקניות ב-${store}"
  /// ```
  String bannerHousemateShoppingAt(String name, String store) =>
      """${name} בקניות ב-${store}""";

  /// ```dart
  /// "${_plural(count, one: '$name ועוד אחד בקניות', many: '$name ועוד $count בקניות')}"
  /// ```
  String bannerHousematesShopping(String name, int count) =>
      """${_plural(count, one: '$name ועוד אחד בקניות', many: '$name ועוד $count בקניות')}""";

  /// ```dart
  /// "להצטרף לקנייה הזאת?"
  /// ```
  String get joinConfirmTitle => """להצטרף לקנייה הזאת?""";

  /// ```dart
  /// "הקנייה הנוכחית שלך תסתיים ותישמר בהיסטוריה, ולאחר מכן תתבצע הצטרפות אל ${name}."
  /// ```
  String joinConfirmBody(String name) =>
      """הקנייה הנוכחית שלך תסתיים ותישמר בהיסטוריה, ולאחר מכן תתבצע הצטרפות אל ${name}.""";

  /// ```dart
  /// "לסיים ולהצטרף"
  /// ```
  String get endMineAndJoin => """לסיים ולהצטרף""";

  /// ```dart
  /// "ההצטרפות לקנייה נכשלה."
  /// ```
  String get joinFailed => """ההצטרפות לקנייה נכשלה.""";

  /// ```dart
  /// "יציאה מהקנייה"
  /// ```
  String get leaveTrip => """יציאה מהקנייה""";

  /// ```dart
  /// "היציאה מהקנייה נכשלה."
  /// ```
  String get leaveTripFailed => """היציאה מהקנייה נכשלה.""";

  /// ```dart
  /// "התחלת קניות"
  /// ```
  String get startTitle => """התחלת קניות""";

  /// ```dart
  /// "רשימות לקנייה"
  /// ```
  String get listsToShop => """רשימות לקנייה""";

  /// ```dart
  /// "בחירת הכול"
  /// ```
  String get selectAll => """בחירת הכול""";

  /// ```dart
  /// "ביטול הבחירה"
  /// ```
  String get selectNone => """ביטול הבחירה""";

  /// ```dart
  /// "אין עדיין רשימות לקנייה."
  /// ```
  String get noListsToShop => """אין עדיין רשימות לקנייה.""";

  /// ```dart
  /// "לקנות הכול בבת אחת"
  /// ```
  String get shopAllStores => """לקנות הכול בבת אחת""";

  /// ```dart
  /// "בחירה באפשרות זו תאחד את כל החנויות ללשונית אחת כדי לקנות הכול בסבב אחד"
  /// ```
  String get shopAllStoresHint =>
      """בחירה באפשרות זו תאחד את כל החנויות ללשונית אחת כדי לקנות הכול בסבב אחד""";

  /// ```dart
  /// "חנויות"
  /// ```
  String get storesTitle => """חנויות""";

  /// ```dart
  /// "הפעילו או כבו את החנויות שתבקרו בהן, וגררו כדי לקבוע את הסדר."
  /// ```
  String get storesHint =>
      """הפעילו או כבו את החנויות שתבקרו בהן, וגררו כדי לקבוע את הסדר.""";

  /// ```dart
  /// "הפעילו או כבו את החנויות שעבורן אתם קונים."
  /// ```
  String get storesHintAll => """הפעילו או כבו את החנויות שעבורן אתם קונים.""";

  /// ```dart
  /// "כל הפריטים"
  /// ```
  String get allItems => """כל הפריטים""";

  /// ```dart
  /// "לאף אחת מהרשימות שנבחרו אין פריטים המשויכים לחנות."
  /// ```
  String get noStoresWithItems =>
      """לאף אחת מהרשימות שנבחרו אין פריטים המשויכים לחנות.""";

  /// ```dart
  /// "לכלול פריטים שאינם משויכים לחנות"
  /// ```
  String get includeUnassigned => """לכלול פריטים שאינם משויכים לחנות""";

  /// ```dart
  /// "פריטים לקנייה"
  /// ```
  String get itemsToShop => """פריטים לקנייה""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד, הכול', many: 'כל $count הפריטים')}"
  /// ```
  String allItemsPicked(int count) =>
      """${_plural(count, one: 'פריט אחד, הכול', many: 'כל $count הפריטים')}""";

  /// ```dart
  /// "$picked מתוך $total פריטים"
  /// ```
  String someItemsPicked(int picked, int total) =>
      """$picked מתוך $total פריטים""";

  /// ```dart
  /// "היפוך"
  /// ```
  String get selectInvert => """היפוך""";

  /// ```dart
  /// "לרשימות שנבחרו לא נותר מה לקנות."
  /// ```
  String get noItemsToShop => """לרשימות שנבחרו לא נותר מה לקנות.""";

  /// ```dart
  /// "בחרו לפחות פריט אחד לקנייה."
  /// ```
  String get pickAtLeastOneItem => """בחרו לפחות פריט אחד לקנייה.""";

  /// ```dart
  /// "התחלה"
  /// ```
  String get start => """התחלה""";

  /// ```dart
  /// "התחלת הקנייה נכשלה."
  /// ```
  String get startFailed => """התחלת הקנייה נכשלה.""";

  /// ```dart
  /// "כבר יש לך קנייה פעילה."
  /// ```
  String get tripInProgress => """כבר יש לך קנייה פעילה.""";

  /// ```dart
  /// "יש לך קנייה פעילה ב-${house}."
  /// ```
  String tripInProgressElsewhere(String house) =>
      """יש לך קנייה פעילה ב-${house}.""";

  /// ```dart
  /// "הקנייה הזאת משותפת עם שותף לבית."
  /// ```
  String get tripWithHousemate => """הקנייה הזאת משותפת עם שותף לבית.""";

  /// ```dart
  /// "סיום הקנייה הקודמת"
  /// ```
  String get endPreviousTrip => """סיום הקנייה הקודמת""";

  /// ```dart
  /// "סיום הקנייה הקודמת נכשל."
  /// ```
  String get endPreviousFailed => """סיום הקנייה הקודמת נכשל.""";

  /// ```dart
  /// "$count בעגלה"
  /// ```
  String inCart(int count) => """$count בעגלה""";

  /// ```dart
  /// "הסתרת הקנייה משותפי הבית"
  /// ```
  String get makePrivate => """הסתרת הקנייה משותפי הבית""";

  /// ```dart
  /// "הצגת הקנייה לשותפי הבית"
  /// ```
  String get makePublic => """הצגת הקנייה לשותפי הבית""";

  /// ```dart
  /// "פרטי"
  /// ```
  String get privateBadge => """פרטי""";

  /// ```dart
  /// "החנות הבאה"
  /// ```
  String get nextStore => """החנות הבאה""";

  /// ```dart
  /// "סיום"
  /// ```
  String get finish => """סיום""";

  /// ```dart
  /// "סיום הקנייה"
  /// ```
  String get finishTrip => """סיום הקנייה""";

  /// ```dart
  /// "הכול סומן כאן"
  /// ```
  String get allCheckedHere => """הכול סומן כאן""";

  /// ```dart
  /// "אפשר לעבור לחנות הבאה."
  /// ```
  String get moveOnToNext => """אפשר לעבור לחנות הבאה.""";

  /// ```dart
  /// "הכול הושלם"
  /// ```
  String get allDone => """הכול הושלם""";

  /// ```dart
  /// "הכול בעגלה."
  /// ```
  String get everythingInCart => """הכול בעגלה.""";

  /// ```dart
  /// "הושלם ($count)"
  /// ```
  String doneToday(int count) => """הושלם ($count)""";

  /// ```dart
  /// "אין מה לקנות כאן."
  /// ```
  String get nothingToBuyHere => """אין מה לקנות כאן.""";

  /// ```dart
  /// "עדכון הפריט נכשל."
  /// ```
  String get checkFailed => """עדכון הפריט נכשל.""";

  /// ```dart
  /// "הקטנת הכמות שנקנתה"
  /// ```
  String get buyLess => """הקטנת הכמות שנקנתה""";

  /// ```dart
  /// "הגדלת הכמות שנקנתה"
  /// ```
  String get buyMore => """הגדלת הכמות שנקנתה""";

  /// ```dart
  /// "שינוי הכמות שנקנתה נכשל."
  /// ```
  String get quantityFailed => """שינוי הכמות שנקנתה נכשל.""";

  /// ```dart
  /// "טעינת הפריטים נכשלה."
  /// ```
  String get loadItemsFailed => """טעינת הפריטים נכשלה.""";

  /// ```dart
  /// "הקנייה הזאת הסתיימה."
  /// ```
  String get tripEndedByHousemate => """הקנייה הזאת הסתיימה.""";

  /// ```dart
  /// "ביטול קנייה"
  /// ```
  String get cancelTrip => """ביטול קנייה""";

  /// ```dart
  /// "סידור המעברים מחדש"
  /// ```
  String get reorderAisles => """סידור המעברים מחדש""";

  /// ```dart
  /// "לבטל את הקנייה הזאת?"
  /// ```
  String get cancelTripTitle => """לבטל את הקנייה הזאת?""";

  /// ```dart
  /// "הקנייה תסתיים עבור כל מי שמשתתף בה. שום דבר שסומן בקנייה הזאת לא יסומן ברשימות שלך, והמלאי לא ישתנה."
  /// ```
  String get cancelTripBody =>
      """הקנייה תסתיים עבור כל מי שמשתתף בה. שום דבר שסומן בקנייה הזאת לא יסומן ברשימות שלך, והמלאי לא ישתנה.""";

  /// ```dart
  /// "להמשיך בקנייה"
  /// ```
  String get keepShopping => """להמשיך בקנייה""";

  /// ```dart
  /// "הקנייה בוטלה"
  /// ```
  String get tripCancelled => """הקנייה בוטלה""";

  /// ```dart
  /// "הקנייה הזאת כבר הסתיימה."
  /// ```
  String get tripAlreadyEnded => """הקנייה הזאת כבר הסתיימה.""";

  /// ```dart
  /// "ביטול הקנייה נכשל."
  /// ```
  String get cancelTripFailed => """ביטול הקנייה נכשל.""";

  /// ```dart
  /// "${_plural(count, one: 'קונים יחד עם עוד אחד', many: 'קונים יחד עם עוד $count')}"
  /// ```
  String shoppingWith(int count) =>
      """${_plural(count, one: 'קונים יחד עם עוד אחד', many: 'קונים יחד עם עוד $count')}""";

  /// ```dart
  /// "הסרה מהקנייה"
  /// ```
  String get removeFromTrip => """הסרה מהקנייה""";

  /// ```dart
  /// "הוסר מהקנייה הזו"
  /// ```
  String get removedFromTrip => """הוסר מהקנייה הזו""";

  /// ```dart
  /// "בטל"
  /// ```
  String get undo => """בטל""";

  /// ```dart
  /// "הביטול נכשל."
  /// ```
  String get undoRemoveFailed => """הביטול נכשל.""";

  /// ```dart
  /// "הוסרו ($count)"
  /// ```
  String removedSection(int count) => """הוסרו ($count)""";

  /// ```dart
  /// "שחזר"
  /// ```
  String get restore => """שחזר""";

  /// ```dart
  /// "שחזור הפריט נכשל."
  /// ```
  String get restoreFailed => """שחזור הפריט נכשל.""";

  /// ```dart
  /// "סיכום"
  /// ```
  String get reviewTitle => """סיכום""";

  /// ```dart
  /// "החנות הבאה"
  /// ```
  String get advanceTitle => """החנות הבאה""";

  /// ```dart
  /// "שולם בפועל"
  /// ```
  String get actualPaid => """שולם בפועל""";

  /// ```dart
  /// "סך הכול"
  /// ```
  String get grandTotal => """סך הכול""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד ללא מחיר', many: '$count פריטים ללא מחיר')}"
  /// ```
  String itemsWithoutPrice(int count) =>
      """${_plural(count, one: 'פריט אחד ללא מחיר', many: '$count פריטים ללא מחיר')}""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד עדיין לא סומן', many: '$count פריטים עדיין לא סומנו')}"
  /// ```
  String itemsStillUnchecked(int count) =>
      """${_plural(count, one: 'פריט אחד עדיין לא סומן', many: '$count פריטים עדיין לא סומנו')}""";

  /// ```dart
  /// "סיום הקנייה מסמן את הפריטים האלה ברשימות שלהם."
  /// ```
  String get finishChecksOff =>
      """סיום הקנייה מסמן את הפריטים האלה ברשימות שלהם.""";

  /// ```dart
  /// "כל חנות"
  /// ```
  String get anyStore => """כל חנות""";

  /// ```dart
  /// "עריכת סכומי הקנייה"
  /// ```
  String get editTotalsTitle => """עריכת סכומי הקנייה""";

  /// ```dart
  /// "עריכת סכומים"
  /// ```
  String get editTotals => """עריכת סכומים""";

  /// ```dart
  /// "סיום"
  /// ```
  String get doneEditing => """סיום""";

  /// ```dart
  /// "אחסון"
  /// ```
  String get putAwayTitle => """אחסון""";

  /// ```dart
  /// "מילוי"
  /// ```
  String get putAwayFill => """מילוי""";

  /// ```dart
  /// "ממלא את הפריט עד היעד שלו. יש להקיש כדי להזין כמות במקום."
  /// ```
  String get putAwayFillHint =>
      """ממלא את הפריט עד היעד שלו. יש להקיש כדי להזין כמות במקום.""";

  /// ```dart
  /// "העברה אל"
  /// ```
  String get putAwayMoveTo => """העברה אל""";

  /// ```dart
  /// "לשים חלק גם ב…"
  /// ```
  String get putAwaySplitWith => """לשים חלק גם ב…""";

  /// ```dart
  /// "אחסון ב…"
  /// ```
  String get putAwayPutIn => """אחסון ב…""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד לא אוחסן', many: '$count לא אוחסנו')}"
  /// ```
  String putAwayNotPutAwayCount(int count) =>
      """${_plural(count, one: 'פריט אחד לא אוחסן', many: '$count לא אוחסנו')}""";

  /// ```dart
  /// "היכן לאחסן את $item"
  /// ```
  String putAwayItemActions(String item) => """היכן לאחסן את $item""";

  /// ```dart
  /// "אחסון $item"
  /// ```
  String putAwayPlace(String item) => """אחסון $item""";

  /// ```dart
  /// "הסרה מרשימת המלאי הזו"
  /// ```
  String get putAwayRemove => """הסרה מרשימת המלאי הזו""";

  /// ```dart
  /// "לא אוחסן"
  /// ```
  String get notPutAway => """לא אוחסן""";

  /// ```dart
  /// "רשימת מלאי לא ידועה"
  /// ```
  String get unknownInventory => """רשימת מלאי לא ידועה""";

  /// ```dart
  /// "הכמות של $item שאוחסנה ב־$storage"
  /// ```
  String putAwayAmount(String item, String storage) =>
      """הכמות של $item שאוחסנה ב־$storage""";

  /// ```dart
  /// "תזכורות"
  /// ```
  String get remindersTitle => """תזכורות""";

  /// ```dart
  /// "ניהול תזכורות"
  /// ```
  String get manageReminders => """ניהול תזכורות""";

  /// ```dart
  /// "בהתחלה"
  /// ```
  String get reminderGroupStart => """בהתחלה""";

  /// ```dart
  /// "בין חנויות"
  /// ```
  String get reminderGroupAdvance => """בין חנויות""";

  /// ```dart
  /// "בסיום"
  /// ```
  String get reminderGroupEnd => """בסיום""";

  /// ```dart
  /// "אין עדיין תזכורות כאן."
  /// ```
  String get noRemindersHere => """אין עדיין תזכורות כאן.""";

  /// ```dart
  /// "אין עדיין תזכורות לשלב הזה."
  /// ```
  String get noRemindersStep => """אין עדיין תזכורות לשלב הזה.""";

  /// ```dart
  /// "הוספת תזכורות"
  /// ```
  String get addReminders => """הוספת תזכורות""";

  /// ```dart
  /// "הוספת תזכורת"
  /// ```
  String get addReminderHint => """הוספת תזכורת""";

  /// ```dart
  /// "מתי להציג"
  /// ```
  String get reminderWhen => """מתי להציג""";

  /// ```dart
  /// "בהתחלה"
  /// ```
  String get whenOnStart => """בהתחלה""";

  /// ```dart
  /// "בין חנויות"
  /// ```
  String get whenOnStoreAdvance => """בין חנויות""";

  /// ```dart
  /// "בסיום"
  /// ```
  String get whenOnClose => """בסיום""";

  /// ```dart
  /// "הוספה"
  /// ```
  String get add => """הוספה""";

  /// ```dart
  /// "שמירת התזכורת נכשלה."
  /// ```
  String get reminderSaveFailed => """שמירת התזכורת נכשלה.""";

  /// ```dart
  /// "מחיקת התזכורת נכשלה."
  /// ```
  String get reminderDeleteFailed => """מחיקת התזכורת נכשלה.""";

  /// ```dart
  /// "היסטוריית קניות"
  /// ```
  String get historyTitle => """היסטוריית קניות""";

  /// ```dart
  /// "שלי"
  /// ```
  String get scopeMine => """שלי""";

  /// ```dart
  /// "הבית"
  /// ```
  String get scopeHouse => """הבית""";

  /// ```dart
  /// "ללא חנות"
  /// ```
  String get noStorePath => """ללא חנות""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד', many: '$count פריטים')}"
  /// ```
  String itemsCount(int count) =>
      """${_plural(count, one: 'פריט אחד', many: '$count פריטים')}""";

  /// ```dart
  /// "טעינת עוד"
  /// ```
  String get loadMore => """טעינת עוד""";

  /// ```dart
  /// "אין עדיין קניות."
  /// ```
  String get noTripsYet => """אין עדיין קניות.""";

  /// ```dart
  /// "אין עדיין קניות בבית הזה."
  /// ```
  String get noHouseTripsYet => """אין עדיין קניות בבית הזה.""";

  /// ```dart
  /// "טעינת ההיסטוריה נכשלה."
  /// ```
  String get loadHistoryFailed => """טעינת ההיסטוריה נכשלה.""";

  /// ```dart
  /// "מחיקת קנייה"
  /// ```
  String get deleteTrip => """מחיקת קנייה""";

  /// ```dart
  /// "מחיקת קנייה"
  /// ```
  String get deleteTripTitle => """מחיקת קנייה""";

  /// ```dart
  /// "הקנייה והסכומים שלה יוסרו לצמיתות מהיסטוריית הקניות. לא ניתן לבטל פעולה זו."
  /// ```
  String get deleteTripBody =>
      """הקנייה והסכומים שלה יוסרו לצמיתות מהיסטוריית הקניות. לא ניתן לבטל פעולה זו.""";

  /// ```dart
  /// "הקנייה נמחקה"
  /// ```
  String get tripDeleted => """הקנייה נמחקה""";

  /// ```dart
  /// "מחיקת הקנייה נכשלה."
  /// ```
  String get deleteTripFailed => """מחיקת הקנייה נכשלה.""";

  /// ```dart
  /// "בוטלה"
  /// ```
  String get cancelledBadge => """בוטלה""";

  /// ```dart
  /// "החזרת הקנייה לאחור"
  /// ```
  String get undoTrip => """החזרת הקנייה לאחור""";

  /// ```dart
  /// "להחזיר את הקנייה הזאת לאחור?"
  /// ```
  String get undoTripTitle => """להחזיר את הקנייה הזאת לאחור?""";

  /// ```dart
  /// "כל מה שסומן בקנייה הזאת יחזור לרשימה שלו, ומה שהיא הוסיפה למלאי יוסר ממנו. פריטים שהשתנו מאז הקנייה יישארו כמו שהם."
  /// ```
  String get undoTripBody =>
      """כל מה שסומן בקנייה הזאת יחזור לרשימה שלו, ומה שהיא הוסיפה למלאי יוסר ממנו. פריטים שהשתנו מאז הקנייה יישארו כמו שהם.""";

  /// ```dart
  /// "הקנייה הוחזרה לאחור"
  /// ```
  String get undoTripDone => """הקנייה הוחזרה לאחור""";

  /// ```dart
  /// "כבר אי אפשר להחזיר את הקנייה הזאת לאחור"
  /// ```
  String get undoTripConflict => """כבר אי אפשר להחזיר את הקנייה הזאת לאחור""";

  /// ```dart
  /// "החזרת הקנייה לאחור נכשלה."
  /// ```
  String get undoTripFailed => """החזרת הקנייה לאחור נכשלה.""";

  /// ```dart
  /// "חלק מהפריטים נשארו כמו שהם"
  /// ```
  String get undoSkippedTitle => """חלק מהפריטים נשארו כמו שהם""";

  /// ```dart
  /// "הקנייה הוחזרה לאחור, אבל הפריטים האלה לא הוחזרו:"
  /// ```
  String get undoSkippedBody =>
      """הקנייה הוחזרה לאחור, אבל הפריטים האלה לא הוחזרו:""";

  /// ```dart
  /// "פריט"
  /// ```
  String get undoSkippedUnnamed => """פריט""";

  /// ```dart
  /// "הוא השתנה אחרי הקנייה"
  /// ```
  String get undoSkippedChanged => """הוא השתנה אחרי הקנייה""";

  /// ```dart
  /// "הוא נמחק"
  /// ```
  String get undoSkippedGone => """הוא נמחק""";

  /// ```dart
  /// "הוחזרה לאחור"
  /// ```
  String get undoneBadge => """הוחזרה לאחור""";

  /// ```dart
  /// "משהו השתבש. נסו שוב."
  /// ```
  String get loadFailed => """משהו השתבש. נסו שוב.""";

  /// ```dart
  /// "ללא קטגוריה"
  /// ```
  String get uncategorized => """ללא קטגוריה""";
}

class ShareMessagesHe extends ShareMessages {
  final MessagesHe _parent;
  const ShareMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שיתוף ל-Pantry"
  /// ```
  String get title => """שיתוף ל-Pantry""";

  /// ```dart
  /// "בחר בית"
  /// ```
  String get chooseHouse => """בחר בית""";

  /// ```dart
  /// "העלה אל"
  /// ```
  String get choosePhotoDestination => """העלה אל""";

  /// ```dart
  /// "לוח התמונות"
  /// ```
  String get photoBoardRoot => """לוח התמונות""";

  /// ```dart
  /// "תיקייה חדשה"
  /// ```
  String get newFolder => """תיקייה חדשה""";

  /// ```dart
  /// "שם התיקייה"
  /// ```
  String get newFolderName => """שם התיקייה""";

  /// ```dart
  /// "יצירת התיקייה נכשלה."
  /// ```
  String get failedToCreateFolder => """יצירת התיקייה נכשלה.""";

  /// ```dart
  /// "לא ניתן לפתוח את התוכן ששותף."
  /// ```
  String get failedToOpenShare => """לא ניתן לפתוח את התוכן ששותף.""";

  /// ```dart
  /// "אין בתים זמינים. צור תחילה בית."
  /// ```
  String get noHouses => """אין בתים זמינים. צור תחילה בית.""";
}

class RecurrenceMessagesHe extends RecurrenceMessages {
  final MessagesHe _parent;
  const RecurrenceMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "חזרה"
  /// ```
  String get title => """חזרה""";

  /// ```dart
  /// "הגדרות מוכנות"
  /// ```
  String get presets => """הגדרות מוכנות""";

  /// ```dart
  /// "יומי"
  /// ```
  String get daily => """יומי""";

  /// ```dart
  /// "שבועי"
  /// ```
  String get weekly => """שבועי""";

  /// ```dart
  /// "חודשי"
  /// ```
  String get monthly => """חודשי""";

  /// ```dart
  /// "כל"
  /// ```
  String get everyLabel => """כל""";

  /// ```dart
  /// "יחידה"
  /// ```
  String get unit => """יחידה""";

  /// ```dart
  /// "ימים"
  /// ```
  String get unitDays => """ימים""";

  /// ```dart
  /// "שבועות"
  /// ```
  String get unitWeeks => """שבועות""";

  /// ```dart
  /// "חודשים"
  /// ```
  String get unitMonths => """חודשים""";

  /// ```dart
  /// "שנים"
  /// ```
  String get unitYears => """שנים""";

  /// ```dart
  /// "חזור ב"
  /// ```
  String get repeatOn => """חזור ב""";

  /// ```dart
  /// "ימים בחודש"
  /// ```
  String get monthlyModeDays => """ימים בחודש""";

  /// ```dart
  /// "יום בשבוע בחודש"
  /// ```
  String get monthlyModeWeekday => """יום בשבוע בחודש""";

  /// ```dart
  /// "השאר ריק כדי לחזור באותו יום בכל חודש"
  /// ```
  String get monthDaysHint => """השאר ריק כדי לחזור באותו יום בכל חודש""";

  /// ```dart
  /// "תאריך"
  /// ```
  String get yearlyDate => """תאריך""";

  /// ```dart
  /// "השאר ריק כדי לחזור באותו תאריך בכל שנה"
  /// ```
  String get yearlyDateHint => """השאר ריק כדי לחזור באותו תאריך בכל שנה""";

  /// ```dart
  /// "בחירת תאריך"
  /// ```
  String get pickDate => """בחירת תאריך""";

  /// ```dart
  /// "מסתיים"
  /// ```
  String get ends => """מסתיים""";

  /// ```dart
  /// "לעולם לא"
  /// ```
  String get never => """לעולם לא""";

  /// ```dart
  /// "אחרי"
  /// ```
  String get after => """אחרי""";

  /// ```dart
  /// "חזרות"
  /// ```
  String get occurrences => """חזרות""";

  /// ```dart
  /// "בתאריך"
  /// ```
  String get onDate => """בתאריך""";

  /// ```dart
  /// "חשב מרווח מרגע סימון הפריט"
  /// ```
  String get countFromCompletion => """חשב מרווח מרגע סימון הפריט""";

  /// ```dart
  /// "לוח הזמנים קבוע: הפריט יופיע מחדש במועד המתוכנן הבא, ללא קשר למתי סימנת אותו."
  /// ```
  String get countFromCompletionHintOff =>
      """לוח הזמנים קבוע: הפריט יופיע מחדש במועד המתוכנן הבא, ללא קשר למתי סימנת אותו.""";

  /// ```dart
  /// "המועד הבא נספר מרגע סימון הפריט, כך שהוא תמיד חוזר מרווח מלא לאחר ההשלמה."
  /// ```
  String get countFromCompletionHintOn =>
      """המועד הבא נספר מרגע סימון הפריט, כך שהוא תמיד חוזר מרווח מלא לאחר ההשלמה.""";

  /// ```dart
  /// "סיכום"
  /// ```
  String get summary => """סיכום""";

  /// ```dart
  /// "לא נקבע"
  /// ```
  String get notSet => """לא נקבע""";

  /// ```dart
  /// "נקבע"
  /// ```
  String get set => """נקבע""";

  /// ```dart
  /// "כל $unit"
  /// ```
  String every(String unit) => """כל $unit""";

  /// ```dart
  /// "כל $unit"
  /// ```
  String everyButton(String unit) => """כל $unit""";

  /// ```dart
  /// "ב$days"
  /// ```
  String onDays(String days) => """ב$days""";

  /// ```dart
  /// "ב$days"
  /// ```
  String onTheDays(String days) => """ב$days""";

  /// ```dart
  /// "${_plural(count, one: 'ביום $days', many: 'בימים $days')}"
  /// ```
  String onMonthDays(int count, String days) =>
      """${_plural(count, one: 'ביום $days', many: 'בימים $days')}""";

  /// ```dart
  /// "ב-$date"
  /// ```
  String onYearlyDate(String date) => """ב-$date""";

  /// ```dart
  /// "$day ה$ordinal"
  /// ```
  String ordinalDay(String ordinal, String day) => """$day ה$ordinal""";

  /// ```dart
  /// "${_plural(count, one: 'יום', two: 'יומיים', many: '$count ימים')}"
  /// ```
  String day(int count) =>
      """${_plural(count, one: 'יום', two: 'יומיים', many: '$count ימים')}""";

  /// ```dart
  /// "${_plural(count, one: 'שבוע', two: 'שבועיים', many: '$count שבועות')}"
  /// ```
  String week(int count) =>
      """${_plural(count, one: 'שבוע', two: 'שבועיים', many: '$count שבועות')}""";

  /// ```dart
  /// "${_plural(count, one: 'חודש', two: 'חודשיים', many: '$count חודשים')}"
  /// ```
  String month(int count) =>
      """${_plural(count, one: 'חודש', two: 'חודשיים', many: '$count חודשים')}""";

  /// ```dart
  /// "${_plural(count, one: 'שנה', two: 'שנתיים', many: '$count שנים')}"
  /// ```
  String year(int count) =>
      """${_plural(count, one: 'שנה', two: 'שנתיים', many: '$count שנים')}""";
  DayNamesRecurrenceMessagesHe get dayNames =>
      DayNamesRecurrenceMessagesHe(this);
  DayAbbrRecurrenceMessagesHe get dayAbbr => DayAbbrRecurrenceMessagesHe(this);
  OrdinalRecurrenceMessagesHe get ordinal => OrdinalRecurrenceMessagesHe(this);
  OrdinalInlineRecurrenceMessagesHe get ordinalInline =>
      OrdinalInlineRecurrenceMessagesHe(this);
}

class DayNamesRecurrenceMessagesHe extends DayNamesRecurrenceMessages {
  final RecurrenceMessagesHe _parent;
  const DayNamesRecurrenceMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "יום שני"
  /// ```
  String get monday => """יום שני""";

  /// ```dart
  /// "יום שלישי"
  /// ```
  String get tuesday => """יום שלישי""";

  /// ```dart
  /// "יום רביעי"
  /// ```
  String get wednesday => """יום רביעי""";

  /// ```dart
  /// "יום חמישי"
  /// ```
  String get thursday => """יום חמישי""";

  /// ```dart
  /// "יום שישי"
  /// ```
  String get friday => """יום שישי""";

  /// ```dart
  /// "שבת"
  /// ```
  String get saturday => """שבת""";

  /// ```dart
  /// "יום ראשון"
  /// ```
  String get sunday => """יום ראשון""";
}

class DayAbbrRecurrenceMessagesHe extends DayAbbrRecurrenceMessages {
  final RecurrenceMessagesHe _parent;
  const DayAbbrRecurrenceMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "ב׳"
  /// ```
  String get mo => """ב׳""";

  /// ```dart
  /// "ג׳"
  /// ```
  String get tu => """ג׳""";

  /// ```dart
  /// "ד׳"
  /// ```
  String get we => """ד׳""";

  /// ```dart
  /// "ה׳"
  /// ```
  String get th => """ה׳""";

  /// ```dart
  /// "ו׳"
  /// ```
  String get fr => """ו׳""";

  /// ```dart
  /// "ש׳"
  /// ```
  String get sa => """ש׳""";

  /// ```dart
  /// "א׳"
  /// ```
  String get su => """א׳""";
}

class OrdinalRecurrenceMessagesHe extends OrdinalRecurrenceMessages {
  final RecurrenceMessagesHe _parent;
  const OrdinalRecurrenceMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "ראשון"
  /// ```
  String get first => """ראשון""";

  /// ```dart
  /// "שני"
  /// ```
  String get second => """שני""";

  /// ```dart
  /// "שלישי"
  /// ```
  String get third => """שלישי""";

  /// ```dart
  /// "רביעי"
  /// ```
  String get fourth => """רביעי""";

  /// ```dart
  /// "אחרון"
  /// ```
  String get last => """אחרון""";
}

class OrdinalInlineRecurrenceMessagesHe
    extends OrdinalInlineRecurrenceMessages {
  final RecurrenceMessagesHe _parent;
  const OrdinalInlineRecurrenceMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "ראשון"
  /// ```
  String get first => """ראשון""";

  /// ```dart
  /// "שני"
  /// ```
  String get second => """שני""";

  /// ```dart
  /// "שלישי"
  /// ```
  String get third => """שלישי""";

  /// ```dart
  /// "רביעי"
  /// ```
  String get fourth => """רביעי""";

  /// ```dart
  /// "אחרון"
  /// ```
  String get last => """אחרון""";
}

class SyncMessagesHe extends SyncMessages {
  final MessagesHe _parent;
  const SyncMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "לא מקוון"
  /// ```
  String get offline => """לא מקוון""";

  /// ```dart
  /// "מסנכרן שינויים…"
  /// ```
  String get syncing => """מסנכרן שינויים…""";

  /// ```dart
  /// "כל השינויים נשמרו"
  /// ```
  String get synced => """כל השינויים נשמרו""";

  /// ```dart
  /// "${_plural(count, one: 'שינוי אחד ממתין לסנכרון', two: '2 שינויים ממתינים לסנכרון', many: '${count} שינויים ממתינים לסנכרון')}"
  /// ```
  String pendingChanges(int count) =>
      """${_plural(count, one: 'שינוי אחד ממתין לסנכרון', two: '2 שינויים ממתינים לסנכרון', many: '${count} שינויים ממתינים לסנכרון')}""";

  /// ```dart
  /// "לא ניתן היה לסנכרן את השינויים"
  /// ```
  String get syncError => """לא ניתן היה לסנכרן את השינויים""";

  /// ```dart
  /// "לא ניתן היה לשמור את „${name}”: השרת דחה את השינוי (${status})."
  /// ```
  String refusedNamed(String name, int status) =>
      """לא ניתן היה לשמור את „${name}”: השרת דחה את השינוי (${status}).""";

  /// ```dart
  /// "לא ניתן היה לשמור שינוי: השרת דחה אותו (${status})."
  /// ```
  String refusedOne(int status) =>
      """לא ניתן היה לשמור שינוי: השרת דחה אותו (${status}).""";

  /// ```dart
  /// "לא ניתן היה לשמור ${count} שינויים: השרת דחה אותם (${status})."
  /// ```
  String refusedMany(int count, int status) =>
      """לא ניתן היה לשמור ${count} שינויים: השרת דחה אותם (${status}).""";

  /// ```dart
  /// "לא ניתן היה לשמור את „${name}”. השרת השיב: ${reason}"
  /// ```
  String refusedNamedSaying(String name, String reason) =>
      """לא ניתן היה לשמור את „${name}”. השרת השיב: ${reason}""";

  /// ```dart
  /// "לא ניתן היה לשמור שינוי. השרת השיב: ${reason}"
  /// ```
  String refusedOneSaying(String reason) =>
      """לא ניתן היה לשמור שינוי. השרת השיב: ${reason}""";

  /// ```dart
  /// "לא ניתן היה לשמור ${count} שינויים. השרת השיב: ${reason}"
  /// ```
  String refusedManySaying(int count, String reason) =>
      """לא ניתן היה לשמור ${count} שינויים. השרת השיב: ${reason}""";

  /// ```dart
  /// "לא ניתן היה לשמור את „${name}”: השרת נכשל שוב ושוב."
  /// ```
  String failedNamed(String name) =>
      """לא ניתן היה לשמור את „${name}”: השרת נכשל שוב ושוב.""";

  /// ```dart
  /// "לא ניתן היה לשמור שינוי: השרת נכשל שוב ושוב."
  /// ```
  String get failedOne => """לא ניתן היה לשמור שינוי: השרת נכשל שוב ושוב.""";

  /// ```dart
  /// "לא ניתן היה לשמור ${count} שינויים: השרת נכשל שוב ושוב."
  /// ```
  String failedMany(int count) =>
      """לא ניתן היה לשמור ${count} שינויים: השרת נכשל שוב ושוב.""";

  /// ```dart
  /// "נסה שוב"
  /// ```
  String get retry => """נסה שוב""";
}

class MarkdownEditorMessagesHe extends MarkdownEditorMessages {
  final MessagesHe _parent;
  const MarkdownEditorMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "Markdown"
  /// ```
  String get editSource => """Markdown""";

  /// ```dart
  /// "טקסט עשיר"
  /// ```
  String get editRich => """טקסט עשיר""";

  /// ```dart
  /// "הוספת טבלה"
  /// ```
  String get insertTable => """הוספת טבלה""";

  /// ```dart
  /// "עמודות"
  /// ```
  String get tableColumns => """עמודות""";

  /// ```dart
  /// "שורות"
  /// ```
  String get tableRows => """שורות""";

  /// ```dart
  /// "עמודה $n"
  /// ```
  String tableColumnHeader(int n) => """עמודה $n""";

  /// ```dart
  /// "הוספה"
  /// ```
  String get insert => """הוספה""";

  /// ```dart
  /// "הוספת שורה"
  /// ```
  String get addTableRow => """הוספת שורה""";

  /// ```dart
  /// "הוספת עמודה"
  /// ```
  String get addTableColumn => """הוספת עמודה""";

  /// ```dart
  /// "הסרת שורה"
  /// ```
  String get removeTableRow => """הסרת שורה""";

  /// ```dart
  /// "הסרת עמודה"
  /// ```
  String get removeTableColumn => """הסרת עמודה""";

  /// ```dart
  /// "מחיקת טבלה"
  /// ```
  String get deleteTable => """מחיקת טבלה""";

  /// ```dart
  /// "עריכת טבלה"
  /// ```
  String get editTable => """עריכת טבלה""";

  /// ```dart
  /// "סיום"
  /// ```
  String get doneEditingTable => """סיום""";
}

class WearMessagesHe extends WearMessages {
  final MessagesHe _parent;
  const WearMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "מחובר בתור ${name}"
  /// ```
  String signedInAs(String name) => """מחובר בתור ${name}""";

  /// ```dart
  /// "היכנס מהטלפון שלך"
  /// ```
  String get notSignedIn => """היכנס מהטלפון שלך""";

  /// ```dart
  /// "החלפת רשימה"
  /// ```
  String get changeList => """החלפת רשימה""";

  /// ```dart
  /// "מסלול"
  /// ```
  String get progression => """מסלול""";

  /// ```dart
  /// "בוצע"
  /// ```
  String get done => """בוצע""";

  /// ```dart
  /// "הוסרו"
  /// ```
  String get skipped => """הוסרו""";

  /// ```dart
  /// "חשבון"
  /// ```
  String get account => """חשבון""";

  /// ```dart
  /// "סימון כבוצע"
  /// ```
  String get markDone => """סימון כבוצע""";

  /// ```dart
  /// "סימון כלא בוצע"
  /// ```
  String get markUndone => """סימון כלא בוצע""";

  /// ```dart
  /// "חזרה"
  /// ```
  String get repeats => """חזרה""";

  /// ```dart
  /// "פתיחה בטלפון"
  /// ```
  String get openOnPhone => """פתיחה בטלפון""";

  /// ```dart
  /// "בדוק את הטלפון שלך"
  /// ```
  String get openedOnPhone => """בדוק את הטלפון שלך""";

  /// ```dart
  /// "לא הצלחנו להגיע לטלפון שלך"
  /// ```
  String get openOnPhoneFailed => """לא הצלחנו להגיע לטלפון שלך""";

  /// ```dart
  /// "נוסף על-ידי"
  /// ```
  String get addedBy => """נוסף על-ידי""";

  /// ```dart
  /// "נוסף"
  /// ```
  String get added => """נוסף""";

  /// ```dart
  /// "עודכן"
  /// ```
  String get updated => """עודכן""";

  /// ```dart
  /// "משימות"
  /// ```
  String get tasks => """משימות""";

  /// ```dart
  /// "$count ממתינים"
  /// ```
  String queued(int count) => """$count ממתינים""";

  /// ```dart
  /// "אין מה לסמן"
  /// ```
  String get nothingToCheckOff => """אין מה לסמן""";

  /// ```dart
  /// "לא הוסר דבר"
  /// ```
  String get nothingRemoved => """לא הוסר דבר""";

  /// ```dart
  /// "נותרו $count"
  /// ```
  String tasksLeft(int count) => """נותרו $count""";

  /// ```dart
  /// "הכול הושלם"
  /// ```
  String get allTasksDone => """הכול הושלם""";

  /// ```dart
  /// "הפתק הזה ריק"
  /// ```
  String get emptyNote => """הפתק הזה ריק""";

  /// ```dart
  /// "אין כאן רשימות עדיין"
  /// ```
  String get noLists => """אין כאן רשימות עדיין""";

  /// ```dart
  /// "הגדרת Pantry"
  /// ```
  String get setupTitle => """הגדרת Pantry""";

  /// ```dart
  /// "ההתחברות נעשית מהטלפון — אין מה להקליד כאן."
  /// ```
  String get setupBody => """ההתחברות נעשית מהטלפון — אין מה להקליד כאן.""";

  /// ```dart
  /// "אין חיבור לטלפון"
  /// ```
  String get setupNoLink => """אין חיבור לטלפון""";

  /// ```dart
  /// "השעון הזה לא מצליח להגיע לטלפון. Pantry זקוק לאחד כדי להתחבר."
  /// ```
  String get setupNoLinkBody =>
      """השעון הזה לא מצליח להגיע לטלפון. Pantry זקוק לאחד כדי להתחבר.""";

  /// ```dart
  /// "חבר את הטלפון שלך"
  /// ```
  String get setupNoPhone => """חבר את הטלפון שלך""";

  /// ```dart
  /// "קרב את הטלפון והשאר את המסך הזה פתוח."
  /// ```
  String get setupNoPhoneBody => """קרב את הטלפון והשאר את המסך הזה פתוח.""";

  /// ```dart
  /// "היכנס קודם מהטלפון שלך"
  /// ```
  String get setupPhoneSignedOut => """היכנס קודם מהטלפון שלך""";

  /// ```dart
  /// "הטלפון שלך עדיין לא מחובר ל-Pantry."
  /// ```
  String get setupPhoneSignedOutBody =>
      """הטלפון שלך עדיין לא מחובר ל-Pantry.""";

  /// ```dart
  /// "מביאים את הרשימות שלך"
  /// ```
  String get setupSyncing => """מביאים את הרשימות שלך""";

  /// ```dart
  /// "כמעט מוכן."
  /// ```
  String get setupSyncingBody => """כמעט מוכן.""";

  /// ```dart
  /// "$count עדיין לא נשלחו"
  /// ```
  String signOutPending(int count) => """$count עדיין לא נשלחו""";

  /// ```dart
  /// "לשלוח קודם"
  /// ```
  String get signOutWait => """לשלוח קודם""";

  /// ```dart
  /// "שולח…"
  /// ```
  String get signOutSending => """שולח…""";

  /// ```dart
  /// "להתנתק בכל זאת"
  /// ```
  String get signOutAnyway => """להתנתק בכל זאת""";

  /// ```dart
  /// "להתנתק?"
  /// ```
  String get signOutTitle => """להתנתק?""";

  /// ```dart
  /// "השעון ישכח את הבית שלך. הטלפון יישאר מחובר."
  /// ```
  String get signOutBody => """השעון ישכח את הבית שלך. הטלפון יישאר מחובר.""";

  /// ```dart
  /// "בית"
  /// ```
  String get house => """בית""";

  /// ```dart
  /// "אין בתים עדיין"
  /// ```
  String get noHouses => """אין בתים עדיין""";

  /// ```dart
  /// "מציג כעת את ${name}"
  /// ```
  String nowShowing(String name) => """מציג כעת את ${name}""";

  /// ```dart
  /// "הגדרות"
  /// ```
  String get settings => """הגדרות""";

  /// ```dart
  /// "רענון"
  /// ```
  String get refreshInterval => """רענון""";

  /// ```dart
  /// "כבוי"
  /// ```
  String get refreshOff => """כבוי""";

  /// ```dart
  /// "$count שניות"
  /// ```
  String refreshSeconds(int count) => """$count שניות""";

  /// ```dart
  /// "$count דקות"
  /// ```
  String refreshMinutes(int count) => """$count דקות""";

  /// ```dart
  /// "הכול נשמר"
  /// ```
  String get allSaved => """הכול נשמר""";

  /// ```dart
  /// "סונכרן ${when}"
  /// ```
  String syncedAgo(String when) => """סונכרן ${when}""";

  /// ```dart
  /// "ממש עכשיו"
  /// ```
  String get agoJustNow => """ממש עכשיו""";

  /// ```dart
  /// "לפני $count דק׳"
  /// ```
  String agoMinutes(int count) => """לפני $count דק׳""";

  /// ```dart
  /// "לפני $count ש׳"
  /// ```
  String agoHours(int count) => """לפני $count ש׳""";

  /// ```dart
  /// "לפני $count י׳"
  /// ```
  String agoDays(int count) => """לפני $count י׳""";

  /// ```dart
  /// "הגדרה מחדש"
  /// ```
  String get setUpAgain => """הגדרה מחדש""";

  /// ```dart
  /// "הטלפון שלך צריך לחבר את השעון מחדש."
  /// ```
  String get sessionExpiredShort => """הטלפון שלך צריך לחבר את השעון מחדש.""";

  /// ```dart
  /// "קנייה פרטית"
  /// ```
  String get privateTrip => """קנייה פרטית""";

  /// ```dart
  /// "צריך חיבור"
  /// ```
  String get needsConnection => """צריך חיבור""";

  /// ```dart
  /// "השרת צריך Wi-Fi"
  /// ```
  String get needsWifi => """השרת צריך Wi-Fi""";

  /// ```dart
  /// "בחר קודם רשימה"
  /// ```
  String get pickAList => """בחר קודם רשימה""";

  /// ```dart
  /// "$count נבחרו"
  /// ```
  String nSelected(int count) => """$count נבחרו""";

  /// ```dart
  /// "צ׳יפים בשעון הזה"
  /// ```
  String get chipsTitle => """צ׳יפים בשעון הזה""";

  /// ```dart
  /// "אין עדיין חנויות"
  /// ```
  String get noStoresHere => """אין עדיין חנויות""";

  /// ```dart
  /// "כאן עכשיו"
  /// ```
  String get hereNow => """כאן עכשיו""";

  /// ```dart
  /// "הבא: ${store}"
  /// ```
  String nextIs(String store) => """הבא: ${store}""";

  /// ```dart
  /// "לא הצלחנו להתקדם"
  /// ```
  String get advanceFailed => """לא הצלחנו להתקדם""";

  /// ```dart
  /// "לא הצלחנו לסיים את הקנייה"
  /// ```
  String get finishFailed => """לא הצלחנו לסיים את הקנייה""";

  /// ```dart
  /// "להתחיל קנייה משלי"
  /// ```
  String get startMyOwn => """להתחיל קנייה משלי""";

  /// ```dart
  /// "$name +$count"
  /// ```
  String plusOthers(String name, int count) => """$name +$count""";

  /// ```dart
  /// "לא הצלחנו להצטרף"
  /// ```
  String get joinFailed => """לא הצלחנו להצטרף""";

  /// ```dart
  /// "קנייה משותפת"
  /// ```
  String get sharedTrip => """קנייה משותפת""";

  /// ```dart
  /// "הקנייה ממשיכה לשאר."
  /// ```
  String get leaveTripBody => """הקנייה ממשיכה לשאר.""";

  /// ```dart
  /// "לא הצלחנו לצאת"
  /// ```
  String get leaveFailed => """לא הצלחנו לצאת""";

  /// ```dart
  /// "מסתיימת עבור כולם. שום סימון לא מגיע לרשימות."
  /// ```
  String get cancelTripBody =>
      """מסתיימת עבור כולם. שום סימון לא מגיע לרשימות.""";

  /// ```dart
  /// "הביטול נכשל"
  /// ```
  String get cancelFailed => """הביטול נכשל""";

  /// ```dart
  /// "${_plural(count, one: 'פריט אחד', many: '$count פריטים')}"
  /// ```
  String boughtTally(int count) =>
      """${_plural(count, one: 'פריט אחד', many: '$count פריטים')}""";

  /// ```dart
  /// "${_plural(count, one: 'חנות אחת', many: '$count חנויות')}"
  /// ```
  String storeTally(int count) =>
      """${_plural(count, one: 'חנות אחת', many: '$count חנויות')}""";

  /// ```dart
  /// "לא הוזן"
  /// ```
  String get notBilled => """לא הוזן""";

  /// ```dart
  /// "מטבע"
  /// ```
  String get currency => """מטבע""";

  /// ```dart
  /// "מספרים בלבד"
  /// ```
  String get notANumber => """מספרים בלבד""";

  /// ```dart
  /// "כתר"
  /// ```
  String get crown => """כתר""";

  /// ```dart
  /// "גלילה ברשימה"
  /// ```
  String get crownScrollsList => """גלילה ברשימה""";

  /// ```dart
  /// "מעבר בין דפים"
  /// ```
  String get crownTurnsPages => """מעבר בין דפים""";

  /// ```dart
  /// "ביטול"
  /// ```
  String get undoWindow => """ביטול""";

  /// ```dart
  /// "כבוי"
  /// ```
  String get undoOff => """כבוי""";

  /// ```dart
  /// "${_plural(count, one: 'שנייה אחת', many: '$count שניות')}"
  /// ```
  String undoSeconds(int count) =>
      """${_plural(count, one: 'שנייה אחת', many: '$count שניות')}""";

  /// ```dart
  /// "כניסה עם QR"
  /// ```
  String get qrSignIn => """כניסה עם QR""";

  /// ```dart
  /// "השרת שלך"
  /// ```
  String get qrServer => """השרת שלך""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get qrServerHint => """cloud.example.com""";

  /// ```dart
  /// "הצגת הקוד"
  /// ```
  String get qrShowCode => """הצגת הקוד""";

  /// ```dart
  /// "לא הצלחנו להגיע לשרת הזה"
  /// ```
  String get qrUnreachable => """לא הצלחנו להגיע לשרת הזה""";

  /// ```dart
  /// "הקוד פג"
  /// ```
  String get qrExpired => """הקוד פג""";

  /// ```dart
  /// "לא ניתן לשמור את ההתחברות בשעון הזה"
  /// ```
  String get qrNotSaved => """לא ניתן לשמור את ההתחברות בשעון הזה""";

  /// ```dart
  /// "להתחיל מחדש"
  /// ```
  String get qrStartOver => """להתחיל מחדש""";

  /// ```dart
  /// "‏${host} שלח אישור שהשעון הזה לא יכול לאמת. תנו בו אמון רק אם טביעת האצבע היא זו שציפיתם לה."
  /// ```
  String certUntrustedBody(String host) =>
      """‏${host} שלח אישור שהשעון הזה לא יכול לאמת. תנו בו אמון רק אם טביעת האצבע היא זו שציפיתם לה.""";

  /// ```dart
  /// "השרת לא מאומת"
  /// ```
  String get certUntrustedShort => """השרת לא מאומת""";

  /// ```dart
  /// "כתובת השרת השתנתה"
  /// ```
  String get serverMovedShort => """כתובת השרת השתנתה""";

  /// ```dart
  /// "לתת אמון באישור"
  /// ```
  String get trustCertificate => """לתת אמון באישור""";

  /// ```dart
  /// "לתת אמון"
  /// ```
  String get certTrust => """לתת אמון""";

  /// ```dart
  /// "לא הצלחנו לקרוא את האישור של השרת"
  /// ```
  String get certUnreadable => """לא הצלחנו לקרוא את האישור של השרת""";

  /// ```dart
  /// "התראות"
  /// ```
  String get notifications => """התראות""";

  /// ```dart
  /// "מותרות"
  /// ```
  String get notificationsAllowed => """מותרות""";

  /// ```dart
  /// "חסומות"
  /// ```
  String get notificationsBlocked => """חסומות""";

  /// ```dart
  /// "קנייה"
  /// ```
  String get shoppingTripChip => """קנייה""";

  /// ```dart
  /// "לפי הטלפון"
  /// ```
  String get followPhone => """לפי הטלפון""";

  /// ```dart
  /// "צבע הדגשה"
  /// ```
  String get accent => """צבע הדגשה""";

  /// ```dart
  /// "צבע ה־Nextcloud שלך"
  /// ```
  String get accentServer => """צבע ה־Nextcloud שלך""";

  /// ```dart
  /// "צבע Pantry"
  /// ```
  String get accentApp => """צבע Pantry""";

  /// ```dart
  /// "+$amount"
  /// ```
  String stockRaised(String amount) => """+$amount""";

  /// ```dart
  /// "−$amount"
  /// ```
  String stockLowered(String amount) => """−$amount""";

  /// ```dart
  /// "סיום עדכון"
  /// ```
  String get stockClose => """סיום עדכון""";

  /// ```dart
  /// "אין פריטים שצריך להשלים"
  /// ```
  String get nothingNeedsRestock => """אין פריטים שצריך להשלים""";
}

class WatchMessagesHe extends WatchMessages {
  final MessagesHe _parent;
  const WatchMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שעון"
  /// ```
  String get title => """שעון""";

  /// ```dart
  /// "${name} מבקש להתחבר"
  /// ```
  String requestTitle(String name) => """${name} מבקש להתחבר""";

  /// ```dart
  /// "הוא ישתמש בחשבון ${account} בשרת ${server}."
  /// ```
  String requestBody(String account, String server) =>
      """הוא ישתמש בחשבון ${account} בשרת ${server}.""";

  /// ```dart
  /// "אשר רק אם השעון שלך. הוא מקבל גישה לבית שלך בדיוק כמו הטלפון הזה."
  /// ```
  String get requestWarning =>
      """אשר רק אם השעון שלך. הוא מקבל גישה לבית שלך בדיוק כמו הטלפון הזה.""";

  /// ```dart
  /// "אישור"
  /// ```
  String get allow => """אישור""";

  /// ```dart
  /// "דחייה"
  /// ```
  String get deny => """דחייה""";

  /// ```dart
  /// "מחברים את השעון שלך"
  /// ```
  String get transferring => """מחברים את השעון שלך""";

  /// ```dart
  /// "השאר את המסך הזה פתוח עד שיסתיים."
  /// ```
  String get transferringBody => """השאר את המסך הזה פתוח עד שיסתיים.""";

  /// ```dart
  /// "השעון שלך מחובר"
  /// ```
  String get pairedSnack => """השעון שלך מחובר""";

  /// ```dart
  /// "לא הצלחנו להגיע לשעון שלך"
  /// ```
  String get pairFailedSnack => """לא הצלחנו להגיע לשעון שלך""";

  /// ```dart
  /// "פתח את Pantry בשעון והקש על ״פתיחה בטלפון״. הבקשה תופיע כאן."
  /// ```
  String get waitingBody =>
      """פתח את Pantry בשעון והקש על ״פתיחה בטלפון״. הבקשה תופיע כאן.""";

  /// ```dart
  /// "השעון שלך מחובר ונשאר מסונכרן עם הטלפון הזה."
  /// ```
  String get pairedBody => """השעון שלך מחובר ונשאר מסונכרן עם הטלפון הזה.""";

  /// ```dart
  /// "מחובר"
  /// ```
  String get pairedStatus => """מחובר""";

  /// ```dart
  /// "השעון שלך"
  /// ```
  String get unnamedWatch => """השעון שלך""";

  /// ```dart
  /// "ניתוק השעון"
  /// ```
  String get unpair => """ניתוק השעון""";

  /// ```dart
  /// "ניתוק השעון הזה והפסקת הסנכרון אליו"
  /// ```
  String get unpairSubtitle => """ניתוק השעון הזה והפסקת הסנכרון אליו""";

  /// ```dart
  /// "לנתק את השעון הזה?"
  /// ```
  String get unpairTitle => """לנתק את השעון הזה?""";

  /// ```dart
  /// "השעון יתנתק וישכח את הבית שלך. אפשר להגדיר אותו מחדש בכל עת."
  /// ```
  String get unpairBody =>
      """השעון יתנתק וישכח את הבית שלך. אפשר להגדיר אותו מחדש בכל עת.""";

  /// ```dart
  /// "פרטי פריט בשעון"
  /// ```
  String get chipsTitle => """פרטי פריט בשעון""";

  /// ```dart
  /// "השעון בוחר בעצמו אילו פרטי פריט להציג, תחת צ׳יפים בשעון הזה בהגדרות שלו. שינוי שלהם בטלפון הזה לא משנה את השעון."
  /// ```
  String get chipsBody =>
      """השעון בוחר בעצמו אילו פרטי פריט להציג, תחת צ׳יפים בשעון הזה בהגדרות שלו. שינוי שלהם בטלפון הזה לא משנה את השעון.""";
}

class WatchTipsMessagesHe extends WatchTipsMessages {
  final MessagesHe _parent;
  const WatchTipsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "טיפים"
  /// ```
  String get section => """טיפים""";

  /// ```dart
  /// "הסברים קצרים על אופן העבודה עם אפליקציית השעון."
  /// ```
  String get sectionBody =>
      """הסברים קצרים על אופן העבודה עם אפליקציית השעון.""";

  /// ```dart
  /// "שלב אחר שלב"
  /// ```
  String get stepsLabel => """שלב אחר שלב""";

  /// ```dart
  /// "הגדרת השעון"
  /// ```
  String get pairTitle => """הגדרת השעון""";

  /// ```dart
  /// "חיבור השעון דרך הטלפון הזה"
  /// ```
  String get pairSubtitle => """חיבור השעון דרך הטלפון הזה""";

  /// ```dart
  /// "שעון הוא מקום גרוע להקליד בו סיסמה, ולכן הוא לווה את ההתחברות מהטלפון הזה. שום דבר לא מוקלד על פרק היד."
  /// ```
  String get pairBody =>
      """שעון הוא מקום גרוע להקליד בו סיסמה, ולכן הוא לווה את ההתחברות מהטלפון הזה. שום דבר לא מוקלד על פרק היד.""";

  /// ```dart
  /// "פתח את Pantry בשעון. יופיע מסך הגדרה."
  /// ```
  String get pairStep1 => """פתח את Pantry בשעון. יופיע מסך הגדרה.""";

  /// ```dart
  /// "הקש על ״פתיחה בטלפון״. השעון מבקש מהטלפון הזה להשתלט."
  /// ```
  String get pairStep2 =>
      """הקש על ״פתיחה בטלפון״. השעון מבקש מהטלפון הזה להשתלט.""";

  /// ```dart
  /// "שחרר את נעילת הטלפון והקש ״אישור״ על הבקשה שתופיע כאן."
  /// ```
  String get pairStep3 =>
      """שחרר את נעילת הטלפון והקש ״אישור״ על הבקשה שתופיע כאן.""";

  /// ```dart
  /// "השאר את המסך הזה פתוח עד שייכתב שהשעון מחובר."
  /// ```
  String get pairStep4 => """השאר את המסך הזה פתוח עד שייכתב שהשעון מחובר.""";

  /// ```dart
  /// "אין טלפון בהישג יד? השעון יכול להציג קוד QR במקום. סרוק אותו בכל מצלמה והשלם את ההתחברות בדפדפן שנפתח."
  /// ```
  String get pairNote =>
      """אין טלפון בהישג יד? השעון יכול להציג קוד QR במקום. סרוק אותו בכל מצלמה והשלם את ההתחברות בדפדפן שנפתח.""";

  /// ```dart
  /// "סימון פריטים"
  /// ```
  String get itemsTitle => """סימון פריטים""";

  /// ```dart
  /// "הקשה מסמנת, לחיצה ארוכה פותחת פרטים"
  /// ```
  String get itemsSubtitle => """הקשה מסמנת, לחיצה ארוכה פותחת פרטים""";

  /// ```dart
  /// "השורה שבמרכז המסך היא זו שההקשה פועלת עליה. כל מה שאפשר לעשות לפריט תלוי בשורה הזו."
  /// ```
  String get itemsBody =>
      """השורה שבמרכז המסך היא זו שההקשה פועלת עליה. כל מה שאפשר לעשות לפריט תלוי בשורה הזו.""";

  /// ```dart
  /// "הקש על השורה המרכזית כדי לסמן אותה. הקשה נוספת מחזירה אותה."
  /// ```
  String get itemsStep1 =>
      """הקש על השורה המרכזית כדי לסמן אותה. הקשה נוספת מחזירה אותה.""";

  /// ```dart
  /// "סביב השורה מתרוקנת טבעת כל עוד אפשר לבטל את השינוי. הקשה נוספת בתוך החלון הזה מבטלת, ושום דבר לא נכתב."
  /// ```
  String get itemsStep2 =>
      """סביב השורה מתרוקנת טבעת כל עוד אפשר לבטל את השינוי. הקשה נוספת בתוך החלון הזה מבטלת, ושום דבר לא נכתב.""";

  /// ```dart
  /// "לחיצה ארוכה על שורה פותחת אותה. כמות, מחיר, קטגוריה והערות נמצאים שם, לצד כפתור שפותח את הפריט בטלפון הזה."
  /// ```
  String get itemsStep3 =>
      """לחיצה ארוכה על שורה פותחת אותה. כמות, מחיר, קטגוריה והערות נמצאים שם, לצד כפתור שפותח את הפריט בטלפון הזה.""";

  /// ```dart
  /// "הקשה על שורה שאינה במרכז רק מביאה אותה למרכז. ההקשה הבאה היא זו שפועלת, כך שפספוס עולה גלילה בלבד."
  /// ```
  String get itemsNote =>
      """הקשה על שורה שאינה במרכז רק מביאה אותה למרכז. ההקשה הבאה היא זו שפועלת, כך שפספוס עולה גלילה בלבד.""";

  /// ```dart
  /// "התמצאות באפליקציה"
  /// ```
  String get pagesTitle => """התמצאות באפליקציה""";

  /// ```dart
  /// "החלקה בין עמודים, החלקה החוצה"
  /// ```
  String get pagesSubtitle => """החלקה בין עמודים, החלקה החוצה""";

  /// ```dart
  /// "אפליקציית השעון היא שורה של עמודים במסך מלא תחת כותרת אחת. אין תפריט לפתוח."
  /// ```
  String get pagesBody =>
      """אפליקציית השעון היא שורה של עמודים במסך מלא תחת כותרת אחת. אין תפריט לפתוח.""";

  /// ```dart
  /// "החלק לצדדים כדי לעבור בין הרשימה, לוח התמונות, קיר הפתקים ועמוד החשבון."
  /// ```
  String get pagesStep1 =>
      """החלק לצדדים כדי לעבור בין הרשימה, לוח התמונות, קיר הפתקים ועמוד החשבון.""";

  /// ```dart
  /// "הפסים שמתחת לכותרת מראים כמה עמודים יש ובאיזה אתה נמצא."
  /// ```
  String get pagesStep2 =>
      """הפסים שמתחת לכותרת מראים כמה עמודים יש ובאיזה אתה נמצא.""";

  /// ```dart
  /// "החלק פנימה משולי המסך כדי לצאת מכל דבר שפתחת."
  /// ```
  String get pagesStep3 => """החלק פנימה משולי המסך כדי לצאת מכל דבר שפתחת.""";

  /// ```dart
  /// "הכותרת תמיד מציינת את העמוד שאתה בו, והשורה שמתחתיה את הקבוצה שאליה שייכת השורה המרכזית."
  /// ```
  String get pagesNote =>
      """הכותרת תמיד מציינת את העמוד שאתה בו, והשורה שמתחתיה את הקבוצה שאליה שייכת השורה המרכזית.""";

  /// ```dart
  /// "החלפת רשימה"
  /// ```
  String get listsTitle => """החלפת רשימה""";

  /// ```dart
  /// "הקש על הכותרת שלמעלה"
  /// ```
  String get listsSubtitle => """הקש על הכותרת שלמעלה""";

  /// ```dart
  /// "השם שבראש המסך הוא כפתור. הקשה עליו פותחת את שני הדברים שבשבילם עוזבים רשימה."
  /// ```
  String get listsBody =>
      """השם שבראש המסך הוא כפתור. הקשה עליו פותחת את שני הדברים שבשבילם עוזבים רשימה.""";

  /// ```dart
  /// "הקש על שם הרשימה בראש המסך."
  /// ```
  String get listsStep1 => """הקש על שם הרשימה בראש המסך.""";

  /// ```dart
  /// "מתחתיו נפתחים שני כפתורים, ״התחלת קניות״ ו״החלפת רשימה״."
  /// ```
  String get listsStep2 =>
      """מתחתיו נפתחים שני כפתורים, ״התחלת קניות״ ו״החלפת רשימה״.""";

  /// ```dart
  /// "הקש ״החלפת רשימה״ ובחר אחרת, או ״כל הרשימות״ כדי לראות הכול בבת אחת."
  /// ```
  String get listsStep3 =>
      """הקש ״החלפת רשימה״ ובחר אחרת, או ״כל הרשימות״ כדי לראות הכול בבת אחת.""";

  /// ```dart
  /// "הכפתורים נסגרים מעצמם אחרי כמה שניות, כך שהקשה מקרית על הכותרת לא עולה דבר."
  /// ```
  String get listsNote =>
      """הכפתורים נסגרים מעצמם אחרי כמה שניות, כך שהקשה מקרית על הכותרת לא עולה דבר.""";

  /// ```dart
  /// "יציאה לקנייה"
  /// ```
  String get shoppingTitle => """יציאה לקנייה""";

  /// ```dart
  /// "מעבר בין חנויות כשהטלפון בכיס"
  /// ```
  String get shoppingSubtitle => """מעבר בין חנויות כשהטלפון בכיס""";

  /// ```dart
  /// "קנייה הופכת את השעון ללוויין קניות. העמודים נעשים אלה שצריך במעבר בין המדפים, ובני הבית יכולים לעקוב."
  /// ```
  String get shoppingBody =>
      """קנייה הופכת את השעון ללוויין קניות. העמודים נעשים אלה שצריך במעבר בין המדפים, ובני הבית יכולים לעקוב.""";

  /// ```dart
  /// "הקש על הכותרת ואז על ״התחלת קניות״. בחר את הרשימות, את החנויות, והאם בני הבית רואים את הקנייה."
  /// ```
  String get shoppingStep1 =>
      """הקש על הכותרת ואז על ״התחלת קניות״. בחר את הרשימות, את החנויות, והאם בני הבית רואים את הקנייה.""";

  /// ```dart
  /// "העמודים נעשים הקנייה עצמה, אחד להתקדמות, אחד לרשימה, אחד למה שנקנה ואחד למה שדולג."
  /// ```
  String get shoppingStep2 =>
      """העמודים נעשים הקנייה עצמה, אחד להתקדמות, אחד לרשימה, אחד למה שנקנה ואחד למה שדולג.""";

  /// ```dart
  /// "סמן תוך כדי הליכה. מה שדולג עובר לעמוד משלו וחוזר לרשימה בהקשה."
  /// ```
  String get shoppingStep3 =>
      """סמן תוך כדי הליכה. מה שדולג עובר לעמוד משלו וחוזר לרשימה בהקשה.""";

  /// ```dart
  /// "ביציאה מחנות השעון שואל כמה חייבה הקופה וממשיך אותך לחנות הבאה."
  /// ```
  String get shoppingStep4 =>
      """ביציאה מחנות השעון שואל כמה חייבה הקופה וממשיך אותך לחנות הבאה.""";

  /// ```dart
  /// "אחרי החנות האחרונה, ״סיום הקנייה״ מציג את הסיכום לפני שנסגר משהו."
  /// ```
  String get shoppingStep5 =>
      """אחרי החנות האחרונה, ״סיום הקנייה״ מציג את הסיכום לפני שנסגר משהו.""";

  /// ```dart
  /// "הקשה על חנות בעמוד ההתקדמות מעבירה את הקנייה ישירות אליה, אחורה בדיוק כמו קדימה, כך שטעות היא תיקון ולא התחלה מחדש."
  /// ```
  String get shoppingNote =>
      """הקשה על חנות בעמוד ההתקדמות מעבירה את הקנייה ישירות אליה, אחורה בדיוק כמו קדימה, כך שטעות היא תיקון ולא התחלה מחדש.""";

  /// ```dart
  /// "סיבוב הכתר"
  /// ```
  String get crownTitle => """סיבוב הכתר""";

  /// ```dart
  /// "גלילת הרשימה, או מעבר בין עמודים"
  /// ```
  String get crownSubtitle => """גלילת הרשימה, או מעבר בין עמודים""";

  /// ```dart
  /// "סיבוב הכתר או המסגרת המסתובבת גולל את הרשימה שלפניך, ומשאיר את האצבע מחוץ למה שאתה קורא."
  /// ```
  String get crownBody =>
      """סיבוב הכתר או המסגרת המסתובבת גולל את הרשימה שלפניך, ומשאיר את האצבע מחוץ למה שאתה קורא.""";

  /// ```dart
  /// "סובב את הכתר כדי לעבור בין שורות הרשימה. השורה שהוא עוצר בה היא זו שהקשה פועלת עליה."
  /// ```
  String get crownStep1 =>
      """סובב את הכתר כדי לעבור בין שורות הרשימה. השורה שהוא עוצר בה היא זו שהקשה פועלת עליה.""";

  /// ```dart
  /// "כדי שסיבוב יעביר עמודים במקום, פתח בשעון ״חשבון״, ואז ״הגדרות״, ואז ״כתר״."
  /// ```
  String get crownStep2 =>
      """כדי שסיבוב יעביר עמודים במקום, פתח בשעון ״חשבון״, ואז ״הגדרות״, ואז ״כתר״.""";

  /// ```dart
  /// "סיבוב עושה דבר אחד בכל רגע. מסירת הכתר לעמודים אומרת שרשימות נגללות באצבע בלבד."
  /// ```
  String get crownNote =>
      """סיבוב עושה דבר אחד בכל רגע. מסירת הכתר לעמודים אומרת שרשימות נגללות באצבע בלבד.""";

  /// ```dart
  /// "עובד גם בלי קליטה"
  /// ```
  String get offlineTitle => """עובד גם בלי קליטה""";

  /// ```dart
  /// "אפשר להמשיך לסמן במקרר הקפוא"
  /// ```
  String get offlineSubtitle => """אפשר להמשיך לסמן במקרר הקפוא""";

  /// ```dart
  /// "השעון שומר עותק משלו של הבית, ולכן הוא נפתח ועובד גם כששום דבר לא בטווח. בלי טלפון, בלי רשת אלחוטית ובלי חבילת גלישה לשעון."
  /// ```
  String get offlineBody =>
      """השעון שומר עותק משלו של הבית, ולכן הוא נפתח ועובד גם כששום דבר לא בטווח. בלי טלפון, בלי רשת אלחוטית ובלי חבילת גלישה לשעון.""";

  /// ```dart
  /// "נקודה קטנה בראש המסך אומרת שכל מה שעשית נשמר."
  /// ```
  String get offlineStep1 =>
      """נקודה קטנה בראש המסך אומרת שכל מה שעשית נשמר.""";

  /// ```dart
  /// "ענן עם מספר לצדו אומר שכמות כזו של שינויים ממתינה לחיבור."
  /// ```
  String get offlineStep2 =>
      """ענן עם מספר לצדו אומר שכמות כזו של שינויים ממתינה לחיבור.""";

  /// ```dart
  /// "הם יוצאים מעצמם ברגע שהשעון חוזר לטווח. אין מה ללחוץ."
  /// ```
  String get offlineStep3 =>
      """הם יוצאים מעצמם ברגע שהשעון חוזר לטווח. אין מה ללחוץ.""";

  /// ```dart
  /// "רשימה במרחק החלקה אחת"
  /// ```
  String get tileTitle => """רשימה במרחק החלקה אחת""";

  /// ```dart
  /// "הוספת האריח של Pantry"
  /// ```
  String get tileSubtitle => """הוספת האריח של Pantry""";

  /// ```dart
  /// "אריחים הם המסכים שליד לוח השעון. Pantry מפרסמת אריח שמציג את שמות הרשימות שלך, כך שרשימה נמצאת במרחק החלקה ולא במרחק פתיחת אפליקציה."
  /// ```
  String get tileBody =>
      """אריחים הם המסכים שליד לוח השעון. Pantry מפרסמת אריח שמציג את שמות הרשימות שלך, כך שרשימה נמצאת במרחק החלקה ולא במרחק פתיחת אפליקציה.""";

  /// ```dart
  /// "מלוח השעון, החלק לצדדים עד שתגיע לאריחים."
  /// ```
  String get tileStep1 => """מלוח השעון, החלק לצדדים עד שתגיע לאריחים.""";

  /// ```dart
  /// "לחץ לחיצה ארוכה, הקש על הפלוס, ובחר את Pantry מהרשימה."
  /// ```
  String get tileStep2 =>
      """לחץ לחיצה ארוכה, הקש על הפלוס, ובחר את Pantry מהרשימה.""";

  /// ```dart
  /// "הקש על רשימה באריח כדי לפתוח את האפליקציה ישירות עליה."
  /// ```
  String get tileStep3 =>
      """הקש על רשימה באריח כדי לפתוח את האפליקציה ישירות עליה.""";
}

class TourMessagesHe extends TourMessages {
  final MessagesHe _parent;
  const TourMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "החלפת רשימות כאן"
  /// ```
  String get switcherTitle => """החלפת רשימות כאן""";

  /// ```dart
  /// "הקש על שם הרשימה כדי לעבור לרשימה אחרת או ליצור רשימה חדשה."
  /// ```
  String get switcherBody =>
      """הקש על שם הרשימה כדי לעבור לרשימה אחרת או ליצור רשימה חדשה.""";

  /// ```dart
  /// "הוספת פריט"
  /// ```
  String get composeTitle => """הוספת פריט""";

  /// ```dart
  /// "הקלד כאן משהו שצריך והוסף אותו. הצ׳יפים שמעליו קובעים קטגוריה, כמות ועוד."
  /// ```
  String get composeBody =>
      """הקלד כאן משהו שצריך והוסף אותו. הצ׳יפים שמעליו קובעים קטגוריה, כמות ועוד.""";

  /// ```dart
  /// "הכול בתפריט אחד"
  /// ```
  String get menuTitle => """הכול בתפריט אחד""";

  /// ```dart
  /// "לחיצה ארוכה על הפריט מציגה את כל מה שאפשר לעשות איתו."
  /// ```
  String get menuBodyTouch =>
      """לחיצה ארוכה על הפריט מציגה את כל מה שאפשר לעשות איתו.""";

  /// ```dart
  /// "לחיצה ימנית על הפריט מציגה את כל מה שאפשר לעשות איתו."
  /// ```
  String get menuBodyPointer =>
      """לחיצה ימנית על הפריט מציגה את כל מה שאפשר לעשות איתו.""";

  /// ```dart
  /// "החלקה לפעולות מהירות"
  /// ```
  String get swipeTitle => """החלקה לפעולות מהירות""";

  /// ```dart
  /// "החלק את הפריט שמאלה כדי לסמן אותו, או ימינה כדי להסיר אותו או להעביר אותו לארכיון. החלקה עד הסוף מבצעת את הפעולה מיד."
  /// ```
  String get swipeBody =>
      """החלק את הפריט שמאלה כדי לסמן אותו, או ימינה כדי להסיר אותו או להעביר אותו לארכיון. החלקה עד הסוף מבצעת את הפעולה מיד.""";

  /// ```dart
  /// "פעולות מהירות במעבר עכבר"
  /// ```
  String get hoverTitle => """פעולות מהירות במעבר עכבר""";

  /// ```dart
  /// "הצבע על הפריט והפעולות המהירות שלו יופיעו בפינה שלו."
  /// ```
  String get hoverBody =>
      """הצבע על הפריט והפעולות המהירות שלו יופיעו בפינה שלו.""";

  /// ```dart
  /// "התפריט של הרשימה"
  /// ```
  String get listMenuTitle => """התפריט של הרשימה""";

  /// ```dart
  /// "הקש על ⋮ למיון ולתצוגה, לבחירת פריטים, להגדרות הרשימה, ולקטגוריות, החנויות והתוויות שלה."
  /// ```
  String get listMenuBody =>
      """הקש על ⋮ למיון ולתצוגה, לבחירת פריטים, להגדרות הרשימה, ולקטגוריות, החנויות והתוויות שלה.""";

  /// ```dart
  /// "ספירת מה שיש"
  /// ```
  String get stockStepperTitle => """ספירת מה שיש""";

  /// ```dart
  /// "הקש על − או + כדי לספור אחד-אחד. החזק את − כשהכול נגמר, או החזק את + כדי למלא בחזרה עד המקסימום."
  /// ```
  String get stockStepperBody =>
      """הקש על − או + כדי לספור אחד-אחד. החזק את − כשהכול נגמר, או החזק את + כדי למלא בחזרה עד המקסימום.""";

  /// ```dart
  /// "הקלדת כמות"
  /// ```
  String get stockAmountTitle => """הקלדת כמות""";

  /// ```dart
  /// "החזק את הכמות כדי להקליד אותה ידנית."
  /// ```
  String get stockAmountBody => """החזק את הכמות כדי להקליד אותה ידנית.""";

  /// ```dart
  /// "כבר בעגלה?"
  /// ```
  String get tripCheckTitle => """כבר בעגלה?""";

  /// ```dart
  /// "החלק את הפריט שמאלה כדי לסמן אותו."
  /// ```
  String get tripCheckBodyTouch => """החלק את הפריט שמאלה כדי לסמן אותו.""";

  /// ```dart
  /// "גרור את הפריט שמאלה כדי לסמן אותו."
  /// ```
  String get tripCheckBodyPointer => """גרור את הפריט שמאלה כדי לסמן אותו.""";

  /// ```dart
  /// "לא הפעם?"
  /// ```
  String get tripDropTitle => """לא הפעם?""";

  /// ```dart
  /// "החלק את הפריט ימינה כדי להוציא אותו מהקנייה הזו. הוא נשאר ברשימה שלך."
  /// ```
  String get tripDropBodyTouch =>
      """החלק את הפריט ימינה כדי להוציא אותו מהקנייה הזו. הוא נשאר ברשימה שלך.""";

  /// ```dart
  /// "גרור את הפריט ימינה כדי להוציא אותו מהקנייה הזו. הוא נשאר ברשימה שלך."
  /// ```
  String get tripDropBodyPointer =>
      """גרור את הפריט ימינה כדי להוציא אותו מהקנייה הזו. הוא נשאר ברשימה שלך.""";

  /// ```dart
  /// "הבנתי"
  /// ```
  String get gotIt => """הבנתי""";

  /// ```dart
  /// "צריך יותר משם?"
  /// ```
  String get expandTitle => """צריך יותר משם?""";

  /// ```dart
  /// "הרחב את שורת ההוספה לטופס המלא, לכמות, לקטגוריה, להערות ועוד."
  /// ```
  String get expandBody =>
      """הרחב את שורת ההוספה לטופס המלא, לכמות, לקטגוריה, להערות ועוד.""";

  /// ```dart
  /// "הכול לרשימה הזו"
  /// ```
  String get gridMenuTitle => """הכול לרשימה הזו""";

  /// ```dart
  /// "כל אריח הוא קבוצה. הקש עליו כדי לראות מה יש בו, או כדי לבצע אותו מיד."
  /// ```
  String get gridMenuBody =>
      """כל אריח הוא קבוצה. הקש עליו כדי לראות מה יש בו, או כדי לבצע אותו מיד.""";

  /// ```dart
  /// "בחירה"
  /// ```
  String get selectionTitle => """בחירה""";

  /// ```dart
  /// "הקש על פריטים כדי לבחור אותם או לבטל את בחירתם. הסרגל למטה פועל על כל מה שנבחר."
  /// ```
  String get selectionBodyTouch =>
      """הקש על פריטים כדי לבחור אותם או לבטל את בחירתם. הסרגל למטה פועל על כל מה שנבחר.""";

  /// ```dart
  /// "לחץ על פריטים כדי לבחור אותם או לבטל את בחירתם. הכפתורים כאן למעלה פועלים על כל מה שנבחר."
  /// ```
  String get selectionBodyPointer =>
      """לחץ על פריטים כדי לבחור אותם או לבטל את בחירתם. הכפתורים כאן למעלה פועלים על כל מה שנבחר.""";

  /// ```dart
  /// "החיפוש נמצא כאן למטה"
  /// ```
  String get navSearchTitle => """החיפוש נמצא כאן למטה""";

  /// ```dart
  /// "החיפוש נמצא למטה, בהישג האגודל. הקש עליו כדי לחפש ברשימה הזו. אפשר לבחור מה יופיע בכפתורים האלה בהגדרות."
  /// ```
  String get navSearchBody =>
      """החיפוש נמצא למטה, בהישג האגודל. הקש עליו כדי לחפש ברשימה הזו. אפשר לבחור מה יופיע בכפתורים האלה בהגדרות.""";

  /// ```dart
  /// "חיפוש וסינון"
  /// ```
  String get searchFieldTitle => """חיפוש וסינון""";

  /// ```dart
  /// "הקלד מילים בכל סדר. הקלד מסנן כמו תווית:דחוף או חנות:שופרסל ולחץ על רווח כדי להפוך אותו למסנן."
  /// ```
  String get searchFieldBody =>
      """הקלד מילים בכל סדר. הקלד מסנן כמו תווית:דחוף או חנות:שופרסל ולחץ על רווח כדי להפוך אותו למסנן.""";
}

class ImageActionsMessagesHe extends ImageActionsMessages {
  final MessagesHe _parent;
  const ImageActionsMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "הורדה"
  /// ```
  String get download => """הורדה""";

  /// ```dart
  /// "שיתוף"
  /// ```
  String get share => """שיתוף""";

  /// ```dart
  /// "מוריד את התמונה…"
  /// ```
  String get preparing => """מוריד את התמונה…""";

  /// ```dart
  /// "התמונה נשמרה"
  /// ```
  String get saved => """התמונה נשמרה""";

  /// ```dart
  /// "לא ניתן לשמור את התמונה"
  /// ```
  String get saveFailed => """לא ניתן לשמור את התמונה""";

  /// ```dart
  /// "לא ניתן לשתף את התמונה"
  /// ```
  String get shareFailed => """לא ניתן לשתף את התמונה""";
}

class SharingMessagesHe extends SharingMessages {
  final MessagesHe _parent;
  const SharingMessagesHe(this._parent) : super(_parent);

  /// ```dart
  /// "שיתוף עם אנשים"
  /// ```
  String get action => """שיתוף עם אנשים""";

  /// ```dart
  /// "משותף עם"
  /// ```
  String get title => """משותף עם""";

  /// ```dart
  /// "מי שמשתפים איתו יכול לראות את זה גם אם אחרת לא היה יכול. אפשר להוסיף רק אנשים מהבית הזה."
  /// ```
  String get hint =>
      """מי שמשתפים איתו יכול לראות את זה גם אם אחרת לא היה יכול. אפשר להוסיף רק אנשים מהבית הזה.""";

  /// ```dart
  /// "בחירה מי בבית יכול לראות את הרשימה, והאם יוכל לערוך אותה"
  /// ```
  String get listHint =>
      """בחירה מי בבית יכול לראות את הרשימה, והאם יוכל לערוך אותה""";

  /// ```dart
  /// "לא משותף עם אף אחד"
  /// ```
  String get empty => """לא משותף עם אף אחד""";

  /// ```dart
  /// "הוספת אדם"
  /// ```
  String get add => """הוספת אדם""";

  /// ```dart
  /// "שיתוף עם"
  /// ```
  String get addTitle => """שיתוף עם""";

  /// ```dart
  /// "אין אנשים נוספים בבית לשתף איתם"
  /// ```
  String get noOneToAdd => """אין אנשים נוספים בבית לשתף איתם""";

  /// ```dart
  /// "צפייה"
  /// ```
  String get canView => """צפייה""";

  /// ```dart
  /// "עריכה"
  /// ```
  String get canEdit => """עריכה""";

  /// ```dart
  /// "הפסקת השיתוף עם ${name}"
  /// ```
  String remove(String name) => """הפסקת השיתוף עם ${name}""";

  /// ```dart
  /// "השיתוף עודכן"
  /// ```
  String get saved => """השיתוף עודכן""";

  /// ```dart
  /// "לא ניתן לטעון עם מי זה משותף"
  /// ```
  String get loadFailed => """לא ניתן לטעון עם מי זה משותף""";

  /// ```dart
  /// "לא ניתן לשנות עם מי זה משותף"
  /// ```
  String get saveFailed => """לא ניתן לשנות עם מי זה משותף""";

  /// ```dart
  /// "אין לך הרשאה לשנות עם מי זה משותף"
  /// ```
  String get notAllowed => """אין לך הרשאה לשנות עם מי זה משותף""";

  /// ```dart
  /// "אפשר לשתף רק עם אנשים מהבית הזה"
  /// ```
  String get notMember => """אפשר לשתף רק עם אנשים מהבית הזה""";
}

Map<String, String> get messagesHeMap => {
  """common.scopeFilter""": """הצגה""",
  """common.scopeEverything""": """הכול""",
  """common.scopeGlobalOnly""": """גלובליים בלבד""",
  """common.appTitle""": """Pantry""",
  """common.add""": """הוספה""",
  """common.cancel""": """ביטול""",
  """common.delete""": """מחיקה""",
  """common.save""": """שמירה""",
  """common.retry""": """נסה שוב""",
  """common.refresh""": """רענון""",
  """common.logout""": """התנתקות""",
  """common.loading""": """טוען...""",
  """common.error""": """שגיאה""",
  """common.copy""": """העתק""",
  """common.copied""": """הועתק""",
  """common.closeDialog""": """סיום""",
  """common.dismiss""": """סגור""",
  """common.remove""": """הסר""",
  """common.noSearchResults""": """אין תוצאות לחיפוש.""",
  """common.selectAll""": """בחר הכל""",
  """common.clearSelection""": """נקה בחירה""",
  """common.select""": """בחירה""",
  """common.search""": """חיפוש""",
  """common.clear""": """נקה""",
  """common.more""": """עוד""",
  """common.sort""": """מיון""",
  """common.permissionDenied""": """אין לך הרשאה לבצע פעולה זו""",
  """common.noAccessTitle""": """אין גישה""",
  """common.noAccessBody""":
      """עדיין אין לך גישה לשום דבר במשק בית זה. מנהל יכול להעניק לך הרשאות באפליקציית הווב של Pantry.""",
  """common.sessionExpiredTitle""": """ההתחברות פגה""",
  """common.sessionExpiredBody""":
      """השרת כבר לא מקבל את ההתחברות שלך. הנתונים שלך עדיין כאן, וכל שינוי ימתין עד שתתחבר מחדש.""",
  """common.signInAgain""": """התחברות מחדש""",
  """common.serverMovedTitle""": """כתובת השרת השתנתה""",
  """common.serverMovedUnknownBody""":
      """השרת שלך מפנה שינויים לכתובת אחרת, ולכן אי אפשר לשמור אותם. הם ממתינים כאן עד להתחברות מחדש עם הכתובת הנוכחית של השרת.""",
  """common.useNewAddress""": """שימוש בכתובת החדשה""",
  """login.connectToNextcloud""": """התחבר לשרת ה-Nextcloud שלך""",
  """login.serverUrl""": """כתובת השרת""",
  """login.serverUrlHint""": """cloud.example.com""",
  """login.connect""": """התחבר""",
  """login.waitingForAuth""": """ממתין לאימות...
אנא השלם את ההתחברות בדפדפן.""",
  """login.couldNotConnect""": """לא ניתן להתחבר לשרת. אנא בדוק את הכתובת.""",
  """login.loginFailed""": """ההתחברות נכשלה. אנא נסה שוב.""",
  """login.seeDetails""": """הצג פרטים""",
  """login.errorDetailsTitle""": """פרטי השגיאה""",
  """login.untrustedCertTitle""": """תעודה לא מהימנה""",
  """login.untrustedCertWarning""":
      """סמוך על התעודה הזו רק אם אתה מזהה את הטביעה הדיגיטלית. סמיכה על תעודה לא צפויה עלולה לאפשר לתוקף לקרוא את התעבורה שלך.""",
  """login.trustCertificate""": """סמוך על התעודה""",
  """login.certFingerprint""": """טביעה דיגיטלית SHA-256""",
  """login.certSubject""": """נושא""",
  """login.certIssuer""": """מנפיק""",
  """login.certValidity""": """בתוקף""",
  """login.useAppPassword""": """התחברות באמצעות סיסמת יישום""",
  """login.useBrowserLogin""": """התחברות באמצעות הדפדפן""",
  """login.username""": """שם משתמש""",
  """login.appPassword""": """סיסמת יישום""",
  """login.appPasswordHelp""":
      """צרו סיסמת יישום ב‑Nextcloud תחת הגדרות → אבטחה → מכשירים והפעלות. השתמשו בזה אם התחברות הדפדפן לא נפתחת או שהשרת שלכם משתמש באישור בחתימה עצמית.""",
  """login.appPasswordMissing""": """אנא הזינו שם משתמש וסיסמת יישום.""",
  """login.signIn""": """התחברות""",
  """login.couldNotReachServer""":
      """לא ניתן להגיע לשרת. בדקו את הכתובת ואת חיבור הרשת או ה‑VPN שלכם.""",
  """login.connectionTimeout""":
      """השרת לא הגיב בזמן. בדקו את חיבור הרשת או ה‑VPN שלכם ונסו שוב.""",
  """login.couldNotSaveSignIn""":
      """ההתחברות הצליחה, אבל המכשיר לא הצליח לשמור אותה. נקו את האחסון של Pantry בהגדרות המכשיר והתחברו שוב.""",
  """login.certProbeFailed""":
      """לא ניתן היה לקרוא את אישור השרת כדי לאמת אותו. ייתכן שהחיבור אינו יציב או שהשרת אינו זמין.""",
  """home.noHouses""": """אין בתים עדיין.""",
  """home.noHousesBody""":
      """בתים הם מרחבים משותפים למשק הבית שלך. צור את הבית הראשון שלך כדי להתחיל להוסיף רשימות, תמונות והערות.""",
  """home.createHouse""": """צור בית""",
  """home.houseName""": """שם הבית""",
  """home.houseDescription""": """תיאור (אופציונלי)""",
  """home.createHouseFailed""": """יצירת הבית נכשלה.""",
  """home.failedToLoadHouses""": """טעינת הבתים נכשלה.""",
  """home.serverAppMissingTitle""": """Pantry לא מותקן""",
  """home.serverAppMissingBody""":
      """אפליקציה זו היא לקוח עבור אפליקציית Pantry ב-Nextcloud. נראה ש-Pantry עדיין לא מותקן בשרת שלך. בקש ממנהל המערכת להתקין אותו מחנות האפליקציות של Nextcloud, או התקן בעצמך אם יש לך הרשאות מנהל.""",
  """home.openAppStore""": """פתח אפליקציות Nextcloud""",
  """home.learnMore""": """למד עוד""",
  """nav.checklists""": """רשימות""",
  """nav.checklist""": """רשימה""",
  """nav.lists""": """רשימות""",
  """nav.list""": """רשימה""",
  """nav.photoBoard""": """לוח תמונות""",
  """nav.notesWall""": """קיר הערות""",
  """widget.chooseListsTitle""": """בחירת רשימות""",
  """widget.chooseListsSubtitle""": """בחר אילו רשימות הווידג'ט הזה יציג.""",
  """widget.chooseListTitle""": """בחירת רשימה""",
  """widget.chooseListSubtitle""": """בחר את הרשימה שהווידג'ט הזה יציג.""",
  """widget.noLists""": """אין רשימות זמינות.""",
  """widget.hideCheckbox""": """הסתרת תיבות סימון""",
  """widget.hideCheckboxBody""":
      """הקש על פריט כדי לסמן אותו. הקש במקום שבו הייתה תיבת הסימון כדי לפתוח את הפריט.""",
  """onboarding.next""": """הבא""",
  """onboarding.back""": """חזור""",
  """onboarding.skip""": """דלג""",
  """onboarding.done""": """בואו נתחיל""",
  """onboarding.welcomeUpdateTitle""": """מה חדש""",
  """onboarding.checklistsRedesignTitle""": """הרשימות בעיצוב חדש""",
  """onboarding.checklistsRedesignBody""":
      """עמוד הרשימות נבנה מחדש מהיסוד — מבנה נקי יותר, דרך מהירה להוסיף פריטים ופעולות מהירות על כל שורה. הדפים הבאים יסבירו מה חדש.""",
  """onboarding.checklistSelectorTitle""": """החלף רשימות מלמעלה""",
  """onboarding.checklistSelectorBody""":
      """הקש על שם הרשימה או על הסמל למעלה כדי להחליף בין רשימות או ליצור רשימה חדשה.""",
  """onboarding.checklistSelectorHint""": """הקש כדי להחליף רשימות""",
  """onboarding.mockListGroceries""": """מצרכים""",
  """onboarding.mockListHardware""": """חומרי בניין""",
  """onboarding.mockListWeekend""": """טיול סוף שבוע""",
  """onboarding.newListLabel""": """רשימה חדשה""",
  """onboarding.swipeActionsTitle""": """החלקה לפעולות מהירות""",
  """onboarding.swipeActionsBody""":
      """החלק פריט שמאלה כדי לסמן אותו, או ימינה כדי להסיר אותו או להעביר אותו לארכיון. החלקה עד הסוף מבצעת את הפעולה מיד, ו״ביטול״ זמין אם זו הייתה טעות.""",
  """onboarding.swipeActionsHint""": """החלק ימינה""",
  """onboarding.swipeActionsHintBack""": """החלק שמאלה""",
  """onboarding.swipeActionsHintFull""": """החליקו עד הסוף""",
  """onboarding.contextMenuTitle""": """הכול בתפריט אחד""",
  """onboarding.contextMenuBody""":
      """לחיצה ארוכה על פריט, רשימה, הערה או תמונה מציגה את כל מה שאפשר לעשות איתם. עם עכבר, לחץ לחיצה ימנית.""",
  """onboarding.contextMenuHintTouch""": """לחיצה ארוכה""",
  """onboarding.addItemsTitle""": """דרך מהירה יותר להוסיף פריטים""",
  """onboarding.addItemsBody""":
      """הקש על השדה בתחתית כדי להקליד פריט חדש, ואז סמן אותו עם קטגוריה, כמות, חזרתיות או תמונה באמצעות הצ'יפים שמעליו.""",
  """onboarding.mockComposeListName""": """מצרכים""",
  """onboarding.progressHeroTitle""": """הסתר את כרטיס ההתקדמות""",
  """onboarding.progressHeroBody""":
      """לא צריך את טבעת ההתקדמות בראש הרשימה? החלק אותה החוצה.""",
  """onboarding.progressHeroHint""": """החלק כדי להסיר""",
  """onboarding.progressHeroDismissTitle""": """הסתר את כרטיס ההתקדמות""",
  """onboarding.progressHeroDismissBody""":
      """לא צריך את טבעת ההתקדמות למעלה? לחץ על ה-X בכרטיס כדי להסתיר אותו.""",
  """onboarding.widgetListsTitle""": """בחר רשימות לווידג'ט""",
  """onboarding.widgetListsBody""":
      """הוסף את הווידג'ט של Pantry למסך הבית כדי לראות במבט אחד כמה פריטים נותרו בכל רשימה — בלי לפתוח את האפליקציה.""",
  """onboarding.widgetListsActionLabel""": """בחר רשימות""",
  """onboarding.widgetListsWidgetTitle""": """Pantry""",
  """onboarding.widgetListsWidgetEmpty""": """הכל בוצע""",
  """onboarding.pinnedNotesTitle""": """השאר הערות חשובות בראש הקיר""",
  """onboarding.pinnedNotesBody""":
      """הצמד הערה מהתפריט שלה — בלחיצה ארוכה או בלחיצה ימנית — כדי שתישאר בראש קיר ההערות, מעל הערות חדשות יותר.""",
  """onboarding.mockPinnedNoteTitle""": """סיסמת Wi-Fi""",
  """onboarding.mockPinnedNoteContent""": """רשת: בית
סיסמה: pantry-rocks""",
  """onboarding.mockItemName""": """עגבניות""",
  """onboarding.mockItemQuantity""": """x2""",
  """onboarding.mockItemCategory""": """ירקות""",
  """onboarding.mockHardwareItemName""": """נורות""",
  """onboarding.mockBulkItemThird""": """חלב""",
  """onboarding.mockBulkItemFourth""": """לחם""",
  """onboarding.allListsTitle""": """הכל בתצוגה אחת""",
  """onboarding.allListsBody""":
      """פתח את התצוגה כל הרשימות ממחליף הרשימות כדי לראות פריטים מכל הרשימות ביחד. כשמוסיפים פריט מכאן, הטופס שואל לאיזו רשימה להוסיף אותו — בוחרים אותה מצ'יפ הרשימה.""",
  """onboarding.bulkAddTitle""": """הוספת פריטים רבים בבת אחת""",
  """onboarding.bulkAddBody""":
      """הפעל את מתג מרובה והשדה הופך לתיבת קלט רב-שורתית — כל שורה הופכת לפריט נפרד. נוח כשמדביקים רשימה או רושמים קנייה שלמה בבת אחת.""",
  """onboarding.bulkSelectTitle""": """בצע פעולה על כמה פריטים בבת אחת""",
  """onboarding.bulkSelectBody""":
      """בחר ״בחירה״ בתפריט של פריט — או ״בחירת פריטים״ בתפריט הרשימה — כדי להתחיל לבחור, ואז העבר, העתק, קבע קטגוריה או מחק את כל מה שבחרת בבת אחת.""",
  """onboarding.barcodeScanTitle""": """סרוק ברקוד כדי להוסיף פריטים""",
  """onboarding.barcodeScanBody""":
      """הקש על כפתור הסריקה בשורת ההוספה וכוון את המצלמה אל הברקוד של מוצר. Pantry מאתר את השם, הקטגוריה והתמונה וממלא אותם עבורך — או הקלד את המספר ידנית. הסריקה הראשונה של מוצר מבצעת את החיפוש; לאחר מכן זה מיידי עבור כל בני הבית.""",
  """onboarding.barcodeScanMockName""": """Coca-Cola Zero""",
  """onboarding.barcodeScanMockCategory""": """משקאות""",
  """onboarding.priceTitle""": """הוסף מחירים לפריטים שלך""",
  """onboarding.priceBody""":
      """תנו לכל פריט מחיר — סכום יחיד או טווח — במטבע שתבחרו. הוא מוצג כתגית על הפריט, ותוכלו לסנן את הרשימה לפי מחיר כדי לעמוד בתקציב.""",
  """onboarding.priceMockName""": """שמן זית""",
  """onboarding.shoppingIntroTitle""": """קונים חנות אחר חנות""",
  """onboarding.shoppingIntroBody""":
      """התחילו מסע קניות על הרשימות שלכם, עברו בין החנויות לפי הסדר וסמנו פריטים תוך כדי — עם סכום מחירים מתעדכן.""",
  """onboarding.shoppingMockStoreActive""": """סופרמרקט""",
  """onboarding.shoppingMockStoreNext""": """בית מרקחת""",
  """onboarding.categoryScopeTitle""": """קטגוריות לכל רשימה""",
  """onboarding.categoryScopeBody""":
      """השאירו קטגוריה ברשימה אחת, או הפכו אותה לגלובלית כך שתופיע בכל הרשימות. קטגוריות חדשות נשארות גלובליות אלא אם בוחרים רשימה.""",
  """onboarding.categoryScopeGlobalCaption""": """מופיעה בכל הרשימות""",
  """onboarding.categoryScopeScopedCaption""": """מופיעה ברשימה זו בלבד""",
  """onboarding.customFieldsTitle""": """שדות משלכם""",
  """onboarding.customFieldsBody""":
      """עקבו אחרי הפרטים שחשובים לכם — תאריך תפוגה, מעבר בסופר, מידה. הגדירו שדה פעם אחת לכל הבית או לרשימה אחת, והוא יופיע בכל פריט.""",
  """onboarding.customFieldsMockExpiry""": """תפוגה""",
  """onboarding.customFieldsMockExpiryValue""": """12 בספט׳""",
  """onboarding.customFieldsMockAisle""": """מעבר""",
  """onboarding.customFieldsMockAisleValue""": """מוצרי חלב""",
  """onboarding.customFieldsTypesCaption""":
      """בחרו את הסוג שמתאים למה שאתם רושמים.""",
  """onboarding.watchTitle""": """Pantry על פרק היד""",
  """onboarding.watchBody""":
      """יש אפליקציה ל־Wear OS. הרשימות, הפתקים ולוח התמונות על השעון, עובדים גם בלי שום קליטה, וקניות שאפשר לעשות כשהטלפון בכיס.""",
  """onboarding.joinTripTitle""": """לקנות ביחד""",
  """onboarding.joinTripBody""":
      """כשמישהו בבית יצא לקניות, כרזה מציעה לך להצטרף לקנייה שלו במקום לפתוח עוד אחת משלך. אתם עוברים עליה יחד — מה שאחד מכם מסמן נעלם גם לשני.""",
  """onboarding.joinTripMockHousemate""": """דנה""",
  """onboarding.joinTripHow""":
      """כבר באמצע קנייה? ההצטרפות שומרת קודם את הקנייה שלך בהיסטוריה. אם תצא מקנייה שהצטרפת אליה, היא ממשיכה לכל מי שנשאר בה.""",
  """onboarding.inventoryTitle""": """לדעת מה יש בארון""",
  """onboarding.inventoryBody""":
      """מלאים עוקבים אחרי כמה יש לך מכל דבר ומתי הוא פג תוקף. מורידים כמויות תוך כדי שימוש, ו-Pantry מסמן מה עומד להיגמר או לפוג.""",
  """onboarding.inventoryHow""":
      """הגדירו למלאי רשימת השלמה בהגדרות שלו, וכל מה שנגמר או פג תוקף יתווסף אליה. מסמנים אותו בחנות והמלאי מתמלא בחזרה.""",
  """onboarding.inventoryMockEggs""": """ביצים""",
  """onboarding.inventoryMockMilk""": """חלב""",
  """onboarding.inventoryMockFlour""": """קמח""",
  """onboarding.templateTitle""": """תבניות למה שקונים תמיד""",
  """onboarding.templateBody""":
      """שמרו בתבנית את הפריטים שאתם מוסיפים שוב ושוב. צרפו אותה לרשימה, והקלדה ברשימה תציע את הפריטים שלה, עם כל הפרטים.""",
  """onboarding.templateMockName""": """קניות שבועיות""",
  """onboarding.templateMockTyped""": """חל""",
  """onboarding.templateMockFirst""": """חלב""",
  """onboarding.templateMockSecond""": """חלה""",
  """onboarding.smartInputTitle""": """כתבו כמו שאתם אומרים""",
  """onboarding.smartInputBody""":
      """כתבו "2 ליטר חלב" ו־Pantry ימלא את הכמות ויציע קטגוריה לפי מה שבני הבית בחרו בעבר לפריט הזה. מה שאתם מקלידים או בוחרים בעצמכם תמיד קובע.""",
  """onboarding.smartInputMockTyped""": """2 ליטר חלב""",
  """onboarding.smartInputMockName""": """חלב""",
  """onboarding.smartInputMockAmount""": """2 ליטר""",
  """onboarding.smartInputMockCategory""": """מוצרי חלב""",
  """onboarding.dev.showOnboarding""": """הצג היכרות""",
  """onboarding.dev.pickLastSeenTitle""": """תצוגה מקדימה של החדש""",
  """onboarding.dev.pickLastSeenBody""":
      """בחרו פלטפורמה וגרסה: תראו את החידושים והסיורים שמי שמעדכן אליה מקבל שם.""",
  """onboarding.dev.neverSeen""": """מעולם לא נצפה (משתמש חדש)""",
  """onboarding.dev.platformAndroid""": """Android""",
  """onboarding.dev.platformIphone""": """iPhone""",
  """onboarding.dev.platformDesktop""": """מחשב""",
  """onboarding.dev.previewNewUser""": """הסיור המלא""",
  """onboarding.dev.previewNoPages""": """אין חידושים""",
  """onboarding.dev.forceAllFeatures""": """הפעל את כל התכונות""",
  """onboarding.dev.sendTestNotification""": """שלח התראת בדיקה""",
  """onboarding.dev.pretendTouch""": """הדמיית מגע""",
  """notificationsIntro.title""": """הישאר מעודכן""",
  """notificationsIntro.body""":
      """Pantry יכול להודיע לך כשבני משק הבית מוסיפים פריטים לרשימות, מעלים תמונות או משאירים הערות. ההתראות נשלפות מהשרת שלך — שום דבר לא עובר דרך Google או צדדים שלישיים.""",
  """notificationsIntro.bullet1""": """התראות על פעילות במשק הבית""",
  """notificationsIntro.bullet2""": """נשלפות ישירות מהשרת שלך""",
  """notificationsIntro.bullet3""": """עובד גם כשהאפליקציה סגורה""",
  """notificationsIntro.enableButton""": """הפעל התראות""",
  """notificationsIntro.skipButton""": """לא עכשיו""",
  """notificationsIntro.permissionDeniedTitle""": """ההרשאה נדחתה""",
  """notificationsIntro.permissionDeniedBody""":
      """תוכל להפעיל התראות מאוחר יותר בהגדרות האפליקציה. אם המכשיר חוסם אותן, תצטרך לאשר אותן קודם בהגדרות המערכת.""",
  """notificationsIntro.ok""": """אישור""",
  """about.title""": """אודות""",
  """about.developer""": """מפתח""",
  """about.documentation""": """תיעוד""",
  """about.tour""": """סיור היכרות""",
  """about.tourConfirmBody""":
      """פעולה זו מחזירה אותך לרשימות שלך ומתחילה שם את הסיור. שאר הטיפים, כמו אלה למלאים ולקניות, יוצגו שוב כשתגיע אליהם.""",
  """about.tourConfirmStart""": """התחלת הסיור""",
  """about.whatsNew""": """מה חדש""",
  """about.repository""": """קוד מקור""",
  """about.nextcloudApp""": """אפליקציית Nextcloud""",
  """about.privacyPolicy""": """מדיניות פרטיות""",
  """about.feedback""": """משוב ובעיות""",
  """about.serverVersion""": """שרת Nextcloud""",
  """about.pantryServerVersion""": """Pantry בשרת""",
  """about.versionUnknown""": """לא ידוע""",
  """about.buyMeACoffee""": """קנו לי קפה""",
  """settings.title""": """הגדרות האפליקציה""",
  """settings.searchHint""": """חיפוש בהגדרות""",
  """settings.searchEmpty""": """אין הגדרות שמתאימות לחיפוש.""",
  """settings.generalSection""": """כללי""",
  """settings.generalSectionBody""": """שפה, ערכת נושא וצבעים""",
  """settings.interfaceSection""": """ממשק""",
  """settings.interfaceSectionBody""": """ניווט, רשימות, פתקים ותמונות""",
  """settings.houseSection""": """בית""",
  """settings.houseSectionBody""":
      """שם, שעות, סל מחזור, קטגוריות, חנויות ועוד""",
  """settings.houseCategories""": """קטגוריות""",
  """settings.houseCategoriesBody""": """קיבוץ פריטים וקביעת סדר הקנייה""",
  """settings.houseLabels""": """תוויות""",
  """settings.houseLabelsBody""": """סימון פריטים בכל הרשימות""",
  """settings.houseCustomFields""": """שדות מותאמים אישית""",
  """settings.houseCustomFieldsBody""": """פרטים נוספים לשמור על פריטים""",
  """settings.houseStores""": """חנויות""",
  """settings.houseStoresBody""": """איפה קונים ומה קונים שם""",
  """settings.houseReminders""": """תזכורות קנייה""",
  """settings.houseRemindersBody""": """מה לזכור כשמתחילים קנייה""",
  """settings.houseGeneral""": """כללי""",
  """settings.houseAdminOnly""": """רק מנהלי הבית יכולים לשנות את אלה.""",
  """settings.houseDescriptionTitle""": """תיאור""",
  """settings.houseNoDescription""": """אין תיאור""",
  """settings.houseTimes""": """שעות""",
  """settings.houseTimezone""": """אזור זמן""",
  """settings.houseTimezoneBody""":
      """שעות הפתיחה מחדש והתזכורות, ותחילת כל יום, נקבעות לפי אזור הזמן הזה.""",
  """settings.houseTimezoneSearch""": """חיפוש אזורי זמן""",
  """settings.houseRecurrenceTime""": """פריטים חוזרים נפתחים מחדש""",
  """settings.houseRecurrenceTimeBody""":
      """פריטים חוזרים חוזרים להיות פתוחים בסביבות השעה הזו, לפי אזור הזמן של הבית.""",
  """settings.houseRecurrenceTimeBodyServer""":
      """פריטים חוזרים חוזרים להיות פתוחים בסביבות השעה הזו, לפי אזור הזמן של השרת.""",
  """settings.houseFieldReminderTime""": """תזכורות תאריך""",
  """settings.houseFieldReminderTimeBody""":
      """תזכורות לשדות תאריך נשלחות בסביבות השעה הזו, לפי אזור הזמן של הבית.""",
  """settings.houseFieldReminderTimeBodyServer""":
      """תזכורות לשדות תאריך נשלחות בסביבות השעה הזו, לפי אזור הזמן של השרת.""",
  """settings.houseTrash""": """סל המחזור""",
  """settings.houseTrashRetention""": """שמירה בסל המחזור""",
  """settings.houseTrashRetentionBody""":
      """כמה זמן רשימות, פריטים, הערות ותמונות שנמחקו נשארים בסל המחזור לפני שהם נמחקים לצמיתות.""",
  """settings.houseTrashRetentionForever""": """עד שיוסרו""",
  """settings.houseTrashRetentionLabel""": """ימים""",
  """settings.houseTrashRetentionHint""": """עם 0 הם נשארים עד שתסיר אותם.""",
  """settings.houseTrashRetentionInvalid""":
      """יש להזין מספר שלם בין 0 ל-3650.""",
  """settings.houseSaveFailed""": """לא ניתן היה לשמור את הגדרות הבית.""",
  """settings.interfaceNavigationSection""": """ניווט""",
  """settings.interfaceListsSection""": """רשימות""",
  """settings.interfaceItemActionsSection""": """פעולות על פריטים""",
  """settings.interfaceAddingSection""": """הוספת פריטים""",
  """settings.interfaceNotesSection""": """פתקים""",
  """settings.interfacePhotosSection""": """תמונות""",
  """settings.interfaceNavigationPage""": """ניווט ותפריטים""",
  """settings.interfaceNavigationPageBody""":
      """סדר הלשוניות, הכפתורים התחתונים וסגנון התפריט""",
  """settings.interfaceListsPageBody""":
      """שורות פריטים, לחיצה, החלקה והוספת פריטים""",
  """settings.interfaceNotesPageBody""": """סדר, לחיצה ולחיצה ארוכה""",
  """settings.interfacePhotosPageBody""": """לחיצה ולחיצה ארוכה""",
  """settings.interfaceDevicePage""": """מכשיר""",
  """settings.interfaceDevicePageBody""": """השארת המסך דולק""",
  """settings.interfaceDisplaySection""": """תצוגה""",
  """settings.noteTapAction""": """לחיצה על פתק""",
  """settings.noteTapActionBody""": """מה קורה כשלוחצים על פתק.""",
  """settings.noteLongPressAction""": """לחיצה ארוכה על פתק""",
  """settings.noteLongPressActionBody""":
      """מה קורה כשלוחצים לחיצה ארוכה על פתק בלי לגרור אותו.""",
  """settings.photoTapAction""": """לחיצה על תמונה""",
  """settings.photoTapActionBody""": """מה קורה כשלוחצים על תמונה.""",
  """settings.photoLongPressAction""": """לחיצה ארוכה על תמונה""",
  """settings.photoLongPressActionBody""":
      """מה קורה כשלוחצים לחיצה ארוכה על תמונה בלי לגרור אותה.""",
  """settings.gestureActionNames.open""": """פתיחה""",
  """settings.gestureActionNames.edit""": """עריכה""",
  """settings.gestureActionNames.menu""": """הצגת פעולות""",
  """settings.gestureActionNames.select""": """בחירה""",
  """settings.gestureActionNames.none""": """כלום""",
  """settings.mainButton""": """כפתור ראשי""",
  """settings.mainButtonBody""": """הכפתור הגדול בתחתית המסך.""",
  """settings.sideButton""": """כפתור צדדי""",
  """settings.sideButtonBody""": """הכפתור הקטן שמעליו, בהישג האגודל.""",
  """settings.navButtonNames.search""": """חיפוש""",
  """settings.navButtonNames.none""": """כלום""",
  """settings.navButtonNames.addNote""": """פתק חדש""",
  """settings.navButtonNames.addPhoto""": """הוספת תמונה""",
  """settings.interfaceBarcodeSection""": """סריקת ברקוד""",
  """settings.interfaceFiltersSection""": """סינון""",
  """settings.listFilters""": """זכירת מסננים""",
  """settings.listFiltersBody""":
      """האם לרשימות ולרשימות המלאי יש מסננים משלהם.""",
  """settings.listFiltersSeparate""": """נפרדים לרשימות ולרשימות מלאי""",
  """settings.listFiltersSeparateHint""":
      """כל סוג רשימה שומר את המסננים שבחרתם בו.""",
  """settings.listFiltersShared""": """משותפים לכל הרשימות""",
  """settings.listFiltersSharedHint""": """מסנן שבוחרים חל על כל הרשימות.""",
  """settings.defaultItemTapAction""": """פעולת ברירת מחדל בלחיצה""",
  """settings.defaultItemTapActionBody""":
      """מה קורה כאשר לוחצים על שורת פריט.""",
  """settings.itemTapActionNames.done""": """סמן כהושלם""",
  """settings.itemTapActionNames.view""": """צפייה""",
  """settings.itemTapActionNames.edit""": """עריכה""",
  """settings.itemTapActionNames.none""": """ללא""",
  """settings.defaultItemLongPressAction""":
      """פעולת ברירת מחדל בלחיצה ארוכה""",
  """settings.defaultItemLongPressActionBody""":
      """מה קורה כאשר לוחצים לחיצה ארוכה על שורת פריט.""",
  """settings.itemLongPressActionHints.menu""":
      """פותח את הפעולות של הפריט. החזיקו וגררו כדי לשנות את הסדר.""",
  """settings.itemLongPressActionHints.multiselect""":
      """מתחיל בחירה של פריטים. החזיקו וגררו כדי לשנות את הסדר.""",
  """settings.itemLongPressActionNames.menu""": """הצגת פעולות/סידור מחדש""",
  """settings.itemLongPressActionNames.multiselect""":
      """בחירה מרובה/סידור מחדש""",
  """settings.itemLongPressActionNames.done""": """סמן כהושלם""",
  """settings.itemLongPressActionNames.view""": """צפייה""",
  """settings.itemLongPressActionNames.edit""": """עריכה""",
  """settings.itemLongPressActionNames.none""": """ללא""",
  """settings.checkboxPosition""": """מיקום תיבת הסימון""",
  """settings.checkboxPositionBody""":
      """באיזה צד של השורה תופיע תיבת הסימון.""",
  """settings.checkboxPositionNames.start""": """התחלה""",
  """settings.checkboxPositionNames.end""": """סוף""",
  """settings.composeBarPosition""": """מיקום שורת ההוספה""",
  """settings.composeBarPositionBody""":
      """באיזה צד של הרשימה תמוקם השורה להוספת פריטים.""",
  """settings.composeBarPositionNames.bottom""": """למטה""",
  """settings.composeBarPositionNames.top""": """למעלה""",
  """settings.itemView""": """תצוגת פריטים""",
  """settings.itemViewBody""": """הצג את הפריטים בשורות או ברשת של כרטיסים.""",
  """settings.itemViewNames.list""": """רשימה""",
  """settings.itemViewNames.cards""": """כרטיסים""",
  """settings.density""": """צפיפות הרשימה""",
  """settings.densityBody""": """כמה מקום כל פריט תופס ברשימות שלך.""",
  """settings.densityHints.normal""": """שורות מרווחות שקל ללחוץ עליהן.""",
  """settings.densityHints.dense""":
      """שורות צפופות יותר, כך שיותר נכנסות למסך.""",
  """settings.densityHints.compact""":
      """הכי הרבה שורות על המסך, עם אזורי לחיצה קטנים יותר.""",
  """settings.densityNames.normal""": """רגילה""",
  """settings.densityNames.dense""": """צפופה""",
  """settings.densityNames.compact""": """צפופה מאוד""",
  """settings.swipeActions""": """פעולות החלקה""",
  """settings.swipeActionsBody""":
      """החליקו פריט לאחד הצדדים כדי לראות פעולות מהירות. כשכבוי, הפעולות עוברות לכפתור תפריט בכל פריט.""",
  """settings.swipeChecklistRight""": """החלקה שמאלה על פריט ברשימה""",
  """settings.swipeChecklistLeft""": """החלקה ימינה על פריט ברשימה""",
  """settings.swipeInventoryRight""": """החלקה שמאלה על פריט במלאי""",
  """settings.swipeInventoryLeft""": """החלקה ימינה על פריט במלאי""",
  """settings.swipeShoppingRight""": """החלקה שמאלה בזמן קנייה""",
  """settings.swipeSideBody""": """החלקה עד הסוף מפעילה את הפעולה מיד.""",
  """settings.swipeActionNames.done""": """סימון""",
  """settings.swipeActionNames.renew""": """חידוש""",
  """settings.swipeActionNames.view""": """צפייה""",
  """settings.swipeActionNames.edit""": """עריכה""",
  """settings.swipeActionNames.move""": """העברה""",
  """settings.swipeActionNames.copy""": """העתקה""",
  """settings.swipeActionNames.archive""": """העברה לארכיון""",
  """settings.swipeActionNames.delete""": """הסרה""",
  """settings.swipeActionNames.none""": """כלום""",
  """settings.itemActions""": """פעולות פריט""",
  """settings.itemActionsBody""":
      """הצגת פעולות מהירות כשמצביעים על פריט. כשמכובה, הפעולות עוברות לכפתור תפריט בכל פריט.""",
  """settings.listMenuStyle""": """סגנון תפריט הרשימה""",
  """settings.listMenuStyleBody""":
      """איך תפריט הרשימה מציג את הפעולות שלו: כרטיסים לפי קטגוריה, או רשימה אחת עם כל הפעולות.""",
  """settings.listMenuStyleHints.grid""":
      """פעולות מקובצות לכרטיסים לפי מטרתן.""",
  """settings.listMenuStyleHints.list""": """כל הפעולות ברשימה נגללת אחת.""",
  """settings.listMenuStyleNames.grid""": """כרטיסים""",
  """settings.listMenuStyleNames.list""": """רשימה""",
  """settings.truncateItemNames""": """קיצור שמות פריטים ארוכים""",
  """settings.truncateItemNamesBody""":
      """שמירת כל שם פריט בשורה אחת, המסתיימת בשלוש נקודות. כשמכובה, שמות ארוכים נשברים לכמה שורות.""",
  """settings.notesCheckedToBottom""": """העברת פריטים מסומנים לתחתית""",
  """settings.notesCheckedToBottomBody""":
      """כשמסמנים פריט ברשימת סימון בפתק, הוא עובר אל מתחת לפריטים שלא סומנו. ביטול הסימון מחזיר אותו למעלה.""",
  """settings.keepScreenOnWhileShopping""": """השארת המסך דלוק בזמן קניות""",
  """settings.keepScreenOnWhileShoppingBody""":
      """המסך לא ייכבה מעצמו במהלך קנייה. כפתור ההפעלה עדיין מכבה אותו.""",
  """settings.itemDescription""": """תיאור על פריטים""",
  """settings.itemDescriptionBody""":
      """היכן מוצג התיאור של פריט בשורה שלו. תיאור ארוך מדי מסתיים בשלוש נקודות בשני המקרים.""",
  """settings.itemDescriptionHints.off""":
      """סמל קטן מראה שלפריט יש תיאור. פתחו את הפריט כדי לקרוא אותו.""",
  """settings.itemDescriptionHints.line""": """התיאור מופיע מתחת לשם הפריט.""",
  """settings.itemDescriptionHints.chip""":
      """התיאור מופיע בתוך שבב ההערה, בין פרטי הפריט.""",
  """settings.itemDescriptionNames.off""": """סמל פתק בלבד""",
  """settings.itemDescriptionNames.line""": """בשורה נפרדת""",
  """settings.itemDescriptionNames.chip""": """בתגית הפתק""",
  """settings.reuseExistingItems""": """שימוש חוזר בפריטים קיימים בעת הוספה""",
  """settings.reuseExistingItemsBody""":
      """כשמנסים להוסיף פריט שכבר קיים ברשימה, השתמש בפריט הקיים.""",
  """settings.reuseExistingItemsHints.ask""":
      """שואל אם להשתמש בפריט הקיים או להוסיף חדש.""",
  """settings.reuseExistingItemsHints.reuse""":
      """משתמש בפריט שכבר ברשימה בלי לשאול.""",
  """settings.reuseExistingItemsHints.never""": """תמיד מוסיף פריט חדש.""",
  """settings.reuseExistingItemsNames.ask""": """תמיד לשאול""",
  """settings.reuseExistingItemsNames.reuse""": """תמיד להשתמש מחדש""",
  """settings.reuseExistingItemsNames.never""": """לעולם לא להשתמש מחדש""",
  """settings.suggestArchivedItems""": """הצעת פריטים בארכיון""",
  """settings.suggestArchivedItemsBody""":
      """בעת הוספת פריט, לחפש הצעות לשימוש חוזר גם בפריטים שבארכיון. שימוש חוזר בפריט מארכיון מוציא אותו מהארכיון.""",
  """settings.smartItemInput""": """קלט חכם""",
  """settings.smartItemInputBody""":
      """זיהוי כמויות כמו ״2 ליטר חלב״ בזמן ההקלדה, והצעת הקטגוריה והכמות שבהן השתמשתם בעבר.""",
  """settings.barcodeFillName""": """מילוי השם""",
  """settings.barcodeFillNameBody""":
      """שימוש בשם המוצר מברקוד שנסרק כשם הפריט.""",
  """settings.barcodeFillCategory""": """מילוי הקטגוריה""",
  """settings.barcodeFillCategoryBody""":
      """בחירת הקטגוריה המתאימה ביותר למוצר שנסרק.""",
  """settings.barcodeFillImage""": """מילוי התמונה""",
  """settings.barcodeFillImageBody""":
      """צירוף תמונת המוצר מברקוד שנסרק לפריט.""",
  """settings.navOrderTitle""": """סדר ניווט""",
  """settings.navOrderSubtitle""":
      """שינוי הסדר של לשוניות הניווט. הפריט הראשון הוא זה שנפתח עם הפעלת האפליקציה.""",
  """settings.navOrderBody""":
      """גרור כדי לשנות את סדר הלשוניות. הקטע הגלוי הראשון נפתח עם הפעלת האפליקציה. כבה כל קטע שאינך משתמש בו כדי להסתיר את הלשונית שלו — לפחות אחד חייב להישאר פעיל.""",
  """settings.navOrderDefaultHint""": """נפתח עם הפעלת האפליקציה""",
  """settings.navOrderReset""": """איפוס""",
  """settings.visibleChipsTitle""": """פרטי פריט""",
  """settings.visibleChipsSubtitle""": """בחירת הפרטים שיוצגו בכל פריט.""",
  """settings.visibleChipsBody""":
      """כבה כל פרט שאינך רוצה שיוצג כתגית בשורות הפריטים.""",
  """settings.visibleChipsReset""": """איפוס""",
  """settings.chipNames.category""": """קטגוריה""",
  """settings.chipNames.store""": """חנות""",
  """settings.chipNames.label""": """תווית""",
  """settings.chipNames.quantity""": """כמות""",
  """settings.chipNames.price""": """מחיר""",
  """settings.chipNames.note""": """תיאור""",
  """settings.chipNames.oneTime""": """חד-פעמי""",
  """settings.chipNames.recurring""": """חוזר""",
  """settings.chipNames.list""": """רשימה""",
  """settings.language""": """שפה""",
  """settings.systemLanguage""": """ברירת מחדל (שפת המערכת)""",
  """settings.theme""": """ערכת נושא""",
  """settings.themeNames.system""": """ברירת מחדל (המערכת)""",
  """settings.themeNames.light""": """בהיר""",
  """settings.themeNames.dark""": """כהה""",
  """settings.useServerThemeColor""": """שימוש בצבע ערכת הנושא של Nextcloud""",
  """settings.useServerThemeColorBody""":
      """צביעת האפליקציה בצבע ערכת הנושא של משתמש ה-Nextcloud שלך. כבה כדי להשתמש בצבעים של האפליקציה עצמה.""",
  """settings.syncLastHouse""": """סנכרון הבית הפתוח""",
  """settings.syncLastHouseBody""":
      """פתיחת הבית שהשתמשת בו לאחרונה בכל מכשיר, ומתן אפשרות לאפליקציית הרשת ולשאר המכשירים שלך לעקוב אחרי המכשיר הזה. כבה כדי לשמור כאן בית משלך.""",
  """settings.notificationsSection""": """התראות""",
  """settings.notificationsSectionBody""":
      """התראות וכל כמה זמן לבדוק פעילות""",
  """settings.enableNotifications""": """הפעל התראות""",
  """settings.enableNotificationsBody""":
      """הצג התראות כשבני משק הבית מוסיפים או מעדכנים תוכן.""",
  """settings.pollInterval""": """בדוק פעילות חדשה""",
  """settings.pollInterval15m""": """כל 15 דקות""",
  """settings.pollInterval30m""": """כל 30 דקות""",
  """settings.pollInterval1h""": """כל שעה""",
  """settings.pollInterval2h""": """כל שעתיים""",
  """settings.pollInterval6h""": """כל 6 שעות""",
  """settings.permissionDenied""":
      """הרשאת ההתראות נדחתה. הפעל אותה בהגדרות המערכת.""",
  """settings.delivery""": """אופן קבלה""",
  """settings.deliveryPolling""": """בדיקות תקופתיות""",
  """settings.deliveryUnifiedPush""": """UnifiedPush""",
  """settings.deliveryPollingBody""":
      """Pantry בודקת בשרת שלך פעילות חדשה לפי לוח זמנים.""",
  """settings.deliveryNoDistributor""":
      """אין מפיץ UnifiedPush זמין. Pantry תבדוק לפי לוח זמנים עד שיוגדר מפיץ.""",
  """settings.deliveryServerUnsupported""":
      """השרת שלך לא תומך ב־web push. Pantry תבדוק לפי לוח זמנים במקום.""",
  """settings.deliveryFailed""":
      """ההרשמה להתראות push נכשלה. Pantry תבדוק לפי לוח זמנים במקום.""",
  """settings.noDistributorTitle""": """התקנת מפיץ""",
  """settings.noDistributorBody""":
      """UnifiedPush מעביר התראות דרך אפליקציית מפיץ נפרדת, כמו ntfy‏, NextPush או Sunup. יש להתקין אחת ולבחור שוב ב־UnifiedPush.""",
  """settings.chooseDistributor""": """בחירת מפיץ""",
  """settings.learnMore""": """מידע נוסף""",
  """settings.serverNoWebPush""":
      """השרת שלך לא תומך ב־web push. נדרש Nextcloud 34 ומעלה, עם web push מופעל בהגדרות ניהול ← התראות.""",
  """settings.deliveryEnabled""": """התראות מיידיות פעילות.""",
  """settings.pushSetup""": """הגדרת UnifiedPush""",
  """settings.pushSetupSubtitle""": """מה נדרש להתראות מיידיות""",
  """settings.pushSetupStep1""":
      """יש להתקין אפליקציית מפיץ של UnifiedPush, כמו ntfy‏, NextPush או Sunup.""",
  """settings.pushSetupStep2""":
      """השרת צריך Nextcloud 34 ומעלה, עם web push שמנהל המערכת אישר בהגדרות ניהול ← התראות.""",
  """settings.pushSetupStep3""":
      """יש לבחור UnifiedPush תחת אופן קבלה, ואז את המפיץ.""",
  """settings.pushSetupNote""":
      """Pantry ממשיכה לבדוק לפי לוח זמנים עד שהשרת מאשר את המינוי.""",
  """settings.refreshSection""": """רענון אוטומטי""",
  """settings.refreshSectionBody""":
      """כל כמה זמן כל מסך בודק שינויים בשרת בזמן הצפייה. תמיד אפשר למשוך מטה לרענון ידני.""",
  """settings.refreshSectionSubtitle""":
      """כל כמה זמן כל מסך בודק אם יש שינויים""",
  """settings.checklistRefresh""": """רשימות""",
  """settings.notesRefresh""": """פתקים""",
  """settings.photosRefresh""": """תמונות""",
  """settings.shoppingRefresh""": """מצב קניות""",
  """settings.refreshOff""": """כבוי""",
  """settings.refreshInherit""": """כמו ברשימות""",
  """settings.refresh15s""": """כל 15 שניות""",
  """settings.refresh30s""": """כל 30 שניות""",
  """settings.refresh1m""": """כל דקה""",
  """settings.refresh2m""": """כל 2 דקות""",
  """settings.refresh5m""": """כל 5 דקות""",
  """settings.watchSection""": """שעון""",
  """settings.watchSubtitle""": """חיבור שעון Wear OS והתחברות בו""",
  """settings.diagnostics.title""": """יומני אבחון""",
  """settings.diagnostics.subtitle""":
      """צפייה ושיתוף של יומן אנונימי לדיווח על תקלות""",
  """settings.diagnostics.body""":
      """Pantry שומרת במכשיר הזה יומן קצר של הבקשות, הסנכרונים והשגיאות שלה. כתובות שרת, שמות משתמש, סיסמאות ואסימונים מוסתרים, והתוכן של הרשימות, הפריטים והפתקים לעולם לא נרשם. אפשר לשתף אותו כשמדווחים על בעיה.""",
  """settings.diagnostics.thisDevice""": """המכשיר הזה""",
  """settings.diagnostics.watch""": """שעון""",
  """settings.diagnostics.problemsOnly""": """בעיות בלבד""",
  """settings.diagnostics.empty""": """עדיין לא נרשם דבר""",
  """settings.diagnostics.copied""": """היומן הועתק""",
  """settings.diagnostics.share""": """שיתוף""",
  """settings.diagnostics.shareFailed""": """לא ניתן היה לשתף את היומן""",
  """settings.diagnostics.clearTitle""": """לנקות את היומן?""",
  """settings.diagnostics.clearBody""":
      """פעולה זו מוחקת את כל מה שנרשם במכשיר הזה עד עכשיו.""",
  """settings.diagnostics.watchLoading""": """פונה לשעון…""",
  """settings.diagnostics.watchUnavailable""":
      """לא ניתן היה להתחבר לשעון. יש לפתוח את Pantry בשעון ולנסות שוב.""",
  """notifications.title""": """התראות""",
  """notifications.empty""": """אין התראות חדשות.""",
  """notifications.failedToLoad""": """טעינת ההתראות נכשלה.""",
  """notifications.dismissAll""": """סגור הכל""",
  """notifications.justNow""": """הרגע""",
  """notifications.dismissed""": """ההתראה נדחתה""",
  """categories.manageTitle""": """ניהול קטגוריות""",
  """categories.noCategories""": """אין קטגוריות עדיין.""",
  """categories.editTitle""": """עריכת קטגוריה""",
  """categories.addTitle""": """קטגוריה חדשה""",
  """categories.name""": """שם""",
  """categories.icon""": """אייקון""",
  """categories.color""": """צבע""",
  """categories.saveFailed""": """שמירת הקטגוריה נכשלה.""",
  """categories.deleteFailed""": """מחיקת הקטגוריה נכשלה.""",
  """categories.deleteConfirm""": """למחוק את הקטגוריה?""",
  """categories.deleteConfirmBody""":
      """פריטים בקטגוריה זו יהפכו ללא קטגוריה. לא ניתן לבטל פעולה זו.""",
  """categories.list""": """רשימה""",
  """categories.globalList""": """כל הרשימות (גלובלי)""",
  """categories.nameTaken""": """כבר קיימת קטגוריה בשם הזה""",
  """categories.sort.nameAZ""": """שם א'–ת'""",
  """categories.sort.nameZA""": """שם ת'–א'""",
  """categories.sort.custom""": """מותאם אישית""",
  """categories.storeOrder.title""": """סדר המעברים""",
  """categories.storeOrder.hint""":
      """סדרו את הקטגוריות לפי הסדר שבו אתם עוברים בחנות הזו. מצב קניות יעקוב אחרי הסדר הזה בזמן שאתם שם.""",
  """categories.storeOrder.store""": """חנות""",
  """categories.storeOrder.noStores""":
      """אין עדיין חנויות. הוסיפו חנות כדי לתת לה סדר משלה.""",
  """categories.storeOrder.dragHandle""": """גררו כדי לסדר מחדש""",
  """categories.storeOrder.useSharedOrder""": """להשתמש בסדר המשותף""",
  """categories.storeOrder.loadFailed""": """טעינת הסדר של החנות הזו נכשלה.""",
  """customFields.manageTitle""": """שדות מותאמים אישית""",
  """customFields.empty""":
      """אין עדיין שדות מותאמים אישית. הוסיפו אחד כדי לצרף מידע נוסף לפריטים.""",
  """customFields.addField""": """הוספת שדה""",
  """customFields.addTitle""": """שדה חדש""",
  """customFields.editTitle""": """עריכת שדה""",
  """customFields.allLists""": """כל הרשימות""",
  """customFields.deleteTitle""": """מחיקת שדה""",
  """customFields.deleteConfirm""":
      """למחוק את השדה? ערכים שכבר הוגדרו על פריטים נשמרים אך מוסתרים.""",
  """customFields.optionDeleteFailed""": """הסרת האפשרות נכשלה.""",
  """customFields.types.text""": """טקסט""",
  """customFields.types.number""": """מספר""",
  """customFields.types.checkbox""": """תיבת סימון""",
  """customFields.types.date""": """תאריך""",
  """customFields.types.select""": """בחירה""",
  """customFields.name""": """שם""",
  """customFields.namePlaceholder""": """למשל תפוגה, מעבר""",
  """customFields.type""": """סוג""",
  """customFields.typeLocked""": """לא ניתן לשנות את הסוג לאחר יצירת השדה.""",
  """customFields.scope""": """היקף""",
  """customFields.hint""": """טקסט רמז""",
  """customFields.hintPlaceholder""": """מוצג כטקסט מציין מקום של הערך""",
  """customFields.multiline""": """אזור טקסט מרובה שורות""",
  """customFields.options""": """אפשרויות""",
  """customFields.optionPlaceholder""": """תווית האפשרות""",
  """customFields.addOption""": """הוספת אפשרות""",
  """customFields.removeOption""": """הסרת אפשרות""",
  """customFields.entryMode""": """הזנת תאריך""",
  """customFields.dateAbsolute""": """מוחלט""",
  """customFields.dateRelative""": """יחסי""",
  """customFields.defaultOffset""": """היסט ברירת מחדל (ימים)""",
  """customFields.defaultOffsetPlaceholder""": """למשל 7""",
  """customFields.notifyDefault""": """תזכורת כברירת מחדל""",
  """customFields.leadTime""": """להזכיר""",
  """customFields.leadOnDay""": """באותו יום""",
  """customFields.leadDay1""": """יום לפני""",
  """customFields.leadDay2""": """יומיים לפני""",
  """customFields.leadDay3""": """3 ימים לפני""",
  """customFields.leadWeek1""": """שבוע לפני""",
  """customFields.overridePolicy""": """עקיפת תזכורת""",
  """customFields.overrideFieldOnly""": """אותה תזכורת לכל פריט""",
  """customFields.overrideItem""": """כל פריט מגדיר תזכורת משלו""",
  """customFields.stopWhenDone""": """להפסיק להזכיר כשהפריט הושלם""",
  """customFields.defaultValue""": """ערך ברירת מחדל""",
  """customFields.defaultChecked""": """מופעל כברירת מחדל""",
  """customFields.noDefault""": """ללא ברירת מחדל""",
  """customFields.noValue""": """אין ערך""",
  """customFields.daysFromToday""": """ימים מהיום""",
  """customFields.reanchor""": """עיגון מחדש של התאריך""",
  """customFields.remindMe""": """להזכיר לי""",
  """customFields.customReminder""": """תזכורת מותאמת לפריט זה""",
  """customFields.useFieldDefault""": """להשתמש בברירת המחדל של השדה""",
  """customFields.done""": """סיום""",
  """customFields.remapTitle""": """האפשרות בשימוש""",
  """customFields.remapClear""": """לנקות אותה מהפריטים האלה""",
  """stores.manageTitle""": """ניהול חנויות""",
  """stores.noStores""": """אין חנויות עדיין.""",
  """stores.itemStoresTitle""": """חנויות""",
  """stores.editTitle""": """עריכת חנות""",
  """stores.addTitle""": """חנות חדשה""",
  """stores.name""": """שם""",
  """stores.icon""": """סמל""",
  """stores.color""": """צבע""",
  """stores.saveFailed""": """שמירת החנות נכשלה.""",
  """stores.deleteFailed""": """מחיקת החנות נכשלה.""",
  """stores.deleteConfirm""": """למחוק את החנות הזו?""",
  """stores.deleteConfirmBody""":
      """החנות תוסר מכל הפריטים. לא ניתן לבטל פעולה זו.""",
  """stores.brand""": """מותג/רשת""",
  """stores.brandHint""": """לדוגמה: שופרסל, IKEA""",
  """stores.location""": """מיקום""",
  """stores.locationHint""": """לדוגמה: רחוב הרצל 12""",
  """stores.openingHours""": """שעות פתיחה""",
  """stores.aisleOrder""": """סדר המעברים""",
  """stores.aisleOrderBody""": """הסדר שבו עוברים בין המעברים בחנות הזו""",
  """stores.addOpeningHours""": """הוספת שעות פתיחה""",
  """stores.openingHoursStart""": """התחלה""",
  """stores.openingHoursEnd""": """סיום""",
  """stores.openingHoursAdd""": """הוספה""",
  """stores.contact""": """איש קשר""",
  """stores.contactHint""": """לדוגמה: טלפון, אתר, רשתות חברתיות""",
  """stores.responsible""": """אחראי""",
  """stores.responsibleHint""": """לדוגמה: מנהל החנות""",
  """stores.notes""": """הערות""",
  """stores.notesHint""": """כל דבר נוסף שכדאי לזכור""",
  """stores.noDetails""": """עדיין לא נוספו פרטים.""",
  """stores.editAction""": """עריכה""",
  """stores.sort.nameAZ""": """שם א׳–ת׳""",
  """stores.sort.nameZA""": """שם ת׳–א׳""",
  """stores.sort.custom""": """מותאם אישית""",
  """labels.manageTitle""": """ניהול תוויות""",
  """labels.noLabels""": """אין תוויות עדיין.""",
  """labels.editTitle""": """עריכת תווית""",
  """labels.addTitle""": """תווית חדשה""",
  """labels.name""": """שם""",
  """labels.icon""": """אייקון""",
  """labels.color""": """צבע""",
  """labels.saveFailed""": """שמירת התווית נכשלה.""",
  """labels.deleteFailed""": """מחיקת התווית נכשלה.""",
  """labels.deleteConfirm""": """למחוק את התווית הזו?""",
  """labels.deleteConfirmBody""":
      """התווית תוסר מכל הפריטים. לא ניתן לבטל פעולה זו.""",
  """labels.list""": """רשימה""",
  """labels.globalList""": """כל הרשימות (גלובלי)""",
  """labels.sort.nameAZ""": """שם א'–ת'""",
  """labels.sort.nameZA""": """שם ת'–א'""",
  """labels.sort.custom""": """מותאם אישית""",
  """checklists.categories""": """קטגוריות""",
  """checklists.noChecklists""": """אין רשימות עדיין.""",
  """checklists.noItems""": """אין פריטים ברשימה.""",
  """checklists.noSearchResults""": """אין פריטים תואמים לחיפוש.""",
  """checklists.searchHint""": """הקלד לסינון...""",
  """checklists.search.clear""": """נקה חיפוש""",
  """checklists.search.options""": """אפשרויות חיפוש""",
  """checklists.search.includeArchived""": """כלול פריטים מהארכיון""",
  """checklists.search.allLists""": """חפש בכל הרשימות""",
  """checklists.search.allInventories""": """חפש בכל רשימות המלאי""",
  """checklists.search.archived""": """בארכיון""",
  """checklists.search.operators.category""": """קטגוריה""",
  """checklists.search.operators.label""": """תווית""",
  """checklists.search.operators.store""": """חנות""",
  """checklists.search.operators.list""": """רשימה""",
  """checklists.search.operators.isKeyword""": """מצב""",
  """checklists.search.operators.archived""": """בארכיון""",
  """checklists.search.operators.yes""": """כן""",
  """checklists.search.operators.no""": """לא""",
  """checklists.barcode.scan""": """סרוק ברקוד""",
  """checklists.barcode.scanTitle""": """סריקת ברקוד""",
  """checklists.barcode.scanInstructions""":
      """כוון את המצלמה אל ברקוד של מוצר""",
  """checklists.barcode.torch""": """הפעלת פנס""",
  """checklists.barcode.enterManually""": """הזנה ידנית""",
  """checklists.barcode.manualTitle""": """הזנת ברקוד""",
  """checklists.barcode.manualHint""": """מספר ברקוד""",
  """checklists.barcode.invalidBarcode""": """זה לא נראה כמו ברקוד תקין""",
  """checklists.barcode.notFound""": """לא נמצא מידע על מוצר עבור ברקוד זה""",
  """checklists.allCategories""": """הכל""",
  """checklists.allListsChip""": """הכל""",
  """checklists.filterByList""": """סינון לפי רשימה""",
  """checklists.filterByCategory""": """סינון לפי קטגוריה""",
  """checklists.filters.clear""": """נקה מסננים""",
  """checklists.filters.lists""": """רשימות""",
  """checklists.filters.categories""": """קטגוריות""",
  """checklists.filters.stores""": """חנויות""",
  """checklists.filters.labels""": """תוויות""",
  """checklists.filters.allLists""": """כל הרשימות""",
  """checklists.filters.allCategories""": """כל הקטגוריות""",
  """checklists.filters.allStores""": """כל החנויות""",
  """checklists.filters.allLabels""": """כל התוויות""",
  """checklists.filters.noCategory""": """ללא קטגוריה""",
  """checklists.filters.noStores""": """ללא חנות""",
  """checklists.filters.noLabels""": """ללא תווית""",
  """checklists.filters.price""": """מחיר""",
  """checklists.filters.anyCurrency""": """כל מטבע""",
  """checklists.failedToLoad""": """טעינת הרשימות נכשלה.""",
  """checklists.failedToLoadItems""": """טעינת הפריטים נכשלה.""",
  """checklists.editItem""": """ערוך פריט""",
  """checklists.removeItem""": """הסר פריט""",
  """checklists.moveItem""": """העבר לרשימה""",
  """checklists.moveFailed""": """העברת הפריט נכשלה.""",
  """checklists.copyItem""": """העתק לרשימה""",
  """checklists.copyFailed""": """העתקת הפריט נכשלה.""",
  """checklists.itemCopied""": """הפריט הועתק""",
  """checklists.itemMarkedDone""": """הפריט סומן כהושלם""",
  """checklists.itemRemoved""": """הפריט הוסר""",
  """checklists.undo""": """בטל""",
  """checklists.selectItems""": """בחירה""",
  """checklists.tasksSync.menuAction""": """סנכרון עם משימות …""",
  """checklists.tasksSync.title""": """סנכרון עם משימות""",
  """checklists.tasksSync.hint""":
      """פריטים מהרשימה הזו יופיעו ב־Nextcloud משימות ובכל אפליקציית משימות שמחוברת לחשבון שלך. הם גלויים רק לך; חברים אחרים יכולים להפעיל זאת לעצמם.""",
  """checklists.tasksSync.taskListGone""":
      """רשימת המשימות שהרשימה הזו סונכרנה אליה נמחקה או שכבר אי אפשר לשנות אותה. יש לבחור רשימה אחרת.""",
  """checklists.tasksSync.taskList""": """רשימת משימות""",
  """checklists.tasksSync.newTaskList""": """רשימת משימות חדשה""",
  """checklists.tasksSync.newName""": """שם רשימת המשימות החדשה""",
  """checklists.tasksSync.scope""": """פריטים לסנכרון""",
  """checklists.tasksSync.scopeAll""": """כל הפריטים""",
  """checklists.tasksSync.scopeScheduled""": """רק פריטים מתוזמנים""",
  """checklists.tasksSync.turnOn""": """הפעלה""",
  """checklists.tasksSync.save""": """שמירה""",
  """checklists.tasksSync.cancel""": """ביטול""",
  """checklists.tasksSync.turnOff""": """כיבוי""",
  """checklists.tasksSync.back""": """חזרה""",
  """checklists.tasksSync.offQuestion""": """מה לעשות עם המשימות המסונכרנות?""",
  """checklists.tasksSync.removeTasks""": """הסרת המשימות המסונכרנות""",
  """checklists.tasksSync.keepTasks""": """השארתן כמשימות רגילות""",
  """checklists.tasksSync.removeTasksHint""":
      """המשימות יוסרו ממשימות. רשימת משימות ש־Pantry יצרה תוסר גם היא כשתתרוקן.""",
  """checklists.tasksSync.keepTasksHint""":
      """המשימות יישארו במשימות כמשימות שלך. שינויים ב־Pantry כבר לא יגיעו אליהן, ושינויים בהן כבר לא יגיעו ל־Pantry.""",
  """checklists.tasksSync.turnedOn""": """הסנכרון עם משימות פעיל""",
  """checklists.tasksSync.turnedOff""": """הסנכרון עם משימות כבוי""",
  """checklists.tasksSync.loadFailed""":
      """לא ניתן לטעון את רשימות המשימות שלך.""",
  """checklists.tasksSync.saveFailed""":
      """לא ניתן לעדכן את הסנכרון עם משימות.""",
  """checklists.tasksSync.syncToTasks""": """סנכרון למשימות""",
  """checklists.tasksSync.swipeSyncToTasks""": """למשימות""",
  """checklists.tasksSync.relinkFailed""":
      """לא ניתן לסנכרן את הפריט למשימות.""",
  """checklists.menu.sortAndView""": """מיון ותצוגה""",
  """checklists.menu.moreDisplaySettings""": """הגדרות תצוגה נוספות…""",
  """checklists.menu.manage""": """ניהול""",
  """checklists.menu.list""": """רשימה""",
  """checklists.menu.shopping""": """קניות""",
  """checklists.menu.developer""": """מפתחים""",
  """checklists.batch.moveTitle""": """העברת פריטים אל""",
  """checklists.batch.copyTitle""": """העתקת פריטים אל""",
  """checklists.batch.categoryTitle""": """הגדרת קטגוריה""",
  """checklists.batch.storesTitle""": """הגדרת חנויות""",
  """checklists.batch.labelsTitle""": """הגדרת תוויות""",
  """checklists.batch.clearCategory""": """ללא קטגוריה""",
  """checklists.batch.noSharedCategories""":
      """הפריטים שנבחרו נמצאים ברשימות שונות שאין להן קטגוריות משותפות.""",
  """checklists.batch.noSharedLabels""":
      """הפריטים שנבחרו נמצאים ברשימות שונות שאין להן תוויות משותפות.""",
  """checklists.batch.move""": """העבר""",
  """checklists.batch.copy""": """העתק""",
  """checklists.batch.category""": """קטגוריה""",
  """checklists.batch.stores""": """חנויות""",
  """checklists.batch.labels""": """תוויות""",
  """checklists.batch.delete""": """מחק""",
  """checklists.batch.archive""": """העבר לארכיון""",
  """checklists.batch.unarchive""": """הוצא מהארכיון""",
  """checklists.batch.deleteConfirmTitle""": """למחוק פריטים?""",
  """checklists.batch.failed""": """משהו השתבש. נסה שוב.""",
  """checklists.viewTrash""": """הצג אשפה""",
  """checklists.exitTrash""": """צא מהאשפה""",
  """checklists.showAddedBy""": """הצג מי הוסיף כל פריט""",
  """checklists.showProgressHero""": """הצג כרטיס התקדמות ברשימה הזו""",
  """checklists.trashTitle""": """אשפה""",
  """checklists.noTrashedItems""": """האשפה ריקה.""",
  """checklists.emptyTrash""": """רוקן אשפה""",
  """checklists.emptyTrashConfirm""": """לרוקן את האשפה?""",
  """checklists.emptyTrashConfirmBody""":
      """כל הפריטים באשפה יימחקו לצמיתות. לא ניתן לבטל פעולה זו.""",
  """checklists.emptyTrashFailed""": """ריקון האשפה נכשל.""",
  """checklists.restoreItem""": """שחזר""",
  """checklists.permanentlyDeleteItem""": """מחק""",
  """checklists.permanentlyDeleteConfirm""": """למחוק את הפריט לצמיתות?""",
  """checklists.permanentlyDeleteConfirmBody""": """לא ניתן לבטל פעולה זו.""",
  """checklists.restoreFailed""": """שחזור הפריט נכשל.""",
  """checklists.permanentlyDeleteFailed""": """מחיקת הפריט נכשלה.""",
  """checklists.itemRestored""": """הפריט שוחזר""",
  """checklists.viewArchive""": """הצג ארכיון""",
  """checklists.exitArchive""": """צא מהארכיון""",
  """checklists.archiveTitle""": """ארכיון""",
  """checklists.noCategory""": """ללא קטגוריה""",
  """checklists.noStore""": """ללא חנות""",
  """checklists.noArchivedItems""": """הארכיון ריק.""",
  """checklists.archiveItem""": """העבר לארכיון""",
  """checklists.unarchiveItem""": """הוצא מהארכיון""",
  """checklists.archiveFailed""": """העברת הפריט לארכיון נכשלה.""",
  """checklists.unarchiveFailed""": """הוצאת הפריט מהארכיון נכשלה.""",
  """checklists.itemArchived""": """הפריט הועבר לארכיון""",
  """checklists.itemUnarchived""": """הפריט הוצא מהארכיון""",
  """checklists.failedToLoadArchive""": """טעינת הארכיון נכשלה.""",
  """checklists.viewListsTrash""": """רשימות שנמחקו""",
  """checklists.listsTrashTitle""": """רשימות שנמחקו""",
  """checklists.failedToLoadTrash""": """טעינת סל המיחזור נכשלה.""",
  """checklists.listTrashEmpty""": """אין רשימות שנמחקו.""",
  """checklists.copyLink""": """העתק קישור""",
  """checklists.addToHomeScreen""": """הוסף למסך הבית""",
  """checklists.addToHomeScreenFailed""": """לא ניתן היה להוסיף את הקיצור.""",
  """checklists.removeList""": """הסר רשימה""",
  """checklists.editList""": """ערוך רשימה""",
  """checklists.editListTitle""": """ערוך רשימה""",
  """checklists.saveListButton""": """שמור שינויים""",
  """checklists.updateListFailed""": """עדכון הרשימה נכשל.""",
  """checklists.removeListConfirm""": """להסיר את הרשימה?""",
  """checklists.removeListFailed""": """הסרת הרשימה נכשלה.""",
  """checklists.restoreList""": """שחזר רשימה""",
  """checklists.permanentlyDeleteList""": """מחק לצמיתות""",
  """checklists.listRemoved""": """הרשימה הוסרה""",
  """checklists.archivedLists""": """רשימות בארכיון""",
  """checklists.archivedListsTitle""": """רשימות בארכיון""",
  """checklists.archivedListsEmpty""": """רשימות בארכיון יופיעו כאן.""",
  """checklists.failedToLoadArchivedLists""":
      """טעינת הרשימות בארכיון נכשלה.""",
  """checklists.archiveList""": """העבר לארכיון""",
  """checklists.unarchiveList""": """הוצא מהארכיון""",
  """checklists.listArchived""": """הרשימה הועברה לארכיון""",
  """checklists.archiveListFailed""": """העברת הרשימה לארכיון נכשלה.""",
  """checklists.unarchiveListFailed""": """הוצאת הרשימה מהארכיון נכשלה.""",
  """checklists.duplicateList""": """שכפל""",
  """checklists.duplicateListTitle""": """שכפל רשימה""",
  """checklists.duplicateListResetDone""": """סמן את כל הפריטים כלא בוצעו""",
  """checklists.duplicateListFailed""": """שכפול הרשימה נכשל.""",
  """checklists.createList""": """רשימה חדשה""",
  """checklists.listName""": """שם הרשימה""",
  """checklists.listDescription""": """תיאור (אופציונלי)""",
  """checklists.listIcon""": """אייקון""",
  """checklists.createListFailed""": """יצירת הרשימה נכשלה.""",
  """checklists.viewItem.quantity""": """כמות:""",
  """checklists.viewItem.category""": """קטגוריה:""",
  """checklists.viewItem.recurrence""": """חזרה:""",
  """checklists.viewItem.nextDue""": """מועד הבא:""",
  """checklists.viewItem.nextDueFromCompletion""": """מועד הבא (מהשלמה):""",
  """checklists.viewItem.overdue""": """באיחור""",
  """checklists.viewItem.quantityLabel""": """כמות""",
  """checklists.viewItem.typeLabel""": """חזרתיות""",
  """checklists.viewItem.priceLabel""": """מחיר""",
  """checklists.viewItem.barcodeLabel""": """ברקוד""",
  """checklists.viewItem.descriptionLabel""": """תיאור""",
  """checklists.viewItem.noDescription""": """לא נוסף תיאור.""",
  """checklists.viewItem.relJustNow""": """ממש עכשיו""",
  """checklists.viewItem.relToday""": """היום""",
  """checklists.viewItem.relYesterday""": """אתמול""",
  """checklists.itemForm.addTitle""": """הוסף פריט""",
  """checklists.itemForm.addDetails""": """הוספת פרטים""",
  """checklists.itemForm.editTitle""": """ערוך פריט""",
  """checklists.itemForm.name""": """שם הפריט""",
  """checklists.itemForm.description""": """תיאור""",
  """checklists.itemForm.quantity""": """כמות""",
  """checklists.itemForm.category""": """קטגוריה""",
  """checklists.itemForm.noCategory""": """ללא""",
  """checklists.itemForm.noCategories""": """אין קטגוריות זמינות.""",
  """checklists.itemForm.createCategory""": """קטגוריה חדשה""",
  """checklists.itemForm.categoryName""": """שם""",
  """checklists.itemForm.categoryIcon""": """אייקון""",
  """checklists.itemForm.categoryColor""": """צבע""",
  """checklists.itemForm.categoryCreated""": """הקטגוריה נוצרה.""",
  """checklists.itemForm.categoryCreateFailed""": """יצירת הקטגוריה נכשלה.""",
  """checklists.itemForm.stores""": """חנויות""",
  """checklists.itemForm.noStores""": """ללא""",
  """checklists.itemForm.createStore""": """חנות חדשה""",
  """checklists.itemForm.storesChange""": """שינוי""",
  """checklists.itemForm.storesPick""": """בחירה""",
  """checklists.itemForm.labels""": """תוויות""",
  """checklists.itemForm.noLabels""": """ללא""",
  """checklists.itemForm.createLabel""": """תווית חדשה""",
  """checklists.itemForm.labelsChange""": """שינוי""",
  """checklists.itemForm.labelsPick""": """בחירה""",
  """checklists.itemForm.repeat""": """חזרה""",
  """checklists.itemForm.once""": """פעם אחת""",
  """checklists.itemForm.onceDescription""":
      """מחק את הפריט ברגע שהוא מסומן כבוצע.""",
  """checklists.itemForm.image""": """תמונה""",
  """checklists.itemForm.barcode""": """ברקוד""",
  """checklists.itemForm.barcodeHint""": """לדוגמה 0062338016108""",
  """checklists.itemForm.addImage""": """הוסף תמונה""",
  """checklists.itemForm.takePhoto""": """צלם תמונה""",
  """checklists.itemForm.fromDevice""": """מהמכשיר""",
  """checklists.itemForm.fromComputer""": """מהמחשב""",
  """checklists.itemForm.fromNextcloud""": """מ-Nextcloud""",
  """checklists.itemForm.replaceImage""": """החלף""",
  """checklists.itemForm.removeImage""": """הסר""",
  """checklists.itemForm.imageQueuedOffline""":
      """אין חיבור — התמונה תצורף כשהחיבור יחזור.""",
  """checklists.itemForm.saveFailed""": """שמירת הפריט נכשלה.""",
  """checklists.itemForm.deleteFailed""": """מחיקת הפריט נכשלה.""",
  """checklists.itemForm.deleteConfirm""": """למחוק את הפריט?""",
  """checklists.itemForm.save""": """שמור שינויים""",
  """checklists.itemForm.descHint""": """הוסף תיאור (אופציונלי)""",
  """checklists.itemForm.categoryChange""": """שנה""",
  """checklists.itemForm.categoryPick""": """בחר אחת""",
  """checklists.itemForm.untitledItem""": """פריט ללא שם""",
  """checklists.itemForm.typeStaple""": """פריט קבוע""",
  """checklists.itemForm.typeOnce""": """פריט חד-פעמי""",
  """checklists.itemForm.typeRecurring""": """חוזר""",
  """checklists.sort.newestFirst""": """החדש ביותר""",
  """checklists.sort.oldestFirst""": """הישן ביותר""",
  """checklists.sort.nameAZ""": """שם א–ת""",
  """checklists.sort.nameZA""": """שם ת–א""",
  """checklists.sort.category""": """לפי קטגוריה""",
  """checklists.sort.store""": """לפי חנות""",
  """checklists.sort.custom""": """מותאם אישית""",
  """checklists.allDone""": """הכל בוצע 🎉""",
  """checklists.hideProgressHero""": """הסתר כרטיס התקדמות""",
  """checklists.sortTooltip""": """מיון""",
  """checklists.estimatedTotal""": """סה״כ משוער:""",
  """checklists.uncheckAll""": """בטל סימון להכול""",
  """checklists.uncheckAllConfirm""": """לבטל את הסימון של כל הפריטים?""",
  """checklists.uncheckAllConfirmBody""":
      """כל פריט מסומן ברשימה זו יוחזר לרשימה הפעילה.""",
  """checklists.removeAll""": """להסיר הכול""",
  """checklists.removeAllConfirm""": """להסיר את כל הפריטים המסומנים?""",
  """checklists.removeAllConfirmBody""":
      """כל פריט מסומן ברשימה זו יועבר לאשפה. אפשר לשחזר אותם לאחר מכן.""",
  """checklists.archiveAll""": """העבר הכול לארכיון""",
  """checklists.archiveAllConfirm""":
      """להעביר את כל הפריטים המסומנים לארכיון?""",
  """checklists.archiveAllConfirmBody""":
      """כל פריט מסומן ברשימה זו יועבר לארכיון. אפשר להוציא אותם מהארכיון לאחר מכן.""",
  """checklists.resetOrder.menuLabel""": """איפוס סדר מותאם…""",
  """checklists.resetOrder.pickTitle""": """איפוס הסדר המותאם לפי…""",
  """checklists.resetOrder.confirmTitle""": """לאפס את הסדר המותאם?""",
  """checklists.resetOrder.confirmBody""":
      """פעולה זו תדרוס את הסדר המותאם הנוכחי של רשימה זו. ניתן לסדר מחדש את הפריטים לאחר מכן.""",
  """checklists.resetOrder.action""": """איפוס סדר""",
  """checklists.resetOrder.success""": """הסדר המותאם אופס""",
  """checklists.resetOrder.basisDateAdded""": """תאריך הוספה""",
  """checklists.resetOrder.basisNameAsc""": """שם א׳–ת׳""",
  """checklists.resetOrder.basisNameDesc""": """שם ת׳–א׳""",
  """checklists.addFirstItem""": """הוסף את הפריט הראשון…""",
  """checklists.noItemsTitle""": """אין פריטים ברשימה""",
  """checklists.noItemsBody""":
      """הוסף את הפריט הראשון בעזרת השורה למטה — קבע קטגוריה, כמות או לוח זמנים בעזרת הצ׳יפים.""",
  """checklists.noListsTitle""": """אין רשימות עדיין""",
  """checklists.noListsBody""":
      """צור את הרשימה הראשונה שלך כדי להתחיל לעקוב אחר מצרכים, סידורים, משימות או כל דבר שמשק הבית צריך לזכור.""",
  """checklists.createFirstList""": """צור את הרשימה הראשונה""",
  """checklists.yourChecklists""": """הרשימות שלך""",
  """checklists.allDoneSummary""": """הכל בוצע · 0 נותרו""",
  """checklists.newChecklist""": """רשימה חדשה""",
  """checklists.createListButton""": """צור רשימה""",
  """checklists.view""": """צפה""",
  """checklists.swipeView""": """צפייה""",
  """checklists.swipeEdit""": """עריכה""",
  """checklists.swipeMove""": """העברה""",
  """checklists.swipeCopy""": """העתקה""",
  """checklists.swipeDelete""": """הסר""",
  """checklists.swipeArchive""": """העבר לארכיון""",
  """checklists.swipeCheck""": """סימון""",
  """checklists.swipeUncheck""": """ביטול סימון""",
  """checklists.progressHeroHidden""": """כרטיס ההתקדמות הוסתר""",
  """checklists.moreActions""": """פעולות נוספות""",
  """checklists.listColor""": """צבע""",
  """checklists.listRecurrence.label""": """חזרתיות ברירת מחדל""",
  """checklists.listRecurrence.remember""": """לזכור את האחרון""",
  """checklists.listRecurrence.rememberHint""":
      """פריטים חדשים מתחילים עם אותה חזרתיות כמו הפריט האחרון שנוסף לרשימה הזו.""",
  """checklists.listRecurrence.none""": """ללא""",
  """checklists.listRecurrence.noneHint""":
      """פריטים חדשים נשארים ברשימה אחרי שמסמנים אותם כבוצעו.""",
  """checklists.listRecurrence.once""": """חד-פעמי""",
  """checklists.listRecurrence.onceHint""":
      """פריטים חדשים מוסרים מהרשימה ברגע שמסמנים אותם כבוצעו.""",
  """checklists.listRecurrence.recurring""": """חוזר""",
  """checklists.listRecurrence.recurringHint""":
      """פריטים חדשים חוזרים לפי לוח הזמנים שלמטה.""",
  """checklists.listSettingsTitle""": """הגדרות הרשימה""",
  """checklists.listSettingsBody""":
      """ההגדרות של הרשימה הזו והערכים שאיתם פריטים חדשים מתחילים""",
  """checklists.privacy.label""": """פרטית""",
  """checklists.privacy.hint""":
      """רק את/ה והאנשים שתשתף/י איתם יכולים לראות אותה. גם מנהלי הבית לא יכולים לראות אותה.""",
  """checklists.privacy.takeoverHint""":
      """הרשימה תהיה שלך. כל השאר יאבדו גישה אלא אם תשתף/י אותה איתם.""",
  """checklists.privacy.badge""":
      """פרטית: רק הבעלים והאנשים שהם משתפים איתם יכולים לראות אותה""",
  """checklists.privacy.giveTo""": """העבר ל""",
  """checklists.privacy.giveToPlaceholder""": """בחר/י חבר/ה בבית""",
  """checklists.privacy.giveToPrivateHint""":
      """הם יהפכו לבעלים. תאבד/י גישה אלא אם ישתפו אותה איתך.""",
  """checklists.privacy.giveToHouseHint""":
      """הרשימה תהפוך לפרטית שלהם. כל השאר, כולל אותך, יאבדו גישה אלא אם ישתפו אותה.""",
  """checklists.privacy.keepOwner""": """אל תעביר/י""",
  """checklists.privacy.changeFailed""":
      """לא ניתן לשנות מי יכול לראות את הרשימה""",
  """checklists.privacy.giveFailed""": """לא ניתן להעביר את הרשימה""",
  """checklists.itemDefaults.title""": """ברירות מחדל לפריטים""",
  """checklists.itemDefaults.intro""":
      """פריטים חדשים ברשימה הזו מתחילים עם הערכים האלה.""",
  """checklists.itemDefaults.readOnly""":
      """רק מי שיכולים לערוך את הרשימה הזו יכולים לשנות את ברירות המחדל שלה.""",
  """checklists.itemDefaults.edit""": """עריכת ברירות מחדל לפריטים""",
  """checklists.itemDefaults.modeNone""": """לא מוגדר""",
  """checklists.itemDefaults.modeFixed""": """קבוע""",
  """checklists.itemDefaults.modeRemember""": """לזכור את האחרון""",
  """checklists.itemDefaults.modeFieldDefault""": """ברירת המחדל של השדה""",
  """checklists.itemDefaults.noneHint""": """פריטים חדשים מתחילים בלי ערך.""",
  """checklists.itemDefaults.fixedHint""":
      """פריטים חדשים תמיד מתחילים עם הערך שלמטה.""",
  """checklists.itemDefaults.rememberHint""":
      """פריטים חדשים מתחילים עם הערך של הפריט האחרון שנוסף לרשימה הזו.""",
  """checklists.itemDefaults.inheritEmpty""":
      """משתמש בברירת המחדל של השדה, שהיא ריקה.""",
  """checklists.itemDefaults.checked""": """מסומן""",
  """checklists.itemTypes.label""": """חזרתיות""",
  """checklists.itemTypes.staple""": """קבוע""",
  """checklists.itemTypes.stapleBody""":
      """נשאר ברשימה אחרי שמסמנים אותו כבוצע""",
  """checklists.itemTypes.onceTime""": """חד-פעמי""",
  """checklists.itemTypes.onceTimeBody""":
      """מוסר מהרשימה ברגע שמסמנים אותו כבוצע""",
  """checklists.itemTypes.recurring""": """חוזר""",
  """checklists.itemTypes.recurringBody""": """חוזר ברשימה לפי לוח זמנים""",
  """checklists.itemTypes.weekly""": """שבועי""",
  """checklists.compose.expand""": """פתיחת הטופס המלא""",
  """checklists.compose.chipCategory""": """קטגוריה""",
  """checklists.compose.chipStore""": """חנויות""",
  """checklists.compose.chipLabel""": """תוויות""",
  """checklists.compose.chipQuantity""": """כמות""",
  """checklists.compose.chipType""": """חזרתיות""",
  """checklists.compose.chipImage""": """תמונה""",
  """checklists.compose.chipDescription""": """תיאור""",
  """checklists.compose.descHint""": """הערות, הוראות, קישורים…""",
  """checklists.compose.qtyHint""": """למשל 2 ליטר, 500 ג׳""",
  """checklists.compose.qtyStepperHelp""":
      """＋ / − משנים את המספר ושומרים על היחידה.""",
  """checklists.compose.none""": """ללא""",
  """checklists.compose.every""": """כל""",
  """checklists.compose.week""": """שבוע""",
  """checklists.compose.weeks""": """שבועות""",
  """checklists.compose.chipTargetList""": """רשימה""",
  """checklists.compose.pickTargetList""": """בחר רשימה""",
  """checklists.compose.multiple""": """מרובה""",
  """checklists.compose.multipleHint""": """הפרד פריטים בשורות חדשות""",
  """checklists.compose.suggested""": """מוצע""",
  """checklists.compose.dropSuggestion""": """הסרת ההצעה""",
  """checklists.price.label""": """מחיר""",
  """checklists.price.set""": """קבוע""",
  """checklists.price.range""": """טווח""",
  """checklists.price.amount""": """סכום""",
  """checklists.price.min""": """מינ׳""",
  """checklists.price.max""": """מקס׳""",
  """checklists.price.currency""": """מטבע""",
  """checklists.price.clear""": """נקה מחיר""",
  """checklists.price.anyStore""": """כל חנות""",
  """checklists.price.store""": """חנות""",
  """checklists.price.addPrice""": """הוספת מחיר""",
  """checklists.price.removePrice""": """הסרת מחיר""",
  """checklists.reuse.dialogTitle""": """הפריט כבר קיים""",
  """checklists.reuse.reuseExisting""": """השתמש בקיים""",
  """checklists.reuse.addAnyway""": """הוסף בכל זאת""",
  """checklists.reuse.suggestionsHeader""": """כבר ברשימה הזו""",
  """checklists.reuse.archivedBadge""": """בארכיון""",
  """checklists.allLists""": """כל הרשימות""",
  """checklists.allListsSubtitle""": """פריטים מכל הרשימות""",
  """checklists.addToAnyList""": """הוסף פריט…""",
  """checklists.pickListTitle""": """להוסיף לאיזו רשימה?""",
  """checklists.markdown.uncategorized""": """ללא קטגוריה""",
  """checklists.markdown.exportTitle""": """ייצוא ל-Markdown""",
  """checklists.markdown.importTitle""": """ייבוא מ-Markdown""",
  """checklists.markdown.importToLabel""": """ייבוא אל""",
  """checklists.markdown.includeCompleted""": """לכלול פריטים שהושלמו""",
  """checklists.markdown.editHint""":
      """ערכו את הטקסט למטה כדי לשנות את הרשימה המיוצאת""",
  """checklists.markdown.copy""": """העתקה""",
  """checklists.markdown.download""": """הורדת .md""",
  """checklists.markdown.copied""": """הועתק ללוח""",
  """checklists.markdown.copyFailed""": """לא ניתן להעתיק ללוח""",
  """checklists.markdown.close""": """סגירה""",
  """checklists.markdown.shareFailed""": """לא ניתן לייצא את הקובץ""",
  """checklists.markdown.uploadFile""": """העלאת קובץ .md""",
  """checklists.markdown.pasteLabel""": """הדבקת Markdown""",
  """checklists.markdown.pastePlaceholder""": """הדביקו כאן רשימת Markdown…""",
  """checklists.markdown.noneFound""": """לא נמצאו פריטי רשימה בטקסט.""",
  """checklists.markdown.selectAll""": """בחירת הכול""",
  """checklists.markdown.deselectAll""": """ביטול בחירת הכול""",
  """checklists.markdown.reuseExisting""":
      """שימוש חוזר בפריטים קיימים במקום הוספת כפילויות""",
  """checklists.markdown.defaultFields""": """ערכים שיחולו על כל פריט מיובא""",
  """listKinds.duplicateAs""": """שכפל בתור:""",
  """listKinds.checklist.title""": """רשימות סימון""",
  """listKinds.checklist.name""": """רשימת סימון""",
  """listKinds.checklist.newList""": """רשימת סימון חדשה""",
  """listKinds.checklist.createTitle""": """צוררשימת סימון""",
  """listKinds.checklist.editTitle""": """ערוךרשימת סימון""",
  """listKinds.checklist.duplicateTitle""": """שכפל רשימת סימון""",
  """listKinds.checklist.duplicateFailed""":
      """לא ניתן היה לשכפל את רשימת הסימון""",
  """listKinds.checklist.listMenu""": """פעולות רשימת סימון""",
  """listKinds.checklist.deleteDialogTitle""": """הסררשימת סימון""",
  """listKinds.checklist.emptyTitle""": """אין רשימות סימון עדיין""",
  """listKinds.checklist.emptyBody""":
      """צור את רשימת הסימון הראשונה שלך כדי להתחיל להוסיף פריטים.""",
  """listKinds.checklist.trashTitle""": """אשפת רשימות סימון""",
  """listKinds.checklist.trashEmptyBody""":
      """רשימות סימון שנמחקו יופיעו כאן.""",
  """listKinds.checklist.archiveTitle""": """רשימות סימון בארכיון""",
  """listKinds.checklist.archiveEmptyTitle""": """אין רשימות סימון בארכיון""",
  """listKinds.checklist.archiveEmptyBody""":
      """רשימות סימון שהועברו לארכיון יופיעו כאן.""",
  """listKinds.checklist.emptyTrashBody""":
      """פעולה זו תמחק לצמיתות את כל רשימות הסימון שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו.""",
  """listKinds.checklist.listRestored""": """רשימת הסימון שוחזרה""",
  """listKinds.checklist.listMovedToTrash""": """רשימת הסימון הועברה לאשפה""",
  """listKinds.checklist.listArchived""": """רשימת הסימון הועברה לארכיון""",
  """listKinds.checklist.listUnarchived""": """רשימת הסימון הוצאה מהארכיון""",
  """listKinds.inventory.title""": """רשימות מלאי""",
  """listKinds.inventory.name""": """רשימת מלאי""",
  """listKinds.inventory.newList""": """רשימת מלאי חדשה""",
  """listKinds.inventory.createTitle""": """צוררשימת מלאי""",
  """listKinds.inventory.editTitle""": """ערוךרשימת מלאי""",
  """listKinds.inventory.duplicateTitle""": """שכפלרשימת מלאי""",
  """listKinds.inventory.duplicateFailed""":
      """לא ניתן היה לשכפל את רשימת המלאי""",
  """listKinds.inventory.listMenu""": """פעולות רשימת מלאי""",
  """listKinds.inventory.deleteDialogTitle""": """הסררשימת מלאי""",
  """listKinds.inventory.emptyTitle""": """אין רשימות מלאי עדיין""",
  """listKinds.inventory.emptyBody""":
      """צור את רשימת המלאי הראשונה שלך כדי להתחיל להוסיף פריטים.""",
  """listKinds.inventory.trashTitle""": """אשפת רשימות מלאי""",
  """listKinds.inventory.trashEmptyBody""":
      """רשימות מלאי שנמחקו יופיעו כאן.""",
  """listKinds.inventory.archiveTitle""": """רשימות מלאי בארכיון""",
  """listKinds.inventory.archiveEmptyTitle""": """אין רשימות מלאי בארכיון""",
  """listKinds.inventory.archiveEmptyBody""":
      """רשימות מלאי שהועברו לארכיון יופיעו כאן.""",
  """listKinds.inventory.emptyTrashBody""":
      """פעולה זו תמחק לצמיתות את כל רשימות המלאי שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו.""",
  """listKinds.inventory.listRestored""": """רשימת המלאי שוחזרה""",
  """listKinds.inventory.listMovedToTrash""": """רשימת המלאי הועברה לאשפה""",
  """listKinds.inventory.listArchived""": """רשימת המלאי הועברה לארכיון""",
  """listKinds.inventory.listUnarchived""": """רשימת המלאי הוצאה מהארכיון""",
  """listKinds.inventory.allTitle""": """כל רשימות המלאי""",
  """listKinds.inventory.allSubtitle""": """פריטים מכל רשימות המלאי""",
  """listKinds.template.title""": """תבניות""",
  """listKinds.template.name""": """תבנית""",
  """listKinds.template.newList""": """תבנית חדשה""",
  """listKinds.template.createTitle""": """צורתבנית""",
  """listKinds.template.editTitle""": """ערוךתבנית""",
  """listKinds.template.duplicateTitle""": """שכפלתבנית""",
  """listKinds.template.duplicateFailed""": """לא ניתן היה לשכפל את התבנית""",
  """listKinds.template.listMenu""": """פעולות תבנית""",
  """listKinds.template.deleteDialogTitle""": """הסרתבנית""",
  """listKinds.template.emptyTitle""": """אין תבניות עדיין""",
  """listKinds.template.emptyBody""":
      """צור את התבנית הראשונה שלך כדי להתחיל להוסיף פריטים.""",
  """listKinds.template.trashTitle""": """אשפת תבניות""",
  """listKinds.template.trashEmptyBody""": """תבניות שנמחקו יופיעו כאן.""",
  """listKinds.template.archiveTitle""": """תבניות בארכיון""",
  """listKinds.template.archiveEmptyTitle""": """אין תבניות בארכיון""",
  """listKinds.template.archiveEmptyBody""":
      """תבניות שהועברו לארכיון יופיעו כאן.""",
  """listKinds.template.emptyTrashBody""":
      """פעולה זו תמחק לצמיתות את כל התבניות שבאשפה, יחד עם כל הפריטים שלהן. לא ניתן לבטל פעולה זו.""",
  """listKinds.template.listRestored""": """התבנית שוחזרה""",
  """listKinds.template.listMovedToTrash""": """התבנית הועברה לאשפה""",
  """listKinds.template.listArchived""": """התבנית הועברה לארכיון""",
  """listKinds.template.listUnarchived""": """התבנית הוצאה מהארכיון""",
  """templates.suggestionsHeader""": """הצעות""",
  """templates.drawFailed""": """לא ניתן היה להוסיף את הפריט מהתבנית""",
  """templates.attachedLabel""": """תבניות:""",
  """templates.attachedPlaceholder""": """אין תבניות""",
  """templates.attachedHint""":
      """הקלדת פריט חדש מציעה פריטים תואמים מהתבניות האלה.""",
  """templates.suggestInLabel""": """הצעה ברשימות:""",
  """templates.everyList""": """כל הרשימות""",
  """templates.suggestInPlaceholder""": """אין רשימות""",
  """templates.suggestInHint""":
      """הקלדת פריט חדש ברשימות האלה מציעה פריטים תואמים מהתבנית הזו. בחירה ב"כל הרשימות" כוללת גם רשימות שייווצרו בהמשך.""",
  """templates.learnItems""":
      """הוספה אוטומטית של פריטים חדשים מהרשימות המקושרות""",
  """templates.learnItemsHint""":
      """פריט שנוסף לרשימות האלה מועתק לתבנית הזו, אלא אם לתבנית שמקושרת לאותה רשימה כבר יש פריט באותו שם.""",
  """templates.learnLabel""": """למידה מהרשימות:""",
  """templates.learnOff""": """לא להוסיף פריטים מהרשימות המקושרות""",
  """templates.updateItems""": """הוספת פריטים חדשים ועדכונם""",
  """templates.updateItemsHint""":
      """פריט שנוסף לרשימות האלה מועתק לתבנית הזו, ושינוי שלו שם משנה את הפריט בתבנית שיש לו אותו שם. כל רשימה שומרת על הכמויות שהיא זוכרת, והכמות שבמלאי של רשימת מלאי לעולם לא מועתקת. פרטים שנמחקו לא מגיעים לתבנית, ותמונה נוספת רק כשלפריט בתבנית אין תמונה. רק מי שיכול לערוך את התבנית הזו משנה אותה כך.""",
  """templates.updateFieldsLabel""": """פרטים לעדכון""",
  """templates.updateFieldsAll""": """כל הפרטים""",
  """templates.updateFields.quantity""": """כמות""",
  """templates.updateFields.category""": """קטגוריה""",
  """templates.updateFields.description""": """תיאור""",
  """templates.updateFields.stores""": """חנויות""",
  """templates.updateFields.prices""": """מחירים""",
  """templates.updateFields.labels""": """תוויות""",
  """templates.updateFields.barcode""": """ברקוד""",
  """templates.updateFields.image""": """תמונה""",
  """templates.updateFields.customFields""": """שדות מותאמים אישית""",
  """templates.updateFields.recurrence""": """חזרה""",
  """templates.updateFields.stock""": """הגדרות מלאי""",
  """templates.updateTemplate""": """עדכון תבנית""",
  """templates.updateNothing""": """אין מה לשנות""",
  """templates.updateEmpty""": """אין""",
  """templates.updateHasImage""": """יש תמונה""",
  """templates.updateFailed""": """לא ניתן לעדכן את התבנית""",
  """templates.attachFailed""": """לא ניתן היה לשמור את התבניות המצורפות""",
  """templates.fillLabel""": """מילוי פריטי תבנית מברירות המחדל האלה""",
  """templates.fillHint""":
      """כשפריט נוסף מתבנית, הפרטים שהוא משאיר ריקים מתחילים עם הערכים שלמעלה. כל אחד יכול לשנות זאת בהגדרות האישיות שלו.""",
  """templates.fillPrefLabel""": """מילוי פריטי תבנית מברירות המחדל לפריטים""",
  """templates.fillPrefHint""":
      """כשמוסיפים פריט מתבנית, הפרטים שהוא משאיר ריקים מתמלאים מברירות המחדל לפריטים של הרשימה. כל רשימה יכולה לכבות זאת בברירות המחדל לפריטים שלה.""",
  """templates.fillPrefNames.list""": """לפי כל רשימה""",
  """templates.fillPrefNames.always""": """תמיד למלא""",
  """templates.fillPrefNames.never""": """אף פעם לא למלא""",
  """templates.fillPrefFailed""": """לא ניתן היה לשמור את ההגדרה""",
  """templates.applyToList""": """החלה על רשימה""",
  """templates.applyTemplate""": """החלת תבנית""",
  """templates.attachedTemplates""": """מצורפות לרשימה הזו""",
  """templates.otherTemplates""": """תבניות אחרות""",
  """templates.noTargets""":
      """אין רשימות סימון או רשימות מלאי שאפשר להחיל עליהן את התבנית הזו.""",
  """templates.noItems""": """אין פריטים בתבנית הזו.""",
  """templates.alreadyOnList""": """כבר ברשימה""",
  """templates.applyFailed""": """לא ניתן היה להחיל את התבנית""",
  """templates.loadFailed""": """לא ניתן היה לטעון את התבניות""",
  """templates.back""": """חזרה""",
  """stock.inStock""": """במלאי""",
  """stock.full""": """מלא""",
  """stock.low""": """נמוך""",
  """stock.out""": """אזל""",
  """stock.noTarget""": """אין יעד""",
  """stock.noAmount""": """אין כמות""",
  """stock.expiresToday""": """פג תוקף היום""",
  """stock.expiresTomorrow""": """פג תוקף מחר""",
  """stock.decrease""": """הפחתת הכמות הקיימת""",
  """stock.increase""": """הגדלת הכמות הקיימת""",
  """stock.onHandEdit""": """כמות קיימת""",
  """stock.filter""": """מלאי""",
  """stock.filterAll""": """כל הפריטים""",
  """stock.filterNeedsRestock""": """צריך חידוש מלאי""",
  """stock.filterInStock""": """במלאי""",
  """stock.writeRefused""":
      """לא ניתן היה לשמור את שינוי המלאי. רשימת המלאי מציגה כעת את מה שיש בשרת.""",
  """stock.settings.action""": """הגדרות רשימת המלאי""",
  """stock.settings.summary""": """התראות תפוגה ורשימת ההשלמה""",
  """stock.settings.title""": """הגדרות רשימת המלאי""",
  """stock.settings.name""": """שם""",
  """stock.settings.nameHint""":
      """סמל, צבע ושיתוף פועלים כמו ברשימות סימון.""",
  """stock.settings.expiryWarning""": """התראת תפוגה""",
  """stock.settings.daysBefore""": """ימים לפני התפוגה""",
  """stock.settings.warnHint""":
      """יש להזין 0 כדי לקבל התראה ביום התפוגה עצמו.""",
  """stock.settings.restockChecklist""": """רשימת סימון לחידוש מלאי""",
  """stock.settings.restockNone""": """ללא""",
  """stock.settings.restockSetHint""":
      """פריטים שנגמרים או מתקרבים לתפוגה נוספים לרשימת הסימון הזו.""",
  """stock.settings.restockUnsetHint""":
      """בלעדיה, פריטים נמוכים או שמתקרבים לתפוגה רק מסומנים כאן.""",
  """stock.settings.notifications""": """התראות""",
  """stock.settings.stockSummary""": """סיכום מלאי יומי""",
  """stock.settings.stockSummaryHint""":
      """פעם ביום, לספר לחברים מה נגמר או התחיל להתקרב לתפוגה כאן. כל חבר יכול גם לכבות זאת בהגדרות האישיות.""",
  """stock.settings.cancel""": """ביטול""",
  """stock.settings.save""": """שמירה""",
  """stock.card.title""": """מלאי""",
  """stock.card.mode""": """מצב מלאי""",
  """stock.card.count""": """כמות""",
  """stock.card.level""": """רמה""",
  """stock.card.countHint""": """מעקב אחר כמה יש לך, למשל 4 מתוך 12 ביצים.""",
  """stock.card.levelHint""":
      """מעקב כמלא, נמוך או אזל, למשל קמח או תבלינים.""",
  """stock.card.onHand""": """קיים""",
  """stock.card.onHandPlaceholder""": """למשל 4""",
  """stock.card.target""": """יעד""",
  """stock.card.targetPlaceholder""": """למשל 12 ביצים""",
  """stock.card.reorderPoint""": """סף הזמנה מחדש""",
  """stock.card.reorderPlaceholder""": """למשל 4""",
  """stock.card.stockLevel""": """רמת מלאי""",
  """stock.card.restockAmount""": """כמות לחידוש""",
  """stock.card.restockPlaceholder""": """למשל שקית של 1 ק״ג""",
  """stock.card.convertedBlank""":
      """הומר לכמות. יש להזין את הכמות הקיימת ויעד.""",
  """stock.card.statusExpired""": """פג תוקף.""",
  """stock.card.statusExpiring""": """תוקף עומד לפוג.""",
  """stock.card.statusLow""": """נמוך.""",
  """stock.card.statusOut""": """אזל.""",
  """stock.card.noTargetHint""":
      """אין יעד: יש להגדיר כמה רוצים שיהיה, כדי ש־Pantry ידע מתי זה עומד להיגמר.""",
  """stock.card.noAmountHint""":
      """אין כמות: יש להזין כמה יש, כדי ש־Pantry ידע מתי זה עומד להיגמר.""",
  """stock.card.statusInStock""": """במלאי.""",
  """stock.card.templateDefaultMode""":
      """כשלא נבחר מצב מלאי, נעשה שימוש בברירת המחדל של רשימת המלאי.""",
  """stock.card.templateStartsLevel""":
      """כשהוא נוסף לרשימת מלאי, הוא מתחיל במצב מלא.""",
  """stock.card.templateUncounted""":
      """כשהוא נוסף לרשימת מלאי ללא יעד, הוא לא נספר.""",
  """stock.expiry.title""": """תפוגה""",
  """stock.expiry.mode""": """איך פג תוקף הפריט""",
  """stock.expiry.none""": """ללא""",
  """stock.expiry.date""": """תאריך""",
  """stock.expiry.keeps""": """נשמר N ימים""",
  """stock.expiry.expiryDate""": """תאריך תפוגה""",
  """stock.expiry.daysItKeeps""": """ימים שהוא נשמר""",
  """stock.expiry.chip""": """תפוגה""",
  """stock.compose.chip""": """מלאי""",
  """stock.compose.count""": """כמות""",
  """stock.compose.level""": """רמה""",
  """stock.compose.fullWhenEmpty""": """מלא כשריק""",
  """stock.noRestockChecklist""":
      """לרשימת המלאי הזו אין רשימת סימון לחידוש מלאי, ולכן הפריטים האלה רק מסומנים כאן. אפשר לבחור אחת בהגדרות רשימת המלאי.""",
  """stock.renewAction""": """חידוש תפוגה""",
  """stock.summaryPref""": """סיכום מלאי יומי""",
  """stock.summaryPrefHint""":
      """פעם ביום, מה נגמר או התחיל להתקרב לתפוגה ברשימות המלאי של הבית הזה.""",
  """stock.summaryPrefFailed""": """לא ניתן היה לשמור את הגדרת סיכום המלאי.""",
  """stock.links.caption""": """רשימת קניות""",
  """stock.links.tooltipAutoOn""":
      """עדיין לא מקושר: יתווסף לרשימת הקניות כשיהיה נמוך""",
  """stock.links.tooltipAutoOff""":
      """לא מקושר: לעולם לא יתווסף לרשימת קניות""",
  """stock.links.stateOpen""": """פתוח""",
  """stock.links.stateChecked""": """מסומן""",
  """stock.links.stateArchived""": """בארכיון""",
  """stock.links.stateTrashed""": """בסל המחזור""",
  """stock.links.unlink""": """ביטול קישור""",
  """stock.links.whichOne""": """איזה מהם?""",
  """stock.links.autoLink""": """להוסיף לרשימת הקניות כשנמוך""",
  """stock.links.linkByHand""": """קישור ידני""",
  """stock.links.chipNotAdded""": """לא מתווסף לרשימת קניות""",
  """stock.links.linkDifferent""": """קישור לפריט אחר …""",
  """stock.links.linkedHint""":
      """כשהפריט נגמר או מתקרב לתפוגה, הוא חוזר לרשימה הזו.""",
  """stock.links.link""": """קישור""",
  """stock.links.autoHintNoChecklist""":
      """יש לבחור רשימת סימון לחידוש מלאי בהגדרות רשימת המלאי כדי למצוא או להוסיף שם את הפריט.""",
  """stock.links.autoHintOff""": """הפריט הזה רק מסומן כאן כשהוא נמוך.""",
  """stock.links.linkToItem""": """קישור לפריט …""",
  """stock.links.addToList""": """הוספה לרשימת קניות …""",
  """stock.links.addToListTitle""": """לאיזו רשימה להוסיף?""",
  """stock.links.addToListFailed""": """לא ניתן היה להוסיף לרשימה""",
  """stock.links.pickerTitle""": """קישור לפריט ברשימת סימון""",
  """stock.links.pickerField""": """פריט ברשימת סימון""",
  """stock.links.pickerSearch""": """חיפוש פריטים ברשימות סימון …""",
  """stock.links.pickerSearching""": """מחפש …""",
  """stock.links.pickerEmpty""": """לא נמצאו פריטים""",
  """stock.links.pickerArchived""": """בארכיון""",
  """stock.links.pickerFailed""":
      """לא ניתן היה לטעון פריטים. יש לבדוק את החיבור ולנסות שוב.""",
  """stock.links.cancel""": """ביטול""",
  """stock.restock.pinnedChipBare""": """מוצמד""",
  """stock.restock.pinnedChipTooltip""":
      """מוצמד, המלאי לא משנה אותו. הקשה מבטלת את ההצמדה.""",
  """stock.restock.noLongerNeeded""": """כבר לא נחוץ""",
  """notesWall.noNotes""": """אין הערות עדיין.""",
  """notesWall.failedToLoad""": """טעינת ההערות נכשלה.""",
  """notesWall.saveFailed""": """שמירת ההערה נכשלה.""",
  """notesWall.deleteFailed""": """מחיקת ההערה נכשלה.""",
  """notesWall.deleteConfirm""": """למחוק את ההערה?""",
  """notesWall.selectNotes""": """בחירת הערות""",
  """notesWall.viewTrash""": """הצג סל מיחזור""",
  """notesWall.noteSettings""": """הגדרות פתקים""",
  """notesWall.exitTrash""": """צא מסל המיחזור""",
  """notesWall.trashTitle""": """סל מיחזור""",
  """notesWall.trashEmpty""": """סל המיחזור ריק.""",
  """notesWall.emptyTrash""": """רוקן סל מיחזור""",
  """notesWall.emptyTrashConfirm""": """לרוקן את סל המיחזור?""",
  """notesWall.emptyTrashConfirmBody""":
      """כל ההערות בסל המיחזור יימחקו לצמיתות. לא ניתן לבטל פעולה זו.""",
  """notesWall.emptyTrashFailed""": """ריקון סל המיחזור נכשל.""",
  """notesWall.failedToLoadTrash""": """טעינת סל המיחזור נכשלה.""",
  """notesWall.restore""": """שחזר""",
  """notesWall.restoreFailed""": """שחזור ההערה נכשל.""",
  """notesWall.permanentlyDelete""": """מחק לצמיתות""",
  """notesWall.permanentlyDeleteConfirm""": """למחוק את ההערה לצמיתות?""",
  """notesWall.permanentlyDeleteConfirmBody""": """לא ניתן לבטל פעולה זו.""",
  """notesWall.newNote""": """הערה חדשה""",
  """notesWall.editNote""": """עריכת הערה""",
  """notesWall.unsavedChanges""": """שינויים שלא נשמרו""",
  """notesWall.unsavedChangesBody""":
      """יש לך שינויים שלא נשמרו. לשמור אותם?""",
  """notesWall.discard""": """התעלם""",
  """notesWall.keepEditing""": """המשך עריכה""",
  """notesWall.pinNote""": """הצמדת הערה""",
  """notesWall.unpinNote""": """ביטול הצמדה""",
  """notesWall.importToList""": """ייבוא לרשימה""",
  """notesWall.importNoLists""": """אין רשימות זמינות לייבוא.""",
  """notesWall.syncedFileMissing""": """הקובץ המסונכרן חסר""",
  """notesWall.startFileSync""": """סנכרון עם קובץ""",
  """notesWall.stopFileSync""": """הפסקת סנכרון עם הקובץ""",
  """notesWall.importFromNextcloud""": """ייבוא מ-Nextcloud""",
  """notesWall.fileSyncStopped""": """הסנכרון עם הקובץ הופסק""",
  """notesWall.startFileSyncFailed""": """לא ניתן להתחיל סנכרון עם קובץ.""",
  """notesWall.stopFileSyncFailed""": """לא ניתן להפסיק את הסנכרון עם הקובץ.""",
  """notesWall.importFromFileFailed""": """לא ניתן לייבא את הקובץ.""",
  """notesWall.stopFileSyncConfirm""": """להפסיק את הסנכרון עם הקובץ?""",
  """notesWall.stopFileSyncConfirmBody""":
      """ההערה והקובץ ישמרו את התוכן הנוכחי, אבל שינויים באחד לא יגיעו עוד לשני.""",
  """notesWall.filePicker.chooseFolder""": """בחירת תיקייה""",
  """notesWall.filePicker.chooseFile""": """בחירת קובץ""",
  """notesWall.filePicker.chooseThisFolder""": """בחירת תיקייה זו""",
  """notesWall.filePicker.root""": """קבצים""",
  """notesWall.filePicker.emptyFolder""": """התיקייה ריקה.""",
  """notesWall.filePicker.noTextFiles""": """אין קובצי טקסט בתיקייה זו.""",
  """notesWall.filePicker.failedToLoad""": """לא ניתן לפתוח את התיקייה.""",
  """notesWall.filePicker.folderReadOnly""":
      """אין לך הרשאה להוסיף קבצים לתיקייה זו.""",
  """notesWall.filePicker.chooseImage""": """בחר תמונה""",
  """notesWall.filePicker.noImages""": """אין תמונות בתיקייה הזו.""",
  """notesWall.filePicker.linkFile""": """קישור לקובץ""",
  """notesWall.filePicker.linkFileHint""":
      """מציג את הקובץ מה-Nextcloud שלך. ממשיך לעבוד גם אם תשנה את שמו או תעביר אותו.""",
  """notesWall.filePicker.importCopy""": """ייבוא עותק""",
  """notesWall.filePicker.importCopyHint""":
      """שומר עותק נפרד ב-Pantry. שינויים בקובץ המקורי לא ישפיעו עליו.""",
  """notesWall.title""": """כותרת""",
  """notesWall.content""": """תוכן""",
  """notesWall.color""": """צבע""",
  """notesWall.sort.newestFirst""": """החדש ביותר""",
  """notesWall.sort.oldestFirst""": """הישן ביותר""",
  """notesWall.sort.titleAZ""": """כותרת א–ת""",
  """notesWall.sort.titleZA""": """כותרת ת–א""",
  """notesWall.sort.custom""": """מותאם אישית""",
  """photoBoard.searchEverywhere""": """חפש בכל מקום""",
  """photoBoard.noPhotos""": """אין תמונות עדיין.""",
  """photoBoard.failedToLoad""": """טעינת התמונות נכשלה.""",
  """photoBoard.uploadFailed""": """העלאת התמונה נכשלה.""",
  """photoBoard.attachFromFilesFailed""": """לא ניתן להוסיף את הקובץ.""",
  """photoBoard.waitingForConnection""": """ממתין לחיבור""",
  """photoBoard.deleteFailed""": """מחיקת התמונה נכשלה.""",
  """photoBoard.deleteConfirm""": """למחוק את התמונה?""",
  """photoBoard.selectPhotos""": """בחירת תמונות""",
  """photoBoard.viewTrash""": """הצג סל מיחזור""",
  """photoBoard.photoSettings""": """הגדרות תמונות""",
  """photoBoard.exitTrash""": """צא מסל המיחזור""",
  """photoBoard.trashTitle""": """סל מיחזור""",
  """photoBoard.trashEmpty""": """סל המיחזור ריק.""",
  """photoBoard.emptyTrash""": """רוקן סל מיחזור""",
  """photoBoard.emptyTrashConfirm""": """לרוקן את סל המיחזור?""",
  """photoBoard.emptyTrashConfirmBody""":
      """כל התמונות בסל המיחזור יימחקו לצמיתות. לא ניתן לבטל פעולה זו.""",
  """photoBoard.emptyTrashFailed""": """ריקון סל המיחזור נכשל.""",
  """photoBoard.failedToLoadTrash""": """טעינת סל המיחזור נכשלה.""",
  """photoBoard.restore""": """שחזר""",
  """photoBoard.restoreFailed""": """שחזור התמונה נכשל.""",
  """photoBoard.permanentlyDelete""": """מחק לצמיתות""",
  """photoBoard.permanentlyDeleteConfirm""": """למחוק את התמונה לצמיתות?""",
  """photoBoard.permanentlyDeleteConfirmBody""": """לא ניתן לבטל פעולה זו.""",
  """photoBoard.deleteFolder""": """מחק תיקייה""",
  """photoBoard.deleteFolderConfirm""": """למחוק את התיקייה?""",
  """photoBoard.deleteFolderKeepPhotos""": """העבר תמונות לשורש""",
  """photoBoard.deleteFolderDeleteAll""": """מחק תיקייה ותמונות""",
  """photoBoard.newFolder""": """תיקייה חדשה""",
  """photoBoard.folderName""": """שם התיקייה""",
  """photoBoard.renameFolder""": """שנה שם תיקייה""",
  """photoBoard.caption""": """כיתוב""",
  """photoBoard.addMenu.fromDevice""": """מהמכשיר""",
  """photoBoard.addMenu.fromComputer""": """מהמחשב""",
  """photoBoard.addMenu.camera""": """צילום תמונה""",
  """photoBoard.addMenu.fromFiles""": """מקבצי Nextcloud""",
  """photoBoard.addMenu.newFolder""": """תיקייה חדשה""",
  """photoBoard.sort.foldersFirst""": """תיקיות קודם""",
  """photoBoard.sort.newestFirst""": """החדש ביותר""",
  """photoBoard.sort.oldestFirst""": """הישן ביותר""",
  """photoBoard.sort.captionAZ""": """כיתוב א–ת""",
  """photoBoard.sort.captionZA""": """כיתוב ת–א""",
  """photoBoard.sort.custom""": """מותאם אישית""",
  """shopping.startShopping""": """התחלת קניות""",
  """shopping.resumeShopping""": """המשך קניות""",
  """shopping.shoppingHistory""": """היסטוריית קניות""",
  """shopping.resume""": """המשך""",
  """shopping.bannerShoppingNow""": """קונים עכשיו""",
  """shopping.join""": """הצטרפות""",
  """shopping.joinConfirmTitle""": """להצטרף לקנייה הזאת?""",
  """shopping.endMineAndJoin""": """לסיים ולהצטרף""",
  """shopping.joinFailed""": """ההצטרפות לקנייה נכשלה.""",
  """shopping.leaveTrip""": """יציאה מהקנייה""",
  """shopping.leaveTripFailed""": """היציאה מהקנייה נכשלה.""",
  """shopping.startTitle""": """התחלת קניות""",
  """shopping.listsToShop""": """רשימות לקנייה""",
  """shopping.selectAll""": """בחירת הכול""",
  """shopping.selectNone""": """ביטול הבחירה""",
  """shopping.noListsToShop""": """אין עדיין רשימות לקנייה.""",
  """shopping.shopAllStores""": """לקנות הכול בבת אחת""",
  """shopping.shopAllStoresHint""":
      """בחירה באפשרות זו תאחד את כל החנויות ללשונית אחת כדי לקנות הכול בסבב אחד""",
  """shopping.storesTitle""": """חנויות""",
  """shopping.storesHint""":
      """הפעילו או כבו את החנויות שתבקרו בהן, וגררו כדי לקבוע את הסדר.""",
  """shopping.storesHintAll""":
      """הפעילו או כבו את החנויות שעבורן אתם קונים.""",
  """shopping.allItems""": """כל הפריטים""",
  """shopping.noStoresWithItems""":
      """לאף אחת מהרשימות שנבחרו אין פריטים המשויכים לחנות.""",
  """shopping.includeUnassigned""": """לכלול פריטים שאינם משויכים לחנות""",
  """shopping.itemsToShop""": """פריטים לקנייה""",
  """shopping.selectInvert""": """היפוך""",
  """shopping.noItemsToShop""": """לרשימות שנבחרו לא נותר מה לקנות.""",
  """shopping.pickAtLeastOneItem""": """בחרו לפחות פריט אחד לקנייה.""",
  """shopping.start""": """התחלה""",
  """shopping.startFailed""": """התחלת הקנייה נכשלה.""",
  """shopping.tripInProgress""": """כבר יש לך קנייה פעילה.""",
  """shopping.tripWithHousemate""": """הקנייה הזאת משותפת עם שותף לבית.""",
  """shopping.endPreviousTrip""": """סיום הקנייה הקודמת""",
  """shopping.endPreviousFailed""": """סיום הקנייה הקודמת נכשל.""",
  """shopping.makePrivate""": """הסתרת הקנייה משותפי הבית""",
  """shopping.makePublic""": """הצגת הקנייה לשותפי הבית""",
  """shopping.privateBadge""": """פרטי""",
  """shopping.nextStore""": """החנות הבאה""",
  """shopping.finish""": """סיום""",
  """shopping.finishTrip""": """סיום הקנייה""",
  """shopping.allCheckedHere""": """הכול סומן כאן""",
  """shopping.moveOnToNext""": """אפשר לעבור לחנות הבאה.""",
  """shopping.allDone""": """הכול הושלם""",
  """shopping.everythingInCart""": """הכול בעגלה.""",
  """shopping.nothingToBuyHere""": """אין מה לקנות כאן.""",
  """shopping.checkFailed""": """עדכון הפריט נכשל.""",
  """shopping.buyLess""": """הקטנת הכמות שנקנתה""",
  """shopping.buyMore""": """הגדלת הכמות שנקנתה""",
  """shopping.quantityFailed""": """שינוי הכמות שנקנתה נכשל.""",
  """shopping.loadItemsFailed""": """טעינת הפריטים נכשלה.""",
  """shopping.tripEndedByHousemate""": """הקנייה הזאת הסתיימה.""",
  """shopping.cancelTrip""": """ביטול קנייה""",
  """shopping.reorderAisles""": """סידור המעברים מחדש""",
  """shopping.cancelTripTitle""": """לבטל את הקנייה הזאת?""",
  """shopping.cancelTripBody""":
      """הקנייה תסתיים עבור כל מי שמשתתף בה. שום דבר שסומן בקנייה הזאת לא יסומן ברשימות שלך, והמלאי לא ישתנה.""",
  """shopping.keepShopping""": """להמשיך בקנייה""",
  """shopping.tripCancelled""": """הקנייה בוטלה""",
  """shopping.tripAlreadyEnded""": """הקנייה הזאת כבר הסתיימה.""",
  """shopping.cancelTripFailed""": """ביטול הקנייה נכשל.""",
  """shopping.removeFromTrip""": """הסרה מהקנייה""",
  """shopping.removedFromTrip""": """הוסר מהקנייה הזו""",
  """shopping.undo""": """בטל""",
  """shopping.undoRemoveFailed""": """הביטול נכשל.""",
  """shopping.restore""": """שחזר""",
  """shopping.restoreFailed""": """שחזור הפריט נכשל.""",
  """shopping.reviewTitle""": """סיכום""",
  """shopping.advanceTitle""": """החנות הבאה""",
  """shopping.actualPaid""": """שולם בפועל""",
  """shopping.grandTotal""": """סך הכול""",
  """shopping.finishChecksOff""":
      """סיום הקנייה מסמן את הפריטים האלה ברשימות שלהם.""",
  """shopping.anyStore""": """כל חנות""",
  """shopping.editTotalsTitle""": """עריכת סכומי הקנייה""",
  """shopping.editTotals""": """עריכת סכומים""",
  """shopping.doneEditing""": """סיום""",
  """shopping.putAwayTitle""": """אחסון""",
  """shopping.putAwayFill""": """מילוי""",
  """shopping.putAwayFillHint""":
      """ממלא את הפריט עד היעד שלו. יש להקיש כדי להזין כמות במקום.""",
  """shopping.putAwayMoveTo""": """העברה אל""",
  """shopping.putAwaySplitWith""": """לשים חלק גם ב…""",
  """shopping.putAwayPutIn""": """אחסון ב…""",
  """shopping.putAwayRemove""": """הסרה מרשימת המלאי הזו""",
  """shopping.notPutAway""": """לא אוחסן""",
  """shopping.unknownInventory""": """רשימת מלאי לא ידועה""",
  """shopping.remindersTitle""": """תזכורות""",
  """shopping.manageReminders""": """ניהול תזכורות""",
  """shopping.reminderGroupStart""": """בהתחלה""",
  """shopping.reminderGroupAdvance""": """בין חנויות""",
  """shopping.reminderGroupEnd""": """בסיום""",
  """shopping.noRemindersHere""": """אין עדיין תזכורות כאן.""",
  """shopping.noRemindersStep""": """אין עדיין תזכורות לשלב הזה.""",
  """shopping.addReminders""": """הוספת תזכורות""",
  """shopping.addReminderHint""": """הוספת תזכורת""",
  """shopping.reminderWhen""": """מתי להציג""",
  """shopping.whenOnStart""": """בהתחלה""",
  """shopping.whenOnStoreAdvance""": """בין חנויות""",
  """shopping.whenOnClose""": """בסיום""",
  """shopping.add""": """הוספה""",
  """shopping.reminderSaveFailed""": """שמירת התזכורת נכשלה.""",
  """shopping.reminderDeleteFailed""": """מחיקת התזכורת נכשלה.""",
  """shopping.historyTitle""": """היסטוריית קניות""",
  """shopping.scopeMine""": """שלי""",
  """shopping.scopeHouse""": """הבית""",
  """shopping.noStorePath""": """ללא חנות""",
  """shopping.loadMore""": """טעינת עוד""",
  """shopping.noTripsYet""": """אין עדיין קניות.""",
  """shopping.noHouseTripsYet""": """אין עדיין קניות בבית הזה.""",
  """shopping.loadHistoryFailed""": """טעינת ההיסטוריה נכשלה.""",
  """shopping.deleteTrip""": """מחיקת קנייה""",
  """shopping.deleteTripTitle""": """מחיקת קנייה""",
  """shopping.deleteTripBody""":
      """הקנייה והסכומים שלה יוסרו לצמיתות מהיסטוריית הקניות. לא ניתן לבטל פעולה זו.""",
  """shopping.tripDeleted""": """הקנייה נמחקה""",
  """shopping.deleteTripFailed""": """מחיקת הקנייה נכשלה.""",
  """shopping.cancelledBadge""": """בוטלה""",
  """shopping.undoTrip""": """החזרת הקנייה לאחור""",
  """shopping.undoTripTitle""": """להחזיר את הקנייה הזאת לאחור?""",
  """shopping.undoTripBody""":
      """כל מה שסומן בקנייה הזאת יחזור לרשימה שלו, ומה שהיא הוסיפה למלאי יוסר ממנו. פריטים שהשתנו מאז הקנייה יישארו כמו שהם.""",
  """shopping.undoTripDone""": """הקנייה הוחזרה לאחור""",
  """shopping.undoTripConflict""":
      """כבר אי אפשר להחזיר את הקנייה הזאת לאחור""",
  """shopping.undoTripFailed""": """החזרת הקנייה לאחור נכשלה.""",
  """shopping.undoSkippedTitle""": """חלק מהפריטים נשארו כמו שהם""",
  """shopping.undoSkippedBody""":
      """הקנייה הוחזרה לאחור, אבל הפריטים האלה לא הוחזרו:""",
  """shopping.undoSkippedUnnamed""": """פריט""",
  """shopping.undoSkippedChanged""": """הוא השתנה אחרי הקנייה""",
  """shopping.undoSkippedGone""": """הוא נמחק""",
  """shopping.undoneBadge""": """הוחזרה לאחור""",
  """shopping.loadFailed""": """משהו השתבש. נסו שוב.""",
  """shopping.uncategorized""": """ללא קטגוריה""",
  """share.title""": """שיתוף ל-Pantry""",
  """share.chooseHouse""": """בחר בית""",
  """share.choosePhotoDestination""": """העלה אל""",
  """share.photoBoardRoot""": """לוח התמונות""",
  """share.newFolder""": """תיקייה חדשה""",
  """share.newFolderName""": """שם התיקייה""",
  """share.failedToCreateFolder""": """יצירת התיקייה נכשלה.""",
  """share.failedToOpenShare""": """לא ניתן לפתוח את התוכן ששותף.""",
  """share.noHouses""": """אין בתים זמינים. צור תחילה בית.""",
  """recurrence.title""": """חזרה""",
  """recurrence.presets""": """הגדרות מוכנות""",
  """recurrence.daily""": """יומי""",
  """recurrence.weekly""": """שבועי""",
  """recurrence.monthly""": """חודשי""",
  """recurrence.everyLabel""": """כל""",
  """recurrence.unit""": """יחידה""",
  """recurrence.unitDays""": """ימים""",
  """recurrence.unitWeeks""": """שבועות""",
  """recurrence.unitMonths""": """חודשים""",
  """recurrence.unitYears""": """שנים""",
  """recurrence.repeatOn""": """חזור ב""",
  """recurrence.monthlyModeDays""": """ימים בחודש""",
  """recurrence.monthlyModeWeekday""": """יום בשבוע בחודש""",
  """recurrence.monthDaysHint""": """השאר ריק כדי לחזור באותו יום בכל חודש""",
  """recurrence.yearlyDate""": """תאריך""",
  """recurrence.yearlyDateHint""": """השאר ריק כדי לחזור באותו תאריך בכל שנה""",
  """recurrence.pickDate""": """בחירת תאריך""",
  """recurrence.ends""": """מסתיים""",
  """recurrence.never""": """לעולם לא""",
  """recurrence.after""": """אחרי""",
  """recurrence.occurrences""": """חזרות""",
  """recurrence.onDate""": """בתאריך""",
  """recurrence.countFromCompletion""": """חשב מרווח מרגע סימון הפריט""",
  """recurrence.countFromCompletionHintOff""":
      """לוח הזמנים קבוע: הפריט יופיע מחדש במועד המתוכנן הבא, ללא קשר למתי סימנת אותו.""",
  """recurrence.countFromCompletionHintOn""":
      """המועד הבא נספר מרגע סימון הפריט, כך שהוא תמיד חוזר מרווח מלא לאחר ההשלמה.""",
  """recurrence.summary""": """סיכום""",
  """recurrence.notSet""": """לא נקבע""",
  """recurrence.set""": """נקבע""",
  """recurrence.dayNames.monday""": """יום שני""",
  """recurrence.dayNames.tuesday""": """יום שלישי""",
  """recurrence.dayNames.wednesday""": """יום רביעי""",
  """recurrence.dayNames.thursday""": """יום חמישי""",
  """recurrence.dayNames.friday""": """יום שישי""",
  """recurrence.dayNames.saturday""": """שבת""",
  """recurrence.dayNames.sunday""": """יום ראשון""",
  """recurrence.dayAbbr.mo""": """ב׳""",
  """recurrence.dayAbbr.tu""": """ג׳""",
  """recurrence.dayAbbr.we""": """ד׳""",
  """recurrence.dayAbbr.th""": """ה׳""",
  """recurrence.dayAbbr.fr""": """ו׳""",
  """recurrence.dayAbbr.sa""": """ש׳""",
  """recurrence.dayAbbr.su""": """א׳""",
  """recurrence.ordinal.first""": """ראשון""",
  """recurrence.ordinal.second""": """שני""",
  """recurrence.ordinal.third""": """שלישי""",
  """recurrence.ordinal.fourth""": """רביעי""",
  """recurrence.ordinal.last""": """אחרון""",
  """recurrence.ordinalInline.first""": """ראשון""",
  """recurrence.ordinalInline.second""": """שני""",
  """recurrence.ordinalInline.third""": """שלישי""",
  """recurrence.ordinalInline.fourth""": """רביעי""",
  """recurrence.ordinalInline.last""": """אחרון""",
  """sync.offline""": """לא מקוון""",
  """sync.syncing""": """מסנכרן שינויים…""",
  """sync.synced""": """כל השינויים נשמרו""",
  """sync.syncError""": """לא ניתן היה לסנכרן את השינויים""",
  """sync.failedOne""": """לא ניתן היה לשמור שינוי: השרת נכשל שוב ושוב.""",
  """sync.retry""": """נסה שוב""",
  """markdownEditor.editSource""": """Markdown""",
  """markdownEditor.editRich""": """טקסט עשיר""",
  """markdownEditor.insertTable""": """הוספת טבלה""",
  """markdownEditor.tableColumns""": """עמודות""",
  """markdownEditor.tableRows""": """שורות""",
  """markdownEditor.insert""": """הוספה""",
  """markdownEditor.addTableRow""": """הוספת שורה""",
  """markdownEditor.addTableColumn""": """הוספת עמודה""",
  """markdownEditor.removeTableRow""": """הסרת שורה""",
  """markdownEditor.removeTableColumn""": """הסרת עמודה""",
  """markdownEditor.deleteTable""": """מחיקת טבלה""",
  """markdownEditor.editTable""": """עריכת טבלה""",
  """markdownEditor.doneEditingTable""": """סיום""",
  """wear.notSignedIn""": """היכנס מהטלפון שלך""",
  """wear.changeList""": """החלפת רשימה""",
  """wear.progression""": """מסלול""",
  """wear.done""": """בוצע""",
  """wear.skipped""": """הוסרו""",
  """wear.account""": """חשבון""",
  """wear.markDone""": """סימון כבוצע""",
  """wear.markUndone""": """סימון כלא בוצע""",
  """wear.repeats""": """חזרה""",
  """wear.openOnPhone""": """פתיחה בטלפון""",
  """wear.openedOnPhone""": """בדוק את הטלפון שלך""",
  """wear.openOnPhoneFailed""": """לא הצלחנו להגיע לטלפון שלך""",
  """wear.addedBy""": """נוסף על-ידי""",
  """wear.added""": """נוסף""",
  """wear.updated""": """עודכן""",
  """wear.tasks""": """משימות""",
  """wear.nothingToCheckOff""": """אין מה לסמן""",
  """wear.nothingRemoved""": """לא הוסר דבר""",
  """wear.allTasksDone""": """הכול הושלם""",
  """wear.emptyNote""": """הפתק הזה ריק""",
  """wear.noLists""": """אין כאן רשימות עדיין""",
  """wear.setupTitle""": """הגדרת Pantry""",
  """wear.setupBody""": """ההתחברות נעשית מהטלפון — אין מה להקליד כאן.""",
  """wear.setupNoLink""": """אין חיבור לטלפון""",
  """wear.setupNoLinkBody""":
      """השעון הזה לא מצליח להגיע לטלפון. Pantry זקוק לאחד כדי להתחבר.""",
  """wear.setupNoPhone""": """חבר את הטלפון שלך""",
  """wear.setupNoPhoneBody""": """קרב את הטלפון והשאר את המסך הזה פתוח.""",
  """wear.setupPhoneSignedOut""": """היכנס קודם מהטלפון שלך""",
  """wear.setupPhoneSignedOutBody""": """הטלפון שלך עדיין לא מחובר ל-Pantry.""",
  """wear.setupSyncing""": """מביאים את הרשימות שלך""",
  """wear.setupSyncingBody""": """כמעט מוכן.""",
  """wear.signOutWait""": """לשלוח קודם""",
  """wear.signOutSending""": """שולח…""",
  """wear.signOutAnyway""": """להתנתק בכל זאת""",
  """wear.signOutTitle""": """להתנתק?""",
  """wear.signOutBody""": """השעון ישכח את הבית שלך. הטלפון יישאר מחובר.""",
  """wear.house""": """בית""",
  """wear.noHouses""": """אין בתים עדיין""",
  """wear.settings""": """הגדרות""",
  """wear.refreshInterval""": """רענון""",
  """wear.refreshOff""": """כבוי""",
  """wear.allSaved""": """הכול נשמר""",
  """wear.agoJustNow""": """ממש עכשיו""",
  """wear.setUpAgain""": """הגדרה מחדש""",
  """wear.sessionExpiredShort""": """הטלפון שלך צריך לחבר את השעון מחדש.""",
  """wear.privateTrip""": """קנייה פרטית""",
  """wear.needsConnection""": """צריך חיבור""",
  """wear.needsWifi""": """השרת צריך Wi-Fi""",
  """wear.pickAList""": """בחר קודם רשימה""",
  """wear.chipsTitle""": """צ׳יפים בשעון הזה""",
  """wear.noStoresHere""": """אין עדיין חנויות""",
  """wear.hereNow""": """כאן עכשיו""",
  """wear.advanceFailed""": """לא הצלחנו להתקדם""",
  """wear.finishFailed""": """לא הצלחנו לסיים את הקנייה""",
  """wear.startMyOwn""": """להתחיל קנייה משלי""",
  """wear.joinFailed""": """לא הצלחנו להצטרף""",
  """wear.sharedTrip""": """קנייה משותפת""",
  """wear.leaveTripBody""": """הקנייה ממשיכה לשאר.""",
  """wear.leaveFailed""": """לא הצלחנו לצאת""",
  """wear.cancelTripBody""":
      """מסתיימת עבור כולם. שום סימון לא מגיע לרשימות.""",
  """wear.cancelFailed""": """הביטול נכשל""",
  """wear.notBilled""": """לא הוזן""",
  """wear.currency""": """מטבע""",
  """wear.notANumber""": """מספרים בלבד""",
  """wear.crown""": """כתר""",
  """wear.crownScrollsList""": """גלילה ברשימה""",
  """wear.crownTurnsPages""": """מעבר בין דפים""",
  """wear.undoWindow""": """ביטול""",
  """wear.undoOff""": """כבוי""",
  """wear.qrSignIn""": """כניסה עם QR""",
  """wear.qrServer""": """השרת שלך""",
  """wear.qrServerHint""": """cloud.example.com""",
  """wear.qrShowCode""": """הצגת הקוד""",
  """wear.qrUnreachable""": """לא הצלחנו להגיע לשרת הזה""",
  """wear.qrExpired""": """הקוד פג""",
  """wear.qrNotSaved""": """לא ניתן לשמור את ההתחברות בשעון הזה""",
  """wear.qrStartOver""": """להתחיל מחדש""",
  """wear.certUntrustedShort""": """השרת לא מאומת""",
  """wear.serverMovedShort""": """כתובת השרת השתנתה""",
  """wear.trustCertificate""": """לתת אמון באישור""",
  """wear.certTrust""": """לתת אמון""",
  """wear.certUnreadable""": """לא הצלחנו לקרוא את האישור של השרת""",
  """wear.notifications""": """התראות""",
  """wear.notificationsAllowed""": """מותרות""",
  """wear.notificationsBlocked""": """חסומות""",
  """wear.shoppingTripChip""": """קנייה""",
  """wear.followPhone""": """לפי הטלפון""",
  """wear.accent""": """צבע הדגשה""",
  """wear.accentServer""": """צבע ה־Nextcloud שלך""",
  """wear.accentApp""": """צבע Pantry""",
  """wear.stockClose""": """סיום עדכון""",
  """wear.nothingNeedsRestock""": """אין פריטים שצריך להשלים""",
  """watch.title""": """שעון""",
  """watch.requestWarning""":
      """אשר רק אם השעון שלך. הוא מקבל גישה לבית שלך בדיוק כמו הטלפון הזה.""",
  """watch.allow""": """אישור""",
  """watch.deny""": """דחייה""",
  """watch.transferring""": """מחברים את השעון שלך""",
  """watch.transferringBody""": """השאר את המסך הזה פתוח עד שיסתיים.""",
  """watch.pairedSnack""": """השעון שלך מחובר""",
  """watch.pairFailedSnack""": """לא הצלחנו להגיע לשעון שלך""",
  """watch.waitingBody""":
      """פתח את Pantry בשעון והקש על ״פתיחה בטלפון״. הבקשה תופיע כאן.""",
  """watch.pairedBody""": """השעון שלך מחובר ונשאר מסונכרן עם הטלפון הזה.""",
  """watch.pairedStatus""": """מחובר""",
  """watch.unnamedWatch""": """השעון שלך""",
  """watch.unpair""": """ניתוק השעון""",
  """watch.unpairSubtitle""": """ניתוק השעון הזה והפסקת הסנכרון אליו""",
  """watch.unpairTitle""": """לנתק את השעון הזה?""",
  """watch.unpairBody""":
      """השעון יתנתק וישכח את הבית שלך. אפשר להגדיר אותו מחדש בכל עת.""",
  """watch.chipsTitle""": """פרטי פריט בשעון""",
  """watch.chipsBody""":
      """השעון בוחר בעצמו אילו פרטי פריט להציג, תחת צ׳יפים בשעון הזה בהגדרות שלו. שינוי שלהם בטלפון הזה לא משנה את השעון.""",
  """watchTips.section""": """טיפים""",
  """watchTips.sectionBody""":
      """הסברים קצרים על אופן העבודה עם אפליקציית השעון.""",
  """watchTips.stepsLabel""": """שלב אחר שלב""",
  """watchTips.pairTitle""": """הגדרת השעון""",
  """watchTips.pairSubtitle""": """חיבור השעון דרך הטלפון הזה""",
  """watchTips.pairBody""":
      """שעון הוא מקום גרוע להקליד בו סיסמה, ולכן הוא לווה את ההתחברות מהטלפון הזה. שום דבר לא מוקלד על פרק היד.""",
  """watchTips.pairStep1""": """פתח את Pantry בשעון. יופיע מסך הגדרה.""",
  """watchTips.pairStep2""":
      """הקש על ״פתיחה בטלפון״. השעון מבקש מהטלפון הזה להשתלט.""",
  """watchTips.pairStep3""":
      """שחרר את נעילת הטלפון והקש ״אישור״ על הבקשה שתופיע כאן.""",
  """watchTips.pairStep4""":
      """השאר את המסך הזה פתוח עד שייכתב שהשעון מחובר.""",
  """watchTips.pairNote""":
      """אין טלפון בהישג יד? השעון יכול להציג קוד QR במקום. סרוק אותו בכל מצלמה והשלם את ההתחברות בדפדפן שנפתח.""",
  """watchTips.itemsTitle""": """סימון פריטים""",
  """watchTips.itemsSubtitle""": """הקשה מסמנת, לחיצה ארוכה פותחת פרטים""",
  """watchTips.itemsBody""":
      """השורה שבמרכז המסך היא זו שההקשה פועלת עליה. כל מה שאפשר לעשות לפריט תלוי בשורה הזו.""",
  """watchTips.itemsStep1""":
      """הקש על השורה המרכזית כדי לסמן אותה. הקשה נוספת מחזירה אותה.""",
  """watchTips.itemsStep2""":
      """סביב השורה מתרוקנת טבעת כל עוד אפשר לבטל את השינוי. הקשה נוספת בתוך החלון הזה מבטלת, ושום דבר לא נכתב.""",
  """watchTips.itemsStep3""":
      """לחיצה ארוכה על שורה פותחת אותה. כמות, מחיר, קטגוריה והערות נמצאים שם, לצד כפתור שפותח את הפריט בטלפון הזה.""",
  """watchTips.itemsNote""":
      """הקשה על שורה שאינה במרכז רק מביאה אותה למרכז. ההקשה הבאה היא זו שפועלת, כך שפספוס עולה גלילה בלבד.""",
  """watchTips.pagesTitle""": """התמצאות באפליקציה""",
  """watchTips.pagesSubtitle""": """החלקה בין עמודים, החלקה החוצה""",
  """watchTips.pagesBody""":
      """אפליקציית השעון היא שורה של עמודים במסך מלא תחת כותרת אחת. אין תפריט לפתוח.""",
  """watchTips.pagesStep1""":
      """החלק לצדדים כדי לעבור בין הרשימה, לוח התמונות, קיר הפתקים ועמוד החשבון.""",
  """watchTips.pagesStep2""":
      """הפסים שמתחת לכותרת מראים כמה עמודים יש ובאיזה אתה נמצא.""",
  """watchTips.pagesStep3""":
      """החלק פנימה משולי המסך כדי לצאת מכל דבר שפתחת.""",
  """watchTips.pagesNote""":
      """הכותרת תמיד מציינת את העמוד שאתה בו, והשורה שמתחתיה את הקבוצה שאליה שייכת השורה המרכזית.""",
  """watchTips.listsTitle""": """החלפת רשימה""",
  """watchTips.listsSubtitle""": """הקש על הכותרת שלמעלה""",
  """watchTips.listsBody""":
      """השם שבראש המסך הוא כפתור. הקשה עליו פותחת את שני הדברים שבשבילם עוזבים רשימה.""",
  """watchTips.listsStep1""": """הקש על שם הרשימה בראש המסך.""",
  """watchTips.listsStep2""":
      """מתחתיו נפתחים שני כפתורים, ״התחלת קניות״ ו״החלפת רשימה״.""",
  """watchTips.listsStep3""":
      """הקש ״החלפת רשימה״ ובחר אחרת, או ״כל הרשימות״ כדי לראות הכול בבת אחת.""",
  """watchTips.listsNote""":
      """הכפתורים נסגרים מעצמם אחרי כמה שניות, כך שהקשה מקרית על הכותרת לא עולה דבר.""",
  """watchTips.shoppingTitle""": """יציאה לקנייה""",
  """watchTips.shoppingSubtitle""": """מעבר בין חנויות כשהטלפון בכיס""",
  """watchTips.shoppingBody""":
      """קנייה הופכת את השעון ללוויין קניות. העמודים נעשים אלה שצריך במעבר בין המדפים, ובני הבית יכולים לעקוב.""",
  """watchTips.shoppingStep1""":
      """הקש על הכותרת ואז על ״התחלת קניות״. בחר את הרשימות, את החנויות, והאם בני הבית רואים את הקנייה.""",
  """watchTips.shoppingStep2""":
      """העמודים נעשים הקנייה עצמה, אחד להתקדמות, אחד לרשימה, אחד למה שנקנה ואחד למה שדולג.""",
  """watchTips.shoppingStep3""":
      """סמן תוך כדי הליכה. מה שדולג עובר לעמוד משלו וחוזר לרשימה בהקשה.""",
  """watchTips.shoppingStep4""":
      """ביציאה מחנות השעון שואל כמה חייבה הקופה וממשיך אותך לחנות הבאה.""",
  """watchTips.shoppingStep5""":
      """אחרי החנות האחרונה, ״סיום הקנייה״ מציג את הסיכום לפני שנסגר משהו.""",
  """watchTips.shoppingNote""":
      """הקשה על חנות בעמוד ההתקדמות מעבירה את הקנייה ישירות אליה, אחורה בדיוק כמו קדימה, כך שטעות היא תיקון ולא התחלה מחדש.""",
  """watchTips.crownTitle""": """סיבוב הכתר""",
  """watchTips.crownSubtitle""": """גלילת הרשימה, או מעבר בין עמודים""",
  """watchTips.crownBody""":
      """סיבוב הכתר או המסגרת המסתובבת גולל את הרשימה שלפניך, ומשאיר את האצבע מחוץ למה שאתה קורא.""",
  """watchTips.crownStep1""":
      """סובב את הכתר כדי לעבור בין שורות הרשימה. השורה שהוא עוצר בה היא זו שהקשה פועלת עליה.""",
  """watchTips.crownStep2""":
      """כדי שסיבוב יעביר עמודים במקום, פתח בשעון ״חשבון״, ואז ״הגדרות״, ואז ״כתר״.""",
  """watchTips.crownNote""":
      """סיבוב עושה דבר אחד בכל רגע. מסירת הכתר לעמודים אומרת שרשימות נגללות באצבע בלבד.""",
  """watchTips.offlineTitle""": """עובד גם בלי קליטה""",
  """watchTips.offlineSubtitle""": """אפשר להמשיך לסמן במקרר הקפוא""",
  """watchTips.offlineBody""":
      """השעון שומר עותק משלו של הבית, ולכן הוא נפתח ועובד גם כששום דבר לא בטווח. בלי טלפון, בלי רשת אלחוטית ובלי חבילת גלישה לשעון.""",
  """watchTips.offlineStep1""":
      """נקודה קטנה בראש המסך אומרת שכל מה שעשית נשמר.""",
  """watchTips.offlineStep2""":
      """ענן עם מספר לצדו אומר שכמות כזו של שינויים ממתינה לחיבור.""",
  """watchTips.offlineStep3""":
      """הם יוצאים מעצמם ברגע שהשעון חוזר לטווח. אין מה ללחוץ.""",
  """watchTips.tileTitle""": """רשימה במרחק החלקה אחת""",
  """watchTips.tileSubtitle""": """הוספת האריח של Pantry""",
  """watchTips.tileBody""":
      """אריחים הם המסכים שליד לוח השעון. Pantry מפרסמת אריח שמציג את שמות הרשימות שלך, כך שרשימה נמצאת במרחק החלקה ולא במרחק פתיחת אפליקציה.""",
  """watchTips.tileStep1""": """מלוח השעון, החלק לצדדים עד שתגיע לאריחים.""",
  """watchTips.tileStep2""":
      """לחץ לחיצה ארוכה, הקש על הפלוס, ובחר את Pantry מהרשימה.""",
  """watchTips.tileStep3""":
      """הקש על רשימה באריח כדי לפתוח את האפליקציה ישירות עליה.""",
  """tour.switcherTitle""": """החלפת רשימות כאן""",
  """tour.switcherBody""":
      """הקש על שם הרשימה כדי לעבור לרשימה אחרת או ליצור רשימה חדשה.""",
  """tour.composeTitle""": """הוספת פריט""",
  """tour.composeBody""":
      """הקלד כאן משהו שצריך והוסף אותו. הצ׳יפים שמעליו קובעים קטגוריה, כמות ועוד.""",
  """tour.menuTitle""": """הכול בתפריט אחד""",
  """tour.menuBodyTouch""":
      """לחיצה ארוכה על הפריט מציגה את כל מה שאפשר לעשות איתו.""",
  """tour.menuBodyPointer""":
      """לחיצה ימנית על הפריט מציגה את כל מה שאפשר לעשות איתו.""",
  """tour.swipeTitle""": """החלקה לפעולות מהירות""",
  """tour.swipeBody""":
      """החלק את הפריט שמאלה כדי לסמן אותו, או ימינה כדי להסיר אותו או להעביר אותו לארכיון. החלקה עד הסוף מבצעת את הפעולה מיד.""",
  """tour.hoverTitle""": """פעולות מהירות במעבר עכבר""",
  """tour.hoverBody""":
      """הצבע על הפריט והפעולות המהירות שלו יופיעו בפינה שלו.""",
  """tour.listMenuTitle""": """התפריט של הרשימה""",
  """tour.listMenuBody""":
      """הקש על ⋮ למיון ולתצוגה, לבחירת פריטים, להגדרות הרשימה, ולקטגוריות, החנויות והתוויות שלה.""",
  """tour.stockStepperTitle""": """ספירת מה שיש""",
  """tour.stockStepperBody""":
      """הקש על − או + כדי לספור אחד-אחד. החזק את − כשהכול נגמר, או החזק את + כדי למלא בחזרה עד המקסימום.""",
  """tour.stockAmountTitle""": """הקלדת כמות""",
  """tour.stockAmountBody""": """החזק את הכמות כדי להקליד אותה ידנית.""",
  """tour.tripCheckTitle""": """כבר בעגלה?""",
  """tour.tripCheckBodyTouch""": """החלק את הפריט שמאלה כדי לסמן אותו.""",
  """tour.tripCheckBodyPointer""": """גרור את הפריט שמאלה כדי לסמן אותו.""",
  """tour.tripDropTitle""": """לא הפעם?""",
  """tour.tripDropBodyTouch""":
      """החלק את הפריט ימינה כדי להוציא אותו מהקנייה הזו. הוא נשאר ברשימה שלך.""",
  """tour.tripDropBodyPointer""":
      """גרור את הפריט ימינה כדי להוציא אותו מהקנייה הזו. הוא נשאר ברשימה שלך.""",
  """tour.gotIt""": """הבנתי""",
  """tour.expandTitle""": """צריך יותר משם?""",
  """tour.expandBody""":
      """הרחב את שורת ההוספה לטופס המלא, לכמות, לקטגוריה, להערות ועוד.""",
  """tour.gridMenuTitle""": """הכול לרשימה הזו""",
  """tour.gridMenuBody""":
      """כל אריח הוא קבוצה. הקש עליו כדי לראות מה יש בו, או כדי לבצע אותו מיד.""",
  """tour.selectionTitle""": """בחירה""",
  """tour.selectionBodyTouch""":
      """הקש על פריטים כדי לבחור אותם או לבטל את בחירתם. הסרגל למטה פועל על כל מה שנבחר.""",
  """tour.selectionBodyPointer""":
      """לחץ על פריטים כדי לבחור אותם או לבטל את בחירתם. הכפתורים כאן למעלה פועלים על כל מה שנבחר.""",
  """tour.navSearchTitle""": """החיפוש נמצא כאן למטה""",
  """tour.navSearchBody""":
      """החיפוש נמצא למטה, בהישג האגודל. הקש עליו כדי לחפש ברשימה הזו. אפשר לבחור מה יופיע בכפתורים האלה בהגדרות.""",
  """tour.searchFieldTitle""": """חיפוש וסינון""",
  """tour.searchFieldBody""":
      """הקלד מילים בכל סדר. הקלד מסנן כמו תווית:דחוף או חנות:שופרסל ולחץ על רווח כדי להפוך אותו למסנן.""",
  """imageActions.download""": """הורדה""",
  """imageActions.share""": """שיתוף""",
  """imageActions.preparing""": """מוריד את התמונה…""",
  """imageActions.saved""": """התמונה נשמרה""",
  """imageActions.saveFailed""": """לא ניתן לשמור את התמונה""",
  """imageActions.shareFailed""": """לא ניתן לשתף את התמונה""",
  """sharing.action""": """שיתוף עם אנשים""",
  """sharing.title""": """משותף עם""",
  """sharing.hint""":
      """מי שמשתפים איתו יכול לראות את זה גם אם אחרת לא היה יכול. אפשר להוסיף רק אנשים מהבית הזה.""",
  """sharing.listHint""":
      """בחירה מי בבית יכול לראות את הרשימה, והאם יוכל לערוך אותה""",
  """sharing.empty""": """לא משותף עם אף אחד""",
  """sharing.add""": """הוספת אדם""",
  """sharing.addTitle""": """שיתוף עם""",
  """sharing.noOneToAdd""": """אין אנשים נוספים בבית לשתף איתם""",
  """sharing.canView""": """צפייה""",
  """sharing.canEdit""": """עריכה""",
  """sharing.saved""": """השיתוף עודכן""",
  """sharing.loadFailed""": """לא ניתן לטעון עם מי זה משותף""",
  """sharing.saveFailed""": """לא ניתן לשנות עם מי זה משותף""",
  """sharing.notAllowed""": """אין לך הרשאה לשנות עם מי זה משותף""",
  """sharing.notMember""": """אפשר לשתף רק עם אנשים מהבית הזה""",
};
