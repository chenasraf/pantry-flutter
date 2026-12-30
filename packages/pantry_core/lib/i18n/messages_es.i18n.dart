// GENERATED FILE, do not edit!
// ignore_for_file: annotate_overrides, non_constant_identifier_names, prefer_single_quotes, unused_element, unused_field, unnecessary_string_interpolations, unnecessary_brace_in_string_interps
import 'package:i18n/i18n.dart' as i18n;
import 'messages.i18n.dart';

String get _languageCode => 'es';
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

class MessagesEs extends Messages {
  const MessagesEs();
  String get locale => "es";
  String get languageCode => "es";
  CommonMessagesEs get common => CommonMessagesEs(this);
  LoginMessagesEs get login => LoginMessagesEs(this);
  HomeMessagesEs get home => HomeMessagesEs(this);
  NavMessagesEs get nav => NavMessagesEs(this);
  WidgetMessagesEs get widget => WidgetMessagesEs(this);
  OnboardingMessagesEs get onboarding => OnboardingMessagesEs(this);
  NotificationsIntroMessagesEs get notificationsIntro =>
      NotificationsIntroMessagesEs(this);
  AboutMessagesEs get about => AboutMessagesEs(this);
  SettingsMessagesEs get settings => SettingsMessagesEs(this);
  NotificationsMessagesEs get notifications => NotificationsMessagesEs(this);
  CategoriesMessagesEs get categories => CategoriesMessagesEs(this);
  CustomFieldsMessagesEs get customFields => CustomFieldsMessagesEs(this);
  StoresMessagesEs get stores => StoresMessagesEs(this);
  LabelsMessagesEs get labels => LabelsMessagesEs(this);
  ChecklistsMessagesEs get checklists => ChecklistsMessagesEs(this);
  ListKindsMessagesEs get listKinds => ListKindsMessagesEs(this);
  TemplatesMessagesEs get templates => TemplatesMessagesEs(this);
  StockMessagesEs get stock => StockMessagesEs(this);
  NotesWallMessagesEs get notesWall => NotesWallMessagesEs(this);
  PhotoBoardMessagesEs get photoBoard => PhotoBoardMessagesEs(this);
  ShoppingMessagesEs get shopping => ShoppingMessagesEs(this);
  ShareMessagesEs get share => ShareMessagesEs(this);
  RecurrenceMessagesEs get recurrence => RecurrenceMessagesEs(this);
  SyncMessagesEs get sync => SyncMessagesEs(this);
  MarkdownEditorMessagesEs get markdownEditor => MarkdownEditorMessagesEs(this);
  WearMessagesEs get wear => WearMessagesEs(this);
  WatchMessagesEs get watch => WatchMessagesEs(this);
  WatchTipsMessagesEs get watchTips => WatchTipsMessagesEs(this);
  TourMessagesEs get tour => TourMessagesEs(this);
  ImageActionsMessagesEs get imageActions => ImageActionsMessagesEs(this);
  SharingMessagesEs get sharing => SharingMessagesEs(this);
}

class CommonMessagesEs extends CommonMessages {
  final MessagesEs _parent;
  const CommonMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Mostrar"
  /// ```
  String get scopeFilter => """Mostrar""";

  /// ```dart
  /// "Todo"
  /// ```
  String get scopeEverything => """Todo""";

  /// ```dart
  /// "Solo globales"
  /// ```
  String get scopeGlobalOnly => """Solo globales""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get appTitle => """Pantry""";

  /// ```dart
  /// "Añadir"
  /// ```
  String get add => """Añadir""";

  /// ```dart
  /// "Cancelar"
  /// ```
  String get cancel => """Cancelar""";

  /// ```dart
  /// "Eliminar"
  /// ```
  String get delete => """Eliminar""";

  /// ```dart
  /// "Guardar"
  /// ```
  String get save => """Guardar""";

  /// ```dart
  /// "Reintentar"
  /// ```
  String get retry => """Reintentar""";

  /// ```dart
  /// "Actualizar"
  /// ```
  String get refresh => """Actualizar""";

  /// ```dart
  /// "Cerrar sesión"
  /// ```
  String get logout => """Cerrar sesión""";

  /// ```dart
  /// "Cargando..."
  /// ```
  String get loading => """Cargando...""";

  /// ```dart
  /// "Error"
  /// ```
  String get error => """Error""";

  /// ```dart
  /// "Copiar"
  /// ```
  String get copy => """Copiar""";

  /// ```dart
  /// "Copiado"
  /// ```
  String get copied => """Copiado""";

  /// ```dart
  /// "Listo"
  /// ```
  String get closeDialog => """Listo""";

  /// ```dart
  /// "Descartar"
  /// ```
  String get dismiss => """Descartar""";

  /// ```dart
  /// "Quitar"
  /// ```
  String get remove => """Quitar""";

  /// ```dart
  /// "Nada coincide con tu búsqueda."
  /// ```
  String get noSearchResults => """Nada coincide con tu búsqueda.""";

  /// ```dart
  /// "Seleccionar todo"
  /// ```
  String get selectAll => """Seleccionar todo""";

  /// ```dart
  /// "Borrar selección"
  /// ```
  String get clearSelection => """Borrar selección""";

  /// ```dart
  /// "Seleccionar"
  /// ```
  String get select => """Seleccionar""";

  /// ```dart
  /// "${_plural(count, one: '1 seleccionado', many: '$count seleccionados')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 seleccionado', many: '$count seleccionados')}""";

  /// ```dart
  /// "Buscar"
  /// ```
  String get search => """Buscar""";

  /// ```dart
  /// "Borrar"
  /// ```
  String get clear => """Borrar""";

  /// ```dart
  /// "Más"
  /// ```
  String get more => """Más""";

  /// ```dart
  /// "Ordenar"
  /// ```
  String get sort => """Ordenar""";

  /// ```dart
  /// "No tienes permiso para hacer eso"
  /// ```
  String get permissionDenied => """No tienes permiso para hacer eso""";

  /// ```dart
  /// "Sin acceso"
  /// ```
  String get noAccessTitle => """Sin acceso""";

  /// ```dart
  /// "Todavía no tienes acceso a nada en este hogar. Un administrador puede concederte permisos en la aplicación web de Pantry."
  /// ```
  String get noAccessBody =>
      """Todavía no tienes acceso a nada en este hogar. Un administrador puede concederte permisos en la aplicación web de Pantry.""";

  /// ```dart
  /// "Sesión caducada"
  /// ```
  String get sessionExpiredTitle => """Sesión caducada""";

  /// ```dart
  /// "El servidor ya no acepta tu inicio de sesión. Tus datos siguen aquí, y cualquier cambio esperará hasta que vuelvas a iniciar sesión."
  /// ```
  String get sessionExpiredBody =>
      """El servidor ya no acepta tu inicio de sesión. Tus datos siguen aquí, y cualquier cambio esperará hasta que vuelvas a iniciar sesión.""";

  /// ```dart
  /// "Iniciar sesión de nuevo"
  /// ```
  String get signInAgain => """Iniciar sesión de nuevo""";

  /// ```dart
  /// "La dirección del servidor ha cambiado"
  /// ```
  String get serverMovedTitle => """La dirección del servidor ha cambiado""";

  /// ```dart
  /// "Tu servidor ahora responde en ${address}. Tus cambios esperan aquí hasta que la app use la nueva dirección."
  /// ```
  String serverMovedBody(String address) =>
      """Tu servidor ahora responde en ${address}. Tus cambios esperan aquí hasta que la app use la nueva dirección.""";

  /// ```dart
  /// "Tu servidor envía los cambios a otra dirección, así que no se pueden guardar. Esperan aquí hasta que vuelvas a iniciar sesión con la dirección actual del servidor."
  /// ```
  String get serverMovedUnknownBody =>
      """Tu servidor envía los cambios a otra dirección, así que no se pueden guardar. Esperan aquí hasta que vuelvas a iniciar sesión con la dirección actual del servidor.""";

  /// ```dart
  /// "Usar la nueva dirección"
  /// ```
  String get useNewAddress => """Usar la nueva dirección""";
}

class LoginMessagesEs extends LoginMessages {
  final MessagesEs _parent;
  const LoginMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Conéctate a tu instancia de Nextcloud"
  /// ```
  String get connectToNextcloud => """Conéctate a tu instancia de Nextcloud""";

  /// ```dart
  /// "URL del servidor"
  /// ```
  String get serverUrl => """URL del servidor""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get serverUrlHint => """cloud.example.com""";

  /// ```dart
  /// "Conectar"
  /// ```
  String get connect => """Conectar""";

  /// ```dart
  /// """
  /// Esperando autenticación...
  /// Por favor, completa el inicio de sesión en tu navegador.
  /// """
  /// ```
  String get waitingForAuth => """Esperando autenticación...
Por favor, completa el inicio de sesión en tu navegador.""";

  /// ```dart
  /// "No se pudo conectar al servidor. Por favor, verifica la URL."
  /// ```
  String get couldNotConnect =>
      """No se pudo conectar al servidor. Por favor, verifica la URL.""";

  /// ```dart
  /// "Inicio de sesión fallido. Por favor, inténtalo de nuevo."
  /// ```
  String get loginFailed =>
      """Inicio de sesión fallido. Por favor, inténtalo de nuevo.""";

  /// ```dart
  /// "Ver detalles"
  /// ```
  String get seeDetails => """Ver detalles""";

  /// ```dart
  /// "Detalles del error"
  /// ```
  String get errorDetailsTitle => """Detalles del error""";

  /// ```dart
  /// "Certificado no confiable"
  /// ```
  String get untrustedCertTitle => """Certificado no confiable""";

  /// ```dart
  /// "${host} está usando un certificado que tu dispositivo no reconoce — normalmente porque es autofirmado. Comprueba que la huella digital coincida con la que te dio el administrador del servidor antes de confiar en él."
  /// ```
  String untrustedCertBody(String host) =>
      """${host} está usando un certificado que tu dispositivo no reconoce — normalmente porque es autofirmado. Comprueba que la huella digital coincida con la que te dio el administrador del servidor antes de confiar en él.""";

  /// ```dart
  /// "Confía en este certificado solo si reconoces la huella digital. Confiar en un certificado inesperado puede permitir que un atacante lea tu tráfico."
  /// ```
  String get untrustedCertWarning =>
      """Confía en este certificado solo si reconoces la huella digital. Confiar en un certificado inesperado puede permitir que un atacante lea tu tráfico.""";

  /// ```dart
  /// "Confiar en el certificado"
  /// ```
  String get trustCertificate => """Confiar en el certificado""";

  /// ```dart
  /// "Huella SHA-256"
  /// ```
  String get certFingerprint => """Huella SHA-256""";

  /// ```dart
  /// "Sujeto"
  /// ```
  String get certSubject => """Sujeto""";

  /// ```dart
  /// "Emisor"
  /// ```
  String get certIssuer => """Emisor""";

  /// ```dart
  /// "Válido"
  /// ```
  String get certValidity => """Válido""";

  /// ```dart
  /// "Iniciar sesión con una contraseña de aplicación"
  /// ```
  String get useAppPassword =>
      """Iniciar sesión con una contraseña de aplicación""";

  /// ```dart
  /// "Iniciar sesión con el navegador"
  /// ```
  String get useBrowserLogin => """Iniciar sesión con el navegador""";

  /// ```dart
  /// "Nombre de usuario"
  /// ```
  String get username => """Nombre de usuario""";

  /// ```dart
  /// "Contraseña de aplicación"
  /// ```
  String get appPassword => """Contraseña de aplicación""";

  /// ```dart
  /// "Crea una contraseña de aplicación en Nextcloud en Ajustes → Seguridad → Dispositivos y sesiones. Úsala si el inicio de sesión del navegador no se abre o tu servidor usa un certificado autofirmado."
  /// ```
  String get appPasswordHelp =>
      """Crea una contraseña de aplicación en Nextcloud en Ajustes → Seguridad → Dispositivos y sesiones. Úsala si el inicio de sesión del navegador no se abre o tu servidor usa un certificado autofirmado.""";

  /// ```dart
  /// "Introduce tu nombre de usuario y tu contraseña de aplicación."
  /// ```
  String get appPasswordMissing =>
      """Introduce tu nombre de usuario y tu contraseña de aplicación.""";

  /// ```dart
  /// "Iniciar sesión"
  /// ```
  String get signIn => """Iniciar sesión""";

  /// ```dart
  /// "No se pudo conectar con el servidor. Comprueba la dirección y tu conexión de red o VPN."
  /// ```
  String get couldNotReachServer =>
      """No se pudo conectar con el servidor. Comprueba la dirección y tu conexión de red o VPN.""";

  /// ```dart
  /// "El servidor tardó demasiado en responder. Comprueba tu conexión de red o VPN e inténtalo de nuevo."
  /// ```
  String get connectionTimeout =>
      """El servidor tardó demasiado en responder. Comprueba tu conexión de red o VPN e inténtalo de nuevo.""";

  /// ```dart
  /// "Has iniciado sesión, pero este dispositivo no pudo guardarla. Borra el almacenamiento de Pantry en los ajustes del dispositivo y vuelve a iniciar sesión."
  /// ```
  String get couldNotSaveSignIn =>
      """Has iniciado sesión, pero este dispositivo no pudo guardarla. Borra el almacenamiento de Pantry en los ajustes del dispositivo y vuelve a iniciar sesión.""";

  /// ```dart
  /// "No se pudo leer el certificado del servidor para verificarlo. La conexión puede ser inestable o el servidor no estar disponible."
  /// ```
  String get certProbeFailed =>
      """No se pudo leer el certificado del servidor para verificarlo. La conexión puede ser inestable o el servidor no estar disponible.""";
}

class HomeMessagesEs extends HomeMessages {
  final MessagesEs _parent;
  const HomeMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Aún no hay casas."
  /// ```
  String get noHouses => """Aún no hay casas.""";

  /// ```dart
  /// "Las casas son espacios compartidos para tu hogar. Crea tu primera casa para comenzar a agregar listas, fotos y notas."
  /// ```
  String get noHousesBody =>
      """Las casas son espacios compartidos para tu hogar. Crea tu primera casa para comenzar a agregar listas, fotos y notas.""";

  /// ```dart
  /// "Crear casa"
  /// ```
  String get createHouse => """Crear casa""";

  /// ```dart
  /// "Nombre de la casa"
  /// ```
  String get houseName => """Nombre de la casa""";

  /// ```dart
  /// "Descripción (opcional)"
  /// ```
  String get houseDescription => """Descripción (opcional)""";

  /// ```dart
  /// "No se pudo crear la casa."
  /// ```
  String get createHouseFailed => """No se pudo crear la casa.""";

  /// ```dart
  /// "No se pudieron cargar las casas."
  /// ```
  String get failedToLoadHouses => """No se pudieron cargar las casas.""";

  /// ```dart
  /// "Pantry no está instalado"
  /// ```
  String get serverAppMissingTitle => """Pantry no está instalado""";

  /// ```dart
  /// "Esta app es un cliente para la app Pantry en Nextcloud. Parece que Pantry aún no está instalado en tu servidor. Pide a tu administrador que lo instale desde la tienda de apps de Nextcloud, o instálalo tú mismo si tienes acceso de administrador."
  /// ```
  String get serverAppMissingBody =>
      """Esta app es un cliente para la app Pantry en Nextcloud. Parece que Pantry aún no está instalado en tu servidor. Pide a tu administrador que lo instale desde la tienda de apps de Nextcloud, o instálalo tú mismo si tienes acceso de administrador.""";

  /// ```dart
  /// "Abrir apps de Nextcloud"
  /// ```
  String get openAppStore => """Abrir apps de Nextcloud""";

  /// ```dart
  /// "Más información"
  /// ```
  String get learnMore => """Más información""";
}

class NavMessagesEs extends NavMessages {
  final MessagesEs _parent;
  const NavMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Listas"
  /// ```
  String get checklists => """Listas""";

  /// ```dart
  /// "Lista"
  /// ```
  String get checklist => """Lista""";

  /// ```dart
  /// "Listas"
  /// ```
  String get lists => """Listas""";

  /// ```dart
  /// "Lista"
  /// ```
  String get list => """Lista""";

  /// ```dart
  /// "Tablero de fotos"
  /// ```
  String get photoBoard => """Tablero de fotos""";

  /// ```dart
  /// "Muro de notas"
  /// ```
  String get notesWall => """Muro de notas""";
}

class WidgetMessagesEs extends WidgetMessages {
  final MessagesEs _parent;
  const WidgetMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Elegir listas"
  /// ```
  String get chooseListsTitle => """Elegir listas""";

  /// ```dart
  /// "Elige qué listas muestra este widget."
  /// ```
  String get chooseListsSubtitle => """Elige qué listas muestra este widget.""";

  /// ```dart
  /// "Elegir una lista"
  /// ```
  String get chooseListTitle => """Elegir una lista""";

  /// ```dart
  /// "Elige la lista que muestra este widget."
  /// ```
  String get chooseListSubtitle =>
      """Elige la lista que muestra este widget.""";

  /// ```dart
  /// "No hay listas disponibles."
  /// ```
  String get noLists => """No hay listas disponibles.""";

  /// ```dart
  /// "Ocultar casillas"
  /// ```
  String get hideCheckbox => """Ocultar casillas""";

  /// ```dart
  /// "Toca un elemento para marcarlo. Toca donde estaba la casilla para abrir el elemento."
  /// ```
  String get hideCheckboxBody =>
      """Toca un elemento para marcarlo. Toca donde estaba la casilla para abrir el elemento.""";
}

class OnboardingMessagesEs extends OnboardingMessages {
  final MessagesEs _parent;
  const OnboardingMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Siguiente"
  /// ```
  String get next => """Siguiente""";

  /// ```dart
  /// "Atrás"
  /// ```
  String get back => """Atrás""";

  /// ```dart
  /// "Omitir"
  /// ```
  String get skip => """Omitir""";

  /// ```dart
  /// "Empezar"
  /// ```
  String get done => """Empezar""";

  /// ```dart
  /// "Paso ${current} de ${total}"
  /// ```
  String stepLabel(int current, int total) => """Paso ${current} de ${total}""";

  /// ```dart
  /// "Novedades"
  /// ```
  String get welcomeUpdateTitle => """Novedades""";

  /// ```dart
  /// "Las listas tienen un nuevo aspecto"
  /// ```
  String get checklistsRedesignTitle =>
      """Las listas tienen un nuevo aspecto""";

  /// ```dart
  /// "La página de listas se ha rehecho desde cero: un diseño más limpio, una forma más rápida de añadir elementos y acciones rápidas en cada fila. Las próximas páginas te muestran las novedades."
  /// ```
  String get checklistsRedesignBody =>
      """La página de listas se ha rehecho desde cero: un diseño más limpio, una forma más rápida de añadir elementos y acciones rápidas en cada fila. Las próximas páginas te muestran las novedades.""";

  /// ```dart
  /// "Cambia de lista desde arriba"
  /// ```
  String get checklistSelectorTitle => """Cambia de lista desde arriba""";

  /// ```dart
  /// "Toca el nombre de la lista o su icono en la parte superior para cambiar entre listas o crear una nueva."
  /// ```
  String get checklistSelectorBody =>
      """Toca el nombre de la lista o su icono en la parte superior para cambiar entre listas o crear una nueva.""";

  /// ```dart
  /// "Toca para cambiar de lista"
  /// ```
  String get checklistSelectorHint => """Toca para cambiar de lista""";

  /// ```dart
  /// "Compras"
  /// ```
  String get mockListGroceries => """Compras""";

  /// ```dart
  /// "Ferretería"
  /// ```
  String get mockListHardware => """Ferretería""";

  /// ```dart
  /// "Viaje de fin de semana"
  /// ```
  String get mockListWeekend => """Viaje de fin de semana""";

  /// ```dart
  /// "${count} artículos"
  /// ```
  String mockItemCountSummary(int count) => """${count} artículos""";

  /// ```dart
  /// "Nueva lista"
  /// ```
  String get newListLabel => """Nueva lista""";

  /// ```dart
  /// "Desliza para acciones rápidas"
  /// ```
  String get swipeActionsTitle => """Desliza para acciones rápidas""";

  /// ```dart
  /// "Desliza un artículo a la derecha para marcarlo, o a la izquierda para quitarlo o archivarlo. Desliza hasta el final para hacerlo de una vez, con Deshacer a mano por si no era tu intención."
  /// ```
  String get swipeActionsBody =>
      """Desliza un artículo a la derecha para marcarlo, o a la izquierda para quitarlo o archivarlo. Desliza hasta el final para hacerlo de una vez, con Deshacer a mano por si no era tu intención.""";

  /// ```dart
  /// "Desliza a la izquierda"
  /// ```
  String get swipeActionsHint => """Desliza a la izquierda""";

  /// ```dart
  /// "Desliza a la derecha"
  /// ```
  String get swipeActionsHintBack => """Desliza a la derecha""";

  /// ```dart
  /// "Desliza hasta el final"
  /// ```
  String get swipeActionsHintFull => """Desliza hasta el final""";

  /// ```dart
  /// "Todo en un solo menú"
  /// ```
  String get contextMenuTitle => """Todo en un solo menú""";

  /// ```dart
  /// "Mantén pulsado un artículo, una lista, una nota o una foto para ver todo lo que puedes hacer con ello. Con ratón, haz clic derecho."
  /// ```
  String get contextMenuBody =>
      """Mantén pulsado un artículo, una lista, una nota o una foto para ver todo lo que puedes hacer con ello. Con ratón, haz clic derecho.""";

  /// ```dart
  /// "Mantén pulsado"
  /// ```
  String get contextMenuHintTouch => """Mantén pulsado""";

  /// ```dart
  /// "Una forma más rápida de añadir"
  /// ```
  String get addItemsTitle => """Una forma más rápida de añadir""";

  /// ```dart
  /// "Toca el campo de abajo para escribir un nuevo artículo, y luego etiquétalo con una categoría, cantidad, recurrencia o foto usando los chips de arriba."
  /// ```
  String get addItemsBody =>
      """Toca el campo de abajo para escribir un nuevo artículo, y luego etiquétalo con una categoría, cantidad, recurrencia o foto usando los chips de arriba.""";

  /// ```dart
  /// "Compras"
  /// ```
  String get mockComposeListName => """Compras""";

  /// ```dart
  /// "Oculta la tarjeta de progreso"
  /// ```
  String get progressHeroTitle => """Oculta la tarjeta de progreso""";

  /// ```dart
  /// "¿No necesitas el anillo de progreso arriba? Deslízalo para descartarlo."
  /// ```
  String get progressHeroBody =>
      """¿No necesitas el anillo de progreso arriba? Deslízalo para descartarlo.""";

  /// ```dart
  /// "Puedes volver a mostrarla en cualquier momento desde el menú de la lista → ${toggle}."
  /// ```
  String progressHeroBringBack(String toggle) =>
      """Puedes volver a mostrarla en cualquier momento desde el menú de la lista → ${toggle}.""";

  /// ```dart
  /// "Desliza para descartar"
  /// ```
  String get progressHeroHint => """Desliza para descartar""";

  /// ```dart
  /// "Oculta la tarjeta de progreso"
  /// ```
  String get progressHeroDismissTitle => """Oculta la tarjeta de progreso""";

  /// ```dart
  /// "¿No necesitas el anillo de progreso arriba? Pulsa la X en la tarjeta para ocultarla."
  /// ```
  String get progressHeroDismissBody =>
      """¿No necesitas el anillo de progreso arriba? Pulsa la X en la tarjeta para ocultarla.""";

  /// ```dart
  /// "Elige las listas de tu widget"
  /// ```
  String get widgetListsTitle => """Elige las listas de tu widget""";

  /// ```dart
  /// "Añade el widget de Pantry a tu pantalla de inicio para ver de un vistazo cuántos artículos quedan en cada lista, sin abrir la app."
  /// ```
  String get widgetListsBody =>
      """Añade el widget de Pantry a tu pantalla de inicio para ver de un vistazo cuántos artículos quedan en cada lista, sin abrir la app.""";

  /// ```dart
  /// "Al añadir un widget eliges sus listas al momento. Toca ${action} en un widget para cambiarlas después y añade tantos widgets como quieras, cada uno con sus propias listas."
  /// ```
  String widgetListsHow(String action) =>
      """Al añadir un widget eliges sus listas al momento. Toca ${action} en un widget para cambiarlas después y añade tantos widgets como quieras, cada uno con sus propias listas.""";

  /// ```dart
  /// "Elegir listas"
  /// ```
  String get widgetListsActionLabel => """Elegir listas""";

  /// ```dart
  /// "Pantry"
  /// ```
  String get widgetListsWidgetTitle => """Pantry""";

  /// ```dart
  /// "${_plural(count, one: '1 pendiente', many: '${count} pendientes')}"
  /// ```
  String widgetListsWidgetItemsLeft(int count) =>
      """${_plural(count, one: '1 pendiente', many: '${count} pendientes')}""";

  /// ```dart
  /// "Todo hecho"
  /// ```
  String get widgetListsWidgetEmpty => """Todo hecho""";

  /// ```dart
  /// "Mantén tus notas importantes arriba"
  /// ```
  String get pinnedNotesTitle => """Mantén tus notas importantes arriba""";

  /// ```dart
  /// "Fija una nota desde su menú —mantenla pulsada o haz clic derecho— para que se mantenga en lo alto de tu muro de notas, por encima de las más nuevas."
  /// ```
  String get pinnedNotesBody =>
      """Fija una nota desde su menú —mantenla pulsada o haz clic derecho— para que se mantenga en lo alto de tu muro de notas, por encima de las más nuevas.""";

  /// ```dart
  /// "Contraseña Wi-Fi"
  /// ```
  String get mockPinnedNoteTitle => """Contraseña Wi-Fi""";

  /// ```dart
  /// """
  /// Red: Casa
  /// Contraseña: pantry-rocks
  /// """
  /// ```
  String get mockPinnedNoteContent => """Red: Casa
Contraseña: pantry-rocks""";

  /// ```dart
  /// "Tomates"
  /// ```
  String get mockItemName => """Tomates""";

  /// ```dart
  /// "x2"
  /// ```
  String get mockItemQuantity => """x2""";

  /// ```dart
  /// "Verduras"
  /// ```
  String get mockItemCategory => """Verduras""";

  /// ```dart
  /// "Bombillas"
  /// ```
  String get mockHardwareItemName => """Bombillas""";

  /// ```dart
  /// "Leche"
  /// ```
  String get mockBulkItemThird => """Leche""";

  /// ```dart
  /// "Pan"
  /// ```
  String get mockBulkItemFourth => """Pan""";

  /// ```dart
  /// "Todo en una sola vista"
  /// ```
  String get allListsTitle => """Todo en una sola vista""";

  /// ```dart
  /// "Abre la vista Todas las listas desde el selector para ver los elementos de todas tus listas juntos. Cuando añades un elemento desde aquí, el formulario te pide a qué lista enviarlo — elígela en el chip de lista."
  /// ```
  String get allListsBody =>
      """Abre la vista Todas las listas desde el selector para ver los elementos de todas tus listas juntos. Cuando añades un elemento desde aquí, el formulario te pide a qué lista enviarlo — elígela en el chip de lista.""";

  /// ```dart
  /// "Añade varios artículos a la vez"
  /// ```
  String get bulkAddTitle => """Añade varios artículos a la vez""";

  /// ```dart
  /// "Activa el interruptor Múltiple y el campo se convierte en un cuadro de varias líneas — cada línea se convierte en un artículo. Práctico cuando pegas una lista o anotas toda la compra de golpe."
  /// ```
  String get bulkAddBody =>
      """Activa el interruptor Múltiple y el campo se convierte en un cuadro de varias líneas — cada línea se convierte en un artículo. Práctico cuando pegas una lista o anotas toda la compra de golpe.""";

  /// ```dart
  /// "Actúa sobre varios artículos a la vez"
  /// ```
  String get bulkSelectTitle => """Actúa sobre varios artículos a la vez""";

  /// ```dart
  /// "Elige Seleccionar en el menú de un artículo —o Seleccionar artículos en el menú de la lista— para empezar a seleccionar, y luego mueve, copia, asigna una categoría o elimina todo lo elegido de una vez."
  /// ```
  String get bulkSelectBody =>
      """Elige Seleccionar en el menú de un artículo —o Seleccionar artículos en el menú de la lista— para empezar a seleccionar, y luego mueve, copia, asigna una categoría o elimina todo lo elegido de una vez.""";

  /// ```dart
  /// "Escanea un código de barras para añadir artículos"
  /// ```
  String get barcodeScanTitle =>
      """Escanea un código de barras para añadir artículos""";

  /// ```dart
  /// "Toca el botón de escaneo en la barra de añadir y apunta la cámara al código de barras de un producto. Pantry busca el nombre, la categoría y la foto y los rellena por ti, o escribe el número a mano. El primer escaneo de un producto hace la búsqueda; después es instantáneo para toda tu casa."
  /// ```
  String get barcodeScanBody =>
      """Toca el botón de escaneo en la barra de añadir y apunta la cámara al código de barras de un producto. Pantry busca el nombre, la categoría y la foto y los rellena por ti, o escribe el número a mano. El primer escaneo de un producto hace la búsqueda; después es instantáneo para toda tu casa.""";

  /// ```dart
  /// "Coca-Cola Zero"
  /// ```
  String get barcodeScanMockName => """Coca-Cola Zero""";

  /// ```dart
  /// "Bebidas"
  /// ```
  String get barcodeScanMockCategory => """Bebidas""";

  /// ```dart
  /// "Añade precios a tus artículos"
  /// ```
  String get priceTitle => """Añade precios a tus artículos""";

  /// ```dart
  /// "Dale a cualquier artículo un precio, un importe único o un rango, en la moneda que prefieras. Aparece como una etiqueta en el artículo y puedes filtrar la lista por precio para ajustarte al presupuesto."
  /// ```
  String get priceBody =>
      """Dale a cualquier artículo un precio, un importe único o un rango, en la moneda que prefieras. Aparece como una etiqueta en el artículo y puedes filtrar la lista por precio para ajustarte al presupuesto.""";

  /// ```dart
  /// "Aceite de oliva"
  /// ```
  String get priceMockName => """Aceite de oliva""";

  /// ```dart
  /// "Compra tienda por tienda"
  /// ```
  String get shoppingIntroTitle => """Compra tienda por tienda""";

  /// ```dart
  /// "Inicia una compra con tus listas, recorre cada tienda en orden y marca los artículos sobre la marcha, con un total de precio en tiempo real."
  /// ```
  String get shoppingIntroBody =>
      """Inicia una compra con tus listas, recorre cada tienda en orden y marca los artículos sobre la marcha, con un total de precio en tiempo real.""";

  /// ```dart
  /// "Supermercado"
  /// ```
  String get shoppingMockStoreActive => """Supermercado""";

  /// ```dart
  /// "Farmacia"
  /// ```
  String get shoppingMockStoreNext => """Farmacia""";

  /// ```dart
  /// "Categorías por lista"
  /// ```
  String get categoryScopeTitle => """Categorías por lista""";

  /// ```dart
  /// "Mantén una categoría en una sola lista, o hazla global para que aparezca en todas las listas. Las categorías nuevas siguen siendo globales a menos que elijas una lista."
  /// ```
  String get categoryScopeBody =>
      """Mantén una categoría en una sola lista, o hazla global para que aparezca en todas las listas. Las categorías nuevas siguen siendo globales a menos que elijas una lista.""";

  /// ```dart
  /// "Aparece en todas las listas"
  /// ```
  String get categoryScopeGlobalCaption => """Aparece en todas las listas""";

  /// ```dart
  /// "Aparece solo en esta lista"
  /// ```
  String get categoryScopeScopedCaption => """Aparece solo en esta lista""";

  /// ```dart
  /// "Campos a tu medida"
  /// ```
  String get customFieldsTitle => """Campos a tu medida""";

  /// ```dart
  /// "Anota los detalles que te importan: una fecha de caducidad, un pasillo, una talla. Crea un campo una vez para toda la casa o para una sola lista, y aparecerá en cada artículo."
  /// ```
  String get customFieldsBody =>
      """Anota los detalles que te importan: una fecha de caducidad, un pasillo, una talla. Crea un campo una vez para toda la casa o para una sola lista, y aparecerá en cada artículo.""";

  /// ```dart
  /// "Caducidad"
  /// ```
  String get customFieldsMockExpiry => """Caducidad""";

  /// ```dart
  /// "12 sep"
  /// ```
  String get customFieldsMockExpiryValue => """12 sep""";

  /// ```dart
  /// "Pasillo"
  /// ```
  String get customFieldsMockAisle => """Pasillo""";

  /// ```dart
  /// "Lácteos"
  /// ```
  String get customFieldsMockAisleValue => """Lácteos""";

  /// ```dart
  /// "Elige el tipo que encaje con lo que quieres anotar."
  /// ```
  String get customFieldsTypesCaption =>
      """Elige el tipo que encaje con lo que quieres anotar.""";

  /// ```dart
  /// "* Requiere Pantry para Nextcloud v${version}+"
  /// ```
  String serverRequirementNote(String version) =>
      """* Requiere Pantry para Nextcloud v${version}+""";

  /// ```dart
  /// "Pantry en tu muñeca"
  /// ```
  String get watchTitle => """Pantry en tu muñeca""";

  /// ```dart
  /// "Hay una app para Wear OS. Tus listas, notas y el tablón de fotos en el reloj, funcionando sin cobertura alguna, y compras que puedes hacer con el teléfono en el bolsillo."
  /// ```
  String get watchBody =>
      """Hay una app para Wear OS. Tus listas, notas y el tablón de fotos en el reloj, funcionando sin cobertura alguna, y compras que puedes hacer con el teléfono en el bolsillo.""";

  /// ```dart
  /// "Abre Pantry en tu reloj y se conectará desde este teléfono. Los consejos para usarlo están en ${settings} → ${watch}."
  /// ```
  String watchHowTo(String settings, String watch) =>
      """Abre Pantry en tu reloj y se conectará desde este teléfono. Los consejos para usarlo están en ${settings} → ${watch}.""";

  /// ```dart
  /// "Comprad juntos"
  /// ```
  String get joinTripTitle => """Comprad juntos""";

  /// ```dart
  /// "Cuando alguien de tu casa está comprando, un aviso te ofrece su compra en lugar de empezar otra tuya. La recorréis juntos: lo que marque uno desaparece para el otro."
  /// ```
  String get joinTripBody =>
      """Cuando alguien de tu casa está comprando, un aviso te ofrece su compra en lugar de empezar otra tuya. La recorréis juntos: lo que marque uno desaparece para el otro.""";

  /// ```dart
  /// "Dana"
  /// ```
  String get joinTripMockHousemate => """Dana""";

  /// ```dart
  /// "¿Ya estabas comprando? Al unirte, tu compra se guarda primero en tu historial. Si sales de una compra a la que te uniste, sigue en marcha para quienes queden en ella."
  /// ```
  String get joinTripHow =>
      """¿Ya estabas comprando? Al unirte, tu compra se guarda primero en tu historial. Si sales de una compra a la que te uniste, sigue en marcha para quienes queden en ella.""";

  /// ```dart
  /// "Sabe qué hay en la despensa"
  /// ```
  String get inventoryTitle => """Sabe qué hay en la despensa""";

  /// ```dart
  /// "Los inventarios llevan la cuenta de cuánto tienes de cada cosa y de cuándo caduca. Ve bajando las cantidades a medida que las usas, y Pantry marca lo que escasea o está a punto de caducar."
  /// ```
  String get inventoryBody =>
      """Los inventarios llevan la cuenta de cuánto tienes de cada cosa y de cuándo caduca. Ve bajando las cantidades a medida que las usas, y Pantry marca lo que escasea o está a punto de caducar.""";

  /// ```dart
  /// "Asigna a un inventario una lista de reposición en sus ajustes, y todo lo que escasee o caduque se añadirá a ella. Márcalo en la tienda y el inventario vuelve a llenarse."
  /// ```
  String get inventoryHow =>
      """Asigna a un inventario una lista de reposición en sus ajustes, y todo lo que escasee o caduque se añadirá a ella. Márcalo en la tienda y el inventario vuelve a llenarse.""";

  /// ```dart
  /// "Huevos"
  /// ```
  String get inventoryMockEggs => """Huevos""";

  /// ```dart
  /// "Leche"
  /// ```
  String get inventoryMockMilk => """Leche""";

  /// ```dart
  /// "Harina"
  /// ```
  String get inventoryMockFlour => """Harina""";

  /// ```dart
  /// "Plantillas para lo que siempre compras"
  /// ```
  String get templateTitle => """Plantillas para lo que siempre compras""";

  /// ```dart
  /// "Guarda en una plantilla los artículos que añades una y otra vez. Asóciala a una lista, y al escribir en ella se sugerirán sus artículos, con todos sus detalles."
  /// ```
  String get templateBody =>
      """Guarda en una plantilla los artículos que añades una y otra vez. Asóciala a una lista, y al escribir en ella se sugerirán sus artículos, con todos sus detalles.""";

  /// ```dart
  /// "Para copiar una plantilla entera de una vez, abre su menú en el selector de listas y elige ${apply}."
  /// ```
  String templateHow(String apply) =>
      """Para copiar una plantilla entera de una vez, abre su menú en el selector de listas y elige ${apply}.""";

  /// ```dart
  /// "Compra semanal"
  /// ```
  String get templateMockName => """Compra semanal""";

  /// ```dart
  /// "Le"
  /// ```
  String get templateMockTyped => """Le""";

  /// ```dart
  /// "Leche"
  /// ```
  String get templateMockFirst => """Leche""";

  /// ```dart
  /// "Lechuga"
  /// ```
  String get templateMockSecond => """Lechuga""";

  /// ```dart
  /// "Escríbelo como lo dirías"
  /// ```
  String get smartInputTitle => """Escríbelo como lo dirías""";

  /// ```dart
  /// "Escribe "2 L de leche" y Pantry rellena la cantidad y sugiere una categoría según lo que tu hogar eligió antes para ese artículo. Lo que escribas o elijas tú siempre tiene prioridad."
  /// ```
  String get smartInputBody =>
      """Escribe "2 L de leche" y Pantry rellena la cantidad y sugiere una categoría según lo que tu hogar eligió antes para ese artículo. Lo que escribas o elijas tú siempre tiene prioridad.""";

  /// ```dart
  /// "Descarta una sugerencia que no quieras con su ✕. Para dejar de recibir sugerencias, desactiva ${toggle} en ${settings} → ${section} → ${page}."
  /// ```
  String smartInputHow(
    String settings,
    String section,
    String page,
    String toggle,
  ) =>
      """Descarta una sugerencia que no quieras con su ✕. Para dejar de recibir sugerencias, desactiva ${toggle} en ${settings} → ${section} → ${page}.""";

  /// ```dart
  /// "2 L de leche"
  /// ```
  String get smartInputMockTyped => """2 L de leche""";

  /// ```dart
  /// "leche"
  /// ```
  String get smartInputMockName => """leche""";

  /// ```dart
  /// "2 L"
  /// ```
  String get smartInputMockAmount => """2 L""";

  /// ```dart
  /// "Lácteos"
  /// ```
  String get smartInputMockCategory => """Lácteos""";

  /// ```dart
  /// "* Las sugerencias de categoría requieren Pantry para Nextcloud v${version}+"
  /// ```
  String smartInputMemoryNote(String version) =>
      """* Las sugerencias de categoría requieren Pantry para Nextcloud v${version}+""";
  DevOnboardingMessagesEs get dev => DevOnboardingMessagesEs(this);
}

class DevOnboardingMessagesEs extends DevOnboardingMessages {
  final OnboardingMessagesEs _parent;
  const DevOnboardingMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Mostrar introducción"
  /// ```
  String get showOnboarding => """Mostrar introducción""";

  /// ```dart
  /// "Ver novedades"
  /// ```
  String get pickLastSeenTitle => """Ver novedades""";

  /// ```dart
  /// "Elige una plataforma y la versión: verás las novedades y los recorridos que recibe allí quien actualiza a ella."
  /// ```
  String get pickLastSeenBody =>
      """Elige una plataforma y la versión: verás las novedades y los recorridos que recibe allí quien actualiza a ella.""";

  /// ```dart
  /// "Nunca vista (usuario nuevo)"
  /// ```
  String get neverSeen => """Nunca vista (usuario nuevo)""";

  /// ```dart
  /// "Android"
  /// ```
  String get platformAndroid => """Android""";

  /// ```dart
  /// "iPhone"
  /// ```
  String get platformIphone => """iPhone""";

  /// ```dart
  /// "Escritorio"
  /// ```
  String get platformDesktop => """Escritorio""";

  /// ```dart
  /// "El recorrido completo"
  /// ```
  String get previewNewUser => """El recorrido completo""";

  /// ```dart
  /// "Sin novedades"
  /// ```
  String get previewNoPages => """Sin novedades""";

  /// ```dart
  /// "${_plural(count, one: '1 página de novedades', many: '$count páginas de novedades')}"
  /// ```
  String previewPages(int count) =>
      """${_plural(count, one: '1 página de novedades', many: '$count páginas de novedades')}""";

  /// ```dart
  /// "${_plural(count, one: '1 recorrido', many: '$count recorridos')}"
  /// ```
  String previewTours(int count) =>
      """${_plural(count, one: '1 recorrido', many: '$count recorridos')}""";

  /// ```dart
  /// "Forzar todas las funciones"
  /// ```
  String get forceAllFeatures => """Forzar todas las funciones""";

  /// ```dart
  /// "Enviar notificación de prueba"
  /// ```
  String get sendTestNotification => """Enviar notificación de prueba""";

  /// ```dart
  /// "Simular pantalla táctil"
  /// ```
  String get pretendTouch => """Simular pantalla táctil""";
}

class NotificationsIntroMessagesEs extends NotificationsIntroMessages {
  final MessagesEs _parent;
  const NotificationsIntroMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Mantente al día"
  /// ```
  String get title => """Mantente al día""";

  /// ```dart
  /// "Pantry puede notificarte cuando los miembros del hogar agreguen artículos a las listas, suban fotos o dejen notas. Las notificaciones se obtienen de tu propio servidor Nextcloud — nada pasa por Google ni terceros."
  /// ```
  String get body =>
      """Pantry puede notificarte cuando los miembros del hogar agreguen artículos a las listas, suban fotos o dejen notas. Las notificaciones se obtienen de tu propio servidor Nextcloud — nada pasa por Google ni terceros.""";

  /// ```dart
  /// "Alertas de actividad del hogar"
  /// ```
  String get bullet1 => """Alertas de actividad del hogar""";

  /// ```dart
  /// "Obtenidas directamente de tu servidor"
  /// ```
  String get bullet2 => """Obtenidas directamente de tu servidor""";

  /// ```dart
  /// "Funciona incluso con la app cerrada"
  /// ```
  String get bullet3 => """Funciona incluso con la app cerrada""";

  /// ```dart
  /// "Activar notificaciones"
  /// ```
  String get enableButton => """Activar notificaciones""";

  /// ```dart
  /// "Ahora no"
  /// ```
  String get skipButton => """Ahora no""";

  /// ```dart
  /// "Permiso denegado"
  /// ```
  String get permissionDeniedTitle => """Permiso denegado""";

  /// ```dart
  /// "Puedes activar las notificaciones más tarde en los ajustes de la app. Si tu dispositivo las bloquea, primero deberás permitirlas en los ajustes del sistema."
  /// ```
  String get permissionDeniedBody =>
      """Puedes activar las notificaciones más tarde en los ajustes de la app. Si tu dispositivo las bloquea, primero deberás permitirlas en los ajustes del sistema.""";

  /// ```dart
  /// "OK"
  /// ```
  String get ok => """OK""";
}

class AboutMessagesEs extends AboutMessages {
  final MessagesEs _parent;
  const AboutMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Acerca de"
  /// ```
  String get title => """Acerca de""";

  /// ```dart
  /// "Desarrollador"
  /// ```
  String get developer => """Desarrollador""";

  /// ```dart
  /// "Documentación"
  /// ```
  String get documentation => """Documentación""";

  /// ```dart
  /// "Ver el recorrido"
  /// ```
  String get tour => """Ver el recorrido""";

  /// ```dart
  /// "Esto te lleva de vuelta a tus listas y empieza allí el recorrido. Los demás consejos, como los de inventarios y compras, vuelven a aparecer cuando llegues a ellos."
  /// ```
  String get tourConfirmBody =>
      """Esto te lleva de vuelta a tus listas y empieza allí el recorrido. Los demás consejos, como los de inventarios y compras, vuelven a aparecer cuando llegues a ellos.""";

  /// ```dart
  /// "Empezar el recorrido"
  /// ```
  String get tourConfirmStart => """Empezar el recorrido""";

  /// ```dart
  /// "Novedades"
  /// ```
  String get whatsNew => """Novedades""";

  /// ```dart
  /// "Código fuente"
  /// ```
  String get repository => """Código fuente""";

  /// ```dart
  /// "App de Nextcloud"
  /// ```
  String get nextcloudApp => """App de Nextcloud""";

  /// ```dart
  /// "Política de privacidad"
  /// ```
  String get privacyPolicy => """Política de privacidad""";

  /// ```dart
  /// "Comentarios y problemas"
  /// ```
  String get feedback => """Comentarios y problemas""";

  /// ```dart
  /// "Servidor Nextcloud"
  /// ```
  String get serverVersion => """Servidor Nextcloud""";

  /// ```dart
  /// "Pantry en el servidor"
  /// ```
  String get pantryServerVersion => """Pantry en el servidor""";

  /// ```dart
  /// "Desconocido"
  /// ```
  String get versionUnknown => """Desconocido""";

  /// ```dart
  /// "Invítame a un café"
  /// ```
  String get buyMeACoffee => """Invítame a un café""";
}

class SettingsMessagesEs extends SettingsMessages {
  final MessagesEs _parent;
  const SettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Ajustes de la app"
  /// ```
  String get title => """Ajustes de la app""";

  /// ```dart
  /// "Buscar en los ajustes"
  /// ```
  String get searchHint => """Buscar en los ajustes""";

  /// ```dart
  /// "Ningún ajuste coincide con tu búsqueda."
  /// ```
  String get searchEmpty => """Ningún ajuste coincide con tu búsqueda.""";

  /// ```dart
  /// "General"
  /// ```
  String get generalSection => """General""";

  /// ```dart
  /// "Idioma, tema y colores"
  /// ```
  String get generalSectionBody => """Idioma, tema y colores""";

  /// ```dart
  /// "Interfaz"
  /// ```
  String get interfaceSection => """Interfaz""";

  /// ```dart
  /// "Navegación, listas, notas y fotos"
  /// ```
  String get interfaceSectionBody => """Navegación, listas, notas y fotos""";

  /// ```dart
  /// "Hogar"
  /// ```
  String get houseSection => """Hogar""";

  /// ```dart
  /// "Nombre, horarios, papelera, categorías, tiendas y más"
  /// ```
  String get houseSectionBody =>
      """Nombre, horarios, papelera, categorías, tiendas y más""";

  /// ```dart
  /// "Compartido por todos en ${house}."
  /// ```
  String houseBody(String house) => """Compartido por todos en ${house}.""";

  /// ```dart
  /// "Categorías"
  /// ```
  String get houseCategories => """Categorías""";

  /// ```dart
  /// "Agrupa elementos y fija el orden en que compras"
  /// ```
  String get houseCategoriesBody =>
      """Agrupa elementos y fija el orden en que compras""";

  /// ```dart
  /// "Etiquetas"
  /// ```
  String get houseLabels => """Etiquetas""";

  /// ```dart
  /// "Marca elementos en todas tus listas"
  /// ```
  String get houseLabelsBody => """Marca elementos en todas tus listas""";

  /// ```dart
  /// "Campos personalizados"
  /// ```
  String get houseCustomFields => """Campos personalizados""";

  /// ```dart
  /// "Detalles extra que guardar en los elementos"
  /// ```
  String get houseCustomFieldsBody =>
      """Detalles extra que guardar en los elementos""";

  /// ```dart
  /// "Tiendas"
  /// ```
  String get houseStores => """Tiendas""";

  /// ```dart
  /// "Dónde compras y qué compras allí"
  /// ```
  String get houseStoresBody => """Dónde compras y qué compras allí""";

  /// ```dart
  /// "Recordatorios de compra"
  /// ```
  String get houseReminders => """Recordatorios de compra""";

  /// ```dart
  /// "Qué recordar al empezar una compra"
  /// ```
  String get houseRemindersBody => """Qué recordar al empezar una compra""";

  /// ```dart
  /// "General"
  /// ```
  String get houseGeneral => """General""";

  /// ```dart
  /// "Solo los administradores de la casa pueden cambiar esto."
  /// ```
  String get houseAdminOnly =>
      """Solo los administradores de la casa pueden cambiar esto.""";

  /// ```dart
  /// "Descripción"
  /// ```
  String get houseDescriptionTitle => """Descripción""";

  /// ```dart
  /// "Sin descripción"
  /// ```
  String get houseNoDescription => """Sin descripción""";

  /// ```dart
  /// "Horarios"
  /// ```
  String get houseTimes => """Horarios""";

  /// ```dart
  /// "Zona horaria"
  /// ```
  String get houseTimezone => """Zona horaria""";

  /// ```dart
  /// "Las horas de reapertura y de recordatorio, y el inicio de cada día, siguen esta zona horaria."
  /// ```
  String get houseTimezoneBody =>
      """Las horas de reapertura y de recordatorio, y el inicio de cada día, siguen esta zona horaria.""";

  /// ```dart
  /// "Buscar zonas horarias"
  /// ```
  String get houseTimezoneSearch => """Buscar zonas horarias""";

  /// ```dart
  /// "Los artículos recurrentes reabren"
  /// ```
  String get houseRecurrenceTime => """Los artículos recurrentes reabren""";

  /// ```dart
  /// "Los artículos recurrentes vuelven a tocar hacia esta hora, en la zona horaria de la casa."
  /// ```
  String get houseRecurrenceTimeBody =>
      """Los artículos recurrentes vuelven a tocar hacia esta hora, en la zona horaria de la casa.""";

  /// ```dart
  /// "Los artículos recurrentes vuelven a tocar hacia esta hora, en la zona horaria del servidor."
  /// ```
  String get houseRecurrenceTimeBodyServer =>
      """Los artículos recurrentes vuelven a tocar hacia esta hora, en la zona horaria del servidor.""";

  /// ```dart
  /// "Recordatorios de fecha"
  /// ```
  String get houseFieldReminderTime => """Recordatorios de fecha""";

  /// ```dart
  /// "Los recordatorios de los campos de fecha se envían hacia esta hora, en la zona horaria de la casa."
  /// ```
  String get houseFieldReminderTimeBody =>
      """Los recordatorios de los campos de fecha se envían hacia esta hora, en la zona horaria de la casa.""";

  /// ```dart
  /// "Los recordatorios de los campos de fecha se envían hacia esta hora, en la zona horaria del servidor."
  /// ```
  String get houseFieldReminderTimeBodyServer =>
      """Los recordatorios de los campos de fecha se envían hacia esta hora, en la zona horaria del servidor.""";

  /// ```dart
  /// "Papelera"
  /// ```
  String get houseTrash => """Papelera""";

  /// ```dart
  /// "Conservar en la papelera"
  /// ```
  String get houseTrashRetention => """Conservar en la papelera""";

  /// ```dart
  /// "Cuánto tiempo se quedan en la papelera las listas, artículos, notas y fotos eliminados antes de borrarse para siempre."
  /// ```
  String get houseTrashRetentionBody =>
      """Cuánto tiempo se quedan en la papelera las listas, artículos, notas y fotos eliminados antes de borrarse para siempre.""";

  /// ```dart
  /// "${_plural(count, one: '1 día', many: '$count días')}"
  /// ```
  String houseTrashRetentionDays(int count) =>
      """${_plural(count, one: '1 día', many: '$count días')}""";

  /// ```dart
  /// "Hasta quitarlos"
  /// ```
  String get houseTrashRetentionForever => """Hasta quitarlos""";

  /// ```dart
  /// "Días"
  /// ```
  String get houseTrashRetentionLabel => """Días""";

  /// ```dart
  /// "Con 0 se quedan hasta que los quites."
  /// ```
  String get houseTrashRetentionHint =>
      """Con 0 se quedan hasta que los quites.""";

  /// ```dart
  /// "Escribe un número entero de 0 a 3650."
  /// ```
  String get houseTrashRetentionInvalid =>
      """Escribe un número entero de 0 a 3650.""";

  /// ```dart
  /// "No se pudieron guardar los ajustes de la casa."
  /// ```
  String get houseSaveFailed =>
      """No se pudieron guardar los ajustes de la casa.""";

  /// ```dart
  /// "Navegación"
  /// ```
  String get interfaceNavigationSection => """Navegación""";

  /// ```dart
  /// "Listas"
  /// ```
  String get interfaceListsSection => """Listas""";

  /// ```dart
  /// "Acciones de elementos"
  /// ```
  String get interfaceItemActionsSection => """Acciones de elementos""";

  /// ```dart
  /// "Añadir elementos"
  /// ```
  String get interfaceAddingSection => """Añadir elementos""";

  /// ```dart
  /// "Notas"
  /// ```
  String get interfaceNotesSection => """Notas""";

  /// ```dart
  /// "Fotos"
  /// ```
  String get interfacePhotosSection => """Fotos""";

  /// ```dart
  /// "Navegación y menús"
  /// ```
  String get interfaceNavigationPage => """Navegación y menús""";

  /// ```dart
  /// "Orden de las pestañas, botones inferiores y estilo del menú"
  /// ```
  String get interfaceNavigationPageBody =>
      """Orden de las pestañas, botones inferiores y estilo del menú""";

  /// ```dart
  /// "Filas de elementos, tocar, deslizar y añadir elementos"
  /// ```
  String get interfaceListsPageBody =>
      """Filas de elementos, tocar, deslizar y añadir elementos""";

  /// ```dart
  /// "Orden, tocar y mantener pulsado"
  /// ```
  String get interfaceNotesPageBody => """Orden, tocar y mantener pulsado""";

  /// ```dart
  /// "Tocar y mantener pulsado"
  /// ```
  String get interfacePhotosPageBody => """Tocar y mantener pulsado""";

  /// ```dart
  /// "Dispositivo"
  /// ```
  String get interfaceDevicePage => """Dispositivo""";

  /// ```dart
  /// "Mantener la pantalla encendida"
  /// ```
  String get interfaceDevicePageBody => """Mantener la pantalla encendida""";

  /// ```dart
  /// "Visualización"
  /// ```
  String get interfaceDisplaySection => """Visualización""";

  /// ```dart
  /// "Tocar una nota"
  /// ```
  String get noteTapAction => """Tocar una nota""";

  /// ```dart
  /// "Qué ocurre al tocar una nota."
  /// ```
  String get noteTapActionBody => """Qué ocurre al tocar una nota.""";

  /// ```dart
  /// "Mantener pulsada una nota"
  /// ```
  String get noteLongPressAction => """Mantener pulsada una nota""";

  /// ```dart
  /// "Qué ocurre al mantener pulsada una nota sin arrastrarla."
  /// ```
  String get noteLongPressActionBody =>
      """Qué ocurre al mantener pulsada una nota sin arrastrarla.""";

  /// ```dart
  /// "Tocar una foto"
  /// ```
  String get photoTapAction => """Tocar una foto""";

  /// ```dart
  /// "Qué ocurre al tocar una foto."
  /// ```
  String get photoTapActionBody => """Qué ocurre al tocar una foto.""";

  /// ```dart
  /// "Mantener pulsada una foto"
  /// ```
  String get photoLongPressAction => """Mantener pulsada una foto""";

  /// ```dart
  /// "Qué ocurre al mantener pulsada una foto sin arrastrarla."
  /// ```
  String get photoLongPressActionBody =>
      """Qué ocurre al mantener pulsada una foto sin arrastrarla.""";
  GestureActionNamesSettingsMessagesEs get gestureActionNames =>
      GestureActionNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Botón principal"
  /// ```
  String get mainButton => """Botón principal""";

  /// ```dart
  /// "El botón grande de la parte inferior de la pantalla."
  /// ```
  String get mainButtonBody =>
      """El botón grande de la parte inferior de la pantalla.""";

  /// ```dart
  /// "Botón lateral"
  /// ```
  String get sideButton => """Botón lateral""";

  /// ```dart
  /// "El botón pequeño de encima, al alcance del pulgar."
  /// ```
  String get sideButtonBody =>
      """El botón pequeño de encima, al alcance del pulgar.""";
  NavButtonNamesSettingsMessagesEs get navButtonNames =>
      NavButtonNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Escaneo de códigos de barras"
  /// ```
  String get interfaceBarcodeSection => """Escaneo de códigos de barras""";

  /// ```dart
  /// "Filtros"
  /// ```
  String get interfaceFiltersSection => """Filtros""";

  /// ```dart
  /// "Recordar filtros"
  /// ```
  String get listFilters => """Recordar filtros""";

  /// ```dart
  /// "Si las listas y los inventarios guardan sus propios filtros."
  /// ```
  String get listFiltersBody =>
      """Si las listas y los inventarios guardan sus propios filtros.""";

  /// ```dart
  /// "Separados para listas e inventarios"
  /// ```
  String get listFiltersSeparate => """Separados para listas e inventarios""";

  /// ```dart
  /// "Cada tipo de lista guarda los filtros que elijas en ella."
  /// ```
  String get listFiltersSeparateHint =>
      """Cada tipo de lista guarda los filtros que elijas en ella.""";

  /// ```dart
  /// "Compartidos por todas las listas"
  /// ```
  String get listFiltersShared => """Compartidos por todas las listas""";

  /// ```dart
  /// "Un filtro que elijas se aplica a todas las listas."
  /// ```
  String get listFiltersSharedHint =>
      """Un filtro que elijas se aplica a todas las listas.""";

  /// ```dart
  /// "Acción al tocar un elemento"
  /// ```
  String get defaultItemTapAction => """Acción al tocar un elemento""";

  /// ```dart
  /// "Qué ocurre al tocar la fila de un elemento."
  /// ```
  String get defaultItemTapActionBody =>
      """Qué ocurre al tocar la fila de un elemento.""";
  ItemTapActionNamesSettingsMessagesEs get itemTapActionNames =>
      ItemTapActionNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Acción al mantener pulsado un elemento"
  /// ```
  String get defaultItemLongPressAction =>
      """Acción al mantener pulsado un elemento""";

  /// ```dart
  /// "Qué ocurre al mantener pulsada la fila de un elemento."
  /// ```
  String get defaultItemLongPressActionBody =>
      """Qué ocurre al mantener pulsada la fila de un elemento.""";
  ItemLongPressActionHintsSettingsMessagesEs get itemLongPressActionHints =>
      ItemLongPressActionHintsSettingsMessagesEs(this);
  ItemLongPressActionNamesSettingsMessagesEs get itemLongPressActionNames =>
      ItemLongPressActionNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Posición de la casilla"
  /// ```
  String get checkboxPosition => """Posición de la casilla""";

  /// ```dart
  /// "En qué lado de la fila aparece la casilla."
  /// ```
  String get checkboxPositionBody =>
      """En qué lado de la fila aparece la casilla.""";
  CheckboxPositionNamesSettingsMessagesEs get checkboxPositionNames =>
      CheckboxPositionNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Posición de la barra para añadir"
  /// ```
  String get composeBarPosition => """Posición de la barra para añadir""";

  /// ```dart
  /// "En qué borde de la lista se sitúa la barra para añadir artículos."
  /// ```
  String get composeBarPositionBody =>
      """En qué borde de la lista se sitúa la barra para añadir artículos.""";
  ComposeBarPositionNamesSettingsMessagesEs get composeBarPositionNames =>
      ComposeBarPositionNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Vista de elementos"
  /// ```
  String get itemView => """Vista de elementos""";

  /// ```dart
  /// "Muestra los elementos como filas o como una cuadrícula de tarjetas."
  /// ```
  String get itemViewBody =>
      """Muestra los elementos como filas o como una cuadrícula de tarjetas.""";
  ItemViewNamesSettingsMessagesEs get itemViewNames =>
      ItemViewNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Densidad de la lista"
  /// ```
  String get density => """Densidad de la lista""";

  /// ```dart
  /// "Cuánto espacio ocupa cada artículo en tus listas."
  /// ```
  String get densityBody =>
      """Cuánto espacio ocupa cada artículo en tus listas.""";
  DensityHintsSettingsMessagesEs get densityHints =>
      DensityHintsSettingsMessagesEs(this);
  DensityNamesSettingsMessagesEs get densityNames =>
      DensityNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Acciones al deslizar"
  /// ```
  String get swipeActions => """Acciones al deslizar""";

  /// ```dart
  /// "Desliza los elementos hacia cualquier lado para ver acciones rápidas. Si está desactivado, las acciones pasan a un botón de menú en cada elemento."
  /// ```
  String get swipeActionsBody =>
      """Desliza los elementos hacia cualquier lado para ver acciones rápidas. Si está desactivado, las acciones pasan a un botón de menú en cada elemento.""";

  /// ```dart
  /// "Deslizar a la derecha en una lista"
  /// ```
  String get swipeChecklistRight => """Deslizar a la derecha en una lista""";

  /// ```dart
  /// "Deslizar a la izquierda en una lista"
  /// ```
  String get swipeChecklistLeft => """Deslizar a la izquierda en una lista""";

  /// ```dart
  /// "Deslizar a la derecha en un inventario"
  /// ```
  String get swipeInventoryRight =>
      """Deslizar a la derecha en un inventario""";

  /// ```dart
  /// "Deslizar a la izquierda en un inventario"
  /// ```
  String get swipeInventoryLeft =>
      """Deslizar a la izquierda en un inventario""";

  /// ```dart
  /// "Deslizar a la derecha al comprar"
  /// ```
  String get swipeShoppingRight => """Deslizar a la derecha al comprar""";

  /// ```dart
  /// "Un deslizamiento completo lo ejecuta al instante."
  /// ```
  String get swipeSideBody =>
      """Un deslizamiento completo lo ejecuta al instante.""";
  SwipeActionNamesSettingsMessagesEs get swipeActionNames =>
      SwipeActionNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Acciones de elementos"
  /// ```
  String get itemActions => """Acciones de elementos""";

  /// ```dart
  /// "Muestra acciones rápidas al pasar el puntero sobre un elemento. Si se desactiva, las acciones pasan a un botón de menú en cada elemento."
  /// ```
  String get itemActionsBody =>
      """Muestra acciones rápidas al pasar el puntero sobre un elemento. Si se desactiva, las acciones pasan a un botón de menú en cada elemento.""";

  /// ```dart
  /// "Estilo del menú de lista"
  /// ```
  String get listMenuStyle => """Estilo del menú de lista""";

  /// ```dart
  /// "Cómo muestra el menú de lista sus acciones: tarjetas agrupadas por categoría o una lista con todas las acciones."
  /// ```
  String get listMenuStyleBody =>
      """Cómo muestra el menú de lista sus acciones: tarjetas agrupadas por categoría o una lista con todas las acciones.""";
  ListMenuStyleHintsSettingsMessagesEs get listMenuStyleHints =>
      ListMenuStyleHintsSettingsMessagesEs(this);
  ListMenuStyleNamesSettingsMessagesEs get listMenuStyleNames =>
      ListMenuStyleNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Truncar nombres de artículos largos"
  /// ```
  String get truncateItemNames => """Truncar nombres de artículos largos""";

  /// ```dart
  /// "Mantén cada nombre de artículo en una sola línea, terminando con puntos suspensivos. Si se desactiva, los nombres largos se ajustan en varias líneas."
  /// ```
  String get truncateItemNamesBody =>
      """Mantén cada nombre de artículo en una sola línea, terminando con puntos suspensivos. Si se desactiva, los nombres largos se ajustan en varias líneas.""";

  /// ```dart
  /// "Mover los elementos marcados al final"
  /// ```
  String get notesCheckedToBottom =>
      """Mover los elementos marcados al final""";

  /// ```dart
  /// "Al marcar un elemento de la lista de una nota, se mueve debajo de los no marcados. Al desmarcarlo, vuelve a subir."
  /// ```
  String get notesCheckedToBottomBody =>
      """Al marcar un elemento de la lista de una nota, se mueve debajo de los no marcados. Al desmarcarlo, vuelve a subir.""";

  /// ```dart
  /// "Mantener la pantalla encendida al comprar"
  /// ```
  String get keepScreenOnWhileShopping =>
      """Mantener la pantalla encendida al comprar""";

  /// ```dart
  /// "La pantalla no se apaga sola durante una compra. El botón de encendido la sigue apagando."
  /// ```
  String get keepScreenOnWhileShoppingBody =>
      """La pantalla no se apaga sola durante una compra. El botón de encendido la sigue apagando.""";

  /// ```dart
  /// "Descripción en los artículos"
  /// ```
  String get itemDescription => """Descripción en los artículos""";

  /// ```dart
  /// "Dónde se muestra la descripción de un artículo en su fila. Una descripción demasiado larga termina con puntos suspensivos en ambos casos."
  /// ```
  String get itemDescriptionBody =>
      """Dónde se muestra la descripción de un artículo en su fila. Una descripción demasiado larga termina con puntos suspensivos en ambos casos.""";
  ItemDescriptionHintsSettingsMessagesEs get itemDescriptionHints =>
      ItemDescriptionHintsSettingsMessagesEs(this);
  ItemDescriptionNamesSettingsMessagesEs get itemDescriptionNames =>
      ItemDescriptionNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Reutilizar artículos existentes al añadir"
  /// ```
  String get reuseExistingItems =>
      """Reutilizar artículos existentes al añadir""";

  /// ```dart
  /// "Cuando intentes añadir un artículo que ya existe en la lista, reutiliza ese artículo."
  /// ```
  String get reuseExistingItemsBody =>
      """Cuando intentes añadir un artículo que ya existe en la lista, reutiliza ese artículo.""";
  ReuseExistingItemsHintsSettingsMessagesEs get reuseExistingItemsHints =>
      ReuseExistingItemsHintsSettingsMessagesEs(this);
  ReuseExistingItemsNamesSettingsMessagesEs get reuseExistingItemsNames =>
      ReuseExistingItemsNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Sugerir artículos archivados"
  /// ```
  String get suggestArchivedItems => """Sugerir artículos archivados""";

  /// ```dart
  /// "Al añadir un artículo, buscar también sugerencias de reutilización entre los artículos archivados. Reutilizar un artículo archivado lo desarchiva."
  /// ```
  String get suggestArchivedItemsBody =>
      """Al añadir un artículo, buscar también sugerencias de reutilización entre los artículos archivados. Reutilizar un artículo archivado lo desarchiva.""";

  /// ```dart
  /// "Entrada inteligente"
  /// ```
  String get smartItemInput => """Entrada inteligente""";

  /// ```dart
  /// "Reconocer cantidades como «2 L leche» al escribir y sugerir la categoría y la cantidad usadas antes."
  /// ```
  String get smartItemInputBody =>
      """Reconocer cantidades como «2 L leche» al escribir y sugerir la categoría y la cantidad usadas antes.""";

  /// ```dart
  /// "Rellenar el nombre"
  /// ```
  String get barcodeFillName => """Rellenar el nombre""";

  /// ```dart
  /// "Usar el nombre del producto de un código de barras escaneado como nombre del artículo."
  /// ```
  String get barcodeFillNameBody =>
      """Usar el nombre del producto de un código de barras escaneado como nombre del artículo.""";

  /// ```dart
  /// "Rellenar la categoría"
  /// ```
  String get barcodeFillCategory => """Rellenar la categoría""";

  /// ```dart
  /// "Elegir la categoría que mejor coincida con un producto escaneado."
  /// ```
  String get barcodeFillCategoryBody =>
      """Elegir la categoría que mejor coincida con un producto escaneado.""";

  /// ```dart
  /// "Rellenar la imagen"
  /// ```
  String get barcodeFillImage => """Rellenar la imagen""";

  /// ```dart
  /// "Adjuntar al artículo la foto del producto de un código de barras escaneado."
  /// ```
  String get barcodeFillImageBody =>
      """Adjuntar al artículo la foto del producto de un código de barras escaneado.""";

  /// ```dart
  /// "Orden de navegación"
  /// ```
  String get navOrderTitle => """Orden de navegación""";

  /// ```dart
  /// "Reordena las pestañas de navegación. El primer elemento se abre al iniciar la app."
  /// ```
  String get navOrderSubtitle =>
      """Reordena las pestañas de navegación. El primer elemento se abre al iniciar la app.""";

  /// ```dart
  /// "Arrastra para reordenar las pestañas. La primera sección visible se abre al iniciar la app. Desactiva las secciones que no uses para ocultar su pestaña; al menos una debe permanecer activada."
  /// ```
  String get navOrderBody =>
      """Arrastra para reordenar las pestañas. La primera sección visible se abre al iniciar la app. Desactiva las secciones que no uses para ocultar su pestaña; al menos una debe permanecer activada.""";

  /// ```dart
  /// "Se abre al iniciar"
  /// ```
  String get navOrderDefaultHint => """Se abre al iniciar""";

  /// ```dart
  /// "Restablecer"
  /// ```
  String get navOrderReset => """Restablecer""";

  /// ```dart
  /// "Detalles del artículo"
  /// ```
  String get visibleChipsTitle => """Detalles del artículo""";

  /// ```dart
  /// "Elige qué detalles se muestran en cada artículo."
  /// ```
  String get visibleChipsSubtitle =>
      """Elige qué detalles se muestran en cada artículo.""";

  /// ```dart
  /// "Desactiva cualquier detalle que no quieras mostrar como etiqueta en las filas de artículos."
  /// ```
  String get visibleChipsBody =>
      """Desactiva cualquier detalle que no quieras mostrar como etiqueta en las filas de artículos.""";

  /// ```dart
  /// "Restablecer"
  /// ```
  String get visibleChipsReset => """Restablecer""";
  ChipNamesSettingsMessagesEs get chipNames =>
      ChipNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Idioma"
  /// ```
  String get language => """Idioma""";

  /// ```dart
  /// "Predeterminado del sistema"
  /// ```
  String get systemLanguage => """Predeterminado del sistema""";

  /// ```dart
  /// "Tema"
  /// ```
  String get theme => """Tema""";
  ThemeNamesSettingsMessagesEs get themeNames =>
      ThemeNamesSettingsMessagesEs(this);

  /// ```dart
  /// "Usar el color del tema de Nextcloud"
  /// ```
  String get useServerThemeColor => """Usar el color del tema de Nextcloud""";

  /// ```dart
  /// "Colorea la aplicación con el color del tema de tu usuario de Nextcloud. Desactívalo para usar los colores propios de la aplicación."
  /// ```
  String get useServerThemeColorBody =>
      """Colorea la aplicación con el color del tema de tu usuario de Nextcloud. Desactívalo para usar los colores propios de la aplicación.""";

  /// ```dart
  /// "Sincronizar la casa abierta"
  /// ```
  String get syncLastHouse => """Sincronizar la casa abierta""";

  /// ```dart
  /// "Abre la casa que usaste por última vez en cualquier dispositivo, y deja que la aplicación web y tus otros dispositivos sigan a este. Desactívalo para mantener aquí una casa propia."
  /// ```
  String get syncLastHouseBody =>
      """Abre la casa que usaste por última vez en cualquier dispositivo, y deja que la aplicación web y tus otros dispositivos sigan a este. Desactívalo para mantener aquí una casa propia.""";

  /// ```dart
  /// "Notificaciones"
  /// ```
  String get notificationsSection => """Notificaciones""";

  /// ```dart
  /// "Avisos y con qué frecuencia se busca actividad"
  /// ```
  String get notificationsSectionBody =>
      """Avisos y con qué frecuencia se busca actividad""";

  /// ```dart
  /// "Activar notificaciones"
  /// ```
  String get enableNotifications => """Activar notificaciones""";

  /// ```dart
  /// "Mostrar alertas cuando los miembros del hogar agreguen o actualicen contenido."
  /// ```
  String get enableNotificationsBody =>
      """Mostrar alertas cuando los miembros del hogar agreguen o actualicen contenido.""";

  /// ```dart
  /// "Buscar nueva actividad"
  /// ```
  String get pollInterval => """Buscar nueva actividad""";

  /// ```dart
  /// "Cada 15 minutos"
  /// ```
  String get pollInterval15m => """Cada 15 minutos""";

  /// ```dart
  /// "Cada 30 minutos"
  /// ```
  String get pollInterval30m => """Cada 30 minutos""";

  /// ```dart
  /// "Cada hora"
  /// ```
  String get pollInterval1h => """Cada hora""";

  /// ```dart
  /// "Cada 2 horas"
  /// ```
  String get pollInterval2h => """Cada 2 horas""";

  /// ```dart
  /// "Cada 6 horas"
  /// ```
  String get pollInterval6h => """Cada 6 horas""";

  /// ```dart
  /// "El permiso de notificaciones fue denegado. Actívalo en los ajustes del sistema."
  /// ```
  String get permissionDenied =>
      """El permiso de notificaciones fue denegado. Actívalo en los ajustes del sistema.""";

  /// ```dart
  /// "Entrega"
  /// ```
  String get delivery => """Entrega""";

  /// ```dart
  /// "Comprobaciones periódicas"
  /// ```
  String get deliveryPolling => """Comprobaciones periódicas""";

  /// ```dart
  /// "UnifiedPush"
  /// ```
  String get deliveryUnifiedPush => """UnifiedPush""";

  /// ```dart
  /// "Pantry comprueba periódicamente si hay actividad nueva en tu servidor."
  /// ```
  String get deliveryPollingBody =>
      """Pantry comprueba periódicamente si hay actividad nueva en tu servidor.""";

  /// ```dart
  /// "Conectando a través de ${distributor}…"
  /// ```
  String deliveryConnecting(String distributor) =>
      """Conectando a través de ${distributor}…""";

  /// ```dart
  /// "Las notificaciones llegan al instante a través de ${distributor}."
  /// ```
  String deliveryActive(String distributor) =>
      """Las notificaciones llegan al instante a través de ${distributor}.""";

  /// ```dart
  /// "No hay ningún distribuidor de UnifiedPush disponible. Pantry comprobará periódicamente hasta que configures uno."
  /// ```
  String get deliveryNoDistributor =>
      """No hay ningún distribuidor de UnifiedPush disponible. Pantry comprobará periódicamente hasta que configures uno.""";

  /// ```dart
  /// "Tu servidor no admite web push. Pantry comprobará periódicamente en su lugar."
  /// ```
  String get deliveryServerUnsupported =>
      """Tu servidor no admite web push. Pantry comprobará periódicamente en su lugar.""";

  /// ```dart
  /// "No se pudo suscribir a las notificaciones push. Pantry comprobará periódicamente en su lugar."
  /// ```
  String get deliveryFailed =>
      """No se pudo suscribir a las notificaciones push. Pantry comprobará periódicamente en su lugar.""";

  /// ```dart
  /// "Instala un distribuidor"
  /// ```
  String get noDistributorTitle => """Instala un distribuidor""";

  /// ```dart
  /// "UnifiedPush entrega las notificaciones mediante una app distribuidora aparte, como ntfy, NextPush o Sunup. Instala una y vuelve a elegir UnifiedPush."
  /// ```
  String get noDistributorBody =>
      """UnifiedPush entrega las notificaciones mediante una app distribuidora aparte, como ntfy, NextPush o Sunup. Instala una y vuelve a elegir UnifiedPush.""";

  /// ```dart
  /// "Elige un distribuidor"
  /// ```
  String get chooseDistributor => """Elige un distribuidor""";

  /// ```dart
  /// "Más información"
  /// ```
  String get learnMore => """Más información""";

  /// ```dart
  /// "Tu servidor no admite web push. Necesita Nextcloud 34 o posterior, con web push permitido en Configuración de administración → Notificaciones."
  /// ```
  String get serverNoWebPush =>
      """Tu servidor no admite web push. Necesita Nextcloud 34 o posterior, con web push permitido en Configuración de administración → Notificaciones.""";

  /// ```dart
  /// "Esto está tardando más de lo normal. Comprueba que ${distributor} esté abierto y conectado a su servidor."
  /// ```
  String connectingSlow(String distributor) =>
      """Esto está tardando más de lo normal. Comprueba que ${distributor} esté abierto y conectado a su servidor.""";

  /// ```dart
  /// "Las notificaciones instantáneas están activadas."
  /// ```
  String get deliveryEnabled =>
      """Las notificaciones instantáneas están activadas.""";

  /// ```dart
  /// "Configurar UnifiedPush"
  /// ```
  String get pushSetup => """Configurar UnifiedPush""";

  /// ```dart
  /// "Qué necesitan las notificaciones instantáneas"
  /// ```
  String get pushSetupSubtitle =>
      """Qué necesitan las notificaciones instantáneas""";

  /// ```dart
  /// "Instala una app distribuidora de UnifiedPush, como ntfy, NextPush o Sunup."
  /// ```
  String get pushSetupStep1 =>
      """Instala una app distribuidora de UnifiedPush, como ntfy, NextPush o Sunup.""";

  /// ```dart
  /// "Tu servidor necesita Nextcloud 34 o posterior, con web push permitido por un administrador en Configuración de administración → Notificaciones."
  /// ```
  String get pushSetupStep2 =>
      """Tu servidor necesita Nextcloud 34 o posterior, con web push permitido por un administrador en Configuración de administración → Notificaciones.""";

  /// ```dart
  /// "Elige UnifiedPush en Entrega y luego tu distribuidor."
  /// ```
  String get pushSetupStep3 =>
      """Elige UnifiedPush en Entrega y luego tu distribuidor.""";

  /// ```dart
  /// "Pantry sigue comprobando según la programación hasta que tu servidor confirme la suscripción."
  /// ```
  String get pushSetupNote =>
      """Pantry sigue comprobando según la programación hasta que tu servidor confirme la suscripción.""";

  /// ```dart
  /// "Actualización automática"
  /// ```
  String get refreshSection => """Actualización automática""";

  /// ```dart
  /// "Con qué frecuencia cada pantalla comprueba si hay cambios en el servidor mientras la estás viendo. Siempre puedes deslizar hacia abajo para actualizar manualmente."
  /// ```
  String get refreshSectionBody =>
      """Con qué frecuencia cada pantalla comprueba si hay cambios en el servidor mientras la estás viendo. Siempre puedes deslizar hacia abajo para actualizar manualmente.""";

  /// ```dart
  /// "Con qué frecuencia cada pantalla busca cambios"
  /// ```
  String get refreshSectionSubtitle =>
      """Con qué frecuencia cada pantalla busca cambios""";

  /// ```dart
  /// "Listas"
  /// ```
  String get checklistRefresh => """Listas""";

  /// ```dart
  /// "Notas"
  /// ```
  String get notesRefresh => """Notas""";

  /// ```dart
  /// "Fotos"
  /// ```
  String get photosRefresh => """Fotos""";

  /// ```dart
  /// "Modo compra"
  /// ```
  String get shoppingRefresh => """Modo compra""";

  /// ```dart
  /// "Desactivado"
  /// ```
  String get refreshOff => """Desactivado""";

  /// ```dart
  /// "Igual que las listas"
  /// ```
  String get refreshInherit => """Igual que las listas""";

  /// ```dart
  /// "Cada 15 segundos"
  /// ```
  String get refresh15s => """Cada 15 segundos""";

  /// ```dart
  /// "Cada 30 segundos"
  /// ```
  String get refresh30s => """Cada 30 segundos""";

  /// ```dart
  /// "Cada minuto"
  /// ```
  String get refresh1m => """Cada minuto""";

  /// ```dart
  /// "Cada 2 minutos"
  /// ```
  String get refresh2m => """Cada 2 minutos""";

  /// ```dart
  /// "Cada 5 minutos"
  /// ```
  String get refresh5m => """Cada 5 minutos""";

  /// ```dart
  /// "Reloj"
  /// ```
  String get watchSection => """Reloj""";

  /// ```dart
  /// "Vincula un reloj Wear OS e inicia sesión en él"
  /// ```
  String get watchSubtitle =>
      """Vincula un reloj Wear OS e inicia sesión en él""";
  DiagnosticsSettingsMessagesEs get diagnostics =>
      DiagnosticsSettingsMessagesEs(this);
}

class GestureActionNamesSettingsMessagesEs
    extends GestureActionNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const GestureActionNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Abrir"
  /// ```
  String get open => """Abrir""";

  /// ```dart
  /// "Editar"
  /// ```
  String get edit => """Editar""";

  /// ```dart
  /// "Mostrar acciones"
  /// ```
  String get menu => """Mostrar acciones""";

  /// ```dart
  /// "Seleccionar"
  /// ```
  String get select => """Seleccionar""";

  /// ```dart
  /// "Nada"
  /// ```
  String get none => """Nada""";
}

class NavButtonNamesSettingsMessagesEs extends NavButtonNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const NavButtonNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Buscar"
  /// ```
  String get search => """Buscar""";

  /// ```dart
  /// "Nada"
  /// ```
  String get none => """Nada""";

  /// ```dart
  /// "Nueva nota"
  /// ```
  String get addNote => """Nueva nota""";

  /// ```dart
  /// "Añadir foto"
  /// ```
  String get addPhoto => """Añadir foto""";
}

class ItemTapActionNamesSettingsMessagesEs
    extends ItemTapActionNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ItemTapActionNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Marcar como completado"
  /// ```
  String get done => """Marcar como completado""";

  /// ```dart
  /// "Ver"
  /// ```
  String get view => """Ver""";

  /// ```dart
  /// "Editar"
  /// ```
  String get edit => """Editar""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get none => """Ninguna""";
}

class ItemLongPressActionHintsSettingsMessagesEs
    extends ItemLongPressActionHintsSettingsMessages {
  final SettingsMessagesEs _parent;
  const ItemLongPressActionHintsSettingsMessagesEs(this._parent)
    : super(_parent);

  /// ```dart
  /// "Abre las acciones del elemento. Mantén pulsado y arrastra para reordenar."
  /// ```
  String get menu =>
      """Abre las acciones del elemento. Mantén pulsado y arrastra para reordenar.""";

  /// ```dart
  /// "Empieza a seleccionar elementos. Mantén pulsado y arrastra para reordenar."
  /// ```
  String get multiselect =>
      """Empieza a seleccionar elementos. Mantén pulsado y arrastra para reordenar.""";
}

class ItemLongPressActionNamesSettingsMessagesEs
    extends ItemLongPressActionNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ItemLongPressActionNamesSettingsMessagesEs(this._parent)
    : super(_parent);

  /// ```dart
  /// "Mostrar acciones/Reordenar"
  /// ```
  String get menu => """Mostrar acciones/Reordenar""";

  /// ```dart
  /// "Selección múltiple/Reordenar"
  /// ```
  String get multiselect => """Selección múltiple/Reordenar""";

  /// ```dart
  /// "Marcar como completado"
  /// ```
  String get done => """Marcar como completado""";

  /// ```dart
  /// "Ver"
  /// ```
  String get view => """Ver""";

  /// ```dart
  /// "Editar"
  /// ```
  String get edit => """Editar""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get none => """Ninguna""";
}

class CheckboxPositionNamesSettingsMessagesEs
    extends CheckboxPositionNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const CheckboxPositionNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Inicio"
  /// ```
  String get start => """Inicio""";

  /// ```dart
  /// "Fin"
  /// ```
  String get end => """Fin""";
}

class ComposeBarPositionNamesSettingsMessagesEs
    extends ComposeBarPositionNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ComposeBarPositionNamesSettingsMessagesEs(this._parent)
    : super(_parent);

  /// ```dart
  /// "Abajo"
  /// ```
  String get bottom => """Abajo""";

  /// ```dart
  /// "Arriba"
  /// ```
  String get top => """Arriba""";
}

class ItemViewNamesSettingsMessagesEs extends ItemViewNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ItemViewNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Lista"
  /// ```
  String get list => """Lista""";

  /// ```dart
  /// "Tarjetas"
  /// ```
  String get cards => """Tarjetas""";
}

class DensityHintsSettingsMessagesEs extends DensityHintsSettingsMessages {
  final SettingsMessagesEs _parent;
  const DensityHintsSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Filas amplias, fáciles de tocar."
  /// ```
  String get normal => """Filas amplias, fáciles de tocar.""";

  /// ```dart
  /// "Filas más juntas, para que quepan más en pantalla."
  /// ```
  String get dense => """Filas más juntas, para que quepan más en pantalla.""";

  /// ```dart
  /// "El máximo de filas en pantalla, con zonas táctiles más pequeñas."
  /// ```
  String get compact =>
      """El máximo de filas en pantalla, con zonas táctiles más pequeñas.""";
}

class DensityNamesSettingsMessagesEs extends DensityNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const DensityNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Normal"
  /// ```
  String get normal => """Normal""";

  /// ```dart
  /// "Compacta"
  /// ```
  String get dense => """Compacta""";

  /// ```dart
  /// "Muy compacta"
  /// ```
  String get compact => """Muy compacta""";
}

class SwipeActionNamesSettingsMessagesEs
    extends SwipeActionNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const SwipeActionNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Marcar"
  /// ```
  String get done => """Marcar""";

  /// ```dart
  /// "Renovar"
  /// ```
  String get renew => """Renovar""";

  /// ```dart
  /// "Ver"
  /// ```
  String get view => """Ver""";

  /// ```dart
  /// "Editar"
  /// ```
  String get edit => """Editar""";

  /// ```dart
  /// "Mover"
  /// ```
  String get move => """Mover""";

  /// ```dart
  /// "Copiar"
  /// ```
  String get copy => """Copiar""";

  /// ```dart
  /// "Archivar"
  /// ```
  String get archive => """Archivar""";

  /// ```dart
  /// "Quitar"
  /// ```
  String get delete => """Quitar""";

  /// ```dart
  /// "Nada"
  /// ```
  String get none => """Nada""";
}

class ListMenuStyleHintsSettingsMessagesEs
    extends ListMenuStyleHintsSettingsMessages {
  final SettingsMessagesEs _parent;
  const ListMenuStyleHintsSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Acciones agrupadas en tarjetas según su uso."
  /// ```
  String get grid => """Acciones agrupadas en tarjetas según su uso.""";

  /// ```dart
  /// "Todas las acciones en una sola lista desplazable."
  /// ```
  String get list => """Todas las acciones en una sola lista desplazable.""";
}

class ListMenuStyleNamesSettingsMessagesEs
    extends ListMenuStyleNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ListMenuStyleNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Tarjetas"
  /// ```
  String get grid => """Tarjetas""";

  /// ```dart
  /// "Lista"
  /// ```
  String get list => """Lista""";
}

class ItemDescriptionHintsSettingsMessagesEs
    extends ItemDescriptionHintsSettingsMessages {
  final SettingsMessagesEs _parent;
  const ItemDescriptionHintsSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Un pequeño icono indica que el elemento tiene descripción. Ábrelo para leerla."
  /// ```
  String get off =>
      """Un pequeño icono indica que el elemento tiene descripción. Ábrelo para leerla.""";

  /// ```dart
  /// "La descripción aparece debajo del nombre del elemento."
  /// ```
  String get line =>
      """La descripción aparece debajo del nombre del elemento.""";

  /// ```dart
  /// "La descripción aparece dentro del chip de nota, entre los detalles del elemento."
  /// ```
  String get chip =>
      """La descripción aparece dentro del chip de nota, entre los detalles del elemento.""";
}

class ItemDescriptionNamesSettingsMessagesEs
    extends ItemDescriptionNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ItemDescriptionNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Solo el icono de nota"
  /// ```
  String get off => """Solo el icono de nota""";

  /// ```dart
  /// "En su propia línea"
  /// ```
  String get line => """En su propia línea""";

  /// ```dart
  /// "En la etiqueta de nota"
  /// ```
  String get chip => """En la etiqueta de nota""";
}

class ReuseExistingItemsHintsSettingsMessagesEs
    extends ReuseExistingItemsHintsSettingsMessages {
  final SettingsMessagesEs _parent;
  const ReuseExistingItemsHintsSettingsMessagesEs(this._parent)
    : super(_parent);

  /// ```dart
  /// "Pregunta si reutilizar el elemento o añadir uno nuevo."
  /// ```
  String get ask =>
      """Pregunta si reutilizar el elemento o añadir uno nuevo.""";

  /// ```dart
  /// "Reutiliza el elemento que ya está en la lista sin preguntar."
  /// ```
  String get reuse =>
      """Reutiliza el elemento que ya está en la lista sin preguntar.""";

  /// ```dart
  /// "Siempre añade un elemento nuevo."
  /// ```
  String get never => """Siempre añade un elemento nuevo.""";
}

class ReuseExistingItemsNamesSettingsMessagesEs
    extends ReuseExistingItemsNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ReuseExistingItemsNamesSettingsMessagesEs(this._parent)
    : super(_parent);

  /// ```dart
  /// "Preguntar siempre"
  /// ```
  String get ask => """Preguntar siempre""";

  /// ```dart
  /// "Reutilizar siempre"
  /// ```
  String get reuse => """Reutilizar siempre""";

  /// ```dart
  /// "Nunca reutilizar"
  /// ```
  String get never => """Nunca reutilizar""";
}

class ChipNamesSettingsMessagesEs extends ChipNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ChipNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Categoría"
  /// ```
  String get category => """Categoría""";

  /// ```dart
  /// "Tienda"
  /// ```
  String get store => """Tienda""";

  /// ```dart
  /// "Etiqueta"
  /// ```
  String get label => """Etiqueta""";

  /// ```dart
  /// "Cantidad"
  /// ```
  String get quantity => """Cantidad""";

  /// ```dart
  /// "Precio"
  /// ```
  String get price => """Precio""";

  /// ```dart
  /// "Descripción"
  /// ```
  String get note => """Descripción""";

  /// ```dart
  /// "Único"
  /// ```
  String get oneTime => """Único""";

  /// ```dart
  /// "Recurrente"
  /// ```
  String get recurring => """Recurrente""";

  /// ```dart
  /// "Lista"
  /// ```
  String get list => """Lista""";
}

class ThemeNamesSettingsMessagesEs extends ThemeNamesSettingsMessages {
  final SettingsMessagesEs _parent;
  const ThemeNamesSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Predeterminado del sistema"
  /// ```
  String get system => """Predeterminado del sistema""";

  /// ```dart
  /// "Claro"
  /// ```
  String get light => """Claro""";

  /// ```dart
  /// "Oscuro"
  /// ```
  String get dark => """Oscuro""";
}

class DiagnosticsSettingsMessagesEs extends DiagnosticsSettingsMessages {
  final SettingsMessagesEs _parent;
  const DiagnosticsSettingsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Registros de diagnóstico"
  /// ```
  String get title => """Registros de diagnóstico""";

  /// ```dart
  /// "Ver y compartir un registro anónimo para informar de errores"
  /// ```
  String get subtitle =>
      """Ver y compartir un registro anónimo para informar de errores""";

  /// ```dart
  /// "Pantry guarda en este dispositivo un registro breve de sus solicitudes, sincronizaciones y errores. Las direcciones del servidor, los nombres de usuario, las contraseñas y los tokens se ocultan, y el contenido de tus listas, artículos y notas nunca se registra. Compártelo cuando informes de un problema."
  /// ```
  String get body =>
      """Pantry guarda en este dispositivo un registro breve de sus solicitudes, sincronizaciones y errores. Las direcciones del servidor, los nombres de usuario, las contraseñas y los tokens se ocultan, y el contenido de tus listas, artículos y notas nunca se registra. Compártelo cuando informes de un problema.""";

  /// ```dart
  /// "Este dispositivo"
  /// ```
  String get thisDevice => """Este dispositivo""";

  /// ```dart
  /// "Reloj"
  /// ```
  String get watch => """Reloj""";

  /// ```dart
  /// "Solo problemas"
  /// ```
  String get problemsOnly => """Solo problemas""";

  /// ```dart
  /// "Aún no hay nada registrado"
  /// ```
  String get empty => """Aún no hay nada registrado""";

  /// ```dart
  /// "Registro copiado"
  /// ```
  String get copied => """Registro copiado""";

  /// ```dart
  /// "Compartir"
  /// ```
  String get share => """Compartir""";

  /// ```dart
  /// "No se pudo compartir el registro"
  /// ```
  String get shareFailed => """No se pudo compartir el registro""";

  /// ```dart
  /// "¿Borrar el registro?"
  /// ```
  String get clearTitle => """¿Borrar el registro?""";

  /// ```dart
  /// "Esto elimina todo lo registrado hasta ahora en este dispositivo."
  /// ```
  String get clearBody =>
      """Esto elimina todo lo registrado hasta ahora en este dispositivo.""";

  /// ```dart
  /// "Consultando tu reloj…"
  /// ```
  String get watchLoading => """Consultando tu reloj…""";

  /// ```dart
  /// "No se pudo contactar con tu reloj. Abre Pantry en el reloj e inténtalo de nuevo."
  /// ```
  String get watchUnavailable =>
      """No se pudo contactar con tu reloj. Abre Pantry en el reloj e inténtalo de nuevo.""";
}

class NotificationsMessagesEs extends NotificationsMessages {
  final MessagesEs _parent;
  const NotificationsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Notificaciones"
  /// ```
  String get title => """Notificaciones""";

  /// ```dart
  /// "No hay notificaciones nuevas."
  /// ```
  String get empty => """No hay notificaciones nuevas.""";

  /// ```dart
  /// "No se pudieron cargar las notificaciones."
  /// ```
  String get failedToLoad => """No se pudieron cargar las notificaciones.""";

  /// ```dart
  /// "Descartar todas"
  /// ```
  String get dismissAll => """Descartar todas""";

  /// ```dart
  /// "ahora mismo"
  /// ```
  String get justNow => """ahora mismo""";

  /// ```dart
  /// "Notificación descartada"
  /// ```
  String get dismissed => """Notificación descartada""";

  /// ```dart
  /// "hace ${count} min"
  /// ```
  String minutesAgo(int count) => """hace ${count} min""";

  /// ```dart
  /// "hace ${count} h"
  /// ```
  String hoursAgo(int count) => """hace ${count} h""";

  /// ```dart
  /// "hace ${count} d"
  /// ```
  String daysAgo(int count) => """hace ${count} d""";
}

class CategoriesMessagesEs extends CategoriesMessages {
  final MessagesEs _parent;
  const CategoriesMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Gestionar categorías"
  /// ```
  String get manageTitle => """Gestionar categorías""";

  /// ```dart
  /// "Aún no hay categorías."
  /// ```
  String get noCategories => """Aún no hay categorías.""";

  /// ```dart
  /// "Editar categoría"
  /// ```
  String get editTitle => """Editar categoría""";

  /// ```dart
  /// "Nueva categoría"
  /// ```
  String get addTitle => """Nueva categoría""";

  /// ```dart
  /// "Nombre"
  /// ```
  String get name => """Nombre""";

  /// ```dart
  /// "Icono"
  /// ```
  String get icon => """Icono""";

  /// ```dart
  /// "Color"
  /// ```
  String get color => """Color""";

  /// ```dart
  /// "No se pudo guardar la categoría."
  /// ```
  String get saveFailed => """No se pudo guardar la categoría.""";

  /// ```dart
  /// "No se pudo eliminar la categoría."
  /// ```
  String get deleteFailed => """No se pudo eliminar la categoría.""";

  /// ```dart
  /// "¿Eliminar esta categoría?"
  /// ```
  String get deleteConfirm => """¿Eliminar esta categoría?""";

  /// ```dart
  /// "Los artículos en esta categoría quedarán sin categoría. Esta acción no se puede deshacer."
  /// ```
  String get deleteConfirmBody =>
      """Los artículos en esta categoría quedarán sin categoría. Esta acción no se puede deshacer.""";

  /// ```dart
  /// "Lista"
  /// ```
  String get list => """Lista""";

  /// ```dart
  /// "Todas las listas (global)"
  /// ```
  String get globalList => """Todas las listas (global)""";

  /// ```dart
  /// "Ya existe una categoría con este nombre"
  /// ```
  String get nameTaken => """Ya existe una categoría con este nombre""";
  SortCategoriesMessagesEs get sort => SortCategoriesMessagesEs(this);
  StoreOrderCategoriesMessagesEs get storeOrder =>
      StoreOrderCategoriesMessagesEs(this);
}

class SortCategoriesMessagesEs extends SortCategoriesMessages {
  final CategoriesMessagesEs _parent;
  const SortCategoriesMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Nombre A–Z"
  /// ```
  String get nameAZ => """Nombre A–Z""";

  /// ```dart
  /// "Nombre Z–A"
  /// ```
  String get nameZA => """Nombre Z–A""";

  /// ```dart
  /// "Personalizado"
  /// ```
  String get custom => """Personalizado""";
}

class StoreOrderCategoriesMessagesEs extends StoreOrderCategoriesMessages {
  final CategoriesMessagesEs _parent;
  const StoreOrderCategoriesMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Orden de pasillos"
  /// ```
  String get title => """Orden de pasillos""";

  /// ```dart
  /// "Ordena las categorías según recorres esta tienda. El modo compra sigue este orden mientras estás allí."
  /// ```
  String get hint =>
      """Ordena las categorías según recorres esta tienda. El modo compra sigue este orden mientras estás allí.""";

  /// ```dart
  /// "Tienda"
  /// ```
  String get store => """Tienda""";

  /// ```dart
  /// "Aún no hay tiendas. Añade una para darle un orden propio."
  /// ```
  String get noStores =>
      """Aún no hay tiendas. Añade una para darle un orden propio.""";

  /// ```dart
  /// "Arrastra para reordenar"
  /// ```
  String get dragHandle => """Arrastra para reordenar""";

  /// ```dart
  /// "Usar el orden compartido"
  /// ```
  String get useSharedOrder => """Usar el orden compartido""";

  /// ```dart
  /// "No se pudo cargar el orden de esta tienda."
  /// ```
  String get loadFailed => """No se pudo cargar el orden de esta tienda.""";
}

class CustomFieldsMessagesEs extends CustomFieldsMessages {
  final MessagesEs _parent;
  const CustomFieldsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Campos personalizados"
  /// ```
  String get manageTitle => """Campos personalizados""";

  /// ```dart
  /// "Aún no hay campos personalizados. Añade uno para adjuntar información adicional a los artículos."
  /// ```
  String get empty =>
      """Aún no hay campos personalizados. Añade uno para adjuntar información adicional a los artículos.""";

  /// ```dart
  /// "Añadir campo"
  /// ```
  String get addField => """Añadir campo""";

  /// ```dart
  /// "Nuevo campo"
  /// ```
  String get addTitle => """Nuevo campo""";

  /// ```dart
  /// "Editar campo"
  /// ```
  String get editTitle => """Editar campo""";

  /// ```dart
  /// "Todas las listas"
  /// ```
  String get allLists => """Todas las listas""";

  /// ```dart
  /// "Eliminar campo"
  /// ```
  String get deleteTitle => """Eliminar campo""";

  /// ```dart
  /// "¿Eliminar este campo? Los valores ya asignados a los artículos se conservan pero se ocultan."
  /// ```
  String get deleteConfirm =>
      """¿Eliminar este campo? Los valores ya asignados a los artículos se conservan pero se ocultan.""";

  /// ```dart
  /// "No se pudo eliminar la opción."
  /// ```
  String get optionDeleteFailed => """No se pudo eliminar la opción.""";
  TypesCustomFieldsMessagesEs get types => TypesCustomFieldsMessagesEs(this);

  /// ```dart
  /// "Nombre"
  /// ```
  String get name => """Nombre""";

  /// ```dart
  /// "p. ej. Caducidad, Pasillo"
  /// ```
  String get namePlaceholder => """p. ej. Caducidad, Pasillo""";

  /// ```dart
  /// "Tipo"
  /// ```
  String get type => """Tipo""";

  /// ```dart
  /// "El tipo no se puede cambiar una vez creado el campo."
  /// ```
  String get typeLocked =>
      """El tipo no se puede cambiar una vez creado el campo.""";

  /// ```dart
  /// "Ámbito"
  /// ```
  String get scope => """Ámbito""";

  /// ```dart
  /// "Texto de ayuda"
  /// ```
  String get hint => """Texto de ayuda""";

  /// ```dart
  /// "Se muestra como marcador de posición del valor"
  /// ```
  String get hintPlaceholder =>
      """Se muestra como marcador de posición del valor""";

  /// ```dart
  /// "Área de texto multilínea"
  /// ```
  String get multiline => """Área de texto multilínea""";

  /// ```dart
  /// "Opciones"
  /// ```
  String get options => """Opciones""";

  /// ```dart
  /// "Etiqueta de la opción"
  /// ```
  String get optionPlaceholder => """Etiqueta de la opción""";

  /// ```dart
  /// "Añadir opción"
  /// ```
  String get addOption => """Añadir opción""";

  /// ```dart
  /// "Quitar opción"
  /// ```
  String get removeOption => """Quitar opción""";

  /// ```dart
  /// "Entrada de fecha"
  /// ```
  String get entryMode => """Entrada de fecha""";

  /// ```dart
  /// "Absoluta"
  /// ```
  String get dateAbsolute => """Absoluta""";

  /// ```dart
  /// "Relativa"
  /// ```
  String get dateRelative => """Relativa""";

  /// ```dart
  /// "Desfase predeterminado (días)"
  /// ```
  String get defaultOffset => """Desfase predeterminado (días)""";

  /// ```dart
  /// "p. ej. 7"
  /// ```
  String get defaultOffsetPlaceholder => """p. ej. 7""";

  /// ```dart
  /// "Recordar de forma predeterminada"
  /// ```
  String get notifyDefault => """Recordar de forma predeterminada""";

  /// ```dart
  /// "Recordar"
  /// ```
  String get leadTime => """Recordar""";

  /// ```dart
  /// "El mismo día"
  /// ```
  String get leadOnDay => """El mismo día""";

  /// ```dart
  /// "1 día antes"
  /// ```
  String get leadDay1 => """1 día antes""";

  /// ```dart
  /// "2 días antes"
  /// ```
  String get leadDay2 => """2 días antes""";

  /// ```dart
  /// "3 días antes"
  /// ```
  String get leadDay3 => """3 días antes""";

  /// ```dart
  /// "1 semana antes"
  /// ```
  String get leadWeek1 => """1 semana antes""";

  /// ```dart
  /// "Anulación del recordatorio"
  /// ```
  String get overridePolicy => """Anulación del recordatorio""";

  /// ```dart
  /// "El mismo recordatorio para cada artículo"
  /// ```
  String get overrideFieldOnly =>
      """El mismo recordatorio para cada artículo""";

  /// ```dart
  /// "Cada artículo define su propio recordatorio"
  /// ```
  String get overrideItem => """Cada artículo define su propio recordatorio""";

  /// ```dart
  /// "Dejar de recordar cuando el artículo esté completado"
  /// ```
  String get stopWhenDone =>
      """Dejar de recordar cuando el artículo esté completado""";

  /// ```dart
  /// "Valor predeterminado"
  /// ```
  String get defaultValue => """Valor predeterminado""";

  /// ```dart
  /// "Activado de forma predeterminada"
  /// ```
  String get defaultChecked => """Activado de forma predeterminada""";

  /// ```dart
  /// "Sin valor predeterminado"
  /// ```
  String get noDefault => """Sin valor predeterminado""";

  /// ```dart
  /// "Sin valor"
  /// ```
  String get noValue => """Sin valor""";

  /// ```dart
  /// "Días desde hoy"
  /// ```
  String get daysFromToday => """Días desde hoy""";

  /// ```dart
  /// "Vence el ${date}"
  /// ```
  String due(String date) => """Vence el ${date}""";

  /// ```dart
  /// "Reanclar fecha"
  /// ```
  String get reanchor => """Reanclar fecha""";

  /// ```dart
  /// "Recordármelo"
  /// ```
  String get remindMe => """Recordármelo""";

  /// ```dart
  /// "Recordatorio propio para este artículo"
  /// ```
  String get customReminder => """Recordatorio propio para este artículo""";

  /// ```dart
  /// "Usar el valor predeterminado del campo"
  /// ```
  String get useFieldDefault => """Usar el valor predeterminado del campo""";

  /// ```dart
  /// "Hecho"
  /// ```
  String get done => """Hecho""";

  /// ```dart
  /// "Opción en uso"
  /// ```
  String get remapTitle => """Opción en uso""";

  /// ```dart
  /// "Quitarla de esos artículos"
  /// ```
  String get remapClear => """Quitarla de esos artículos""";

  /// ```dart
  /// "Moverla a ${label}"
  /// ```
  String remapMoveTo(String label) => """Moverla a ${label}""";

  /// ```dart
  /// "${_plural(count, one: '${label} la usa 1 artículo. ¿Qué debe pasar con él?', many: '${label} la usan ${count} artículos. ¿Qué debe pasar con ellos?')}"
  /// ```
  String remapPrompt(int count, String label) =>
      """${_plural(count, one: '${label} la usa 1 artículo. ¿Qué debe pasar con él?', many: '${label} la usan ${count} artículos. ¿Qué debe pasar con ellos?')}""";
}

class TypesCustomFieldsMessagesEs extends TypesCustomFieldsMessages {
  final CustomFieldsMessagesEs _parent;
  const TypesCustomFieldsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Texto"
  /// ```
  String get text => """Texto""";

  /// ```dart
  /// "Número"
  /// ```
  String get number => """Número""";

  /// ```dart
  /// "Casilla"
  /// ```
  String get checkbox => """Casilla""";

  /// ```dart
  /// "Fecha"
  /// ```
  String get date => """Fecha""";

  /// ```dart
  /// "Selección"
  /// ```
  String get select => """Selección""";
}

class StoresMessagesEs extends StoresMessages {
  final MessagesEs _parent;
  const StoresMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Gestionar tiendas"
  /// ```
  String get manageTitle => """Gestionar tiendas""";

  /// ```dart
  /// "Aún no hay tiendas."
  /// ```
  String get noStores => """Aún no hay tiendas.""";

  /// ```dart
  /// "${_plural(count, one: '1 tienda', many: '$count tiendas')}"
  /// ```
  String count(int count) =>
      """${_plural(count, one: '1 tienda', many: '$count tiendas')}""";

  /// ```dart
  /// "Tiendas"
  /// ```
  String get itemStoresTitle => """Tiendas""";

  /// ```dart
  /// "Editar tienda"
  /// ```
  String get editTitle => """Editar tienda""";

  /// ```dart
  /// "Nueva tienda"
  /// ```
  String get addTitle => """Nueva tienda""";

  /// ```dart
  /// "Nombre"
  /// ```
  String get name => """Nombre""";

  /// ```dart
  /// "Icono"
  /// ```
  String get icon => """Icono""";

  /// ```dart
  /// "Color"
  /// ```
  String get color => """Color""";

  /// ```dart
  /// "No se pudo guardar la tienda."
  /// ```
  String get saveFailed => """No se pudo guardar la tienda.""";

  /// ```dart
  /// "No se pudo eliminar la tienda."
  /// ```
  String get deleteFailed => """No se pudo eliminar la tienda.""";

  /// ```dart
  /// "¿Eliminar esta tienda?"
  /// ```
  String get deleteConfirm => """¿Eliminar esta tienda?""";

  /// ```dart
  /// "Esta tienda se eliminará de todos los artículos. Esto no se puede deshacer."
  /// ```
  String get deleteConfirmBody =>
      """Esta tienda se eliminará de todos los artículos. Esto no se puede deshacer.""";

  /// ```dart
  /// "Marca/cadena"
  /// ```
  String get brand => """Marca/cadena""";

  /// ```dart
  /// "p. ej. Walmart, IKEA"
  /// ```
  String get brandHint => """p. ej. Walmart, IKEA""";

  /// ```dart
  /// "Ubicación"
  /// ```
  String get location => """Ubicación""";

  /// ```dart
  /// "p. ej. Calle Mayor 12"
  /// ```
  String get locationHint => """p. ej. Calle Mayor 12""";

  /// ```dart
  /// "Horario de apertura"
  /// ```
  String get openingHours => """Horario de apertura""";

  /// ```dart
  /// "Orden de pasillos"
  /// ```
  String get aisleOrder => """Orden de pasillos""";

  /// ```dart
  /// "El orden en que recorres los pasillos de esta tienda"
  /// ```
  String get aisleOrderBody =>
      """El orden en que recorres los pasillos de esta tienda""";

  /// ```dart
  /// "Añadir horario"
  /// ```
  String get addOpeningHours => """Añadir horario""";

  /// ```dart
  /// "Desde"
  /// ```
  String get openingHoursStart => """Desde""";

  /// ```dart
  /// "Hasta"
  /// ```
  String get openingHoursEnd => """Hasta""";

  /// ```dart
  /// "Añadir"
  /// ```
  String get openingHoursAdd => """Añadir""";

  /// ```dart
  /// "Contacto"
  /// ```
  String get contact => """Contacto""";

  /// ```dart
  /// "p. ej. teléfono, sitio web, redes sociales"
  /// ```
  String get contactHint => """p. ej. teléfono, sitio web, redes sociales""";

  /// ```dart
  /// "Responsable"
  /// ```
  String get responsible => """Responsable""";

  /// ```dart
  /// "p. ej. encargado de la tienda"
  /// ```
  String get responsibleHint => """p. ej. encargado de la tienda""";

  /// ```dart
  /// "Notas"
  /// ```
  String get notes => """Notas""";

  /// ```dart
  /// "Cualquier otra cosa que convenga recordar"
  /// ```
  String get notesHint => """Cualquier otra cosa que convenga recordar""";

  /// ```dart
  /// "Aún no se han añadido detalles."
  /// ```
  String get noDetails => """Aún no se han añadido detalles.""";

  /// ```dart
  /// "Editar"
  /// ```
  String get editAction => """Editar""";
  SortStoresMessagesEs get sort => SortStoresMessagesEs(this);
}

class SortStoresMessagesEs extends SortStoresMessages {
  final StoresMessagesEs _parent;
  const SortStoresMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Nombre A–Z"
  /// ```
  String get nameAZ => """Nombre A–Z""";

  /// ```dart
  /// "Nombre Z–A"
  /// ```
  String get nameZA => """Nombre Z–A""";

  /// ```dart
  /// "Personalizado"
  /// ```
  String get custom => """Personalizado""";
}

class LabelsMessagesEs extends LabelsMessages {
  final MessagesEs _parent;
  const LabelsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Gestionar etiquetas"
  /// ```
  String get manageTitle => """Gestionar etiquetas""";

  /// ```dart
  /// "Aún no hay etiquetas."
  /// ```
  String get noLabels => """Aún no hay etiquetas.""";

  /// ```dart
  /// "Editar etiqueta"
  /// ```
  String get editTitle => """Editar etiqueta""";

  /// ```dart
  /// "Nueva etiqueta"
  /// ```
  String get addTitle => """Nueva etiqueta""";

  /// ```dart
  /// "Nombre"
  /// ```
  String get name => """Nombre""";

  /// ```dart
  /// "Icono"
  /// ```
  String get icon => """Icono""";

  /// ```dart
  /// "Color"
  /// ```
  String get color => """Color""";

  /// ```dart
  /// "No se pudo guardar la etiqueta."
  /// ```
  String get saveFailed => """No se pudo guardar la etiqueta.""";

  /// ```dart
  /// "No se pudo eliminar la etiqueta."
  /// ```
  String get deleteFailed => """No se pudo eliminar la etiqueta.""";

  /// ```dart
  /// "¿Eliminar esta etiqueta?"
  /// ```
  String get deleteConfirm => """¿Eliminar esta etiqueta?""";

  /// ```dart
  /// "Esta etiqueta se eliminará de todos los artículos. Esto no se puede deshacer."
  /// ```
  String get deleteConfirmBody =>
      """Esta etiqueta se eliminará de todos los artículos. Esto no se puede deshacer.""";

  /// ```dart
  /// "Lista"
  /// ```
  String get list => """Lista""";

  /// ```dart
  /// "Todas las listas (global)"
  /// ```
  String get globalList => """Todas las listas (global)""";
  SortLabelsMessagesEs get sort => SortLabelsMessagesEs(this);
}

class SortLabelsMessagesEs extends SortLabelsMessages {
  final LabelsMessagesEs _parent;
  const SortLabelsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Nombre A–Z"
  /// ```
  String get nameAZ => """Nombre A–Z""";

  /// ```dart
  /// "Nombre Z–A"
  /// ```
  String get nameZA => """Nombre Z–A""";

  /// ```dart
  /// "Personalizado"
  /// ```
  String get custom => """Personalizado""";
}

class ChecklistsMessagesEs extends ChecklistsMessages {
  final MessagesEs _parent;
  const ChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Categorías"
  /// ```
  String get categories => """Categorías""";

  /// ```dart
  /// "Aún no hay listas."
  /// ```
  String get noChecklists => """Aún no hay listas.""";

  /// ```dart
  /// "No hay artículos en esta lista."
  /// ```
  String get noItems => """No hay artículos en esta lista.""";

  /// ```dart
  /// "Ningún artículo coincide con tu búsqueda."
  /// ```
  String get noSearchResults => """Ningún artículo coincide con tu búsqueda.""";

  /// ```dart
  /// "Escribe para filtrar..."
  /// ```
  String get searchHint => """Escribe para filtrar...""";
  SearchChecklistsMessagesEs get search => SearchChecklistsMessagesEs(this);
  BarcodeChecklistsMessagesEs get barcode => BarcodeChecklistsMessagesEs(this);

  /// ```dart
  /// "Todos"
  /// ```
  String get allCategories => """Todos""";

  /// ```dart
  /// "Todos"
  /// ```
  String get allListsChip => """Todos""";

  /// ```dart
  /// "Filtrar por lista"
  /// ```
  String get filterByList => """Filtrar por lista""";

  /// ```dart
  /// "Filtrar por categoría"
  /// ```
  String get filterByCategory => """Filtrar por categoría""";
  FiltersChecklistsMessagesEs get filters => FiltersChecklistsMessagesEs(this);

  /// ```dart
  /// "No se pudieron cargar las listas."
  /// ```
  String get failedToLoad => """No se pudieron cargar las listas.""";

  /// ```dart
  /// "No se pudieron cargar los artículos."
  /// ```
  String get failedToLoadItems => """No se pudieron cargar los artículos.""";

  /// ```dart
  /// "Completados ($count)"
  /// ```
  String completedCount(int count) => """Completados ($count)""";

  /// ```dart
  /// "Editar artículo"
  /// ```
  String get editItem => """Editar artículo""";

  /// ```dart
  /// "Eliminar artículo"
  /// ```
  String get removeItem => """Eliminar artículo""";

  /// ```dart
  /// "Mover a lista"
  /// ```
  String get moveItem => """Mover a lista""";

  /// ```dart
  /// "No se pudo mover el artículo."
  /// ```
  String get moveFailed => """No se pudo mover el artículo.""";

  /// ```dart
  /// "Copiar a lista"
  /// ```
  String get copyItem => """Copiar a lista""";

  /// ```dart
  /// "No se pudo copiar el artículo."
  /// ```
  String get copyFailed => """No se pudo copiar el artículo.""";

  /// ```dart
  /// "Artículo copiado"
  /// ```
  String get itemCopied => """Artículo copiado""";

  /// ```dart
  /// "Artículo marcado como hecho"
  /// ```
  String get itemMarkedDone => """Artículo marcado como hecho""";

  /// ```dart
  /// "Artículo eliminado"
  /// ```
  String get itemRemoved => """Artículo eliminado""";

  /// ```dart
  /// "Deshacer"
  /// ```
  String get undo => """Deshacer""";

  /// ```dart
  /// "Seleccionar"
  /// ```
  String get selectItems => """Seleccionar""";
  TasksSyncChecklistsMessagesEs get tasksSync =>
      TasksSyncChecklistsMessagesEs(this);
  MenuChecklistsMessagesEs get menu => MenuChecklistsMessagesEs(this);
  BatchChecklistsMessagesEs get batch => BatchChecklistsMessagesEs(this);

  /// ```dart
  /// "Ver papelera"
  /// ```
  String get viewTrash => """Ver papelera""";

  /// ```dart
  /// "Salir de la papelera"
  /// ```
  String get exitTrash => """Salir de la papelera""";

  /// ```dart
  /// "Mostrar quién añadió cada artículo"
  /// ```
  String get showAddedBy => """Mostrar quién añadió cada artículo""";

  /// ```dart
  /// "Mostrar tarjeta de progreso en esta lista"
  /// ```
  String get showProgressHero =>
      """Mostrar tarjeta de progreso en esta lista""";

  /// ```dart
  /// "Añadido por $name"
  /// ```
  String addedBy(String name) => """Añadido por $name""";

  /// ```dart
  /// "Papelera"
  /// ```
  String get trashTitle => """Papelera""";

  /// ```dart
  /// "La papelera está vacía."
  /// ```
  String get noTrashedItems => """La papelera está vacía.""";

  /// ```dart
  /// "Vaciar papelera"
  /// ```
  String get emptyTrash => """Vaciar papelera""";

  /// ```dart
  /// "¿Vaciar la papelera?"
  /// ```
  String get emptyTrashConfirm => """¿Vaciar la papelera?""";

  /// ```dart
  /// "Todos los artículos de la papelera se eliminarán permanentemente. Esta acción no se puede deshacer."
  /// ```
  String get emptyTrashConfirmBody =>
      """Todos los artículos de la papelera se eliminarán permanentemente. Esta acción no se puede deshacer.""";

  /// ```dart
  /// "No se pudo vaciar la papelera."
  /// ```
  String get emptyTrashFailed => """No se pudo vaciar la papelera.""";

  /// ```dart
  /// "Restaurar"
  /// ```
  String get restoreItem => """Restaurar""";

  /// ```dart
  /// "Eliminar"
  /// ```
  String get permanentlyDeleteItem => """Eliminar""";

  /// ```dart
  /// "¿Eliminar este artículo permanentemente?"
  /// ```
  String get permanentlyDeleteConfirm =>
      """¿Eliminar este artículo permanentemente?""";

  /// ```dart
  /// "Esta acción no se puede deshacer."
  /// ```
  String get permanentlyDeleteConfirmBody =>
      """Esta acción no se puede deshacer.""";

  /// ```dart
  /// "No se pudo restaurar el artículo."
  /// ```
  String get restoreFailed => """No se pudo restaurar el artículo.""";

  /// ```dart
  /// "No se pudo eliminar el artículo."
  /// ```
  String get permanentlyDeleteFailed => """No se pudo eliminar el artículo.""";

  /// ```dart
  /// "Artículo restaurado"
  /// ```
  String get itemRestored => """Artículo restaurado""";

  /// ```dart
  /// "Ver archivo"
  /// ```
  String get viewArchive => """Ver archivo""";

  /// ```dart
  /// "Salir del archivo"
  /// ```
  String get exitArchive => """Salir del archivo""";

  /// ```dart
  /// "Archivo"
  /// ```
  String get archiveTitle => """Archivo""";

  /// ```dart
  /// "Sin categoría"
  /// ```
  String get noCategory => """Sin categoría""";

  /// ```dart
  /// "Sin tienda"
  /// ```
  String get noStore => """Sin tienda""";

  /// ```dart
  /// "El archivo está vacío."
  /// ```
  String get noArchivedItems => """El archivo está vacío.""";

  /// ```dart
  /// "Archivar"
  /// ```
  String get archiveItem => """Archivar""";

  /// ```dart
  /// "Desarchivar"
  /// ```
  String get unarchiveItem => """Desarchivar""";

  /// ```dart
  /// "No se pudo archivar el artículo."
  /// ```
  String get archiveFailed => """No se pudo archivar el artículo.""";

  /// ```dart
  /// "No se pudo desarchivar el artículo."
  /// ```
  String get unarchiveFailed => """No se pudo desarchivar el artículo.""";

  /// ```dart
  /// "Artículo archivado"
  /// ```
  String get itemArchived => """Artículo archivado""";

  /// ```dart
  /// "Artículo desarchivado"
  /// ```
  String get itemUnarchived => """Artículo desarchivado""";

  /// ```dart
  /// "No se pudo cargar el archivo."
  /// ```
  String get failedToLoadArchive => """No se pudo cargar el archivo.""";

  /// ```dart
  /// "Listas eliminadas"
  /// ```
  String get viewListsTrash => """Listas eliminadas""";

  /// ```dart
  /// "Listas eliminadas"
  /// ```
  String get listsTrashTitle => """Listas eliminadas""";

  /// ```dart
  /// "No se pudo cargar la papelera."
  /// ```
  String get failedToLoadTrash => """No se pudo cargar la papelera.""";

  /// ```dart
  /// "No hay listas eliminadas."
  /// ```
  String get listTrashEmpty => """No hay listas eliminadas.""";

  /// ```dart
  /// "Copiar enlace"
  /// ```
  String get copyLink => """Copiar enlace""";

  /// ```dart
  /// "Añadir a la pantalla de inicio"
  /// ```
  String get addToHomeScreen => """Añadir a la pantalla de inicio""";

  /// ```dart
  /// "No se pudo añadir el acceso directo."
  /// ```
  String get addToHomeScreenFailed =>
      """No se pudo añadir el acceso directo.""";

  /// ```dart
  /// "Quitar lista"
  /// ```
  String get removeList => """Quitar lista""";

  /// ```dart
  /// "Editar lista"
  /// ```
  String get editList => """Editar lista""";

  /// ```dart
  /// "Editar lista"
  /// ```
  String get editListTitle => """Editar lista""";

  /// ```dart
  /// "Guardar cambios"
  /// ```
  String get saveListButton => """Guardar cambios""";

  /// ```dart
  /// "No se pudo actualizar la lista."
  /// ```
  String get updateListFailed => """No se pudo actualizar la lista.""";

  /// ```dart
  /// "¿Quitar la lista?"
  /// ```
  String get removeListConfirm => """¿Quitar la lista?""";

  /// ```dart
  /// "¿Quitar la lista "$name"? Puedes restaurarla desde la papelera."
  /// ```
  String removeListConfirmBody(String name) =>
      """¿Quitar la lista "$name"? Puedes restaurarla desde la papelera.""";

  /// ```dart
  /// "No se pudo quitar la lista."
  /// ```
  String get removeListFailed => """No se pudo quitar la lista.""";

  /// ```dart
  /// "Restaurar lista"
  /// ```
  String get restoreList => """Restaurar lista""";

  /// ```dart
  /// "Eliminar para siempre"
  /// ```
  String get permanentlyDeleteList => """Eliminar para siempre""";

  /// ```dart
  /// "¿Eliminar ${_plural(count, one: '1 lista', many: '$count listas')} para siempre?"
  /// ```
  String permanentlyDeleteListsConfirm(int count) =>
      """¿Eliminar ${_plural(count, one: '1 lista', many: '$count listas')} para siempre?""";

  /// ```dart
  /// "Lista eliminada"
  /// ```
  String get listRemoved => """Lista eliminada""";

  /// ```dart
  /// "Listas archivadas"
  /// ```
  String get archivedLists => """Listas archivadas""";

  /// ```dart
  /// "Listas archivadas"
  /// ```
  String get archivedListsTitle => """Listas archivadas""";

  /// ```dart
  /// "Las listas archivadas aparecerán aquí."
  /// ```
  String get archivedListsEmpty => """Las listas archivadas aparecerán aquí.""";

  /// ```dart
  /// "No se pudieron cargar las listas archivadas."
  /// ```
  String get failedToLoadArchivedLists =>
      """No se pudieron cargar las listas archivadas.""";

  /// ```dart
  /// "Archivar"
  /// ```
  String get archiveList => """Archivar""";

  /// ```dart
  /// "Desarchivar"
  /// ```
  String get unarchiveList => """Desarchivar""";

  /// ```dart
  /// "Lista archivada"
  /// ```
  String get listArchived => """Lista archivada""";

  /// ```dart
  /// "No se pudo archivar la lista."
  /// ```
  String get archiveListFailed => """No se pudo archivar la lista.""";

  /// ```dart
  /// "No se pudo desarchivar la lista."
  /// ```
  String get unarchiveListFailed => """No se pudo desarchivar la lista.""";

  /// ```dart
  /// "Duplicar"
  /// ```
  String get duplicateList => """Duplicar""";

  /// ```dart
  /// "Duplicar lista"
  /// ```
  String get duplicateListTitle => """Duplicar lista""";

  /// ```dart
  /// "Copia de $name"
  /// ```
  String duplicateListName(String name) => """Copia de $name""";

  /// ```dart
  /// "Marcar todos los artículos como pendientes"
  /// ```
  String get duplicateListResetDone =>
      """Marcar todos los artículos como pendientes""";

  /// ```dart
  /// "No se pudo duplicar la lista."
  /// ```
  String get duplicateListFailed => """No se pudo duplicar la lista.""";

  /// ```dart
  /// "Nueva lista"
  /// ```
  String get createList => """Nueva lista""";

  /// ```dart
  /// "Nombre de la lista"
  /// ```
  String get listName => """Nombre de la lista""";

  /// ```dart
  /// "Descripción (opcional)"
  /// ```
  String get listDescription => """Descripción (opcional)""";

  /// ```dart
  /// "Icono"
  /// ```
  String get listIcon => """Icono""";

  /// ```dart
  /// "No se pudo crear la lista."
  /// ```
  String get createListFailed => """No se pudo crear la lista.""";
  ViewItemChecklistsMessagesEs get viewItem =>
      ViewItemChecklistsMessagesEs(this);
  ItemFormChecklistsMessagesEs get itemForm =>
      ItemFormChecklistsMessagesEs(this);
  SortChecklistsMessagesEs get sort => SortChecklistsMessagesEs(this);

  /// ```dart
  /// "${_plural(count, one: '1 artículo restante', many: '$count artículos restantes')}"
  /// ```
  String itemsLeft(int count) =>
      """${_plural(count, one: '1 artículo restante', many: '$count artículos restantes')}""";

  /// ```dart
  /// "Todo listo 🎉"
  /// ```
  String get allDone => """Todo listo 🎉""";

  /// ```dart
  /// "$done de $total hechos"
  /// ```
  String listProgress(int done, int total) => """$done de $total hechos""";

  /// ```dart
  /// "Completada · $when"
  /// ```
  String completedAt(String when) => """Completada · $when""";

  /// ```dart
  /// "Ocultar tarjeta de progreso"
  /// ```
  String get hideProgressHero => """Ocultar tarjeta de progreso""";

  /// ```dart
  /// "Ordenar"
  /// ```
  String get sortTooltip => """Ordenar""";

  /// ```dart
  /// "Hechos · $count"
  /// ```
  String doneCount(int count) => """Hechos · $count""";

  /// ```dart
  /// "Total estimado:"
  /// ```
  String get estimatedTotal => """Total estimado:""";

  /// ```dart
  /// "Desmarcar todo"
  /// ```
  String get uncheckAll => """Desmarcar todo""";

  /// ```dart
  /// "¿Desmarcar todos los artículos?"
  /// ```
  String get uncheckAllConfirm => """¿Desmarcar todos los artículos?""";

  /// ```dart
  /// "Todos los artículos marcados de esta lista volverán a la lista activa."
  /// ```
  String get uncheckAllConfirmBody =>
      """Todos los artículos marcados de esta lista volverán a la lista activa.""";

  /// ```dart
  /// "${_plural(count, one: 'Se desmarcó 1 artículo', many: 'Se desmarcaron $count artículos')}"
  /// ```
  String uncheckedCount(int count) =>
      """${_plural(count, one: 'Se desmarcó 1 artículo', many: 'Se desmarcaron $count artículos')}""";

  /// ```dart
  /// "Eliminar todo"
  /// ```
  String get removeAll => """Eliminar todo""";

  /// ```dart
  /// "¿Eliminar todos los artículos marcados?"
  /// ```
  String get removeAllConfirm => """¿Eliminar todos los artículos marcados?""";

  /// ```dart
  /// "Todos los artículos marcados de esta lista se moverán a la papelera. Podrás restaurarlos después."
  /// ```
  String get removeAllConfirmBody =>
      """Todos los artículos marcados de esta lista se moverán a la papelera. Podrás restaurarlos después.""";

  /// ```dart
  /// "${_plural(count, one: 'Se eliminó 1 artículo', many: 'Se eliminaron $count artículos')}"
  /// ```
  String removedCount(int count) =>
      """${_plural(count, one: 'Se eliminó 1 artículo', many: 'Se eliminaron $count artículos')}""";

  /// ```dart
  /// "Archivar todo"
  /// ```
  String get archiveAll => """Archivar todo""";

  /// ```dart
  /// "¿Archivar todos los artículos marcados?"
  /// ```
  String get archiveAllConfirm => """¿Archivar todos los artículos marcados?""";

  /// ```dart
  /// "Todos los artículos marcados de esta lista se moverán al archivo. Podrás desarchivarlos después."
  /// ```
  String get archiveAllConfirmBody =>
      """Todos los artículos marcados de esta lista se moverán al archivo. Podrás desarchivarlos después.""";
  ResetOrderChecklistsMessagesEs get resetOrder =>
      ResetOrderChecklistsMessagesEs(this);

  /// ```dart
  /// "Agregar a $name…"
  /// ```
  String addToList(String name) => """Agregar a $name…""";

  /// ```dart
  /// "Agrega tu primer artículo…"
  /// ```
  String get addFirstItem => """Agrega tu primer artículo…""";

  /// ```dart
  /// "Nada en esta lista todavía"
  /// ```
  String get noItemsTitle => """Nada en esta lista todavía""";

  /// ```dart
  /// "Agrega tu primer artículo con la barra de abajo — configura una categoría, cantidad o programación con los chips."
  /// ```
  String get noItemsBody =>
      """Agrega tu primer artículo con la barra de abajo — configura una categoría, cantidad o programación con los chips.""";

  /// ```dart
  /// "Aún no hay listas"
  /// ```
  String get noListsTitle => """Aún no hay listas""";

  /// ```dart
  /// "Crea tu primera lista para empezar a rastrear compras, recados, tareas o cualquier cosa que tu hogar necesite tener al día."
  /// ```
  String get noListsBody =>
      """Crea tu primera lista para empezar a rastrear compras, recados, tareas o cualquier cosa que tu hogar necesite tener al día.""";

  /// ```dart
  /// "Crear tu primera lista"
  /// ```
  String get createFirstList => """Crear tu primera lista""";

  /// ```dart
  /// "Tus listas"
  /// ```
  String get yourChecklists => """Tus listas""";

  /// ```dart
  /// "${_plural(count, one: '1 lista', many: '$count listas')}"
  /// ```
  String listsCount(int count) =>
      """${_plural(count, one: '1 lista', many: '$count listas')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo', many: '$count artículos')}"
  /// ```
  String itemsSummary(int count) =>
      """${_plural(count, one: '1 artículo', many: '$count artículos')}""";

  /// ```dart
  /// "Todo listo · 0 restantes"
  /// ```
  String get allDoneSummary => """Todo listo · 0 restantes""";

  /// ```dart
  /// "Todo listo · $when"
  /// ```
  String allDoneSummaryAt(String when) => """Todo listo · $when""";

  /// ```dart
  /// "Nueva lista"
  /// ```
  String get newChecklist => """Nueva lista""";

  /// ```dart
  /// "Crear lista"
  /// ```
  String get createListButton => """Crear lista""";

  /// ```dart
  /// "Ver"
  /// ```
  String get view => """Ver""";

  /// ```dart
  /// "Ver"
  /// ```
  String get swipeView => """Ver""";

  /// ```dart
  /// "Editar"
  /// ```
  String get swipeEdit => """Editar""";

  /// ```dart
  /// "Mover"
  /// ```
  String get swipeMove => """Mover""";

  /// ```dart
  /// "Copiar"
  /// ```
  String get swipeCopy => """Copiar""";

  /// ```dart
  /// "Quitar"
  /// ```
  String get swipeDelete => """Quitar""";

  /// ```dart
  /// "Archivar"
  /// ```
  String get swipeArchive => """Archivar""";

  /// ```dart
  /// "Marcar"
  /// ```
  String get swipeCheck => """Marcar""";

  /// ```dart
  /// "Desmarcar"
  /// ```
  String get swipeUncheck => """Desmarcar""";

  /// ```dart
  /// "Tarjeta de progreso oculta"
  /// ```
  String get progressHeroHidden => """Tarjeta de progreso oculta""";

  /// ```dart
  /// "Más acciones"
  /// ```
  String get moreActions => """Más acciones""";

  /// ```dart
  /// "Color"
  /// ```
  String get listColor => """Color""";
  ListRecurrenceChecklistsMessagesEs get listRecurrence =>
      ListRecurrenceChecklistsMessagesEs(this);

  /// ```dart
  /// "Ajustes de la lista"
  /// ```
  String get listSettingsTitle => """Ajustes de la lista""";

  /// ```dart
  /// "Los ajustes de esta lista y los valores con los que empiezan los elementos nuevos"
  /// ```
  String get listSettingsBody =>
      """Los ajustes de esta lista y los valores con los que empiezan los elementos nuevos""";
  PrivacyChecklistsMessagesEs get privacy => PrivacyChecklistsMessagesEs(this);
  ItemDefaultsChecklistsMessagesEs get itemDefaults =>
      ItemDefaultsChecklistsMessagesEs(this);
  ItemTypesChecklistsMessagesEs get itemTypes =>
      ItemTypesChecklistsMessagesEs(this);
  ComposeChecklistsMessagesEs get compose => ComposeChecklistsMessagesEs(this);
  PriceChecklistsMessagesEs get price => PriceChecklistsMessagesEs(this);
  ReuseChecklistsMessagesEs get reuse => ReuseChecklistsMessagesEs(this);

  /// ```dart
  /// "Todas las listas"
  /// ```
  String get allLists => """Todas las listas""";

  /// ```dart
  /// "Elementos de todas las listas"
  /// ```
  String get allListsSubtitle => """Elementos de todas las listas""";

  /// ```dart
  /// "Añadir un elemento…"
  /// ```
  String get addToAnyList => """Añadir un elemento…""";

  /// ```dart
  /// "¿A qué lista añadir?"
  /// ```
  String get pickListTitle => """¿A qué lista añadir?""";
  MarkdownChecklistsMessagesEs get markdown =>
      MarkdownChecklistsMessagesEs(this);
}

class SearchChecklistsMessagesEs extends SearchChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const SearchChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Borrar búsqueda"
  /// ```
  String get clear => """Borrar búsqueda""";

  /// ```dart
  /// "Opciones de búsqueda"
  /// ```
  String get options => """Opciones de búsqueda""";

  /// ```dart
  /// "Incluir archivados"
  /// ```
  String get includeArchived => """Incluir archivados""";

  /// ```dart
  /// "Buscar en todas las listas"
  /// ```
  String get allLists => """Buscar en todas las listas""";

  /// ```dart
  /// "Buscar en todos los inventarios"
  /// ```
  String get allInventories => """Buscar en todos los inventarios""";

  /// ```dart
  /// "Archivados"
  /// ```
  String get archived => """Archivados""";

  /// ```dart
  /// "Sin coincidencias para ${operator}"
  /// ```
  String noMatch(String operator) => """Sin coincidencias para ${operator}""";
  OperatorsSearchChecklistsMessagesEs get operators =>
      OperatorsSearchChecklistsMessagesEs(this);
}

class OperatorsSearchChecklistsMessagesEs
    extends OperatorsSearchChecklistsMessages {
  final SearchChecklistsMessagesEs _parent;
  const OperatorsSearchChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "cat"
  /// ```
  String get category => """cat""";

  /// ```dart
  /// "etiqueta"
  /// ```
  String get label => """etiqueta""";

  /// ```dart
  /// "tienda"
  /// ```
  String get store => """tienda""";

  /// ```dart
  /// "lista"
  /// ```
  String get list => """lista""";

  /// ```dart
  /// "es"
  /// ```
  String get isKeyword => """es""";

  /// ```dart
  /// "archivado"
  /// ```
  String get archived => """archivado""";

  /// ```dart
  /// "sí"
  /// ```
  String get yes => """sí""";

  /// ```dart
  /// "no"
  /// ```
  String get no => """no""";
}

class BarcodeChecklistsMessagesEs extends BarcodeChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const BarcodeChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Escanear código de barras"
  /// ```
  String get scan => """Escanear código de barras""";

  /// ```dart
  /// "Escanear código de barras"
  /// ```
  String get scanTitle => """Escanear código de barras""";

  /// ```dart
  /// "Apunta la cámara a un código de barras de producto"
  /// ```
  String get scanInstructions =>
      """Apunta la cámara a un código de barras de producto""";

  /// ```dart
  /// "Alternar flash"
  /// ```
  String get torch => """Alternar flash""";

  /// ```dart
  /// "Introducir manualmente"
  /// ```
  String get enterManually => """Introducir manualmente""";

  /// ```dart
  /// "Introducir código de barras"
  /// ```
  String get manualTitle => """Introducir código de barras""";

  /// ```dart
  /// "Número de código de barras"
  /// ```
  String get manualHint => """Número de código de barras""";

  /// ```dart
  /// "Eso no parece un código de barras válido"
  /// ```
  String get invalidBarcode => """Eso no parece un código de barras válido""";

  /// ```dart
  /// "No se encontró información de producto para ese código de barras"
  /// ```
  String get notFound =>
      """No se encontró información de producto para ese código de barras""";

  /// ```dart
  /// "Productos proporcionados por ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} y ${linkStart}Open Products Facts${linkEnd}, bases de datos comunitarias externas que Pantry no posee ni controla."
  /// ```
  String disclaimer(String linkStart, String linkEnd) =>
      """Productos proporcionados por ${linkStart}Open Food Facts${linkEnd}, ${linkStart}Open Beauty Facts${linkEnd} y ${linkStart}Open Products Facts${linkEnd}, bases de datos comunitarias externas que Pantry no posee ni controla.""";
}

class FiltersChecklistsMessagesEs extends FiltersChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const FiltersChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Borrar filtros"
  /// ```
  String get clear => """Borrar filtros""";

  /// ```dart
  /// "Listas"
  /// ```
  String get lists => """Listas""";

  /// ```dart
  /// "Categorías"
  /// ```
  String get categories => """Categorías""";

  /// ```dart
  /// "Tiendas"
  /// ```
  String get stores => """Tiendas""";

  /// ```dart
  /// "Etiquetas"
  /// ```
  String get labels => """Etiquetas""";

  /// ```dart
  /// "Todas las listas"
  /// ```
  String get allLists => """Todas las listas""";

  /// ```dart
  /// "Todas las categorías"
  /// ```
  String get allCategories => """Todas las categorías""";

  /// ```dart
  /// "Todas las tiendas"
  /// ```
  String get allStores => """Todas las tiendas""";

  /// ```dart
  /// "Todas las etiquetas"
  /// ```
  String get allLabels => """Todas las etiquetas""";

  /// ```dart
  /// "Sin categoría"
  /// ```
  String get noCategory => """Sin categoría""";

  /// ```dart
  /// "Sin tienda"
  /// ```
  String get noStores => """Sin tienda""";

  /// ```dart
  /// "Sin etiqueta"
  /// ```
  String get noLabels => """Sin etiqueta""";

  /// ```dart
  /// "Precio"
  /// ```
  String get price => """Precio""";

  /// ```dart
  /// "Cualquier moneda"
  /// ```
  String get anyCurrency => """Cualquier moneda""";
}

class TasksSyncChecklistsMessagesEs extends TasksSyncChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const TasksSyncChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Sincronizar con Tareas …"
  /// ```
  String get menuAction => """Sincronizar con Tareas …""";

  /// ```dart
  /// "Sincronizar con Tareas"
  /// ```
  String get title => """Sincronizar con Tareas""";

  /// ```dart
  /// "Los elementos de esta lista aparecen en Nextcloud Tareas y en cualquier app de tareas conectada a tu cuenta. Solo tú los ves; otros miembros pueden activarlo para sí mismos."
  /// ```
  String get hint =>
      """Los elementos de esta lista aparecen en Nextcloud Tareas y en cualquier app de tareas conectada a tu cuenta. Solo tú los ves; otros miembros pueden activarlo para sí mismos.""";

  /// ```dart
  /// "La lista de tareas con la que se sincronizaba esta lista ya no existe o no se puede modificar. Elige otra."
  /// ```
  String get taskListGone =>
      """La lista de tareas con la que se sincronizaba esta lista ya no existe o no se puede modificar. Elige otra.""";

  /// ```dart
  /// "Lista de tareas"
  /// ```
  String get taskList => """Lista de tareas""";

  /// ```dart
  /// "Nueva lista de tareas"
  /// ```
  String get newTaskList => """Nueva lista de tareas""";

  /// ```dart
  /// "Nombre de la nueva lista de tareas"
  /// ```
  String get newName => """Nombre de la nueva lista de tareas""";

  /// ```dart
  /// "Elementos a sincronizar"
  /// ```
  String get scope => """Elementos a sincronizar""";

  /// ```dart
  /// "Todos los elementos"
  /// ```
  String get scopeAll => """Todos los elementos""";

  /// ```dart
  /// "Solo elementos programados"
  /// ```
  String get scopeScheduled => """Solo elementos programados""";

  /// ```dart
  /// "Activar"
  /// ```
  String get turnOn => """Activar""";

  /// ```dart
  /// "Guardar"
  /// ```
  String get save => """Guardar""";

  /// ```dart
  /// "Cancelar"
  /// ```
  String get cancel => """Cancelar""";

  /// ```dart
  /// "Desactivar"
  /// ```
  String get turnOff => """Desactivar""";

  /// ```dart
  /// "Atrás"
  /// ```
  String get back => """Atrás""";

  /// ```dart
  /// "¿Qué debe pasar con las tareas sincronizadas?"
  /// ```
  String get offQuestion => """¿Qué debe pasar con las tareas sincronizadas?""";

  /// ```dart
  /// "Quitar las tareas sincronizadas"
  /// ```
  String get removeTasks => """Quitar las tareas sincronizadas""";

  /// ```dart
  /// "Conservarlas como tareas normales"
  /// ```
  String get keepTasks => """Conservarlas como tareas normales""";

  /// ```dart
  /// "Las tareas se quitan de Tareas. Una lista de tareas creada por Pantry también se quita cuando queda vacía."
  /// ```
  String get removeTasksHint =>
      """Las tareas se quitan de Tareas. Una lista de tareas creada por Pantry también se quita cuando queda vacía.""";

  /// ```dart
  /// "Las tareas se quedan en Tareas como tuyas. Los cambios en Pantry ya no les llegan, y sus cambios ya no llegan a Pantry."
  /// ```
  String get keepTasksHint =>
      """Las tareas se quedan en Tareas como tuyas. Los cambios en Pantry ya no les llegan, y sus cambios ya no llegan a Pantry.""";

  /// ```dart
  /// "La sincronización con Tareas está activada"
  /// ```
  String get turnedOn => """La sincronización con Tareas está activada""";

  /// ```dart
  /// "La sincronización con Tareas está desactivada"
  /// ```
  String get turnedOff => """La sincronización con Tareas está desactivada""";

  /// ```dart
  /// "No se pudieron cargar tus listas de tareas."
  /// ```
  String get loadFailed => """No se pudieron cargar tus listas de tareas.""";

  /// ```dart
  /// "No se pudo actualizar la sincronización con Tareas."
  /// ```
  String get saveFailed =>
      """No se pudo actualizar la sincronización con Tareas.""";

  /// ```dart
  /// "Sincronizar con Tareas"
  /// ```
  String get syncToTasks => """Sincronizar con Tareas""";

  /// ```dart
  /// "A Tareas"
  /// ```
  String get swipeSyncToTasks => """A Tareas""";

  /// ```dart
  /// "«$name» vuelve a estar en tus Tareas"
  /// ```
  String relinked(String name) => """«$name» vuelve a estar en tus Tareas""";

  /// ```dart
  /// "No se pudo sincronizar el elemento con Tareas."
  /// ```
  String get relinkFailed =>
      """No se pudo sincronizar el elemento con Tareas.""";
}

class MenuChecklistsMessagesEs extends MenuChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const MenuChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Orden y vista"
  /// ```
  String get sortAndView => """Orden y vista""";

  /// ```dart
  /// "Más ajustes de visualización…"
  /// ```
  String get moreDisplaySettings => """Más ajustes de visualización…""";

  /// ```dart
  /// "Gestionar"
  /// ```
  String get manage => """Gestionar""";

  /// ```dart
  /// "Lista"
  /// ```
  String get list => """Lista""";

  /// ```dart
  /// "Compras"
  /// ```
  String get shopping => """Compras""";

  /// ```dart
  /// "Desarrollador"
  /// ```
  String get developer => """Desarrollador""";
}

class BatchChecklistsMessagesEs extends BatchChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const BatchChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "${_plural(count, one: '1 seleccionado', many: '$count seleccionados')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 seleccionado', many: '$count seleccionados')}""";

  /// ```dart
  /// "Mover artículos a"
  /// ```
  String get moveTitle => """Mover artículos a""";

  /// ```dart
  /// "Copiar artículos a"
  /// ```
  String get copyTitle => """Copiar artículos a""";

  /// ```dart
  /// "Establecer categoría"
  /// ```
  String get categoryTitle => """Establecer categoría""";

  /// ```dart
  /// "Establecer tiendas"
  /// ```
  String get storesTitle => """Establecer tiendas""";

  /// ```dart
  /// "Establecer etiquetas"
  /// ```
  String get labelsTitle => """Establecer etiquetas""";

  /// ```dart
  /// "Sin categoría"
  /// ```
  String get clearCategory => """Sin categoría""";

  /// ```dart
  /// "Los artículos seleccionados están en listas distintas que no comparten categorías."
  /// ```
  String get noSharedCategories =>
      """Los artículos seleccionados están en listas distintas que no comparten categorías.""";

  /// ```dart
  /// "Los artículos seleccionados están en listas distintas que no comparten etiquetas."
  /// ```
  String get noSharedLabels =>
      """Los artículos seleccionados están en listas distintas que no comparten etiquetas.""";

  /// ```dart
  /// "Mover"
  /// ```
  String get move => """Mover""";

  /// ```dart
  /// "Copiar"
  /// ```
  String get copy => """Copiar""";

  /// ```dart
  /// "Categoría"
  /// ```
  String get category => """Categoría""";

  /// ```dart
  /// "Tiendas"
  /// ```
  String get stores => """Tiendas""";

  /// ```dart
  /// "Etiquetas"
  /// ```
  String get labels => """Etiquetas""";

  /// ```dart
  /// "Eliminar"
  /// ```
  String get delete => """Eliminar""";

  /// ```dart
  /// "Archivar"
  /// ```
  String get archive => """Archivar""";

  /// ```dart
  /// "Desarchivar"
  /// ```
  String get unarchive => """Desarchivar""";

  /// ```dart
  /// "¿Eliminar artículos?"
  /// ```
  String get deleteConfirmTitle => """¿Eliminar artículos?""";

  /// ```dart
  /// "${_plural(count, one: '¿Eliminar 1 artículo seleccionado? Puedes restaurarlo desde la papelera.', many: '¿Eliminar $count artículos seleccionados? Puedes restaurarlos desde la papelera.')}"
  /// ```
  String deleteConfirmBody(int count) =>
      """${_plural(count, one: '¿Eliminar 1 artículo seleccionado? Puedes restaurarlo desde la papelera.', many: '¿Eliminar $count artículos seleccionados? Puedes restaurarlos desde la papelera.')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo movido', many: '$count artículos movidos')}"
  /// ```
  String moved(int count) =>
      """${_plural(count, one: '1 artículo movido', many: '$count artículos movidos')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo copiado', many: '$count artículos copiados')}"
  /// ```
  String copied(int count) =>
      """${_plural(count, one: '1 artículo copiado', many: '$count artículos copiados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo eliminado', many: '$count artículos eliminados')}"
  /// ```
  String deleted(int count) =>
      """${_plural(count, one: '1 artículo eliminado', many: '$count artículos eliminados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo restaurado', many: '$count artículos restaurados')}"
  /// ```
  String restored(int count) =>
      """${_plural(count, one: '1 artículo restaurado', many: '$count artículos restaurados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo archivado', many: '$count artículos archivados')}"
  /// ```
  String archived(int count) =>
      """${_plural(count, one: '1 artículo archivado', many: '$count artículos archivados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo desarchivado', many: '$count artículos desarchivados')}"
  /// ```
  String unarchived(int count) =>
      """${_plural(count, one: '1 artículo desarchivado', many: '$count artículos desarchivados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo actualizado', many: '$count artículos actualizados')}"
  /// ```
  String categorySet(int count) =>
      """${_plural(count, one: '1 artículo actualizado', many: '$count artículos actualizados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo actualizado', many: '$count artículos actualizados')}"
  /// ```
  String storesSet(int count) =>
      """${_plural(count, one: '1 artículo actualizado', many: '$count artículos actualizados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo actualizado', many: '$count artículos actualizados')}"
  /// ```
  String labelsSet(int count) =>
      """${_plural(count, one: '1 artículo actualizado', many: '$count artículos actualizados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 omitido', many: '$count omitidos')}"
  /// ```
  String skipped(int count) =>
      """${_plural(count, one: '1 omitido', many: '$count omitidos')}""";

  /// ```dart
  /// "Algo salió mal. Inténtalo de nuevo."
  /// ```
  String get failed => """Algo salió mal. Inténtalo de nuevo.""";
}

class ViewItemChecklistsMessagesEs extends ViewItemChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const ViewItemChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Cantidad:"
  /// ```
  String get quantity => """Cantidad:""";

  /// ```dart
  /// "Categoría:"
  /// ```
  String get category => """Categoría:""";

  /// ```dart
  /// "Recurrencia:"
  /// ```
  String get recurrence => """Recurrencia:""";

  /// ```dart
  /// "Próximo vencimiento:"
  /// ```
  String get nextDue => """Próximo vencimiento:""";

  /// ```dart
  /// "Próximo vencimiento (desde finalización):"
  /// ```
  String get nextDueFromCompletion =>
      """Próximo vencimiento (desde finalización):""";

  /// ```dart
  /// "Vencido"
  /// ```
  String get overdue => """Vencido""";

  /// ```dart
  /// "Cantidad"
  /// ```
  String get quantityLabel => """Cantidad""";

  /// ```dart
  /// "Recurrencia"
  /// ```
  String get typeLabel => """Recurrencia""";

  /// ```dart
  /// "Precio"
  /// ```
  String get priceLabel => """Precio""";

  /// ```dart
  /// "Código de barras"
  /// ```
  String get barcodeLabel => """Código de barras""";

  /// ```dart
  /// "Descripción"
  /// ```
  String get descriptionLabel => """Descripción""";

  /// ```dart
  /// "Sin descripción."
  /// ```
  String get noDescription => """Sin descripción.""";

  /// ```dart
  /// "Añadido por $name · $time"
  /// ```
  String addedByMeta(String name, String time) =>
      """Añadido por $name · $time""";

  /// ```dart
  /// "Añadido por ti · $time"
  /// ```
  String addedByYouMeta(String time) => """Añadido por ti · $time""";

  /// ```dart
  /// "Añadido $time"
  /// ```
  String addedMeta(String time) => """Añadido $time""";

  /// ```dart
  /// "Completado por $name · $time"
  /// ```
  String doneByMeta(String name, String time) =>
      """Completado por $name · $time""";

  /// ```dart
  /// "Completado por ti · $time"
  /// ```
  String doneByYouMeta(String time) => """Completado por ti · $time""";

  /// ```dart
  /// "Completado $time"
  /// ```
  String doneMeta(String time) => """Completado $time""";

  /// ```dart
  /// "ahora mismo"
  /// ```
  String get relJustNow => """ahora mismo""";

  /// ```dart
  /// "hoy"
  /// ```
  String get relToday => """hoy""";

  /// ```dart
  /// "ayer"
  /// ```
  String get relYesterday => """ayer""";

  /// ```dart
  /// "hace $n días"
  /// ```
  String relDaysAgo(int n) => """hace $n días""";

  /// ```dart
  /// "${_plural(n, one: 'hace 1 semana', many: 'hace $n semanas')}"
  /// ```
  String relWeeksAgo(int n) =>
      """${_plural(n, one: 'hace 1 semana', many: 'hace $n semanas')}""";

  /// ```dart
  /// "${_plural(n, one: 'hace 1 mes', many: 'hace $n meses')}"
  /// ```
  String relMonthsAgo(int n) =>
      """${_plural(n, one: 'hace 1 mes', many: 'hace $n meses')}""";

  /// ```dart
  /// "${_plural(n, one: 'hace 1 año', many: 'hace $n años')}"
  /// ```
  String relYearsAgo(int n) =>
      """${_plural(n, one: 'hace 1 año', many: 'hace $n años')}""";
}

class ItemFormChecklistsMessagesEs extends ItemFormChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const ItemFormChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Agregar artículo"
  /// ```
  String get addTitle => """Agregar artículo""";

  /// ```dart
  /// "Añadir detalles"
  /// ```
  String get addDetails => """Añadir detalles""";

  /// ```dart
  /// "Editar artículo"
  /// ```
  String get editTitle => """Editar artículo""";

  /// ```dart
  /// "Nombre del artículo"
  /// ```
  String get name => """Nombre del artículo""";

  /// ```dart
  /// "Descripción"
  /// ```
  String get description => """Descripción""";

  /// ```dart
  /// "Cantidad"
  /// ```
  String get quantity => """Cantidad""";

  /// ```dart
  /// "Categoría"
  /// ```
  String get category => """Categoría""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get noCategory => """Ninguna""";

  /// ```dart
  /// "No hay categorías disponibles."
  /// ```
  String get noCategories => """No hay categorías disponibles.""";

  /// ```dart
  /// "Nueva categoría"
  /// ```
  String get createCategory => """Nueva categoría""";

  /// ```dart
  /// "Nombre"
  /// ```
  String get categoryName => """Nombre""";

  /// ```dart
  /// "Icono"
  /// ```
  String get categoryIcon => """Icono""";

  /// ```dart
  /// "Color"
  /// ```
  String get categoryColor => """Color""";

  /// ```dart
  /// "Categoría creada."
  /// ```
  String get categoryCreated => """Categoría creada.""";

  /// ```dart
  /// "No se pudo crear la categoría."
  /// ```
  String get categoryCreateFailed => """No se pudo crear la categoría.""";

  /// ```dart
  /// "Tiendas"
  /// ```
  String get stores => """Tiendas""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get noStores => """Ninguna""";

  /// ```dart
  /// "Nueva tienda"
  /// ```
  String get createStore => """Nueva tienda""";

  /// ```dart
  /// "Cambiar"
  /// ```
  String get storesChange => """Cambiar""";

  /// ```dart
  /// "Elegir"
  /// ```
  String get storesPick => """Elegir""";

  /// ```dart
  /// "Etiquetas"
  /// ```
  String get labels => """Etiquetas""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get noLabels => """Ninguna""";

  /// ```dart
  /// "Nueva etiqueta"
  /// ```
  String get createLabel => """Nueva etiqueta""";

  /// ```dart
  /// "Cambiar"
  /// ```
  String get labelsChange => """Cambiar""";

  /// ```dart
  /// "Elegir"
  /// ```
  String get labelsPick => """Elegir""";

  /// ```dart
  /// "Repetir"
  /// ```
  String get repeat => """Repetir""";

  /// ```dart
  /// "Una vez"
  /// ```
  String get once => """Una vez""";

  /// ```dart
  /// "Eliminar este artículo cuando se marque como hecho."
  /// ```
  String get onceDescription =>
      """Eliminar este artículo cuando se marque como hecho.""";

  /// ```dart
  /// "Imagen"
  /// ```
  String get image => """Imagen""";

  /// ```dart
  /// "Código de barras"
  /// ```
  String get barcode => """Código de barras""";

  /// ```dart
  /// "p. ej. 0062338016108"
  /// ```
  String get barcodeHint => """p. ej. 0062338016108""";

  /// ```dart
  /// "Agregar imagen"
  /// ```
  String get addImage => """Agregar imagen""";

  /// ```dart
  /// "Tomar foto"
  /// ```
  String get takePhoto => """Tomar foto""";

  /// ```dart
  /// "Del dispositivo"
  /// ```
  String get fromDevice => """Del dispositivo""";

  /// ```dart
  /// "Del ordenador"
  /// ```
  String get fromComputer => """Del ordenador""";

  /// ```dart
  /// "De Nextcloud"
  /// ```
  String get fromNextcloud => """De Nextcloud""";

  /// ```dart
  /// "Reemplazar"
  /// ```
  String get replaceImage => """Reemplazar""";

  /// ```dart
  /// "Eliminar"
  /// ```
  String get removeImage => """Eliminar""";

  /// ```dart
  /// "Sin conexión: la imagen se adjuntará cuando vuelvas a estar en línea."
  /// ```
  String get imageQueuedOffline =>
      """Sin conexión: la imagen se adjuntará cuando vuelvas a estar en línea.""";

  /// ```dart
  /// "No se pudo guardar el artículo."
  /// ```
  String get saveFailed => """No se pudo guardar el artículo.""";

  /// ```dart
  /// "No se pudo eliminar el artículo."
  /// ```
  String get deleteFailed => """No se pudo eliminar el artículo.""";

  /// ```dart
  /// "¿Eliminar este artículo?"
  /// ```
  String get deleteConfirm => """¿Eliminar este artículo?""";

  /// ```dart
  /// "Guardar cambios"
  /// ```
  String get save => """Guardar cambios""";

  /// ```dart
  /// "Añadir una descripción (opcional)"
  /// ```
  String get descHint => """Añadir una descripción (opcional)""";

  /// ```dart
  /// "Cambiar"
  /// ```
  String get categoryChange => """Cambiar""";

  /// ```dart
  /// "Elige una"
  /// ```
  String get categoryPick => """Elige una""";

  /// ```dart
  /// "Artículo sin título"
  /// ```
  String get untitledItem => """Artículo sin título""";

  /// ```dart
  /// "Artículo recurrente"
  /// ```
  String get typeStaple => """Artículo recurrente""";

  /// ```dart
  /// "Artículo único"
  /// ```
  String get typeOnce => """Artículo único""";

  /// ```dart
  /// "Recurrente"
  /// ```
  String get typeRecurring => """Recurrente""";
}

class SortChecklistsMessagesEs extends SortChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const SortChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Más recientes"
  /// ```
  String get newestFirst => """Más recientes""";

  /// ```dart
  /// "Más antiguos"
  /// ```
  String get oldestFirst => """Más antiguos""";

  /// ```dart
  /// "Nombre A–Z"
  /// ```
  String get nameAZ => """Nombre A–Z""";

  /// ```dart
  /// "Nombre Z–A"
  /// ```
  String get nameZA => """Nombre Z–A""";

  /// ```dart
  /// "Por categoría"
  /// ```
  String get category => """Por categoría""";

  /// ```dart
  /// "Por tienda"
  /// ```
  String get store => """Por tienda""";

  /// ```dart
  /// "Personalizado"
  /// ```
  String get custom => """Personalizado""";
}

class ResetOrderChecklistsMessagesEs extends ResetOrderChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const ResetOrderChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Restablecer orden personalizado…"
  /// ```
  String get menuLabel => """Restablecer orden personalizado…""";

  /// ```dart
  /// "Restablecer orden personalizado a…"
  /// ```
  String get pickTitle => """Restablecer orden personalizado a…""";

  /// ```dart
  /// "¿Restablecer orden personalizado?"
  /// ```
  String get confirmTitle => """¿Restablecer orden personalizado?""";

  /// ```dart
  /// "Esto sobrescribe el orden personalizado actual de esta lista. Puedes reordenar los artículos después."
  /// ```
  String get confirmBody =>
      """Esto sobrescribe el orden personalizado actual de esta lista. Puedes reordenar los artículos después.""";

  /// ```dart
  /// "Restablecer orden"
  /// ```
  String get action => """Restablecer orden""";

  /// ```dart
  /// "Orden personalizado restablecido"
  /// ```
  String get success => """Orden personalizado restablecido""";

  /// ```dart
  /// "Fecha de adición"
  /// ```
  String get basisDateAdded => """Fecha de adición""";

  /// ```dart
  /// "Nombre A–Z"
  /// ```
  String get basisNameAsc => """Nombre A–Z""";

  /// ```dart
  /// "Nombre Z–A"
  /// ```
  String get basisNameDesc => """Nombre Z–A""";
}

class ListRecurrenceChecklistsMessagesEs
    extends ListRecurrenceChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const ListRecurrenceChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Recurrencia predeterminada"
  /// ```
  String get label => """Recurrencia predeterminada""";

  /// ```dart
  /// "Recordar la última"
  /// ```
  String get remember => """Recordar la última""";

  /// ```dart
  /// "Los artículos nuevos empiezan con la misma recurrencia que el último artículo añadido a esta lista."
  /// ```
  String get rememberHint =>
      """Los artículos nuevos empiezan con la misma recurrencia que el último artículo añadido a esta lista.""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get none => """Ninguna""";

  /// ```dart
  /// "Los artículos nuevos permanecen en la lista después de completarlos."
  /// ```
  String get noneHint =>
      """Los artículos nuevos permanecen en la lista después de completarlos.""";

  /// ```dart
  /// "Una vez"
  /// ```
  String get once => """Una vez""";

  /// ```dart
  /// "Los artículos nuevos se eliminan de la lista al completarlos."
  /// ```
  String get onceHint =>
      """Los artículos nuevos se eliminan de la lista al completarlos.""";

  /// ```dart
  /// "Recurrente"
  /// ```
  String get recurring => """Recurrente""";

  /// ```dart
  /// "Los artículos nuevos vuelven según el horario de abajo."
  /// ```
  String get recurringHint =>
      """Los artículos nuevos vuelven según el horario de abajo.""";
}

class PrivacyChecklistsMessagesEs extends PrivacyChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const PrivacyChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Privada"
  /// ```
  String get label => """Privada""";

  /// ```dart
  /// "Solo tú y las personas con las que la compartas pueden verla. Los administradores de la casa tampoco pueden verla."
  /// ```
  String get hint =>
      """Solo tú y las personas con las que la compartas pueden verla. Los administradores de la casa tampoco pueden verla.""";

  /// ```dart
  /// "La lista pasa a ser tuya. Los demás pierden el acceso a menos que la compartas con ellos."
  /// ```
  String get takeoverHint =>
      """La lista pasa a ser tuya. Los demás pierden el acceso a menos que la compartas con ellos.""";

  /// ```dart
  /// "Privada: solo su propietario y las personas con las que la comparte pueden verla"
  /// ```
  String get badge =>
      """Privada: solo su propietario y las personas con las que la comparte pueden verla""";

  /// ```dart
  /// "Dar a"
  /// ```
  String get giveTo => """Dar a""";

  /// ```dart
  /// "Elige un miembro"
  /// ```
  String get giveToPlaceholder => """Elige un miembro""";

  /// ```dart
  /// "Pasa a ser su propietario. Pierdes el acceso a menos que te la comparta."
  /// ```
  String get giveToPrivateHint =>
      """Pasa a ser su propietario. Pierdes el acceso a menos que te la comparta.""";

  /// ```dart
  /// "La lista pasa a ser privada para esa persona. Los demás, tú incluido, pierden el acceso a menos que la comparta."
  /// ```
  String get giveToHouseHint =>
      """La lista pasa a ser privada para esa persona. Los demás, tú incluido, pierden el acceso a menos que la comparta.""";

  /// ```dart
  /// "No dársela a nadie"
  /// ```
  String get keepOwner => """No dársela a nadie""";

  /// ```dart
  /// "No se pudo cambiar quién puede ver esta lista"
  /// ```
  String get changeFailed =>
      """No se pudo cambiar quién puede ver esta lista""";

  /// ```dart
  /// "No se pudo dar esta lista"
  /// ```
  String get giveFailed => """No se pudo dar esta lista""";

  /// ```dart
  /// "Ahora ${name} es propietario de esta lista"
  /// ```
  String given(String name) => """Ahora ${name} es propietario de esta lista""";
}

class ItemDefaultsChecklistsMessagesEs extends ItemDefaultsChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const ItemDefaultsChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Valores predeterminados de artículos"
  /// ```
  String get title => """Valores predeterminados de artículos""";

  /// ```dart
  /// "Los artículos nuevos de esta lista empiezan con estos valores."
  /// ```
  String get intro =>
      """Los artículos nuevos de esta lista empiezan con estos valores.""";

  /// ```dart
  /// "Solo quien puede editar esta lista puede cambiar sus valores predeterminados."
  /// ```
  String get readOnly =>
      """Solo quien puede editar esta lista puede cambiar sus valores predeterminados.""";

  /// ```dart
  /// "Editar valores predeterminados"
  /// ```
  String get edit => """Editar valores predeterminados""";

  /// ```dart
  /// "Sin definir"
  /// ```
  String get modeNone => """Sin definir""";

  /// ```dart
  /// "Fijo"
  /// ```
  String get modeFixed => """Fijo""";

  /// ```dart
  /// "Recordar el último"
  /// ```
  String get modeRemember => """Recordar el último""";

  /// ```dart
  /// "Predeterminado del campo"
  /// ```
  String get modeFieldDefault => """Predeterminado del campo""";

  /// ```dart
  /// "Los artículos nuevos empiezan sin valor."
  /// ```
  String get noneHint => """Los artículos nuevos empiezan sin valor.""";

  /// ```dart
  /// "Los artículos nuevos siempre empiezan con el valor de abajo."
  /// ```
  String get fixedHint =>
      """Los artículos nuevos siempre empiezan con el valor de abajo.""";

  /// ```dart
  /// "Los artículos nuevos empiezan con el valor del último artículo añadido a esta lista."
  /// ```
  String get rememberHint =>
      """Los artículos nuevos empiezan con el valor del último artículo añadido a esta lista.""";

  /// ```dart
  /// "${field}: último usado"
  /// ```
  String lastUsed(String field) => """${field}: último usado""";

  /// ```dart
  /// "Usa el predeterminado del campo: ${value}"
  /// ```
  String inheritValue(String value) =>
      """Usa el predeterminado del campo: ${value}""";

  /// ```dart
  /// "Usa el predeterminado del campo, que está vacío."
  /// ```
  String get inheritEmpty =>
      """Usa el predeterminado del campo, que está vacío.""";

  /// ```dart
  /// "${_plural(count, one: 'En 1 día', many: 'En ${count} días')}"
  /// ```
  String inDays(int count) =>
      """${_plural(count, one: 'En 1 día', many: 'En ${count} días')}""";

  /// ```dart
  /// "${_plural(count, one: '1 campo definido', many: '${count} campos definidos')}"
  /// ```
  String fieldsSet(int count) =>
      """${_plural(count, one: '1 campo definido', many: '${count} campos definidos')}""";

  /// ```dart
  /// "Marcado"
  /// ```
  String get checked => """Marcado""";
}

class ItemTypesChecklistsMessagesEs extends ItemTypesChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const ItemTypesChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Recurrencia"
  /// ```
  String get label => """Recurrencia""";

  /// ```dart
  /// "Habitual"
  /// ```
  String get staple => """Habitual""";

  /// ```dart
  /// "Permanece en la lista después de completarlo"
  /// ```
  String get stapleBody => """Permanece en la lista después de completarlo""";

  /// ```dart
  /// "Una vez"
  /// ```
  String get onceTime => """Una vez""";

  /// ```dart
  /// "Se elimina al completarlo"
  /// ```
  String get onceTimeBody => """Se elimina al completarlo""";

  /// ```dart
  /// "Recurrente"
  /// ```
  String get recurring => """Recurrente""";

  /// ```dart
  /// "Vuelve según un horario"
  /// ```
  String get recurringBody => """Vuelve según un horario""";

  /// ```dart
  /// "Semanal"
  /// ```
  String get weekly => """Semanal""";

  /// ```dart
  /// "Cada $n sem"
  /// ```
  String everyNWeeks(int n) => """Cada $n sem""";
}

class ComposeChecklistsMessagesEs extends ComposeChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const ComposeChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Abrir el formulario completo"
  /// ```
  String get expand => """Abrir el formulario completo""";

  /// ```dart
  /// "Categoría"
  /// ```
  String get chipCategory => """Categoría""";

  /// ```dart
  /// "Tiendas"
  /// ```
  String get chipStore => """Tiendas""";

  /// ```dart
  /// "Etiquetas"
  /// ```
  String get chipLabel => """Etiquetas""";

  /// ```dart
  /// "Cantidad"
  /// ```
  String get chipQuantity => """Cantidad""";

  /// ```dart
  /// "Recurrencia"
  /// ```
  String get chipType => """Recurrencia""";

  /// ```dart
  /// "Imagen"
  /// ```
  String get chipImage => """Imagen""";

  /// ```dart
  /// "Descripción"
  /// ```
  String get chipDescription => """Descripción""";

  /// ```dart
  /// "Notas, instrucciones, enlaces…"
  /// ```
  String get descHint => """Notas, instrucciones, enlaces…""";

  /// ```dart
  /// "p. ej. 2 L, 500 g"
  /// ```
  String get qtyHint => """p. ej. 2 L, 500 g""";

  /// ```dart
  /// "＋ / − cambian el número y mantienen la unidad."
  /// ```
  String get qtyStepperHelp =>
      """＋ / − cambian el número y mantienen la unidad.""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get none => """Ninguna""";

  /// ```dart
  /// "Cada"
  /// ```
  String get every => """Cada""";

  /// ```dart
  /// "semana"
  /// ```
  String get week => """semana""";

  /// ```dart
  /// "semanas"
  /// ```
  String get weeks => """semanas""";

  /// ```dart
  /// "Lista"
  /// ```
  String get chipTargetList => """Lista""";

  /// ```dart
  /// "Elige una lista"
  /// ```
  String get pickTargetList => """Elige una lista""";

  /// ```dart
  /// "Varios"
  /// ```
  String get multiple => """Varios""";

  /// ```dart
  /// "Separa los elementos con saltos de línea"
  /// ```
  String get multipleHint => """Separa los elementos con saltos de línea""";

  /// ```dart
  /// "Sugerido"
  /// ```
  String get suggested => """Sugerido""";

  /// ```dart
  /// "Quitar sugerencia"
  /// ```
  String get dropSuggestion => """Quitar sugerencia""";
}

class PriceChecklistsMessagesEs extends PriceChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const PriceChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Precio"
  /// ```
  String get label => """Precio""";

  /// ```dart
  /// "Fijo"
  /// ```
  String get set => """Fijo""";

  /// ```dart
  /// "Rango"
  /// ```
  String get range => """Rango""";

  /// ```dart
  /// "Importe"
  /// ```
  String get amount => """Importe""";

  /// ```dart
  /// "Mín"
  /// ```
  String get min => """Mín""";

  /// ```dart
  /// "Máx"
  /// ```
  String get max => """Máx""";

  /// ```dart
  /// "Moneda"
  /// ```
  String get currency => """Moneda""";

  /// ```dart
  /// "Borrar precio"
  /// ```
  String get clear => """Borrar precio""";

  /// ```dart
  /// "Cualquier tienda"
  /// ```
  String get anyStore => """Cualquier tienda""";

  /// ```dart
  /// "Tienda"
  /// ```
  String get store => """Tienda""";

  /// ```dart
  /// "Añadir precio"
  /// ```
  String get addPrice => """Añadir precio""";

  /// ```dart
  /// "Quitar precio"
  /// ```
  String get removePrice => """Quitar precio""";
}

class ReuseChecklistsMessagesEs extends ReuseChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const ReuseChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "El artículo ya existe"
  /// ```
  String get dialogTitle => """El artículo ya existe""";

  /// ```dart
  /// "Ya existe un artículo llamado "$name" en esta lista. ¿Reutilizarlo en lugar de añadir uno nuevo?"
  /// ```
  String dialogBody(String name) =>
      """Ya existe un artículo llamado "$name" en esta lista. ¿Reutilizarlo en lugar de añadir uno nuevo?""";

  /// ```dart
  /// "Reutilizar existente"
  /// ```
  String get reuseExisting => """Reutilizar existente""";

  /// ```dart
  /// "Añadir de todos modos"
  /// ```
  String get addAnyway => """Añadir de todos modos""";

  /// ```dart
  /// "Se reutilizó el artículo existente “$name”"
  /// ```
  String reusedSnack(String name) =>
      """Se reutilizó el artículo existente “$name”""";

  /// ```dart
  /// "Ya en esta lista"
  /// ```
  String get suggestionsHeader => """Ya en esta lista""";

  /// ```dart
  /// "Archivado"
  /// ```
  String get archivedBadge => """Archivado""";

  /// ```dart
  /// "Ya existe un artículo archivado llamado "$name". ¿Reutilizarlo en lugar de añadir uno nuevo? Se desarchivará."
  /// ```
  String archivedDialogBody(String name) =>
      """Ya existe un artículo archivado llamado "$name". ¿Reutilizarlo en lugar de añadir uno nuevo? Se desarchivará.""";

  /// ```dart
  /// "Se reutilizó el artículo archivado “$name”"
  /// ```
  String reusedArchivedSnack(String name) =>
      """Se reutilizó el artículo archivado “$name”""";
}

class MarkdownChecklistsMessagesEs extends MarkdownChecklistsMessages {
  final ChecklistsMessagesEs _parent;
  const MarkdownChecklistsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Exportado el $date"
  /// ```
  String exported(String date) => """Exportado el $date""";

  /// ```dart
  /// "Sin categoría"
  /// ```
  String get uncategorized => """Sin categoría""";

  /// ```dart
  /// "Exportar a Markdown"
  /// ```
  String get exportTitle => """Exportar a Markdown""";

  /// ```dart
  /// "Importar desde Markdown"
  /// ```
  String get importTitle => """Importar desde Markdown""";

  /// ```dart
  /// "Importar a"
  /// ```
  String get importToLabel => """Importar a""";

  /// ```dart
  /// "Incluir elementos completados"
  /// ```
  String get includeCompleted => """Incluir elementos completados""";

  /// ```dart
  /// "Edita el texto de abajo para modificar la lista exportada"
  /// ```
  String get editHint =>
      """Edita el texto de abajo para modificar la lista exportada""";

  /// ```dart
  /// "Copiar"
  /// ```
  String get copy => """Copiar""";

  /// ```dart
  /// "Descargar .md"
  /// ```
  String get download => """Descargar .md""";

  /// ```dart
  /// "Copiado al portapapeles"
  /// ```
  String get copied => """Copiado al portapapeles""";

  /// ```dart
  /// "No se pudo copiar al portapapeles"
  /// ```
  String get copyFailed => """No se pudo copiar al portapapeles""";

  /// ```dart
  /// "Cerrar"
  /// ```
  String get close => """Cerrar""";

  /// ```dart
  /// "No se pudo exportar el archivo"
  /// ```
  String get shareFailed => """No se pudo exportar el archivo""";

  /// ```dart
  /// "Subir archivo .md"
  /// ```
  String get uploadFile => """Subir archivo .md""";

  /// ```dart
  /// "Pegar Markdown"
  /// ```
  String get pasteLabel => """Pegar Markdown""";

  /// ```dart
  /// "Pega aquí una lista en Markdown…"
  /// ```
  String get pastePlaceholder => """Pega aquí una lista en Markdown…""";

  /// ```dart
  /// "No se encontraron elementos de lista en el texto."
  /// ```
  String get noneFound =>
      """No se encontraron elementos de lista en el texto.""";

  /// ```dart
  /// "Seleccionar todo"
  /// ```
  String get selectAll => """Seleccionar todo""";

  /// ```dart
  /// "Deseleccionar todo"
  /// ```
  String get deselectAll => """Deseleccionar todo""";

  /// ```dart
  /// "Reutilizar elementos existentes en lugar de añadir duplicados"
  /// ```
  String get reuseExisting =>
      """Reutilizar elementos existentes en lugar de añadir duplicados""";

  /// ```dart
  /// "Valores aplicados a cada elemento importado"
  /// ```
  String get defaultFields => """Valores aplicados a cada elemento importado""";

  /// ```dart
  /// "${_plural(count, one: '1 elemento encontrado', many: '$count elementos encontrados')}"
  /// ```
  String itemsFound(int count) =>
      """${_plural(count, one: '1 elemento encontrado', many: '$count elementos encontrados')}""";

  /// ```dart
  /// "${_plural(count, one: 'Añadir 1 elemento', many: 'Añadir $count elementos')}"
  /// ```
  String addItems(int count) =>
      """${_plural(count, one: 'Añadir 1 elemento', many: 'Añadir $count elementos')}""";

  /// ```dart
  /// "${_plural(count, one: '1 elemento importado', many: '$count elementos importados')}"
  /// ```
  String imported(int count) =>
      """${_plural(count, one: '1 elemento importado', many: '$count elementos importados')}""";
}

class ListKindsMessagesEs extends ListKindsMessages {
  final MessagesEs _parent;
  const ListKindsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Duplicar como:"
  /// ```
  String get duplicateAs => """Duplicar como:""";

  /// ```dart
  /// "${_plural(count, one: 'Se omitió 1 artículo porque no puedes editarlo.', many: 'Se omitieron $count artículos porque no puedes editarlos.')}"
  /// ```
  String itemsSkippedNoEdit(int count) =>
      """${_plural(count, one: 'Se omitió 1 artículo porque no puedes editarlo.', many: 'Se omitieron $count artículos porque no puedes editarlos.')}""";

  /// ```dart
  /// "${_plural(count, one: 'No se pudo desmarcar 1 artículo.', many: 'No se pudieron desmarcar $count artículos.')}"
  /// ```
  String itemsSkippedUncheck(int count) =>
      """${_plural(count, one: 'No se pudo desmarcar 1 artículo.', many: 'No se pudieron desmarcar $count artículos.')}""";
  ChecklistListKindsMessagesEs get checklist =>
      ChecklistListKindsMessagesEs(this);
  InventoryListKindsMessagesEs get inventory =>
      InventoryListKindsMessagesEs(this);
  TemplateListKindsMessagesEs get template => TemplateListKindsMessagesEs(this);
}

class ChecklistListKindsMessagesEs extends ChecklistListKindsMessages {
  final ListKindsMessagesEs _parent;
  const ChecklistListKindsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Listas de verificación"
  /// ```
  String get title => """Listas de verificación""";

  /// ```dart
  /// "Lista de verificación"
  /// ```
  String get name => """Lista de verificación""";

  /// ```dart
  /// "Nueva lista de verificación"
  /// ```
  String get newList => """Nueva lista de verificación""";

  /// ```dart
  /// "Crear una lista de verificación"
  /// ```
  String get createTitle => """Crear una lista de verificación""";

  /// ```dart
  /// "Editar lista de verificación"
  /// ```
  String get editTitle => """Editar lista de verificación""";

  /// ```dart
  /// "Duplicar lista de verificación"
  /// ```
  String get duplicateTitle => """Duplicar lista de verificación""";

  /// ```dart
  /// "No se pudo duplicar la lista de verificación"
  /// ```
  String get duplicateFailed =>
      """No se pudo duplicar la lista de verificación""";

  /// ```dart
  /// "Acciones de la lista de verificación"
  /// ```
  String get listMenu => """Acciones de la lista de verificación""";

  /// ```dart
  /// "Quitar lista de verificación"
  /// ```
  String get deleteDialogTitle => """Quitar lista de verificación""";

  /// ```dart
  /// "Aún no hay listas de verificación"
  /// ```
  String get emptyTitle => """Aún no hay listas de verificación""";

  /// ```dart
  /// "Crea tu primera lista de verificación para empezar a agregar artículos."
  /// ```
  String get emptyBody =>
      """Crea tu primera lista de verificación para empezar a agregar artículos.""";

  /// ```dart
  /// "Papelera de listas de verificación"
  /// ```
  String get trashTitle => """Papelera de listas de verificación""";

  /// ```dart
  /// "Las listas de verificación eliminadas aparecerán aquí."
  /// ```
  String get trashEmptyBody =>
      """Las listas de verificación eliminadas aparecerán aquí.""";

  /// ```dart
  /// "Listas de verificación archivadas"
  /// ```
  String get archiveTitle => """Listas de verificación archivadas""";

  /// ```dart
  /// "No hay listas de verificación archivadas"
  /// ```
  String get archiveEmptyTitle =>
      """No hay listas de verificación archivadas""";

  /// ```dart
  /// "Las listas de verificación archivadas aparecerán aquí."
  /// ```
  String get archiveEmptyBody =>
      """Las listas de verificación archivadas aparecerán aquí.""";

  /// ```dart
  /// "Se eliminarán permanentemente todas las listas de verificación de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer."
  /// ```
  String get emptyTrashBody =>
      """Se eliminarán permanentemente todas las listas de verificación de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer.""";

  /// ```dart
  /// "Lista de verificación restaurada"
  /// ```
  String get listRestored => """Lista de verificación restaurada""";

  /// ```dart
  /// "Lista de verificación movida a la papelera"
  /// ```
  String get listMovedToTrash =>
      """Lista de verificación movida a la papelera""";

  /// ```dart
  /// "Lista de verificación archivada"
  /// ```
  String get listArchived => """Lista de verificación archivada""";

  /// ```dart
  /// "Lista de verificación desarchivada"
  /// ```
  String get listUnarchived => """Lista de verificación desarchivada""";
}

class InventoryListKindsMessagesEs extends InventoryListKindsMessages {
  final ListKindsMessagesEs _parent;
  const InventoryListKindsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Inventarios"
  /// ```
  String get title => """Inventarios""";

  /// ```dart
  /// "Inventario"
  /// ```
  String get name => """Inventario""";

  /// ```dart
  /// "Nuevo inventario"
  /// ```
  String get newList => """Nuevo inventario""";

  /// ```dart
  /// "Crear un inventario"
  /// ```
  String get createTitle => """Crear un inventario""";

  /// ```dart
  /// "Editar inventario"
  /// ```
  String get editTitle => """Editar inventario""";

  /// ```dart
  /// "Duplicar inventario"
  /// ```
  String get duplicateTitle => """Duplicar inventario""";

  /// ```dart
  /// "No se pudo duplicar el inventario"
  /// ```
  String get duplicateFailed => """No se pudo duplicar el inventario""";

  /// ```dart
  /// "Acciones del inventario"
  /// ```
  String get listMenu => """Acciones del inventario""";

  /// ```dart
  /// "Quitar inventario"
  /// ```
  String get deleteDialogTitle => """Quitar inventario""";

  /// ```dart
  /// "Aún no hay inventarios"
  /// ```
  String get emptyTitle => """Aún no hay inventarios""";

  /// ```dart
  /// "Crea tu primer inventario para empezar a agregar artículos."
  /// ```
  String get emptyBody =>
      """Crea tu primer inventario para empezar a agregar artículos.""";

  /// ```dart
  /// "Papelera de inventarios"
  /// ```
  String get trashTitle => """Papelera de inventarios""";

  /// ```dart
  /// "Los inventarios eliminados aparecerán aquí."
  /// ```
  String get trashEmptyBody =>
      """Los inventarios eliminados aparecerán aquí.""";

  /// ```dart
  /// "Inventarios archivados"
  /// ```
  String get archiveTitle => """Inventarios archivados""";

  /// ```dart
  /// "No hay inventarios archivados"
  /// ```
  String get archiveEmptyTitle => """No hay inventarios archivados""";

  /// ```dart
  /// "Los inventarios archivados aparecerán aquí."
  /// ```
  String get archiveEmptyBody =>
      """Los inventarios archivados aparecerán aquí.""";

  /// ```dart
  /// "Se eliminarán permanentemente todos los inventarios de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer."
  /// ```
  String get emptyTrashBody =>
      """Se eliminarán permanentemente todos los inventarios de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer.""";

  /// ```dart
  /// "Inventario restaurado"
  /// ```
  String get listRestored => """Inventario restaurado""";

  /// ```dart
  /// "Inventario movido a la papelera"
  /// ```
  String get listMovedToTrash => """Inventario movido a la papelera""";

  /// ```dart
  /// "Inventario archivado"
  /// ```
  String get listArchived => """Inventario archivado""";

  /// ```dart
  /// "Inventario desarchivado"
  /// ```
  String get listUnarchived => """Inventario desarchivado""";

  /// ```dart
  /// "Todos los inventarios"
  /// ```
  String get allTitle => """Todos los inventarios""";

  /// ```dart
  /// "Elementos de todos los inventarios"
  /// ```
  String get allSubtitle => """Elementos de todos los inventarios""";
}

class TemplateListKindsMessagesEs extends TemplateListKindsMessages {
  final ListKindsMessagesEs _parent;
  const TemplateListKindsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Plantillas"
  /// ```
  String get title => """Plantillas""";

  /// ```dart
  /// "Plantilla"
  /// ```
  String get name => """Plantilla""";

  /// ```dart
  /// "Nueva plantilla"
  /// ```
  String get newList => """Nueva plantilla""";

  /// ```dart
  /// "Crear una plantilla"
  /// ```
  String get createTitle => """Crear una plantilla""";

  /// ```dart
  /// "Editar plantilla"
  /// ```
  String get editTitle => """Editar plantilla""";

  /// ```dart
  /// "Duplicar plantilla"
  /// ```
  String get duplicateTitle => """Duplicar plantilla""";

  /// ```dart
  /// "No se pudo duplicar la plantilla"
  /// ```
  String get duplicateFailed => """No se pudo duplicar la plantilla""";

  /// ```dart
  /// "Acciones de la plantilla"
  /// ```
  String get listMenu => """Acciones de la plantilla""";

  /// ```dart
  /// "Quitar plantilla"
  /// ```
  String get deleteDialogTitle => """Quitar plantilla""";

  /// ```dart
  /// "Aún no hay plantillas"
  /// ```
  String get emptyTitle => """Aún no hay plantillas""";

  /// ```dart
  /// "Crea tu primera plantilla para empezar a agregar artículos."
  /// ```
  String get emptyBody =>
      """Crea tu primera plantilla para empezar a agregar artículos.""";

  /// ```dart
  /// "Papelera de plantillas"
  /// ```
  String get trashTitle => """Papelera de plantillas""";

  /// ```dart
  /// "Las plantillas eliminadas aparecerán aquí."
  /// ```
  String get trashEmptyBody => """Las plantillas eliminadas aparecerán aquí.""";

  /// ```dart
  /// "Plantillas archivadas"
  /// ```
  String get archiveTitle => """Plantillas archivadas""";

  /// ```dart
  /// "No hay plantillas archivadas"
  /// ```
  String get archiveEmptyTitle => """No hay plantillas archivadas""";

  /// ```dart
  /// "Las plantillas archivadas aparecerán aquí."
  /// ```
  String get archiveEmptyBody =>
      """Las plantillas archivadas aparecerán aquí.""";

  /// ```dart
  /// "Se eliminarán permanentemente todas las plantillas de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer."
  /// ```
  String get emptyTrashBody =>
      """Se eliminarán permanentemente todas las plantillas de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer.""";

  /// ```dart
  /// "Plantilla restaurada"
  /// ```
  String get listRestored => """Plantilla restaurada""";

  /// ```dart
  /// "Plantilla movida a la papelera"
  /// ```
  String get listMovedToTrash => """Plantilla movida a la papelera""";

  /// ```dart
  /// "Plantilla archivada"
  /// ```
  String get listArchived => """Plantilla archivada""";

  /// ```dart
  /// "Plantilla desarchivada"
  /// ```
  String get listUnarchived => """Plantilla desarchivada""";
}

class TemplatesMessagesEs extends TemplatesMessages {
  final MessagesEs _parent;
  const TemplatesMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Sugerencias"
  /// ```
  String get suggestionsHeader => """Sugerencias""";

  /// ```dart
  /// "De plantillas: $names"
  /// ```
  String fromTemplates(String names) => """De plantillas: $names""";

  /// ```dart
  /// "Se añadió "$name" desde una plantilla"
  /// ```
  String addedFromTemplate(String name) =>
      """Se añadió "$name" desde una plantilla""";

  /// ```dart
  /// "No se pudo añadir el artículo desde la plantilla"
  /// ```
  String get drawFailed =>
      """No se pudo añadir el artículo desde la plantilla""";

  /// ```dart
  /// "Plantillas:"
  /// ```
  String get attachedLabel => """Plantillas:""";

  /// ```dart
  /// "Sin plantillas"
  /// ```
  String get attachedPlaceholder => """Sin plantillas""";

  /// ```dart
  /// "Al escribir un artículo nuevo, se sugieren artículos coincidentes de estas plantillas."
  /// ```
  String get attachedHint =>
      """Al escribir un artículo nuevo, se sugieren artículos coincidentes de estas plantillas.""";

  /// ```dart
  /// "Al escribir un artículo nuevo, se sugieren artículos coincidentes de estas plantillas y de $names, que usan todas las listas."
  /// ```
  String attachedEveryListHint(String names) =>
      """Al escribir un artículo nuevo, se sugieren artículos coincidentes de estas plantillas y de $names, que usan todas las listas.""";

  /// ```dart
  /// "Sugerir en:"
  /// ```
  String get suggestInLabel => """Sugerir en:""";

  /// ```dart
  /// "Todas las listas"
  /// ```
  String get everyList => """Todas las listas""";

  /// ```dart
  /// "Sin listas"
  /// ```
  String get suggestInPlaceholder => """Sin listas""";

  /// ```dart
  /// "Al escribir un artículo nuevo en estas listas, se sugieren artículos coincidentes de esta plantilla. Al seleccionar "Todas las listas" también se incluyen las listas creadas más adelante."
  /// ```
  String get suggestInHint =>
      """Al escribir un artículo nuevo en estas listas, se sugieren artículos coincidentes de esta plantilla. Al seleccionar "Todas las listas" también se incluyen las listas creadas más adelante.""";

  /// ```dart
  /// "Añadir automáticamente los artículos nuevos de las listas vinculadas"
  /// ```
  String get learnItems =>
      """Añadir automáticamente los artículos nuevos de las listas vinculadas""";

  /// ```dart
  /// "Un artículo añadido en estas listas se copia a esta plantilla, salvo que una plantilla vinculada a esa lista ya tenga un artículo con el mismo nombre."
  /// ```
  String get learnItemsHint =>
      """Un artículo añadido en estas listas se copia a esta plantilla, salvo que una plantilla vinculada a esa lista ya tenga un artículo con el mismo nombre.""";

  /// ```dart
  /// "Aprender de las listas:"
  /// ```
  String get learnLabel => """Aprender de las listas:""";

  /// ```dart
  /// "No añadir artículos de las listas vinculadas"
  /// ```
  String get learnOff => """No añadir artículos de las listas vinculadas""";

  /// ```dart
  /// "Añadir artículos nuevos y mantenerlos al día"
  /// ```
  String get updateItems => """Añadir artículos nuevos y mantenerlos al día""";

  /// ```dart
  /// "Un artículo añadido en estas listas se copia a esta plantilla, y cambiarlo allí cambia el artículo de la plantilla con el mismo nombre. Cada lista conserva sus propias cantidades recordadas, y la cantidad disponible de un inventario nunca se copia. Los detalles borrados nunca llegan a la plantilla, y solo se añade una imagen cuando el artículo de la plantilla no tiene ninguna. Solo quienes pueden editar esta plantilla la cambian así."
  /// ```
  String get updateItemsHint =>
      """Un artículo añadido en estas listas se copia a esta plantilla, y cambiarlo allí cambia el artículo de la plantilla con el mismo nombre. Cada lista conserva sus propias cantidades recordadas, y la cantidad disponible de un inventario nunca se copia. Los detalles borrados nunca llegan a la plantilla, y solo se añade una imagen cuando el artículo de la plantilla no tiene ninguna. Solo quienes pueden editar esta plantilla la cambian así.""";

  /// ```dart
  /// "Detalles que mantener al día"
  /// ```
  String get updateFieldsLabel => """Detalles que mantener al día""";

  /// ```dart
  /// "Todos los detalles"
  /// ```
  String get updateFieldsAll => """Todos los detalles""";

  /// ```dart
  /// "${_plural(count, one: '1 detalle', many: '$count detalles')}"
  /// ```
  String updateFieldsSome(int count) =>
      """${_plural(count, one: '1 detalle', many: '$count detalles')}""";
  UpdateFieldsTemplatesMessagesEs get updateFields =>
      UpdateFieldsTemplatesMessagesEs(this);

  /// ```dart
  /// "Actualizar plantilla"
  /// ```
  String get updateTemplate => """Actualizar plantilla""";

  /// ```dart
  /// "Elige la plantilla cuyo «$item» quieres actualizar."
  /// ```
  String updatePickHint(String item) =>
      """Elige la plantilla cuyo «$item» quieres actualizar.""";

  /// ```dart
  /// "${_plural(count, one: '1 detalle es distinto', many: '$count detalles son distintos')}"
  /// ```
  String updateDiffering(int count) =>
      """${_plural(count, one: '1 detalle es distinto', many: '$count detalles son distintos')}""";

  /// ```dart
  /// "No hay nada que cambiar"
  /// ```
  String get updateNothing => """No hay nada que cambiar""";

  /// ```dart
  /// "El artículo de $template ya coincide con este."
  /// ```
  String updateNothingIn(String template) =>
      """El artículo de $template ya coincide con este.""";

  /// ```dart
  /// "Copiar los detalles marcados de este artículo, tal como se guardó por última vez, en $template."
  /// ```
  String updateSummary(String template) =>
      """Copiar los detalles marcados de este artículo, tal como se guardó por última vez, en $template.""";

  /// ```dart
  /// "${_plural(count, one: 'Actualizar 1 detalle', many: 'Actualizar $count detalles')}"
  /// ```
  String updateDetails(int count) =>
      """${_plural(count, one: 'Actualizar 1 detalle', many: 'Actualizar $count detalles')}""";

  /// ```dart
  /// "Ninguno"
  /// ```
  String get updateEmpty => """Ninguno""";

  /// ```dart
  /// "Tiene una imagen"
  /// ```
  String get updateHasImage => """Tiene una imagen""";

  /// ```dart
  /// "$field: $value"
  /// ```
  String updateFieldValue(String field, String value) => """$field: $value""";

  /// ```dart
  /// "Punto de reposición: $value"
  /// ```
  String updateReorderPoint(String value) => """Punto de reposición: $value""";

  /// ```dart
  /// "Se actualizó $template"
  /// ```
  String updated(String template) => """Se actualizó $template""";

  /// ```dart
  /// "No se pudo actualizar la plantilla"
  /// ```
  String get updateFailed => """No se pudo actualizar la plantilla""";

  /// ```dart
  /// "$list ($kind)"
  /// ```
  String listWithKind(String list, String kind) => """$list ($kind)""";

  /// ```dart
  /// "No se pudieron guardar las plantillas adjuntas"
  /// ```
  String get attachFailed =>
      """No se pudieron guardar las plantillas adjuntas""";

  /// ```dart
  /// "Rellenar los artículos de plantillas con estos valores"
  /// ```
  String get fillLabel =>
      """Rellenar los artículos de plantillas con estos valores""";

  /// ```dart
  /// "Cuando se añade un artículo desde una plantilla, los detalles que deja vacíos empiezan con los valores de arriba. Cada persona puede cambiarlo en su configuración personal."
  /// ```
  String get fillHint =>
      """Cuando se añade un artículo desde una plantilla, los detalles que deja vacíos empiezan con los valores de arriba. Cada persona puede cambiarlo en su configuración personal.""";

  /// ```dart
  /// "Rellenar los artículos de plantillas con los valores predeterminados"
  /// ```
  String get fillPrefLabel =>
      """Rellenar los artículos de plantillas con los valores predeterminados""";

  /// ```dart
  /// "Al añadir un artículo desde una plantilla, los detalles que deja vacíos se rellenan con los valores predeterminados de artículos de la lista. Cada lista puede desactivarlo en sus valores predeterminados."
  /// ```
  String get fillPrefHint =>
      """Al añadir un artículo desde una plantilla, los detalles que deja vacíos se rellenan con los valores predeterminados de artículos de la lista. Cada lista puede desactivarlo en sus valores predeterminados.""";
  FillPrefNamesTemplatesMessagesEs get fillPrefNames =>
      FillPrefNamesTemplatesMessagesEs(this);

  /// ```dart
  /// "No se pudo guardar la configuración"
  /// ```
  String get fillPrefFailed => """No se pudo guardar la configuración""";

  /// ```dart
  /// "Aplicar a una lista"
  /// ```
  String get applyToList => """Aplicar a una lista""";

  /// ```dart
  /// "Aplicar plantilla"
  /// ```
  String get applyTemplate => """Aplicar plantilla""";

  /// ```dart
  /// "Adjuntas a esta lista"
  /// ```
  String get attachedTemplates => """Adjuntas a esta lista""";

  /// ```dart
  /// "Otras plantillas"
  /// ```
  String get otherTemplates => """Otras plantillas""";

  /// ```dart
  /// "No hay listas de verificación ni inventarios a los que aplicar esta plantilla."
  /// ```
  String get noTargets =>
      """No hay listas de verificación ni inventarios a los que aplicar esta plantilla.""";

  /// ```dart
  /// "Esta plantilla no tiene artículos."
  /// ```
  String get noItems => """Esta plantilla no tiene artículos.""";

  /// ```dart
  /// "Ya en la lista"
  /// ```
  String get alreadyOnList => """Ya en la lista""";

  /// ```dart
  /// "Copiar los artículos marcados de $template a $list."
  /// ```
  String reviewSummary(String template, String list) =>
      """Copiar los artículos marcados de $template a $list.""";

  /// ```dart
  /// "${_plural(count, one: 'Aplicar 1 artículo', many: 'Aplicar $count artículos')}"
  /// ```
  String applyItems(int count) =>
      """${_plural(count, one: 'Aplicar 1 artículo', many: 'Aplicar $count artículos')}""";

  /// ```dart
  /// "${_plural(count, one: 'Se añadió 1 artículo a $list', many: 'Se añadieron $count artículos a $list')}"
  /// ```
  String appliedAdded(int count, String list) =>
      """${_plural(count, one: 'Se añadió 1 artículo a $list', many: 'Se añadieron $count artículos a $list')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo ya estaba en $list y se recuperó', many: '$count artículos ya estaban en $list y se recuperaron')}"
  /// ```
  String appliedReused(int count, String list) =>
      """${_plural(count, one: '1 artículo ya estaba en $list y se recuperó', many: '$count artículos ya estaban en $list y se recuperaron')}""";

  /// ```dart
  /// "$list: $added añadidos, $reused recuperados"
  /// ```
  String appliedMixed(String list, int added, int reused) =>
      """$list: $added añadidos, $reused recuperados""";

  /// ```dart
  /// "No se pudo aplicar la plantilla"
  /// ```
  String get applyFailed => """No se pudo aplicar la plantilla""";

  /// ```dart
  /// "No se pudieron cargar las plantillas"
  /// ```
  String get loadFailed => """No se pudieron cargar las plantillas""";

  /// ```dart
  /// "Atrás"
  /// ```
  String get back => """Atrás""";
}

class UpdateFieldsTemplatesMessagesEs extends UpdateFieldsTemplatesMessages {
  final TemplatesMessagesEs _parent;
  const UpdateFieldsTemplatesMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Cantidad"
  /// ```
  String get quantity => """Cantidad""";

  /// ```dart
  /// "Categoría"
  /// ```
  String get category => """Categoría""";

  /// ```dart
  /// "Descripción"
  /// ```
  String get description => """Descripción""";

  /// ```dart
  /// "Tiendas"
  /// ```
  String get stores => """Tiendas""";

  /// ```dart
  /// "Precios"
  /// ```
  String get prices => """Precios""";

  /// ```dart
  /// "Etiquetas"
  /// ```
  String get labels => """Etiquetas""";

  /// ```dart
  /// "Código de barras"
  /// ```
  String get barcode => """Código de barras""";

  /// ```dart
  /// "Imagen"
  /// ```
  String get image => """Imagen""";

  /// ```dart
  /// "Campos personalizados"
  /// ```
  String get customFields => """Campos personalizados""";

  /// ```dart
  /// "Repetir"
  /// ```
  String get recurrence => """Repetir""";

  /// ```dart
  /// "Ajustes de existencias"
  /// ```
  String get stock => """Ajustes de existencias""";
}

class FillPrefNamesTemplatesMessagesEs extends FillPrefNamesTemplatesMessages {
  final TemplatesMessagesEs _parent;
  const FillPrefNamesTemplatesMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Según cada lista"
  /// ```
  String get list => """Según cada lista""";

  /// ```dart
  /// "Rellenar siempre"
  /// ```
  String get always => """Rellenar siempre""";

  /// ```dart
  /// "No rellenar nunca"
  /// ```
  String get never => """No rellenar nunca""";
}

class StockMessagesEs extends StockMessages {
  final MessagesEs _parent;
  const StockMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "En existencia"
  /// ```
  String get inStock => """En existencia""";

  /// ```dart
  /// "Lleno"
  /// ```
  String get full => """Lleno""";

  /// ```dart
  /// "Bajo"
  /// ```
  String get low => """Bajo""";

  /// ```dart
  /// "Agotado"
  /// ```
  String get out => """Agotado""";

  /// ```dart
  /// "Bajo · comprar $amount"
  /// ```
  String lowBuy(String amount) => """Bajo · comprar $amount""";

  /// ```dart
  /// "Agotado · comprar $amount"
  /// ```
  String outBuy(String amount) => """Agotado · comprar $amount""";

  /// ```dart
  /// "Sin objetivo"
  /// ```
  String get noTarget => """Sin objetivo""";

  /// ```dart
  /// "Sin cantidad"
  /// ```
  String get noAmount => """Sin cantidad""";

  /// ```dart
  /// "Caducó el $date"
  /// ```
  String expiredOn(String date) => """Caducó el $date""";

  /// ```dart
  /// "Caducó el $date · comprar $amount"
  /// ```
  String expiredOnBuy(String date, String amount) =>
      """Caducó el $date · comprar $amount""";

  /// ```dart
  /// "Caduca hoy"
  /// ```
  String get expiresToday => """Caduca hoy""";

  /// ```dart
  /// "Caduca hoy · comprar $amount"
  /// ```
  String expiresTodayBuy(String amount) => """Caduca hoy · comprar $amount""";

  /// ```dart
  /// "Caduca mañana"
  /// ```
  String get expiresTomorrow => """Caduca mañana""";

  /// ```dart
  /// "Caduca mañana · comprar $amount"
  /// ```
  String expiresTomorrowBuy(String amount) =>
      """Caduca mañana · comprar $amount""";

  /// ```dart
  /// "${_plural(count, one: 'Caduca en 1 día', many: 'Caduca en $count días')}"
  /// ```
  String expiresInDays(int count) =>
      """${_plural(count, one: 'Caduca en 1 día', many: 'Caduca en $count días')}""";

  /// ```dart
  /// "${_plural(count, one: 'Caduca en 1 día · comprar $amount', many: 'Caduca en $count días · comprar $amount')}"
  /// ```
  String expiresInDaysBuy(int count, String amount) =>
      """${_plural(count, one: 'Caduca en 1 día · comprar $amount', many: 'Caduca en $count días · comprar $amount')}""";

  /// ```dart
  /// "Válido hasta el $date"
  /// ```
  String goodUntil(String date) => """Válido hasta el $date""";

  /// ```dart
  /// "$onHand / $target"
  /// ```
  String amount(String onHand, String target) => """$onHand / $target""";

  /// ```dart
  /// "Reducir la cantidad disponible"
  /// ```
  String get decrease => """Reducir la cantidad disponible""";

  /// ```dart
  /// "Aumentar la cantidad disponible"
  /// ```
  String get increase => """Aumentar la cantidad disponible""";

  /// ```dart
  /// "Cantidad disponible"
  /// ```
  String get onHandEdit => """Cantidad disponible""";

  /// ```dart
  /// "Nivel de existencias: $level"
  /// ```
  String levelButton(String level) => """Nivel de existencias: $level""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo necesita reposición', many: '$count artículos necesitan reposición')}"
  /// ```
  String needsRestockCount(int count) =>
      """${_plural(count, one: '1 artículo necesita reposición', many: '$count artículos necesitan reposición')}""";

  /// ```dart
  /// "Existencias"
  /// ```
  String get filter => """Existencias""";

  /// ```dart
  /// "Todos los artículos"
  /// ```
  String get filterAll => """Todos los artículos""";

  /// ```dart
  /// "Necesita reposición"
  /// ```
  String get filterNeedsRestock => """Necesita reposición""";

  /// ```dart
  /// "En existencia"
  /// ```
  String get filterInStock => """En existencia""";

  /// ```dart
  /// "No se pudo guardar el cambio de existencias. El inventario muestra ahora lo que tiene el servidor."
  /// ```
  String get writeRefused =>
      """No se pudo guardar el cambio de existencias. El inventario muestra ahora lo que tiene el servidor.""";
  SettingsStockMessagesEs get settings => SettingsStockMessagesEs(this);
  CardStockMessagesEs get card => CardStockMessagesEs(this);
  ExpiryStockMessagesEs get expiry => ExpiryStockMessagesEs(this);
  ComposeStockMessagesEs get compose => ComposeStockMessagesEs(this);

  /// ```dart
  /// "Este inventario no tiene lista de reposición, así que estos artículos solo se marcan aquí. Elige una en los ajustes del inventario."
  /// ```
  String get noRestockChecklist =>
      """Este inventario no tiene lista de reposición, así que estos artículos solo se marcan aquí. Elige una en los ajustes del inventario.""";

  /// ```dart
  /// "Renovar caducidad → $date"
  /// ```
  String renewChip(String date) => """Renovar caducidad → $date""";

  /// ```dart
  /// "Renovar caducidad"
  /// ```
  String get renewAction => """Renovar caducidad""";

  /// ```dart
  /// "Resumen diario de existencias"
  /// ```
  String get summaryPref => """Resumen diario de existencias""";

  /// ```dart
  /// "Una vez al día, lo que se ha quedado bajo o empieza a caducar en los inventarios de esta casa."
  /// ```
  String get summaryPrefHint =>
      """Una vez al día, lo que se ha quedado bajo o empieza a caducar en los inventarios de esta casa.""";

  /// ```dart
  /// "No se pudo guardar el ajuste del resumen de existencias."
  /// ```
  String get summaryPrefFailed =>
      """No se pudo guardar el ajuste del resumen de existencias.""";
  LinksStockMessagesEs get links => LinksStockMessagesEs(this);
  RestockStockMessagesEs get restock => RestockStockMessagesEs(this);
}

class SettingsStockMessagesEs extends SettingsStockMessages {
  final StockMessagesEs _parent;
  const SettingsStockMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Ajustes del inventario"
  /// ```
  String get action => """Ajustes del inventario""";

  /// ```dart
  /// "Avisos de caducidad y la lista de reposición"
  /// ```
  String get summary => """Avisos de caducidad y la lista de reposición""";

  /// ```dart
  /// "Ajustes del inventario"
  /// ```
  String get title => """Ajustes del inventario""";

  /// ```dart
  /// "Nombre"
  /// ```
  String get name => """Nombre""";

  /// ```dart
  /// "El icono, el color y el uso compartido funcionan igual que en las listas de verificación."
  /// ```
  String get nameHint =>
      """El icono, el color y el uso compartido funcionan igual que en las listas de verificación.""";

  /// ```dart
  /// "Aviso de caducidad"
  /// ```
  String get expiryWarning => """Aviso de caducidad""";

  /// ```dart
  /// "Avisar $days días antes de la caducidad"
  /// ```
  String warnBefore(String days) =>
      """Avisar $days días antes de la caducidad""";

  /// ```dart
  /// "Días antes de la caducidad"
  /// ```
  String get daysBefore => """Días antes de la caducidad""";

  /// ```dart
  /// "Pon 0 para avisar el mismo día de la caducidad."
  /// ```
  String get warnHint => """Pon 0 para avisar el mismo día de la caducidad.""";

  /// ```dart
  /// "Lista de reposición"
  /// ```
  String get restockChecklist => """Lista de reposición""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get restockNone => """Ninguna""";

  /// ```dart
  /// "Los artículos que se agotan o empiezan a caducar se añaden a esta lista de verificación."
  /// ```
  String get restockSetHint =>
      """Los artículos que se agotan o empiezan a caducar se añaden a esta lista de verificación.""";

  /// ```dart
  /// "Sin ella, los artículos bajos o que caducan solo se marcan aquí."
  /// ```
  String get restockUnsetHint =>
      """Sin ella, los artículos bajos o que caducan solo se marcan aquí.""";

  /// ```dart
  /// "Notificaciones"
  /// ```
  String get notifications => """Notificaciones""";

  /// ```dart
  /// "Resumen diario de existencias"
  /// ```
  String get stockSummary => """Resumen diario de existencias""";

  /// ```dart
  /// "Una vez al día, avisa a los miembros de lo que se ha quedado bajo o empieza a caducar aquí. Cada miembro también puede desactivarlo en sus ajustes personales."
  /// ```
  String get stockSummaryHint =>
      """Una vez al día, avisa a los miembros de lo que se ha quedado bajo o empieza a caducar aquí. Cada miembro también puede desactivarlo en sus ajustes personales.""";

  /// ```dart
  /// "Cancelar"
  /// ```
  String get cancel => """Cancelar""";

  /// ```dart
  /// "Guardar"
  /// ```
  String get save => """Guardar""";
}

class CardStockMessagesEs extends CardStockMessages {
  final StockMessagesEs _parent;
  const CardStockMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Existencias"
  /// ```
  String get title => """Existencias""";

  /// ```dart
  /// "Modo de existencias"
  /// ```
  String get mode => """Modo de existencias""";

  /// ```dart
  /// "Cantidad"
  /// ```
  String get count => """Cantidad""";

  /// ```dart
  /// "Nivel"
  /// ```
  String get level => """Nivel""";

  /// ```dart
  /// "Controla cuántos tienes, p. ej. 4 de 12 huevos."
  /// ```
  String get countHint => """Controla cuántos tienes, p. ej. 4 de 12 huevos.""";

  /// ```dart
  /// "Contrólalo como Lleno, Bajo o Agotado, p. ej. harina o especias."
  /// ```
  String get levelHint =>
      """Contrólalo como Lleno, Bajo o Agotado, p. ej. harina o especias.""";

  /// ```dart
  /// "Disponible"
  /// ```
  String get onHand => """Disponible""";

  /// ```dart
  /// "p. ej. 4"
  /// ```
  String get onHandPlaceholder => """p. ej. 4""";

  /// ```dart
  /// "Objetivo"
  /// ```
  String get target => """Objetivo""";

  /// ```dart
  /// "p. ej. 12 huevos"
  /// ```
  String get targetPlaceholder => """p. ej. 12 huevos""";

  /// ```dart
  /// "Punto de reposición"
  /// ```
  String get reorderPoint => """Punto de reposición""";

  /// ```dart
  /// "p. ej. 4"
  /// ```
  String get reorderPlaceholder => """p. ej. 4""";

  /// ```dart
  /// "Nivel de existencias"
  /// ```
  String get stockLevel => """Nivel de existencias""";

  /// ```dart
  /// "Cantidad de reposición"
  /// ```
  String get restockAmount => """Cantidad de reposición""";

  /// ```dart
  /// "p. ej. bolsa de 1 kg"
  /// ```
  String get restockPlaceholder => """p. ej. bolsa de 1 kg""";

  /// ```dart
  /// "Convertido: nivel $level, cantidad de reposición "$amount"."
  /// ```
  String convertedLevelAmount(String level, String amount) =>
      """Convertido: nivel $level, cantidad de reposición "$amount".""";

  /// ```dart
  /// "Convertido: nivel $level."
  /// ```
  String convertedLevel(String level) => """Convertido: nivel $level.""";

  /// ```dart
  /// "Convertido: disponible "$onHand", objetivo "$target"."
  /// ```
  String convertedCount(String onHand, String target) =>
      """Convertido: disponible "$onHand", objetivo "$target".""";

  /// ```dart
  /// "Convertido: objetivo "$target". Introduce la cantidad disponible."
  /// ```
  String convertedTargetOnly(String target) =>
      """Convertido: objetivo "$target". Introduce la cantidad disponible.""";

  /// ```dart
  /// "Convertido a cantidad. Introduce la cantidad disponible y un objetivo."
  /// ```
  String get convertedBlank =>
      """Convertido a cantidad. Introduce la cantidad disponible y un objetivo.""";

  /// ```dart
  /// "Caducado: comprar $amount."
  /// ```
  String statusExpiredBuy(String amount) => """Caducado: comprar $amount.""";

  /// ```dart
  /// "Caducado."
  /// ```
  String get statusExpired => """Caducado.""";

  /// ```dart
  /// "Caduca pronto: comprar $amount."
  /// ```
  String statusExpiringBuy(String amount) =>
      """Caduca pronto: comprar $amount.""";

  /// ```dart
  /// "Caduca pronto."
  /// ```
  String get statusExpiring => """Caduca pronto.""";

  /// ```dart
  /// "Bajo: comprar $amount."
  /// ```
  String statusLowBuy(String amount) => """Bajo: comprar $amount.""";

  /// ```dart
  /// "Bajo."
  /// ```
  String get statusLow => """Bajo.""";

  /// ```dart
  /// "Agotado: comprar $amount."
  /// ```
  String statusOutBuy(String amount) => """Agotado: comprar $amount.""";

  /// ```dart
  /// "Agotado."
  /// ```
  String get statusOut => """Agotado.""";

  /// ```dart
  /// "Sin objetivo: indica cuánto quieres tener para que Pantry sepa cuándo se está acabando."
  /// ```
  String get noTargetHint =>
      """Sin objetivo: indica cuánto quieres tener para que Pantry sepa cuándo se está acabando.""";

  /// ```dart
  /// "Sin cantidad: indica cuánto tienes para que Pantry sepa cuándo se está acabando."
  /// ```
  String get noAmountHint =>
      """Sin cantidad: indica cuánto tienes para que Pantry sepa cuándo se está acabando.""";

  /// ```dart
  /// "En existencia."
  /// ```
  String get statusInStock => """En existencia.""";

  /// ```dart
  /// "Si no se elige un modo de existencias, se usa el predeterminado del inventario."
  /// ```
  String get templateDefaultMode =>
      """Si no se elige un modo de existencias, se usa el predeterminado del inventario.""";

  /// ```dart
  /// "Al añadirse a un inventario, empieza lleno con $amount disponible."
  /// ```
  String templateStartsCount(String amount) =>
      """Al añadirse a un inventario, empieza lleno con $amount disponible.""";

  /// ```dart
  /// "Al añadirse a un inventario, empieza Lleno y se repone con $amount."
  /// ```
  String templateStartsLevelAmount(String amount) =>
      """Al añadirse a un inventario, empieza Lleno y se repone con $amount.""";

  /// ```dart
  /// "Al añadirse a un inventario, empieza Lleno."
  /// ```
  String get templateStartsLevel =>
      """Al añadirse a un inventario, empieza Lleno.""";

  /// ```dart
  /// "Al añadirse a un inventario sin objetivo, no se cuenta."
  /// ```
  String get templateUncounted =>
      """Al añadirse a un inventario sin objetivo, no se cuenta.""";
}

class ExpiryStockMessagesEs extends ExpiryStockMessages {
  final StockMessagesEs _parent;
  const ExpiryStockMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Caducidad"
  /// ```
  String get title => """Caducidad""";

  /// ```dart
  /// "Cómo caduca el artículo"
  /// ```
  String get mode => """Cómo caduca el artículo""";

  /// ```dart
  /// "Ninguna"
  /// ```
  String get none => """Ninguna""";

  /// ```dart
  /// "Fecha"
  /// ```
  String get date => """Fecha""";

  /// ```dart
  /// "Dura N días"
  /// ```
  String get keeps => """Dura N días""";

  /// ```dart
  /// "Fecha de caducidad"
  /// ```
  String get expiryDate => """Fecha de caducidad""";

  /// ```dart
  /// "Días que dura"
  /// ```
  String get daysItKeeps => """Días que dura""";

  /// ```dart
  /// "Caducó el $date."
  /// ```
  String expiredSummary(String date) => """Caducó el $date.""";

  /// ```dart
  /// "Válido hasta el $date."
  /// ```
  String goodUntilSummary(String date) => """Válido hasta el $date.""";

  /// ```dart
  /// "${_plural(count, one: 'Cada reposición lo renueva a 1 día desde ese día.', many: 'Cada reposición lo renueva a $count días desde ese día.')}"
  /// ```
  String renews(int count) =>
      """${_plural(count, one: 'Cada reposición lo renueva a 1 día desde ese día.', many: 'Cada reposición lo renueva a $count días desde ese día.')}""";

  /// ```dart
  /// "${_plural(count, one: 'Al añadirse a un inventario, caduca 1 día después.', many: 'Al añadirse a un inventario, caduca $count días después.')}"
  /// ```
  String templateExpires(int count) =>
      """${_plural(count, one: 'Al añadirse a un inventario, caduca 1 día después.', many: 'Al añadirse a un inventario, caduca $count días después.')}""";

  /// ```dart
  /// "Caducidad"
  /// ```
  String get chip => """Caducidad""";

  /// ```dart
  /// "Caduca el $date"
  /// ```
  String chipExpires(String date) => """Caduca el $date""";

  /// ```dart
  /// "Caducó el $date"
  /// ```
  String chipExpired(String date) => """Caducó el $date""";

  /// ```dart
  /// "${_plural(count, one: 'Dura 1 día', many: 'Dura $count días')}"
  /// ```
  String chipKeeps(int count) =>
      """${_plural(count, one: 'Dura 1 día', many: 'Dura $count días')}""";
}

class ComposeStockMessagesEs extends ComposeStockMessages {
  final StockMessagesEs _parent;
  const ComposeStockMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Existencias"
  /// ```
  String get chip => """Existencias""";

  /// ```dart
  /// "Cantidad"
  /// ```
  String get count => """Cantidad""";

  /// ```dart
  /// "Nivel"
  /// ```
  String get level => """Nivel""";

  /// ```dart
  /// "Nivel · $amount"
  /// ```
  String levelAmount(String amount) => """Nivel · $amount""";

  /// ```dart
  /// "Objetivo: $target"
  /// ```
  String targetValue(String target) => """Objetivo: $target""";

  /// ```dart
  /// "Lleno si está vacío"
  /// ```
  String get fullWhenEmpty => """Lleno si está vacío""";
}

class LinksStockMessagesEs extends LinksStockMessages {
  final StockMessagesEs _parent;
  const LinksStockMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Lista de la compra"
  /// ```
  String get caption => """Lista de la compra""";

  /// ```dart
  /// "Vinculado a $row en $list"
  /// ```
  String tooltipLinked(String row, String list) =>
      """Vinculado a $row en $list""";

  /// ```dart
  /// "${_plural(count, one: 'Sin vincular: 1 coincidencia, elige una', many: 'Sin vincular: $count coincidencias, elige una')}"
  /// ```
  String tooltipNeedsPick(int count) =>
      """${_plural(count, one: 'Sin vincular: 1 coincidencia, elige una', many: 'Sin vincular: $count coincidencias, elige una')}""";

  /// ```dart
  /// "Aún sin vincular: se añade a la lista de la compra cuando baja"
  /// ```
  String get tooltipAutoOn =>
      """Aún sin vincular: se añade a la lista de la compra cuando baja""";

  /// ```dart
  /// "Sin vincular: nunca se añade a una lista de la compra"
  /// ```
  String get tooltipAutoOff =>
      """Sin vincular: nunca se añade a una lista de la compra""";

  /// ```dart
  /// "$row en $list · $state"
  /// ```
  String rowOnList(String row, String list, String state) =>
      """$row en $list · $state""";

  /// ```dart
  /// "pendiente"
  /// ```
  String get stateOpen => """pendiente""";

  /// ```dart
  /// "marcado"
  /// ```
  String get stateChecked => """marcado""";

  /// ```dart
  /// "archivado"
  /// ```
  String get stateArchived => """archivado""";

  /// ```dart
  /// "en la papelera"
  /// ```
  String get stateTrashed => """en la papelera""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String stateQuantity(String quantity) => """× $quantity""";

  /// ```dart
  /// "Desvincular"
  /// ```
  String get unlink => """Desvincular""";

  /// ```dart
  /// "¿Cuál es?"
  /// ```
  String get whichOne => """¿Cuál es?""";

  /// ```dart
  /// "$row, $list, $state"
  /// ```
  String candidate(String row, String list, String state) =>
      """$row, $list, $state""";

  /// ```dart
  /// "Añadir a la lista de la compra cuando baje"
  /// ```
  String get autoLink => """Añadir a la lista de la compra cuando baje""";

  /// ```dart
  /// "Vincular a mano"
  /// ```
  String get linkByHand => """Vincular a mano""";

  /// ```dart
  /// "${_plural(count, one: 'Sin vincular · 1 coincidencia, elige una', many: 'Sin vincular · $count coincidencias, elige una')}"
  /// ```
  String chipNeedsPick(int count) =>
      """${_plural(count, one: 'Sin vincular · 1 coincidencia, elige una', many: 'Sin vincular · $count coincidencias, elige una')}""";

  /// ```dart
  /// "No se añade a ninguna lista de la compra"
  /// ```
  String get chipNotAdded => """No se añade a ninguna lista de la compra""";

  /// ```dart
  /// "Vinculado a $row en $list · $state"
  /// ```
  String cardLinked(String row, String list, String state) =>
      """Vinculado a $row en $list · $state""";

  /// ```dart
  /// "Vincular a otro artículo …"
  /// ```
  String get linkDifferent => """Vincular a otro artículo …""";

  /// ```dart
  /// "Cuando baje o empiece a caducar, este artículo vuelve a esa lista."
  /// ```
  String get linkedHint =>
      """Cuando baje o empiece a caducar, este artículo vuelve a esa lista.""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo coincide', many: '$count artículos coinciden')}"
  /// ```
  String matches(int count) =>
      """${_plural(count, one: '1 artículo coincide', many: '$count artículos coinciden')}""";

  /// ```dart
  /// "$matches en la lista de reposición. ¿Cuál es?"
  /// ```
  String matchesQuestion(String matches) =>
      """$matches en la lista de reposición. ¿Cuál es?""";

  /// ```dart
  /// "Vincular"
  /// ```
  String get link => """Vincular""";

  /// ```dart
  /// "Busca o añade «$item» en $list cuando haga falta."
  /// ```
  String autoHintOn(String item, String list) =>
      """Busca o añade «$item» en $list cuando haga falta.""";

  /// ```dart
  /// "Elige una lista de reposición en los ajustes del inventario para buscar o añadir este artículo allí."
  /// ```
  String get autoHintNoChecklist =>
      """Elige una lista de reposición en los ajustes del inventario para buscar o añadir este artículo allí.""";

  /// ```dart
  /// "Este artículo solo se marca aquí cuando baja."
  /// ```
  String get autoHintOff => """Este artículo solo se marca aquí cuando baja.""";

  /// ```dart
  /// "Vincular a un artículo …"
  /// ```
  String get linkToItem => """Vincular a un artículo …""";

  /// ```dart
  /// "Añadir a una lista de la compra …"
  /// ```
  String get addToList => """Añadir a una lista de la compra …""";

  /// ```dart
  /// "¿A qué lista añadirlo?"
  /// ```
  String get addToListTitle => """¿A qué lista añadirlo?""";

  /// ```dart
  /// "No se pudo añadir a la lista"
  /// ```
  String get addToListFailed => """No se pudo añadir a la lista""";

  /// ```dart
  /// "Vincular a un artículo de una lista"
  /// ```
  String get pickerTitle => """Vincular a un artículo de una lista""";

  /// ```dart
  /// "Artículo de la lista"
  /// ```
  String get pickerField => """Artículo de la lista""";

  /// ```dart
  /// "Buscar artículos de listas …"
  /// ```
  String get pickerSearch => """Buscar artículos de listas …""";

  /// ```dart
  /// "Buscando …"
  /// ```
  String get pickerSearching => """Buscando …""";

  /// ```dart
  /// "No se encontraron artículos"
  /// ```
  String get pickerEmpty => """No se encontraron artículos""";

  /// ```dart
  /// "$row — $list"
  /// ```
  String pickerRow(String row, String list) => """$row — $list""";

  /// ```dart
  /// "archivado"
  /// ```
  String get pickerArchived => """archivado""";

  /// ```dart
  /// "No se pudieron cargar los artículos. Comprueba la conexión e inténtalo de nuevo."
  /// ```
  String get pickerFailed =>
      """No se pudieron cargar los artículos. Comprueba la conexión e inténtalo de nuevo.""";

  /// ```dart
  /// "Cancelar"
  /// ```
  String get cancel => """Cancelar""";
}

class RestockStockMessagesEs extends RestockStockMessages {
  final StockMessagesEs _parent;
  const RestockStockMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Añadido $what a $list"
  /// ```
  String added(String what, String list) => """Añadido $what a $list""";

  /// ```dart
  /// "De nuevo en $list: $row × $quantity"
  /// ```
  String revivedQuantity(String list, String row, String quantity) =>
      """De nuevo en $list: $row × $quantity""";

  /// ```dart
  /// "De nuevo en $list: $row"
  /// ```
  String revived(String list, String row) => """De nuevo en $list: $row""";

  /// ```dart
  /// "$list: $row ahora × $quantity"
  /// ```
  String changed(String list, String row, String quantity) =>
      """$list: $row ahora × $quantity""";

  /// ```dart
  /// "$row en $list está fijado en × $quantity"
  /// ```
  String pinnedAt(String row, String list, String quantity) =>
      """$row en $list está fijado en × $quantity""";

  /// ```dart
  /// "$row en $list está fijado"
  /// ```
  String pinned(String row, String list) => """$row en $list está fijado""";

  /// ```dart
  /// "Ya no hace falta: $row en $list"
  /// ```
  String recovered(String row, String list) =>
      """Ya no hace falta: $row en $list""";

  /// ```dart
  /// "$item vinculado a $row en $list"
  /// ```
  String linked(String item, String row, String list) =>
      """$item vinculado a $row en $list""";

  /// ```dart
  /// "$item desvinculado de $row en $list. No se añadirá a ninguna lista de la compra."
  /// ```
  String unlinked(String item, String row, String list) =>
      """$item desvinculado de $row en $list. No se añadirá a ninguna lista de la compra.""";

  /// ```dart
  /// "${_plural(count, one: '$item coincide con 1 artículo en $list. Elige uno para vincular.', many: '$item coincide con $count artículos en $list. Elige uno para vincular.')}"
  /// ```
  String severalMatches(String item, int count, String list) =>
      """${_plural(count, one: '$item coincide con 1 artículo en $list. Elige uno para vincular.', many: '$item coincide con $count artículos en $list. Elige uno para vincular.')}""";

  /// ```dart
  /// "Repuesto $parts"
  /// ```
  String restocked(String parts) => """Repuesto $parts""";

  /// ```dart
  /// "Sustituido $parts"
  /// ```
  String replaced(String parts) => """Sustituido $parts""";

  /// ```dart
  /// "Repuesto $restock, sustituido $replace"
  /// ```
  String restockedReplaced(String restock, String replace) =>
      """Repuesto $restock, sustituido $replace""";

  /// ```dart
  /// "Deshecho: repuesto $parts"
  /// ```
  String undidRestocked(String parts) => """Deshecho: repuesto $parts""";

  /// ```dart
  /// "Deshecho: sustituido $parts"
  /// ```
  String undidReplaced(String parts) => """Deshecho: sustituido $parts""";

  /// ```dart
  /// "Deshecho: repuesto $restock, sustituido $replace"
  /// ```
  String undidRestockedReplaced(String restock, String replace) =>
      """Deshecho: repuesto $restock, sustituido $replace""";

  /// ```dart
  /// "$item ($inventory) +$amount"
  /// ```
  String partAdded(String item, String inventory, String amount) =>
      """$item ($inventory) +$amount""";

  /// ```dart
  /// "$item ($inventory) a Lleno"
  /// ```
  String partFull(String item, String inventory) =>
      """$item ($inventory) a Lleno""";

  /// ```dart
  /// "$item ($inventory) ×$amount"
  /// ```
  String partReplaced(String item, String inventory, String amount) =>
      """$item ($inventory) ×$amount""";

  /// ```dart
  /// "$item ($inventory), Lleno"
  /// ```
  String partReplacedFull(String item, String inventory) =>
      """$item ($inventory), Lleno""";

  /// ```dart
  /// "$restock · desmarca para deshacer"
  /// ```
  String uncheckToUndo(String restock) =>
      """$restock · desmarca para deshacer""";

  /// ```dart
  /// "$item ($inventory)"
  /// ```
  String source(String item, String inventory) => """$item ($inventory)""";

  /// ```dart
  /// "Repone $items"
  /// ```
  String restocks(String items) => """Repone $items""";

  /// ```dart
  /// "× $quantity"
  /// ```
  String pinnedChip(String quantity) => """× $quantity""";

  /// ```dart
  /// "Fijado"
  /// ```
  String get pinnedChipBare => """Fijado""";

  /// ```dart
  /// "Fijado, las existencias no lo cambian. Toca para soltarlo."
  /// ```
  String get pinnedChipTooltip =>
      """Fijado, las existencias no lo cambian. Toca para soltarlo.""";

  /// ```dart
  /// "Ya no hace falta"
  /// ```
  String get noLongerNeeded => """Ya no hace falta""";
}

class NotesWallMessagesEs extends NotesWallMessages {
  final MessagesEs _parent;
  const NotesWallMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Aún no hay notas."
  /// ```
  String get noNotes => """Aún no hay notas.""";

  /// ```dart
  /// "No se pudieron cargar las notas."
  /// ```
  String get failedToLoad => """No se pudieron cargar las notas.""";

  /// ```dart
  /// "No se pudo guardar la nota."
  /// ```
  String get saveFailed => """No se pudo guardar la nota.""";

  /// ```dart
  /// "No se pudo eliminar la nota."
  /// ```
  String get deleteFailed => """No se pudo eliminar la nota.""";

  /// ```dart
  /// "¿Eliminar esta nota?"
  /// ```
  String get deleteConfirm => """¿Eliminar esta nota?""";

  /// ```dart
  /// "¿Eliminar ${_plural(count, one: 'esta nota', many: '$count notas')}?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """¿Eliminar ${_plural(count, one: 'esta nota', many: '$count notas')}?""";

  /// ```dart
  /// "${_plural(count, one: 'Nota eliminada', many: '$count notas eliminadas')}"
  /// ```
  String noteRemoved(int count) =>
      """${_plural(count, one: 'Nota eliminada', many: '$count notas eliminadas')}""";

  /// ```dart
  /// "Seleccionar notas"
  /// ```
  String get selectNotes => """Seleccionar notas""";

  /// ```dart
  /// "${_plural(count, one: '1 seleccionada', many: '$count seleccionadas')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 seleccionada', many: '$count seleccionadas')}""";

  /// ```dart
  /// "Ver papelera"
  /// ```
  String get viewTrash => """Ver papelera""";

  /// ```dart
  /// "Ajustes de notas"
  /// ```
  String get noteSettings => """Ajustes de notas""";

  /// ```dart
  /// "Salir de la papelera"
  /// ```
  String get exitTrash => """Salir de la papelera""";

  /// ```dart
  /// "Papelera"
  /// ```
  String get trashTitle => """Papelera""";

  /// ```dart
  /// "La papelera está vacía."
  /// ```
  String get trashEmpty => """La papelera está vacía.""";

  /// ```dart
  /// "Vaciar papelera"
  /// ```
  String get emptyTrash => """Vaciar papelera""";

  /// ```dart
  /// "¿Vaciar la papelera?"
  /// ```
  String get emptyTrashConfirm => """¿Vaciar la papelera?""";

  /// ```dart
  /// "Todas las notas en la papelera se eliminarán permanentemente. Esta acción no se puede deshacer."
  /// ```
  String get emptyTrashConfirmBody =>
      """Todas las notas en la papelera se eliminarán permanentemente. Esta acción no se puede deshacer.""";

  /// ```dart
  /// "No se pudo vaciar la papelera."
  /// ```
  String get emptyTrashFailed => """No se pudo vaciar la papelera.""";

  /// ```dart
  /// "No se pudo cargar la papelera."
  /// ```
  String get failedToLoadTrash => """No se pudo cargar la papelera.""";

  /// ```dart
  /// "Restaurar"
  /// ```
  String get restore => """Restaurar""";

  /// ```dart
  /// "No se pudo restaurar la nota."
  /// ```
  String get restoreFailed => """No se pudo restaurar la nota.""";

  /// ```dart
  /// "Eliminar para siempre"
  /// ```
  String get permanentlyDelete => """Eliminar para siempre""";

  /// ```dart
  /// "¿Eliminar esta nota permanentemente?"
  /// ```
  String get permanentlyDeleteConfirm =>
      """¿Eliminar esta nota permanentemente?""";

  /// ```dart
  /// "Esta acción no se puede deshacer."
  /// ```
  String get permanentlyDeleteConfirmBody =>
      """Esta acción no se puede deshacer.""";

  /// ```dart
  /// "Nueva nota"
  /// ```
  String get newNote => """Nueva nota""";

  /// ```dart
  /// "Editar nota"
  /// ```
  String get editNote => """Editar nota""";

  /// ```dart
  /// "Cambios sin guardar"
  /// ```
  String get unsavedChanges => """Cambios sin guardar""";

  /// ```dart
  /// "Tienes cambios sin guardar. ¿Quieres guardarlos?"
  /// ```
  String get unsavedChangesBody =>
      """Tienes cambios sin guardar. ¿Quieres guardarlos?""";

  /// ```dart
  /// "Descartar"
  /// ```
  String get discard => """Descartar""";

  /// ```dart
  /// "Seguir editando"
  /// ```
  String get keepEditing => """Seguir editando""";

  /// ```dart
  /// "Fijar nota"
  /// ```
  String get pinNote => """Fijar nota""";

  /// ```dart
  /// "Quitar fijación"
  /// ```
  String get unpinNote => """Quitar fijación""";

  /// ```dart
  /// "Importar a una lista"
  /// ```
  String get importToList => """Importar a una lista""";

  /// ```dart
  /// "No hay listas disponibles para importar."
  /// ```
  String get importNoLists => """No hay listas disponibles para importar.""";

  /// ```dart
  /// "Sincronizada con ${path}"
  /// ```
  String syncedToFile(String path) => """Sincronizada con ${path}""";

  /// ```dart
  /// "Falta el archivo sincronizado"
  /// ```
  String get syncedFileMissing => """Falta el archivo sincronizado""";

  /// ```dart
  /// "Sincronizada ${when}"
  /// ```
  String syncedAt(String when) => """Sincronizada ${when}""";

  /// ```dart
  /// "Sincronizar con un archivo"
  /// ```
  String get startFileSync => """Sincronizar con un archivo""";

  /// ```dart
  /// "Dejar de sincronizar con el archivo"
  /// ```
  String get stopFileSync => """Dejar de sincronizar con el archivo""";

  /// ```dart
  /// "Importar desde Nextcloud"
  /// ```
  String get importFromNextcloud => """Importar desde Nextcloud""";

  /// ```dart
  /// "Sincronizando con ${path}"
  /// ```
  String syncingWith(String path) => """Sincronizando con ${path}""";

  /// ```dart
  /// "Se dejó de sincronizar con el archivo"
  /// ```
  String get fileSyncStopped => """Se dejó de sincronizar con el archivo""";

  /// ```dart
  /// "${title} importada"
  /// ```
  String importedNote(String title) => """${title} importada""";

  /// ```dart
  /// "No se pudo empezar a sincronizar con un archivo."
  /// ```
  String get startFileSyncFailed =>
      """No se pudo empezar a sincronizar con un archivo.""";

  /// ```dart
  /// "No se pudo dejar de sincronizar con el archivo."
  /// ```
  String get stopFileSyncFailed =>
      """No se pudo dejar de sincronizar con el archivo.""";

  /// ```dart
  /// "No se pudo importar el archivo."
  /// ```
  String get importFromFileFailed => """No se pudo importar el archivo.""";

  /// ```dart
  /// "¿Dejar de sincronizar con el archivo?"
  /// ```
  String get stopFileSyncConfirm => """¿Dejar de sincronizar con el archivo?""";

  /// ```dart
  /// "La nota y el archivo conservan lo que tienen ahora, pero los cambios en uno ya no llegarán al otro."
  /// ```
  String get stopFileSyncConfirmBody =>
      """La nota y el archivo conservan lo que tienen ahora, pero los cambios en uno ya no llegarán al otro.""";
  FilePickerNotesWallMessagesEs get filePicker =>
      FilePickerNotesWallMessagesEs(this);

  /// ```dart
  /// "Título"
  /// ```
  String get title => """Título""";

  /// ```dart
  /// "Contenido"
  /// ```
  String get content => """Contenido""";

  /// ```dart
  /// "Color"
  /// ```
  String get color => """Color""";
  SortNotesWallMessagesEs get sort => SortNotesWallMessagesEs(this);
}

class FilePickerNotesWallMessagesEs extends FilePickerNotesWallMessages {
  final NotesWallMessagesEs _parent;
  const FilePickerNotesWallMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Elegir una carpeta"
  /// ```
  String get chooseFolder => """Elegir una carpeta""";

  /// ```dart
  /// "Elegir un archivo"
  /// ```
  String get chooseFile => """Elegir un archivo""";

  /// ```dart
  /// "Elegir esta carpeta"
  /// ```
  String get chooseThisFolder => """Elegir esta carpeta""";

  /// ```dart
  /// "Archivos"
  /// ```
  String get root => """Archivos""";

  /// ```dart
  /// "Esta carpeta está vacía."
  /// ```
  String get emptyFolder => """Esta carpeta está vacía.""";

  /// ```dart
  /// "No hay archivos de texto en esta carpeta."
  /// ```
  String get noTextFiles => """No hay archivos de texto en esta carpeta.""";

  /// ```dart
  /// "No se pudo abrir esta carpeta."
  /// ```
  String get failedToLoad => """No se pudo abrir esta carpeta.""";

  /// ```dart
  /// "No puedes añadir archivos a esta carpeta."
  /// ```
  String get folderReadOnly => """No puedes añadir archivos a esta carpeta.""";

  /// ```dart
  /// "Elegir una imagen"
  /// ```
  String get chooseImage => """Elegir una imagen""";

  /// ```dart
  /// "No hay imágenes en esta carpeta."
  /// ```
  String get noImages => """No hay imágenes en esta carpeta.""";

  /// ```dart
  /// "Vincular al archivo"
  /// ```
  String get linkFile => """Vincular al archivo""";

  /// ```dart
  /// "Muestra el archivo desde tu Nextcloud. Sigue funcionando si lo renombras o lo mueves."
  /// ```
  String get linkFileHint =>
      """Muestra el archivo desde tu Nextcloud. Sigue funcionando si lo renombras o lo mueves.""";

  /// ```dart
  /// "Importar una copia"
  /// ```
  String get importCopy => """Importar una copia""";

  /// ```dart
  /// "Guarda una copia aparte en Pantry. Los cambios en el original no le afectan."
  /// ```
  String get importCopyHint =>
      """Guarda una copia aparte en Pantry. Los cambios en el original no le afectan.""";
}

class SortNotesWallMessagesEs extends SortNotesWallMessages {
  final NotesWallMessagesEs _parent;
  const SortNotesWallMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Más recientes"
  /// ```
  String get newestFirst => """Más recientes""";

  /// ```dart
  /// "Más antiguos"
  /// ```
  String get oldestFirst => """Más antiguos""";

  /// ```dart
  /// "Título A–Z"
  /// ```
  String get titleAZ => """Título A–Z""";

  /// ```dart
  /// "Título Z–A"
  /// ```
  String get titleZA => """Título Z–A""";

  /// ```dart
  /// "Personalizado"
  /// ```
  String get custom => """Personalizado""";
}

class PhotoBoardMessagesEs extends PhotoBoardMessages {
  final MessagesEs _parent;
  const PhotoBoardMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Buscar en todas partes"
  /// ```
  String get searchEverywhere => """Buscar en todas partes""";

  /// ```dart
  /// "Aún no hay fotos."
  /// ```
  String get noPhotos => """Aún no hay fotos.""";

  /// ```dart
  /// "No se pudieron cargar las fotos."
  /// ```
  String get failedToLoad => """No se pudieron cargar las fotos.""";

  /// ```dart
  /// "No se pudo subir la foto."
  /// ```
  String get uploadFailed => """No se pudo subir la foto.""";

  /// ```dart
  /// "${_plural(count, one: 'Sin conexión: la foto se subirá cuando vuelvas a estar en línea.', many: 'Sin conexión: $count fotos se subirán cuando vuelvas a estar en línea.')}"
  /// ```
  String queuedOffline(int count) =>
      """${_plural(count, one: 'Sin conexión: la foto se subirá cuando vuelvas a estar en línea.', many: 'Sin conexión: $count fotos se subirán cuando vuelvas a estar en línea.')}""";

  /// ```dart
  /// "No se pudo añadir ese archivo."
  /// ```
  String get attachFromFilesFailed => """No se pudo añadir ese archivo.""";

  /// ```dart
  /// "Esperando una conexión"
  /// ```
  String get waitingForConnection => """Esperando una conexión""";

  /// ```dart
  /// "No se pudo eliminar la foto."
  /// ```
  String get deleteFailed => """No se pudo eliminar la foto.""";

  /// ```dart
  /// "¿Eliminar esta foto?"
  /// ```
  String get deleteConfirm => """¿Eliminar esta foto?""";

  /// ```dart
  /// "¿Eliminar ${_plural(count, one: 'esta foto', many: '$count fotos')}?"
  /// ```
  String deleteSelectedConfirm(int count) =>
      """¿Eliminar ${_plural(count, one: 'esta foto', many: '$count fotos')}?""";

  /// ```dart
  /// "${_plural(count, one: 'Foto eliminada', many: '$count fotos eliminadas')}"
  /// ```
  String photoRemoved(int count) =>
      """${_plural(count, one: 'Foto eliminada', many: '$count fotos eliminadas')}""";

  /// ```dart
  /// "Seleccionar fotos"
  /// ```
  String get selectPhotos => """Seleccionar fotos""";

  /// ```dart
  /// "${_plural(count, one: '1 seleccionada', many: '$count seleccionadas')}"
  /// ```
  String selected(int count) =>
      """${_plural(count, one: '1 seleccionada', many: '$count seleccionadas')}""";

  /// ```dart
  /// "Ver papelera"
  /// ```
  String get viewTrash => """Ver papelera""";

  /// ```dart
  /// "Ajustes de fotos"
  /// ```
  String get photoSettings => """Ajustes de fotos""";

  /// ```dart
  /// "Salir de la papelera"
  /// ```
  String get exitTrash => """Salir de la papelera""";

  /// ```dart
  /// "Papelera"
  /// ```
  String get trashTitle => """Papelera""";

  /// ```dart
  /// "La papelera está vacía."
  /// ```
  String get trashEmpty => """La papelera está vacía.""";

  /// ```dart
  /// "Vaciar papelera"
  /// ```
  String get emptyTrash => """Vaciar papelera""";

  /// ```dart
  /// "¿Vaciar la papelera?"
  /// ```
  String get emptyTrashConfirm => """¿Vaciar la papelera?""";

  /// ```dart
  /// "Todas las fotos en la papelera se eliminarán permanentemente. Esta acción no se puede deshacer."
  /// ```
  String get emptyTrashConfirmBody =>
      """Todas las fotos en la papelera se eliminarán permanentemente. Esta acción no se puede deshacer.""";

  /// ```dart
  /// "No se pudo vaciar la papelera."
  /// ```
  String get emptyTrashFailed => """No se pudo vaciar la papelera.""";

  /// ```dart
  /// "No se pudo cargar la papelera."
  /// ```
  String get failedToLoadTrash => """No se pudo cargar la papelera.""";

  /// ```dart
  /// "Restaurar"
  /// ```
  String get restore => """Restaurar""";

  /// ```dart
  /// "No se pudo restaurar la foto."
  /// ```
  String get restoreFailed => """No se pudo restaurar la foto.""";

  /// ```dart
  /// "Eliminar para siempre"
  /// ```
  String get permanentlyDelete => """Eliminar para siempre""";

  /// ```dart
  /// "¿Eliminar esta foto permanentemente?"
  /// ```
  String get permanentlyDeleteConfirm =>
      """¿Eliminar esta foto permanentemente?""";

  /// ```dart
  /// "Esta acción no se puede deshacer."
  /// ```
  String get permanentlyDeleteConfirmBody =>
      """Esta acción no se puede deshacer.""";

  /// ```dart
  /// "Eliminar carpeta"
  /// ```
  String get deleteFolder => """Eliminar carpeta""";

  /// ```dart
  /// "¿Eliminar esta carpeta?"
  /// ```
  String get deleteFolderConfirm => """¿Eliminar esta carpeta?""";

  /// ```dart
  /// "Mover fotos a la raíz"
  /// ```
  String get deleteFolderKeepPhotos => """Mover fotos a la raíz""";

  /// ```dart
  /// "Eliminar carpeta y fotos"
  /// ```
  String get deleteFolderDeleteAll => """Eliminar carpeta y fotos""";

  /// ```dart
  /// "Nueva carpeta"
  /// ```
  String get newFolder => """Nueva carpeta""";

  /// ```dart
  /// "Nombre de la carpeta"
  /// ```
  String get folderName => """Nombre de la carpeta""";

  /// ```dart
  /// "Renombrar carpeta"
  /// ```
  String get renameFolder => """Renombrar carpeta""";

  /// ```dart
  /// "Descripción"
  /// ```
  String get caption => """Descripción""";

  /// ```dart
  /// "$count"
  /// ```
  String photoCount(int count) => """$count""";
  AddMenuPhotoBoardMessagesEs get addMenu => AddMenuPhotoBoardMessagesEs(this);
  SortPhotoBoardMessagesEs get sort => SortPhotoBoardMessagesEs(this);
}

class AddMenuPhotoBoardMessagesEs extends AddMenuPhotoBoardMessages {
  final PhotoBoardMessagesEs _parent;
  const AddMenuPhotoBoardMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Del dispositivo"
  /// ```
  String get fromDevice => """Del dispositivo""";

  /// ```dart
  /// "Del ordenador"
  /// ```
  String get fromComputer => """Del ordenador""";

  /// ```dart
  /// "Tomar foto"
  /// ```
  String get camera => """Tomar foto""";

  /// ```dart
  /// "De los archivos de Nextcloud"
  /// ```
  String get fromFiles => """De los archivos de Nextcloud""";

  /// ```dart
  /// "Nueva carpeta"
  /// ```
  String get newFolder => """Nueva carpeta""";
}

class SortPhotoBoardMessagesEs extends SortPhotoBoardMessages {
  final PhotoBoardMessagesEs _parent;
  const SortPhotoBoardMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Carpetas primero"
  /// ```
  String get foldersFirst => """Carpetas primero""";

  /// ```dart
  /// "Más recientes"
  /// ```
  String get newestFirst => """Más recientes""";

  /// ```dart
  /// "Más antiguos"
  /// ```
  String get oldestFirst => """Más antiguos""";

  /// ```dart
  /// "Descripción A–Z"
  /// ```
  String get captionAZ => """Descripción A–Z""";

  /// ```dart
  /// "Descripción Z–A"
  /// ```
  String get captionZA => """Descripción Z–A""";

  /// ```dart
  /// "Personalizado"
  /// ```
  String get custom => """Personalizado""";
}

class ShoppingMessagesEs extends ShoppingMessages {
  final MessagesEs _parent;
  const ShoppingMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Empezar a comprar"
  /// ```
  String get startShopping => """Empezar a comprar""";

  /// ```dart
  /// "Reanudar compra"
  /// ```
  String get resumeShopping => """Reanudar compra""";

  /// ```dart
  /// "Historial de compras"
  /// ```
  String get shoppingHistory => """Historial de compras""";

  /// ```dart
  /// "Reanudar"
  /// ```
  String get resume => """Reanudar""";

  /// ```dart
  /// "Comprando en ${store}"
  /// ```
  String bannerShoppingAt(String store) => """Comprando en ${store}""";

  /// ```dart
  /// "Tienda $index/$total"
  /// ```
  String bannerStoreProgress(int index, int total) =>
      """Tienda $index/$total""";

  /// ```dart
  /// "Comprando ahora"
  /// ```
  String get bannerShoppingNow => """Comprando ahora""";

  /// ```dart
  /// "Unirse"
  /// ```
  String get join => """Unirse""";

  /// ```dart
  /// "${name} está comprando"
  /// ```
  String bannerHousemateShopping(String name) => """${name} está comprando""";

  /// ```dart
  /// "${name} está comprando en ${store}"
  /// ```
  String bannerHousemateShoppingAt(String name, String store) =>
      """${name} está comprando en ${store}""";

  /// ```dart
  /// "${_plural(count, one: '$name y 1 persona más están comprando', many: '$name y $count personas más están comprando')}"
  /// ```
  String bannerHousematesShopping(String name, int count) =>
      """${_plural(count, one: '$name y 1 persona más están comprando', many: '$name y $count personas más están comprando')}""";

  /// ```dart
  /// "¿Unirte a esta compra?"
  /// ```
  String get joinConfirmTitle => """¿Unirte a esta compra?""";

  /// ```dart
  /// "Tu compra actual se terminará y se guardará en tu historial, y luego te unirás a ${name}."
  /// ```
  String joinConfirmBody(String name) =>
      """Tu compra actual se terminará y se guardará en tu historial, y luego te unirás a ${name}.""";

  /// ```dart
  /// "Terminar la mía y unirme"
  /// ```
  String get endMineAndJoin => """Terminar la mía y unirme""";

  /// ```dart
  /// "No se pudo unir a la compra."
  /// ```
  String get joinFailed => """No se pudo unir a la compra.""";

  /// ```dart
  /// "Salir de la compra"
  /// ```
  String get leaveTrip => """Salir de la compra""";

  /// ```dart
  /// "No se pudo salir de la compra."
  /// ```
  String get leaveTripFailed => """No se pudo salir de la compra.""";

  /// ```dart
  /// "Empezar a comprar"
  /// ```
  String get startTitle => """Empezar a comprar""";

  /// ```dart
  /// "Listas para comprar"
  /// ```
  String get listsToShop => """Listas para comprar""";

  /// ```dart
  /// "Seleccionar todo"
  /// ```
  String get selectAll => """Seleccionar todo""";

  /// ```dart
  /// "No seleccionar nada"
  /// ```
  String get selectNone => """No seleccionar nada""";

  /// ```dart
  /// "Aún no hay listas para comprar."
  /// ```
  String get noListsToShop => """Aún no hay listas para comprar.""";

  /// ```dart
  /// "Comprar todo a la vez"
  /// ```
  String get shopAllStores => """Comprar todo a la vez""";

  /// ```dart
  /// "Al activarlo, todas las tiendas se unifican en una sola pestaña para comprar de una vez"
  /// ```
  String get shopAllStoresHint =>
      """Al activarlo, todas las tiendas se unifican en una sola pestaña para comprar de una vez""";

  /// ```dart
  /// "Tiendas"
  /// ```
  String get storesTitle => """Tiendas""";

  /// ```dart
  /// "Activa o desactiva las tiendas que visitarás y arrástralas para ordenarlas."
  /// ```
  String get storesHint =>
      """Activa o desactiva las tiendas que visitarás y arrástralas para ordenarlas.""";

  /// ```dart
  /// "Activa o desactiva las tiendas para las que compras."
  /// ```
  String get storesHintAll =>
      """Activa o desactiva las tiendas para las que compras.""";

  /// ```dart
  /// "Todos los artículos"
  /// ```
  String get allItems => """Todos los artículos""";

  /// ```dart
  /// "Ninguna de las listas seleccionadas tiene artículos asignados a una tienda."
  /// ```
  String get noStoresWithItems =>
      """Ninguna de las listas seleccionadas tiene artículos asignados a una tienda.""";

  /// ```dart
  /// "Incluir artículos sin tienda asignada"
  /// ```
  String get includeUnassigned => """Incluir artículos sin tienda asignada""";

  /// ```dart
  /// "Artículos para comprar"
  /// ```
  String get itemsToShop => """Artículos para comprar""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo, todos', many: 'Los $count artículos')}"
  /// ```
  String allItemsPicked(int count) =>
      """${_plural(count, one: '1 artículo, todos', many: 'Los $count artículos')}""";

  /// ```dart
  /// "$picked de $total artículos"
  /// ```
  String someItemsPicked(int picked, int total) =>
      """$picked de $total artículos""";

  /// ```dart
  /// "Invertir"
  /// ```
  String get selectInvert => """Invertir""";

  /// ```dart
  /// "Las listas seleccionadas no tienen nada pendiente de comprar."
  /// ```
  String get noItemsToShop =>
      """Las listas seleccionadas no tienen nada pendiente de comprar.""";

  /// ```dart
  /// "Elige al menos un artículo para comprar."
  /// ```
  String get pickAtLeastOneItem =>
      """Elige al menos un artículo para comprar.""";

  /// ```dart
  /// "Empezar"
  /// ```
  String get start => """Empezar""";

  /// ```dart
  /// "No se pudo empezar a comprar."
  /// ```
  String get startFailed => """No se pudo empezar a comprar.""";

  /// ```dart
  /// "Ya tienes una compra en curso."
  /// ```
  String get tripInProgress => """Ya tienes una compra en curso.""";

  /// ```dart
  /// "Tienes una compra en curso en ${house}."
  /// ```
  String tripInProgressElsewhere(String house) =>
      """Tienes una compra en curso en ${house}.""";

  /// ```dart
  /// "Estás compartiendo una compra con alguien de tu casa."
  /// ```
  String get tripWithHousemate =>
      """Estás compartiendo una compra con alguien de tu casa.""";

  /// ```dart
  /// "Terminar compra anterior"
  /// ```
  String get endPreviousTrip => """Terminar compra anterior""";

  /// ```dart
  /// "No se pudo terminar la compra anterior."
  /// ```
  String get endPreviousFailed => """No se pudo terminar la compra anterior.""";

  /// ```dart
  /// "$count en el carrito"
  /// ```
  String inCart(int count) => """$count en el carrito""";

  /// ```dart
  /// "Ocultar compra a los convivientes"
  /// ```
  String get makePrivate => """Ocultar compra a los convivientes""";

  /// ```dart
  /// "Mostrar compra a los convivientes"
  /// ```
  String get makePublic => """Mostrar compra a los convivientes""";

  /// ```dart
  /// "Privada"
  /// ```
  String get privateBadge => """Privada""";

  /// ```dart
  /// "Siguiente tienda"
  /// ```
  String get nextStore => """Siguiente tienda""";

  /// ```dart
  /// "Terminar"
  /// ```
  String get finish => """Terminar""";

  /// ```dart
  /// "Terminar compra"
  /// ```
  String get finishTrip => """Terminar compra""";

  /// ```dart
  /// "Todo marcado aquí"
  /// ```
  String get allCheckedHere => """Todo marcado aquí""";

  /// ```dart
  /// "Pasa a la siguiente tienda."
  /// ```
  String get moveOnToNext => """Pasa a la siguiente tienda.""";

  /// ```dart
  /// "Todo listo"
  /// ```
  String get allDone => """Todo listo""";

  /// ```dart
  /// "Todo está en el carrito."
  /// ```
  String get everythingInCart => """Todo está en el carrito.""";

  /// ```dart
  /// "Hecho ($count)"
  /// ```
  String doneToday(int count) => """Hecho ($count)""";

  /// ```dart
  /// "Nada que comprar aquí."
  /// ```
  String get nothingToBuyHere => """Nada que comprar aquí.""";

  /// ```dart
  /// "No se pudo actualizar el artículo."
  /// ```
  String get checkFailed => """No se pudo actualizar el artículo.""";

  /// ```dart
  /// "Reducir la cantidad comprada"
  /// ```
  String get buyLess => """Reducir la cantidad comprada""";

  /// ```dart
  /// "Aumentar la cantidad comprada"
  /// ```
  String get buyMore => """Aumentar la cantidad comprada""";

  /// ```dart
  /// "No se pudo cambiar la cantidad comprada."
  /// ```
  String get quantityFailed => """No se pudo cambiar la cantidad comprada.""";

  /// ```dart
  /// "No se pudieron cargar los artículos."
  /// ```
  String get loadItemsFailed => """No se pudieron cargar los artículos.""";

  /// ```dart
  /// "Esta compra ha terminado."
  /// ```
  String get tripEndedByHousemate => """Esta compra ha terminado.""";

  /// ```dart
  /// "Cancelar compra"
  /// ```
  String get cancelTrip => """Cancelar compra""";

  /// ```dart
  /// "Reordenar pasillos"
  /// ```
  String get reorderAisles => """Reordenar pasillos""";

  /// ```dart
  /// "¿Cancelar esta compra?"
  /// ```
  String get cancelTripTitle => """¿Cancelar esta compra?""";

  /// ```dart
  /// "La compra termina para todos los que participan. Nada de lo marcado en esta compra se marca en tus listas, y no se cambia ningún stock."
  /// ```
  String get cancelTripBody =>
      """La compra termina para todos los que participan. Nada de lo marcado en esta compra se marca en tus listas, y no se cambia ningún stock.""";

  /// ```dart
  /// "Seguir comprando"
  /// ```
  String get keepShopping => """Seguir comprando""";

  /// ```dart
  /// "Compra cancelada"
  /// ```
  String get tripCancelled => """Compra cancelada""";

  /// ```dart
  /// "Esta compra ya había terminado."
  /// ```
  String get tripAlreadyEnded => """Esta compra ya había terminado.""";

  /// ```dart
  /// "No se pudo cancelar la compra."
  /// ```
  String get cancelTripFailed => """No se pudo cancelar la compra.""";

  /// ```dart
  /// "${_plural(count, one: 'Comprando con 1 persona', many: 'Comprando con $count personas')}"
  /// ```
  String shoppingWith(int count) =>
      """${_plural(count, one: 'Comprando con 1 persona', many: 'Comprando con $count personas')}""";

  /// ```dart
  /// "Quitar de la compra"
  /// ```
  String get removeFromTrip => """Quitar de la compra""";

  /// ```dart
  /// "Quitado de esta compra"
  /// ```
  String get removedFromTrip => """Quitado de esta compra""";

  /// ```dart
  /// "Deshacer"
  /// ```
  String get undo => """Deshacer""";

  /// ```dart
  /// "No se pudo deshacer."
  /// ```
  String get undoRemoveFailed => """No se pudo deshacer.""";

  /// ```dart
  /// "Eliminados ($count)"
  /// ```
  String removedSection(int count) => """Eliminados ($count)""";

  /// ```dart
  /// "Restaurar"
  /// ```
  String get restore => """Restaurar""";

  /// ```dart
  /// "No se pudo restaurar el artículo."
  /// ```
  String get restoreFailed => """No se pudo restaurar el artículo.""";

  /// ```dart
  /// "Resumen"
  /// ```
  String get reviewTitle => """Resumen""";

  /// ```dart
  /// "Siguiente tienda"
  /// ```
  String get advanceTitle => """Siguiente tienda""";

  /// ```dart
  /// "Pagado real"
  /// ```
  String get actualPaid => """Pagado real""";

  /// ```dart
  /// "Total"
  /// ```
  String get grandTotal => """Total""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo sin precio', many: '$count artículos sin precio')}"
  /// ```
  String itemsWithoutPrice(int count) =>
      """${_plural(count, one: '1 artículo sin precio', many: '$count artículos sin precio')}""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo sin marcar', many: '$count artículos sin marcar')}"
  /// ```
  String itemsStillUnchecked(int count) =>
      """${_plural(count, one: '1 artículo sin marcar', many: '$count artículos sin marcar')}""";

  /// ```dart
  /// "Al terminar la compra, estos artículos se marcan en sus listas."
  /// ```
  String get finishChecksOff =>
      """Al terminar la compra, estos artículos se marcan en sus listas.""";

  /// ```dart
  /// "Cualquier tienda"
  /// ```
  String get anyStore => """Cualquier tienda""";

  /// ```dart
  /// "Editar los totales de la compra"
  /// ```
  String get editTotalsTitle => """Editar los totales de la compra""";

  /// ```dart
  /// "Editar totales"
  /// ```
  String get editTotals => """Editar totales""";

  /// ```dart
  /// "Listo"
  /// ```
  String get doneEditing => """Listo""";

  /// ```dart
  /// "Guardar"
  /// ```
  String get putAwayTitle => """Guardar""";

  /// ```dart
  /// "Rellenar"
  /// ```
  String get putAwayFill => """Rellenar""";

  /// ```dart
  /// "Rellena el elemento hasta su objetivo. Toca para introducir una cantidad."
  /// ```
  String get putAwayFillHint =>
      """Rellena el elemento hasta su objetivo. Toca para introducir una cantidad.""";

  /// ```dart
  /// "Mover a"
  /// ```
  String get putAwayMoveTo => """Mover a""";

  /// ```dart
  /// "Guardar también algo en"
  /// ```
  String get putAwaySplitWith => """Guardar también algo en""";

  /// ```dart
  /// "Guardar en"
  /// ```
  String get putAwayPutIn => """Guardar en""";

  /// ```dart
  /// "${_plural(count, one: '1 sin guardar', many: '$count sin guardar')}"
  /// ```
  String putAwayNotPutAwayCount(int count) =>
      """${_plural(count, one: '1 sin guardar', many: '$count sin guardar')}""";

  /// ```dart
  /// "Dónde va $item"
  /// ```
  String putAwayItemActions(String item) => """Dónde va $item""";

  /// ```dart
  /// "Guardar $item"
  /// ```
  String putAwayPlace(String item) => """Guardar $item""";

  /// ```dart
  /// "Quitar de este inventario"
  /// ```
  String get putAwayRemove => """Quitar de este inventario""";

  /// ```dart
  /// "Sin guardar"
  /// ```
  String get notPutAway => """Sin guardar""";

  /// ```dart
  /// "Inventario desconocido"
  /// ```
  String get unknownInventory => """Inventario desconocido""";

  /// ```dart
  /// "Cantidad de $item guardada en $storage"
  /// ```
  String putAwayAmount(String item, String storage) =>
      """Cantidad de $item guardada en $storage""";

  /// ```dart
  /// "Recordatorios"
  /// ```
  String get remindersTitle => """Recordatorios""";

  /// ```dart
  /// "Gestionar recordatorios"
  /// ```
  String get manageReminders => """Gestionar recordatorios""";

  /// ```dart
  /// "Al empezar"
  /// ```
  String get reminderGroupStart => """Al empezar""";

  /// ```dart
  /// "Entre tiendas"
  /// ```
  String get reminderGroupAdvance => """Entre tiendas""";

  /// ```dart
  /// "Al terminar"
  /// ```
  String get reminderGroupEnd => """Al terminar""";

  /// ```dart
  /// "Aún no hay recordatorios aquí."
  /// ```
  String get noRemindersHere => """Aún no hay recordatorios aquí.""";

  /// ```dart
  /// "Aún no hay recordatorios para este paso."
  /// ```
  String get noRemindersStep => """Aún no hay recordatorios para este paso.""";

  /// ```dart
  /// "Añadir recordatorios"
  /// ```
  String get addReminders => """Añadir recordatorios""";

  /// ```dart
  /// "Añadir un recordatorio"
  /// ```
  String get addReminderHint => """Añadir un recordatorio""";

  /// ```dart
  /// "Cuándo mostrar"
  /// ```
  String get reminderWhen => """Cuándo mostrar""";

  /// ```dart
  /// "Al empezar"
  /// ```
  String get whenOnStart => """Al empezar""";

  /// ```dart
  /// "Entre tiendas"
  /// ```
  String get whenOnStoreAdvance => """Entre tiendas""";

  /// ```dart
  /// "Al terminar"
  /// ```
  String get whenOnClose => """Al terminar""";

  /// ```dart
  /// "Añadir"
  /// ```
  String get add => """Añadir""";

  /// ```dart
  /// "No se pudo guardar el recordatorio."
  /// ```
  String get reminderSaveFailed => """No se pudo guardar el recordatorio.""";

  /// ```dart
  /// "No se pudo eliminar el recordatorio."
  /// ```
  String get reminderDeleteFailed => """No se pudo eliminar el recordatorio.""";

  /// ```dart
  /// "Historial de compras"
  /// ```
  String get historyTitle => """Historial de compras""";

  /// ```dart
  /// "Mías"
  /// ```
  String get scopeMine => """Mías""";

  /// ```dart
  /// "Casa"
  /// ```
  String get scopeHouse => """Casa""";

  /// ```dart
  /// "Sin tienda"
  /// ```
  String get noStorePath => """Sin tienda""";

  /// ```dart
  /// "${_plural(count, one: '1 artículo', many: '$count artículos')}"
  /// ```
  String itemsCount(int count) =>
      """${_plural(count, one: '1 artículo', many: '$count artículos')}""";

  /// ```dart
  /// "Cargar más"
  /// ```
  String get loadMore => """Cargar más""";

  /// ```dart
  /// "Aún no hay compras."
  /// ```
  String get noTripsYet => """Aún no hay compras.""";

  /// ```dart
  /// "Aún no hay compras en esta casa."
  /// ```
  String get noHouseTripsYet => """Aún no hay compras en esta casa.""";

  /// ```dart
  /// "No se pudo cargar el historial."
  /// ```
  String get loadHistoryFailed => """No se pudo cargar el historial.""";

  /// ```dart
  /// "Eliminar compra"
  /// ```
  String get deleteTrip => """Eliminar compra""";

  /// ```dart
  /// "Eliminar compra"
  /// ```
  String get deleteTripTitle => """Eliminar compra""";

  /// ```dart
  /// "Esta compra y sus totales se eliminarán permanentemente del historial de compras. Esta acción no se puede deshacer."
  /// ```
  String get deleteTripBody =>
      """Esta compra y sus totales se eliminarán permanentemente del historial de compras. Esta acción no se puede deshacer.""";

  /// ```dart
  /// "Compra eliminada"
  /// ```
  String get tripDeleted => """Compra eliminada""";

  /// ```dart
  /// "No se pudo eliminar la compra."
  /// ```
  String get deleteTripFailed => """No se pudo eliminar la compra.""";

  /// ```dart
  /// "Cancelada"
  /// ```
  String get cancelledBadge => """Cancelada""";

  /// ```dart
  /// "Deshacer compra"
  /// ```
  String get undoTrip => """Deshacer compra""";

  /// ```dart
  /// "¿Deshacer esta compra?"
  /// ```
  String get undoTripTitle => """¿Deshacer esta compra?""";

  /// ```dart
  /// "Todo lo marcado en esta compra vuelve a su lista, y lo que añadió a tus inventarios se vuelve a quitar. Los artículos que cambiaron desde la compra se quedan como están."
  /// ```
  String get undoTripBody =>
      """Todo lo marcado en esta compra vuelve a su lista, y lo que añadió a tus inventarios se vuelve a quitar. Los artículos que cambiaron desde la compra se quedan como están.""";

  /// ```dart
  /// "Compra deshecha"
  /// ```
  String get undoTripDone => """Compra deshecha""";

  /// ```dart
  /// "Esta compra ya no se puede deshacer"
  /// ```
  String get undoTripConflict => """Esta compra ya no se puede deshacer""";

  /// ```dart
  /// "No se pudo deshacer la compra."
  /// ```
  String get undoTripFailed => """No se pudo deshacer la compra.""";

  /// ```dart
  /// "Algunos artículos se quedaron como estaban"
  /// ```
  String get undoSkippedTitle =>
      """Algunos artículos se quedaron como estaban""";

  /// ```dart
  /// "La compra se deshizo, pero estos artículos no se restauraron:"
  /// ```
  String get undoSkippedBody =>
      """La compra se deshizo, pero estos artículos no se restauraron:""";

  /// ```dart
  /// "Un artículo"
  /// ```
  String get undoSkippedUnnamed => """Un artículo""";

  /// ```dart
  /// "cambió después de la compra"
  /// ```
  String get undoSkippedChanged => """cambió después de la compra""";

  /// ```dart
  /// "se eliminó"
  /// ```
  String get undoSkippedGone => """se eliminó""";

  /// ```dart
  /// "Deshecha"
  /// ```
  String get undoneBadge => """Deshecha""";

  /// ```dart
  /// "Algo salió mal. Inténtalo de nuevo."
  /// ```
  String get loadFailed => """Algo salió mal. Inténtalo de nuevo.""";

  /// ```dart
  /// "Sin categoría"
  /// ```
  String get uncategorized => """Sin categoría""";
}

class ShareMessagesEs extends ShareMessages {
  final MessagesEs _parent;
  const ShareMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Compartir con Pantry"
  /// ```
  String get title => """Compartir con Pantry""";

  /// ```dart
  /// "Elegir casa"
  /// ```
  String get chooseHouse => """Elegir casa""";

  /// ```dart
  /// "Subir a"
  /// ```
  String get choosePhotoDestination => """Subir a""";

  /// ```dart
  /// "Tablón de fotos"
  /// ```
  String get photoBoardRoot => """Tablón de fotos""";

  /// ```dart
  /// "Nueva carpeta"
  /// ```
  String get newFolder => """Nueva carpeta""";

  /// ```dart
  /// "Nombre de la carpeta"
  /// ```
  String get newFolderName => """Nombre de la carpeta""";

  /// ```dart
  /// "No se pudo crear la carpeta."
  /// ```
  String get failedToCreateFolder => """No se pudo crear la carpeta.""";

  /// ```dart
  /// "No se pudo abrir el contenido compartido."
  /// ```
  String get failedToOpenShare =>
      """No se pudo abrir el contenido compartido.""";

  /// ```dart
  /// "No hay casas disponibles. Crea una casa primero."
  /// ```
  String get noHouses => """No hay casas disponibles. Crea una casa primero.""";
}

class RecurrenceMessagesEs extends RecurrenceMessages {
  final MessagesEs _parent;
  const RecurrenceMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Recurrencia"
  /// ```
  String get title => """Recurrencia""";

  /// ```dart
  /// "Preajustes"
  /// ```
  String get presets => """Preajustes""";

  /// ```dart
  /// "Diario"
  /// ```
  String get daily => """Diario""";

  /// ```dart
  /// "Semanal"
  /// ```
  String get weekly => """Semanal""";

  /// ```dart
  /// "Mensual"
  /// ```
  String get monthly => """Mensual""";

  /// ```dart
  /// "Cada"
  /// ```
  String get everyLabel => """Cada""";

  /// ```dart
  /// "Unidad"
  /// ```
  String get unit => """Unidad""";

  /// ```dart
  /// "días"
  /// ```
  String get unitDays => """días""";

  /// ```dart
  /// "semanas"
  /// ```
  String get unitWeeks => """semanas""";

  /// ```dart
  /// "meses"
  /// ```
  String get unitMonths => """meses""";

  /// ```dart
  /// "años"
  /// ```
  String get unitYears => """años""";

  /// ```dart
  /// "Repetir en"
  /// ```
  String get repeatOn => """Repetir en""";

  /// ```dart
  /// "Días del mes"
  /// ```
  String get monthlyModeDays => """Días del mes""";

  /// ```dart
  /// "Un día de la semana del mes"
  /// ```
  String get monthlyModeWeekday => """Un día de la semana del mes""";

  /// ```dart
  /// "Déjalo vacío para repetir el mismo día cada mes"
  /// ```
  String get monthDaysHint =>
      """Déjalo vacío para repetir el mismo día cada mes""";

  /// ```dart
  /// "Fecha"
  /// ```
  String get yearlyDate => """Fecha""";

  /// ```dart
  /// "Déjalo vacío para repetir la misma fecha cada año"
  /// ```
  String get yearlyDateHint =>
      """Déjalo vacío para repetir la misma fecha cada año""";

  /// ```dart
  /// "Elegir fecha"
  /// ```
  String get pickDate => """Elegir fecha""";

  /// ```dart
  /// "Termina"
  /// ```
  String get ends => """Termina""";

  /// ```dart
  /// "Nunca"
  /// ```
  String get never => """Nunca""";

  /// ```dart
  /// "Después de"
  /// ```
  String get after => """Después de""";

  /// ```dart
  /// "repeticiones"
  /// ```
  String get occurrences => """repeticiones""";

  /// ```dart
  /// "En fecha"
  /// ```
  String get onDate => """En fecha""";

  /// ```dart
  /// "Contar intervalo desde que se marca el artículo"
  /// ```
  String get countFromCompletion =>
      """Contar intervalo desde que se marca el artículo""";

  /// ```dart
  /// "El horario es fijo: el artículo reaparece en su próxima ocurrencia programada, sin importar cuándo lo marques."
  /// ```
  String get countFromCompletionHintOff =>
      """El horario es fijo: el artículo reaparece en su próxima ocurrencia programada, sin importar cuándo lo marques.""";

  /// ```dart
  /// "La próxima ocurrencia se cuenta desde el momento en que marcas el artículo, así que siempre vuelve un intervalo completo después de completarlo."
  /// ```
  String get countFromCompletionHintOn =>
      """La próxima ocurrencia se cuenta desde el momento en que marcas el artículo, así que siempre vuelve un intervalo completo después de completarlo.""";

  /// ```dart
  /// "Resumen"
  /// ```
  String get summary => """Resumen""";

  /// ```dart
  /// "no establecido"
  /// ```
  String get notSet => """no establecido""";

  /// ```dart
  /// "establecido"
  /// ```
  String get set => """establecido""";

  /// ```dart
  /// "cada $unit"
  /// ```
  String every(String unit) => """cada $unit""";

  /// ```dart
  /// "Cada $unit"
  /// ```
  String everyButton(String unit) => """Cada $unit""";

  /// ```dart
  /// "los $days"
  /// ```
  String onDays(String days) => """los $days""";

  /// ```dart
  /// "el $days"
  /// ```
  String onTheDays(String days) => """el $days""";

  /// ```dart
  /// "${_plural(count, one: 'el día $days', many: 'los días $days')}"
  /// ```
  String onMonthDays(int count, String days) =>
      """${_plural(count, one: 'el día $days', many: 'los días $days')}""";

  /// ```dart
  /// "el $date"
  /// ```
  String onYearlyDate(String date) => """el $date""";

  /// ```dart
  /// "$ordinal $day"
  /// ```
  String ordinalDay(String ordinal, String day) => """$ordinal $day""";

  /// ```dart
  /// "${_plural(count, one: 'día', many: '$count días')}"
  /// ```
  String day(int count) =>
      """${_plural(count, one: 'día', many: '$count días')}""";

  /// ```dart
  /// "${_plural(count, one: 'semana', many: '$count semanas')}"
  /// ```
  String week(int count) =>
      """${_plural(count, one: 'semana', many: '$count semanas')}""";

  /// ```dart
  /// "${_plural(count, one: 'mes', many: '$count meses')}"
  /// ```
  String month(int count) =>
      """${_plural(count, one: 'mes', many: '$count meses')}""";

  /// ```dart
  /// "${_plural(count, one: 'año', many: '$count años')}"
  /// ```
  String year(int count) =>
      """${_plural(count, one: 'año', many: '$count años')}""";
  DayNamesRecurrenceMessagesEs get dayNames =>
      DayNamesRecurrenceMessagesEs(this);
  DayAbbrRecurrenceMessagesEs get dayAbbr => DayAbbrRecurrenceMessagesEs(this);
  OrdinalRecurrenceMessagesEs get ordinal => OrdinalRecurrenceMessagesEs(this);
  OrdinalInlineRecurrenceMessagesEs get ordinalInline =>
      OrdinalInlineRecurrenceMessagesEs(this);
}

class DayNamesRecurrenceMessagesEs extends DayNamesRecurrenceMessages {
  final RecurrenceMessagesEs _parent;
  const DayNamesRecurrenceMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Lunes"
  /// ```
  String get monday => """Lunes""";

  /// ```dart
  /// "Martes"
  /// ```
  String get tuesday => """Martes""";

  /// ```dart
  /// "Miércoles"
  /// ```
  String get wednesday => """Miércoles""";

  /// ```dart
  /// "Jueves"
  /// ```
  String get thursday => """Jueves""";

  /// ```dart
  /// "Viernes"
  /// ```
  String get friday => """Viernes""";

  /// ```dart
  /// "Sábado"
  /// ```
  String get saturday => """Sábado""";

  /// ```dart
  /// "Domingo"
  /// ```
  String get sunday => """Domingo""";
}

class DayAbbrRecurrenceMessagesEs extends DayAbbrRecurrenceMessages {
  final RecurrenceMessagesEs _parent;
  const DayAbbrRecurrenceMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Lu"
  /// ```
  String get mo => """Lu""";

  /// ```dart
  /// "Ma"
  /// ```
  String get tu => """Ma""";

  /// ```dart
  /// "Mi"
  /// ```
  String get we => """Mi""";

  /// ```dart
  /// "Ju"
  /// ```
  String get th => """Ju""";

  /// ```dart
  /// "Vi"
  /// ```
  String get fr => """Vi""";

  /// ```dart
  /// "Sá"
  /// ```
  String get sa => """Sá""";

  /// ```dart
  /// "Do"
  /// ```
  String get su => """Do""";
}

class OrdinalRecurrenceMessagesEs extends OrdinalRecurrenceMessages {
  final RecurrenceMessagesEs _parent;
  const OrdinalRecurrenceMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Primero"
  /// ```
  String get first => """Primero""";

  /// ```dart
  /// "Segundo"
  /// ```
  String get second => """Segundo""";

  /// ```dart
  /// "Tercero"
  /// ```
  String get third => """Tercero""";

  /// ```dart
  /// "Cuarto"
  /// ```
  String get fourth => """Cuarto""";

  /// ```dart
  /// "Último"
  /// ```
  String get last => """Último""";
}

class OrdinalInlineRecurrenceMessagesEs
    extends OrdinalInlineRecurrenceMessages {
  final RecurrenceMessagesEs _parent;
  const OrdinalInlineRecurrenceMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "primer"
  /// ```
  String get first => """primer""";

  /// ```dart
  /// "segundo"
  /// ```
  String get second => """segundo""";

  /// ```dart
  /// "tercer"
  /// ```
  String get third => """tercer""";

  /// ```dart
  /// "cuarto"
  /// ```
  String get fourth => """cuarto""";

  /// ```dart
  /// "último"
  /// ```
  String get last => """último""";
}

class SyncMessagesEs extends SyncMessages {
  final MessagesEs _parent;
  const SyncMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Sin conexión"
  /// ```
  String get offline => """Sin conexión""";

  /// ```dart
  /// "Sincronizando cambios…"
  /// ```
  String get syncing => """Sincronizando cambios…""";

  /// ```dart
  /// "Todos los cambios guardados"
  /// ```
  String get synced => """Todos los cambios guardados""";

  /// ```dart
  /// "${_plural(count, one: '1 cambio esperando a sincronizar', many: '${count} cambios esperando a sincronizar')}"
  /// ```
  String pendingChanges(int count) =>
      """${_plural(count, one: '1 cambio esperando a sincronizar', many: '${count} cambios esperando a sincronizar')}""";

  /// ```dart
  /// "No se pudieron sincronizar los cambios"
  /// ```
  String get syncError => """No se pudieron sincronizar los cambios""";

  /// ```dart
  /// "No se pudo guardar «${name}»: el servidor rechazó el cambio (${status})."
  /// ```
  String refusedNamed(String name, int status) =>
      """No se pudo guardar «${name}»: el servidor rechazó el cambio (${status}).""";

  /// ```dart
  /// "No se pudo guardar un cambio: el servidor lo rechazó (${status})."
  /// ```
  String refusedOne(int status) =>
      """No se pudo guardar un cambio: el servidor lo rechazó (${status}).""";

  /// ```dart
  /// "No se pudieron guardar ${count} cambios: el servidor los rechazó (${status})."
  /// ```
  String refusedMany(int count, int status) =>
      """No se pudieron guardar ${count} cambios: el servidor los rechazó (${status}).""";

  /// ```dart
  /// "No se pudo guardar «${name}». El servidor respondió: ${reason}"
  /// ```
  String refusedNamedSaying(String name, String reason) =>
      """No se pudo guardar «${name}». El servidor respondió: ${reason}""";

  /// ```dart
  /// "No se pudo guardar un cambio. El servidor respondió: ${reason}"
  /// ```
  String refusedOneSaying(String reason) =>
      """No se pudo guardar un cambio. El servidor respondió: ${reason}""";

  /// ```dart
  /// "No se pudieron guardar ${count} cambios. El servidor respondió: ${reason}"
  /// ```
  String refusedManySaying(int count, String reason) =>
      """No se pudieron guardar ${count} cambios. El servidor respondió: ${reason}""";

  /// ```dart
  /// "No se pudo guardar «${name}»: el servidor siguió fallando."
  /// ```
  String failedNamed(String name) =>
      """No se pudo guardar «${name}»: el servidor siguió fallando.""";

  /// ```dart
  /// "No se pudo guardar un cambio: el servidor siguió fallando."
  /// ```
  String get failedOne =>
      """No se pudo guardar un cambio: el servidor siguió fallando.""";

  /// ```dart
  /// "No se pudieron guardar ${count} cambios: el servidor siguió fallando."
  /// ```
  String failedMany(int count) =>
      """No se pudieron guardar ${count} cambios: el servidor siguió fallando.""";

  /// ```dart
  /// "Reintentar"
  /// ```
  String get retry => """Reintentar""";
}

class MarkdownEditorMessagesEs extends MarkdownEditorMessages {
  final MessagesEs _parent;
  const MarkdownEditorMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Markdown"
  /// ```
  String get editSource => """Markdown""";

  /// ```dart
  /// "Texto enriquecido"
  /// ```
  String get editRich => """Texto enriquecido""";

  /// ```dart
  /// "Insertar tabla"
  /// ```
  String get insertTable => """Insertar tabla""";

  /// ```dart
  /// "Columnas"
  /// ```
  String get tableColumns => """Columnas""";

  /// ```dart
  /// "Filas"
  /// ```
  String get tableRows => """Filas""";

  /// ```dart
  /// "Columna $n"
  /// ```
  String tableColumnHeader(int n) => """Columna $n""";

  /// ```dart
  /// "Insertar"
  /// ```
  String get insert => """Insertar""";

  /// ```dart
  /// "Añadir fila"
  /// ```
  String get addTableRow => """Añadir fila""";

  /// ```dart
  /// "Añadir columna"
  /// ```
  String get addTableColumn => """Añadir columna""";

  /// ```dart
  /// "Quitar fila"
  /// ```
  String get removeTableRow => """Quitar fila""";

  /// ```dart
  /// "Quitar columna"
  /// ```
  String get removeTableColumn => """Quitar columna""";

  /// ```dart
  /// "Eliminar tabla"
  /// ```
  String get deleteTable => """Eliminar tabla""";

  /// ```dart
  /// "Editar tabla"
  /// ```
  String get editTable => """Editar tabla""";

  /// ```dart
  /// "Listo"
  /// ```
  String get doneEditingTable => """Listo""";
}

class WearMessagesEs extends WearMessages {
  final MessagesEs _parent;
  const WearMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Sesión iniciada como ${name}"
  /// ```
  String signedInAs(String name) => """Sesión iniciada como ${name}""";

  /// ```dart
  /// "Inicia sesión en tu teléfono"
  /// ```
  String get notSignedIn => """Inicia sesión en tu teléfono""";

  /// ```dart
  /// "Cambiar de lista"
  /// ```
  String get changeList => """Cambiar de lista""";

  /// ```dart
  /// "Recorrido"
  /// ```
  String get progression => """Recorrido""";

  /// ```dart
  /// "Hecho"
  /// ```
  String get done => """Hecho""";

  /// ```dart
  /// "Quitados"
  /// ```
  String get skipped => """Quitados""";

  /// ```dart
  /// "Cuenta"
  /// ```
  String get account => """Cuenta""";

  /// ```dart
  /// "Marcar como hecho"
  /// ```
  String get markDone => """Marcar como hecho""";

  /// ```dart
  /// "Marcar como pendiente"
  /// ```
  String get markUndone => """Marcar como pendiente""";

  /// ```dart
  /// "Recurrencia"
  /// ```
  String get repeats => """Recurrencia""";

  /// ```dart
  /// "Abrir en el teléfono"
  /// ```
  String get openOnPhone => """Abrir en el teléfono""";

  /// ```dart
  /// "Mira tu teléfono"
  /// ```
  String get openedOnPhone => """Mira tu teléfono""";

  /// ```dart
  /// "No se pudo contactar con tu teléfono"
  /// ```
  String get openOnPhoneFailed => """No se pudo contactar con tu teléfono""";

  /// ```dart
  /// "Añadido por"
  /// ```
  String get addedBy => """Añadido por""";

  /// ```dart
  /// "Añadido"
  /// ```
  String get added => """Añadido""";

  /// ```dart
  /// "Actualizado"
  /// ```
  String get updated => """Actualizado""";

  /// ```dart
  /// "Tareas"
  /// ```
  String get tasks => """Tareas""";

  /// ```dart
  /// "$count en espera"
  /// ```
  String queued(int count) => """$count en espera""";

  /// ```dart
  /// "Nada que marcar"
  /// ```
  String get nothingToCheckOff => """Nada que marcar""";

  /// ```dart
  /// "No has quitado nada"
  /// ```
  String get nothingRemoved => """No has quitado nada""";

  /// ```dart
  /// "Quedan $count"
  /// ```
  String tasksLeft(int count) => """Quedan $count""";

  /// ```dart
  /// "Todo hecho"
  /// ```
  String get allTasksDone => """Todo hecho""";

  /// ```dart
  /// "Esta nota está vacía"
  /// ```
  String get emptyNote => """Esta nota está vacía""";

  /// ```dart
  /// "Aún no hay listas aquí"
  /// ```
  String get noLists => """Aún no hay listas aquí""";

  /// ```dart
  /// "Configurar Pantry"
  /// ```
  String get setupTitle => """Configurar Pantry""";

  /// ```dart
  /// "Inicia sesión desde tu teléfono: aquí no hay que escribir nada."
  /// ```
  String get setupBody =>
      """Inicia sesión desde tu teléfono: aquí no hay que escribir nada.""";

  /// ```dart
  /// "Sin conexión al teléfono"
  /// ```
  String get setupNoLink => """Sin conexión al teléfono""";

  /// ```dart
  /// "Este reloj no alcanza ningún teléfono. Pantry necesita uno para iniciar sesión."
  /// ```
  String get setupNoLinkBody =>
      """Este reloj no alcanza ningún teléfono. Pantry necesita uno para iniciar sesión.""";

  /// ```dart
  /// "Conecta tu teléfono"
  /// ```
  String get setupNoPhone => """Conecta tu teléfono""";

  /// ```dart
  /// "Acerca tu teléfono y deja esta pantalla abierta."
  /// ```
  String get setupNoPhoneBody =>
      """Acerca tu teléfono y deja esta pantalla abierta.""";

  /// ```dart
  /// "Inicia sesión primero en tu teléfono"
  /// ```
  String get setupPhoneSignedOut => """Inicia sesión primero en tu teléfono""";

  /// ```dart
  /// "Tu teléfono aún no ha iniciado sesión en Pantry."
  /// ```
  String get setupPhoneSignedOutBody =>
      """Tu teléfono aún no ha iniciado sesión en Pantry.""";

  /// ```dart
  /// "Trayendo tus listas"
  /// ```
  String get setupSyncing => """Trayendo tus listas""";

  /// ```dart
  /// "Casi está."
  /// ```
  String get setupSyncingBody => """Casi está.""";

  /// ```dart
  /// "$count sin enviar"
  /// ```
  String signOutPending(int count) => """$count sin enviar""";

  /// ```dart
  /// "Enviar primero"
  /// ```
  String get signOutWait => """Enviar primero""";

  /// ```dart
  /// "Enviando…"
  /// ```
  String get signOutSending => """Enviando…""";

  /// ```dart
  /// "Cerrar sesión igualmente"
  /// ```
  String get signOutAnyway => """Cerrar sesión igualmente""";

  /// ```dart
  /// "¿Cerrar sesión?"
  /// ```
  String get signOutTitle => """¿Cerrar sesión?""";

  /// ```dart
  /// "Este reloj olvidará tu casa. Tu teléfono seguirá con la sesión iniciada."
  /// ```
  String get signOutBody =>
      """Este reloj olvidará tu casa. Tu teléfono seguirá con la sesión iniciada.""";

  /// ```dart
  /// "Casa"
  /// ```
  String get house => """Casa""";

  /// ```dart
  /// "Aún no hay casas"
  /// ```
  String get noHouses => """Aún no hay casas""";

  /// ```dart
  /// "Mostrando ${name}"
  /// ```
  String nowShowing(String name) => """Mostrando ${name}""";

  /// ```dart
  /// "Ajustes"
  /// ```
  String get settings => """Ajustes""";

  /// ```dart
  /// "Actualizar"
  /// ```
  String get refreshInterval => """Actualizar""";

  /// ```dart
  /// "Desactivado"
  /// ```
  String get refreshOff => """Desactivado""";

  /// ```dart
  /// "$count segundos"
  /// ```
  String refreshSeconds(int count) => """$count segundos""";

  /// ```dart
  /// "$count minutos"
  /// ```
  String refreshMinutes(int count) => """$count minutos""";

  /// ```dart
  /// "Todo guardado"
  /// ```
  String get allSaved => """Todo guardado""";

  /// ```dart
  /// "sincronizado ${when}"
  /// ```
  String syncedAgo(String when) => """sincronizado ${when}""";

  /// ```dart
  /// "ahora mismo"
  /// ```
  String get agoJustNow => """ahora mismo""";

  /// ```dart
  /// "hace $count min"
  /// ```
  String agoMinutes(int count) => """hace $count min""";

  /// ```dart
  /// "hace $count h"
  /// ```
  String agoHours(int count) => """hace $count h""";

  /// ```dart
  /// "hace $count d"
  /// ```
  String agoDays(int count) => """hace $count d""";

  /// ```dart
  /// "Configurar de nuevo"
  /// ```
  String get setUpAgain => """Configurar de nuevo""";

  /// ```dart
  /// "Tu teléfono debe volver a iniciar sesión en este reloj."
  /// ```
  String get sessionExpiredShort =>
      """Tu teléfono debe volver a iniciar sesión en este reloj.""";

  /// ```dart
  /// "Compra privada"
  /// ```
  String get privateTrip => """Compra privada""";

  /// ```dart
  /// "Necesita conexión"
  /// ```
  String get needsConnection => """Necesita conexión""";

  /// ```dart
  /// "El servidor necesita Wi-Fi"
  /// ```
  String get needsWifi => """El servidor necesita Wi-Fi""";

  /// ```dart
  /// "Elige una lista primero"
  /// ```
  String get pickAList => """Elige una lista primero""";

  /// ```dart
  /// "$count seleccionadas"
  /// ```
  String nSelected(int count) => """$count seleccionadas""";

  /// ```dart
  /// "Chips en este reloj"
  /// ```
  String get chipsTitle => """Chips en este reloj""";

  /// ```dart
  /// "Aún no hay tiendas"
  /// ```
  String get noStoresHere => """Aún no hay tiendas""";

  /// ```dart
  /// "Aquí"
  /// ```
  String get hereNow => """Aquí""";

  /// ```dart
  /// "Siguiente: ${store}"
  /// ```
  String nextIs(String store) => """Siguiente: ${store}""";

  /// ```dart
  /// "No se pudo avanzar"
  /// ```
  String get advanceFailed => """No se pudo avanzar""";

  /// ```dart
  /// "No se pudo terminar la compra"
  /// ```
  String get finishFailed => """No se pudo terminar la compra""";

  /// ```dart
  /// "Empezar la mía"
  /// ```
  String get startMyOwn => """Empezar la mía""";

  /// ```dart
  /// "$name +$count"
  /// ```
  String plusOthers(String name, int count) => """$name +$count""";

  /// ```dart
  /// "No se pudo unir"
  /// ```
  String get joinFailed => """No se pudo unir""";

  /// ```dart
  /// "Compra compartida"
  /// ```
  String get sharedTrip => """Compra compartida""";

  /// ```dart
  /// "La compra sigue para los demás."
  /// ```
  String get leaveTripBody => """La compra sigue para los demás.""";

  /// ```dart
  /// "No se pudo salir"
  /// ```
  String get leaveFailed => """No se pudo salir""";

  /// ```dart
  /// "Termina para todos. Nada marcado llega a tus listas."
  /// ```
  String get cancelTripBody =>
      """Termina para todos. Nada marcado llega a tus listas.""";

  /// ```dart
  /// "No se pudo cancelar"
  /// ```
  String get cancelFailed => """No se pudo cancelar""";

  /// ```dart
  /// "${_plural(count, one: '1 comprado', many: '$count comprados')}"
  /// ```
  String boughtTally(int count) =>
      """${_plural(count, one: '1 comprado', many: '$count comprados')}""";

  /// ```dart
  /// "${_plural(count, one: '1 tienda', many: '$count tiendas')}"
  /// ```
  String storeTally(int count) =>
      """${_plural(count, one: '1 tienda', many: '$count tiendas')}""";

  /// ```dart
  /// "Sin definir"
  /// ```
  String get notBilled => """Sin definir""";

  /// ```dart
  /// "Moneda"
  /// ```
  String get currency => """Moneda""";

  /// ```dart
  /// "Solo números"
  /// ```
  String get notANumber => """Solo números""";

  /// ```dart
  /// "Corona"
  /// ```
  String get crown => """Corona""";

  /// ```dart
  /// "Desplazar la lista"
  /// ```
  String get crownScrollsList => """Desplazar la lista""";

  /// ```dart
  /// "Cambiar de página"
  /// ```
  String get crownTurnsPages => """Cambiar de página""";

  /// ```dart
  /// "Deshacer"
  /// ```
  String get undoWindow => """Deshacer""";

  /// ```dart
  /// "Desactivado"
  /// ```
  String get undoOff => """Desactivado""";

  /// ```dart
  /// "${_plural(count, one: '1 segundo', many: '$count segundos')}"
  /// ```
  String undoSeconds(int count) =>
      """${_plural(count, one: '1 segundo', many: '$count segundos')}""";

  /// ```dart
  /// "Iniciar sesión con QR"
  /// ```
  String get qrSignIn => """Iniciar sesión con QR""";

  /// ```dart
  /// "Tu servidor"
  /// ```
  String get qrServer => """Tu servidor""";

  /// ```dart
  /// "cloud.example.com"
  /// ```
  String get qrServerHint => """cloud.example.com""";

  /// ```dart
  /// "Mostrar código"
  /// ```
  String get qrShowCode => """Mostrar código""";

  /// ```dart
  /// "No se pudo contactar con ese servidor"
  /// ```
  String get qrUnreachable => """No se pudo contactar con ese servidor""";

  /// ```dart
  /// "El código ha caducado"
  /// ```
  String get qrExpired => """El código ha caducado""";

  /// ```dart
  /// "No se pudo guardar el inicio de sesión en este reloj"
  /// ```
  String get qrNotSaved =>
      """No se pudo guardar el inicio de sesión en este reloj""";

  /// ```dart
  /// "Empezar de nuevo"
  /// ```
  String get qrStartOver => """Empezar de nuevo""";

  /// ```dart
  /// "${host} envía un certificado que este reloj no puede verificar. Confía en él solo si la huella es la que esperas."
  /// ```
  String certUntrustedBody(String host) =>
      """${host} envía un certificado que este reloj no puede verificar. Confía en él solo si la huella es la que esperas.""";

  /// ```dart
  /// "Servidor sin verificar"
  /// ```
  String get certUntrustedShort => """Servidor sin verificar""";

  /// ```dart
  /// "Dirección del servidor cambiada"
  /// ```
  String get serverMovedShort => """Dirección del servidor cambiada""";

  /// ```dart
  /// "Confiar en el certificado"
  /// ```
  String get trustCertificate => """Confiar en el certificado""";

  /// ```dart
  /// "Confiar"
  /// ```
  String get certTrust => """Confiar""";

  /// ```dart
  /// "No se pudo leer el certificado del servidor"
  /// ```
  String get certUnreadable =>
      """No se pudo leer el certificado del servidor""";

  /// ```dart
  /// "Notificaciones"
  /// ```
  String get notifications => """Notificaciones""";

  /// ```dart
  /// "Permitidas"
  /// ```
  String get notificationsAllowed => """Permitidas""";

  /// ```dart
  /// "Bloqueadas"
  /// ```
  String get notificationsBlocked => """Bloqueadas""";

  /// ```dart
  /// "Compra"
  /// ```
  String get shoppingTripChip => """Compra""";

  /// ```dart
  /// "Seguir al teléfono"
  /// ```
  String get followPhone => """Seguir al teléfono""";

  /// ```dart
  /// "Color de acento"
  /// ```
  String get accent => """Color de acento""";

  /// ```dart
  /// "Tu color de Nextcloud"
  /// ```
  String get accentServer => """Tu color de Nextcloud""";

  /// ```dart
  /// "Color de Pantry"
  /// ```
  String get accentApp => """Color de Pantry""";

  /// ```dart
  /// "+$amount"
  /// ```
  String stockRaised(String amount) => """+$amount""";

  /// ```dart
  /// "−$amount"
  /// ```
  String stockLowered(String amount) => """−$amount""";

  /// ```dart
  /// "Terminar de ajustar"
  /// ```
  String get stockClose => """Terminar de ajustar""";

  /// ```dart
  /// "No hace falta reponer nada"
  /// ```
  String get nothingNeedsRestock => """No hace falta reponer nada""";
}

class WatchMessagesEs extends WatchMessages {
  final MessagesEs _parent;
  const WatchMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Reloj"
  /// ```
  String get title => """Reloj""";

  /// ```dart
  /// "${name} quiere iniciar sesión"
  /// ```
  String requestTitle(String name) => """${name} quiere iniciar sesión""";

  /// ```dart
  /// "Usará tu cuenta ${account} en ${server}."
  /// ```
  String requestBody(String account, String server) =>
      """Usará tu cuenta ${account} en ${server}.""";

  /// ```dart
  /// "Permítelo solo si el reloj es tuyo. Tendrá el mismo acceso a tu hogar que este teléfono."
  /// ```
  String get requestWarning =>
      """Permítelo solo si el reloj es tuyo. Tendrá el mismo acceso a tu hogar que este teléfono.""";

  /// ```dart
  /// "Permitir"
  /// ```
  String get allow => """Permitir""";

  /// ```dart
  /// "Denegar"
  /// ```
  String get deny => """Denegar""";

  /// ```dart
  /// "Iniciando sesión en tu reloj"
  /// ```
  String get transferring => """Iniciando sesión en tu reloj""";

  /// ```dart
  /// "Deja esta pantalla abierta hasta que termine."
  /// ```
  String get transferringBody =>
      """Deja esta pantalla abierta hasta que termine.""";

  /// ```dart
  /// "Tu reloj ha iniciado sesión"
  /// ```
  String get pairedSnack => """Tu reloj ha iniciado sesión""";

  /// ```dart
  /// "No se pudo contactar con tu reloj"
  /// ```
  String get pairFailedSnack => """No se pudo contactar con tu reloj""";

  /// ```dart
  /// "Abre Pantry en tu reloj y toca Abrir en el teléfono. La solicitud aparecerá aquí."
  /// ```
  String get waitingBody =>
      """Abre Pantry en tu reloj y toca Abrir en el teléfono. La solicitud aparecerá aquí.""";

  /// ```dart
  /// "Tu reloj tiene sesión iniciada y se mantiene al día con este teléfono."
  /// ```
  String get pairedBody =>
      """Tu reloj tiene sesión iniciada y se mantiene al día con este teléfono.""";

  /// ```dart
  /// "Sesión iniciada"
  /// ```
  String get pairedStatus => """Sesión iniciada""";

  /// ```dart
  /// "Tu reloj"
  /// ```
  String get unnamedWatch => """Tu reloj""";

  /// ```dart
  /// "Desvincular reloj"
  /// ```
  String get unpair => """Desvincular reloj""";

  /// ```dart
  /// "Cerrar la sesión de este reloj y dejar de sincronizar con él"
  /// ```
  String get unpairSubtitle =>
      """Cerrar la sesión de este reloj y dejar de sincronizar con él""";

  /// ```dart
  /// "¿Desvincular este reloj?"
  /// ```
  String get unpairTitle => """¿Desvincular este reloj?""";

  /// ```dart
  /// "El reloj cerrará la sesión y olvidará tu hogar. Puedes configurarlo de nuevo cuando quieras."
  /// ```
  String get unpairBody =>
      """El reloj cerrará la sesión y olvidará tu hogar. Puedes configurarlo de nuevo cuando quieras.""";

  /// ```dart
  /// "Detalles del artículo en el reloj"
  /// ```
  String get chipsTitle => """Detalles del artículo en el reloj""";

  /// ```dart
  /// "El reloj elige sus propios detalles del artículo, en Chips en este reloj dentro de sus ajustes. Cambiarlos en este teléfono no afecta al reloj."
  /// ```
  String get chipsBody =>
      """El reloj elige sus propios detalles del artículo, en Chips en este reloj dentro de sus ajustes. Cambiarlos en este teléfono no afecta al reloj.""";
}

class WatchTipsMessagesEs extends WatchTipsMessages {
  final MessagesEs _parent;
  const WatchTipsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Consejos"
  /// ```
  String get section => """Consejos""";

  /// ```dart
  /// "Recorridos breves de cómo funciona la app del reloj en tu muñeca."
  /// ```
  String get sectionBody =>
      """Recorridos breves de cómo funciona la app del reloj en tu muñeca.""";

  /// ```dart
  /// "Paso a paso"
  /// ```
  String get stepsLabel => """Paso a paso""";

  /// ```dart
  /// "Configura tu reloj"
  /// ```
  String get pairTitle => """Configura tu reloj""";

  /// ```dart
  /// "Inicia sesión en el reloj desde este teléfono"
  /// ```
  String get pairSubtitle =>
      """Inicia sesión en el reloj desde este teléfono""";

  /// ```dart
  /// "Un reloj es mal sitio para escribir una contraseña, así que toma prestado el inicio de sesión de este teléfono. En la muñeca no se escribe nada."
  /// ```
  String get pairBody =>
      """Un reloj es mal sitio para escribir una contraseña, así que toma prestado el inicio de sesión de este teléfono. En la muñeca no se escribe nada.""";

  /// ```dart
  /// "Abre Pantry en tu reloj. Mostrará una pantalla de configuración."
  /// ```
  String get pairStep1 =>
      """Abre Pantry en tu reloj. Mostrará una pantalla de configuración.""";

  /// ```dart
  /// "Toca «Abrir en el teléfono». El reloj le pide a este teléfono que se encargue."
  /// ```
  String get pairStep2 =>
      """Toca «Abrir en el teléfono». El reloj le pide a este teléfono que se encargue.""";

  /// ```dart
  /// "Desbloquea este teléfono y toca «Permitir» en la solicitud que aparece aquí."
  /// ```
  String get pairStep3 =>
      """Desbloquea este teléfono y toca «Permitir» en la solicitud que aparece aquí.""";

  /// ```dart
  /// "Deja esta pantalla abierta hasta que diga que el reloj ha iniciado sesión."
  /// ```
  String get pairStep4 =>
      """Deja esta pantalla abierta hasta que diga que el reloj ha iniciado sesión.""";

  /// ```dart
  /// "¿No tienes el teléfono a mano? El reloj puede mostrar un código QR. Escanéalo con cualquier cámara y termina de iniciar sesión en el navegador que se abra."
  /// ```
  String get pairNote =>
      """¿No tienes el teléfono a mano? El reloj puede mostrar un código QR. Escanéalo con cualquier cámara y termina de iniciar sesión en el navegador que se abra.""";

  /// ```dart
  /// "Marca artículos"
  /// ```
  String get itemsTitle => """Marca artículos""";

  /// ```dart
  /// "Toca para marcar, mantén para los detalles"
  /// ```
  String get itemsSubtitle => """Toca para marcar, mantén para los detalles""";

  /// ```dart
  /// "La fila del centro de la pantalla es sobre la que actúa tu toque. Todo lo que puedes hacer con un artículo cuelga de esa fila."
  /// ```
  String get itemsBody =>
      """La fila del centro de la pantalla es sobre la que actúa tu toque. Todo lo que puedes hacer con un artículo cuelga de esa fila.""";

  /// ```dart
  /// "Toca la fila del centro para marcarla. Tócala otra vez para devolverla."
  /// ```
  String get itemsStep1 =>
      """Toca la fila del centro para marcarla. Tócala otra vez para devolverla.""";

  /// ```dart
  /// "Un anillo se vacía alrededor de la fila mientras el cambio todavía es reversible. Toca de nuevo dentro de esa ventana y no se escribe nada."
  /// ```
  String get itemsStep2 =>
      """Un anillo se vacía alrededor de la fila mientras el cambio todavía es reversible. Toca de nuevo dentro de esa ventana y no se escribe nada.""";

  /// ```dart
  /// "Mantén pulsada una fila para abrirla. Ahí están la cantidad, el precio, la categoría y las notas, junto a un botón que abre el artículo en este teléfono."
  /// ```
  String get itemsStep3 =>
      """Mantén pulsada una fila para abrirla. Ahí están la cantidad, el precio, la categoría y las notas, junto a un botón que abre el artículo en este teléfono.""";

  /// ```dart
  /// "Tocar una fila que no está en el centro simplemente la trae al centro. El toque siguiente es el que actúa, así que fallar la puntería solo cuesta un desplazamiento."
  /// ```
  String get itemsNote =>
      """Tocar una fila que no está en el centro simplemente la trae al centro. El toque siguiente es el que actúa, así que fallar la puntería solo cuesta un desplazamiento.""";

  /// ```dart
  /// "Muévete por la app"
  /// ```
  String get pagesTitle => """Muévete por la app""";

  /// ```dart
  /// "Desliza entre páginas y desliza para salir"
  /// ```
  String get pagesSubtitle => """Desliza entre páginas y desliza para salir""";

  /// ```dart
  /// "La app del reloj es una fila de páginas a pantalla completa bajo un solo título. No hay ningún menú que abrir."
  /// ```
  String get pagesBody =>
      """La app del reloj es una fila de páginas a pantalla completa bajo un solo título. No hay ningún menú que abrir.""";

  /// ```dart
  /// "Desliza de lado para pasar entre tu lista, el tablón de fotos, el muro de notas y la página de cuenta."
  /// ```
  String get pagesStep1 =>
      """Desliza de lado para pasar entre tu lista, el tablón de fotos, el muro de notas y la página de cuenta.""";

  /// ```dart
  /// "Las barras bajo el título dicen cuántas páginas hay y en cuál estás."
  /// ```
  String get pagesStep2 =>
      """Las barras bajo el título dicen cuántas páginas hay y en cuál estás.""";

  /// ```dart
  /// "Desliza desde el borde de la pantalla para salir de cualquier cosa que hayas abierto."
  /// ```
  String get pagesStep3 =>
      """Desliza desde el borde de la pantalla para salir de cualquier cosa que hayas abierto.""";

  /// ```dart
  /// "El título siempre nombra la página en la que estás, y la línea de debajo nombra el grupo al que pertenece la fila central."
  /// ```
  String get pagesNote =>
      """El título siempre nombra la página en la que estás, y la línea de debajo nombra el grupo al que pertenece la fila central.""";

  /// ```dart
  /// "Cambia de lista"
  /// ```
  String get listsTitle => """Cambia de lista""";

  /// ```dart
  /// "Toca el título de arriba"
  /// ```
  String get listsSubtitle => """Toca el título de arriba""";

  /// ```dart
  /// "El nombre de arriba de la pantalla es un botón. Tocarlo abre las dos cosas por las que dejarías una lista."
  /// ```
  String get listsBody =>
      """El nombre de arriba de la pantalla es un botón. Tocarlo abre las dos cosas por las que dejarías una lista.""";

  /// ```dart
  /// "Toca el nombre de la lista en la parte superior de la pantalla."
  /// ```
  String get listsStep1 =>
      """Toca el nombre de la lista en la parte superior de la pantalla.""";

  /// ```dart
  /// "Debajo se despliegan dos botones, «Empezar a comprar» y «Cambiar de lista»."
  /// ```
  String get listsStep2 =>
      """Debajo se despliegan dos botones, «Empezar a comprar» y «Cambiar de lista».""";

  /// ```dart
  /// "Toca «Cambiar de lista» y elige otra, o «Todas las listas» para verlo todo a la vez."
  /// ```
  String get listsStep3 =>
      """Toca «Cambiar de lista» y elige otra, o «Todas las listas» para verlo todo a la vez.""";

  /// ```dart
  /// "Los botones se pliegan solos a los pocos segundos, así que tocar el título sin querer no cuesta nada."
  /// ```
  String get listsNote =>
      """Los botones se pliegan solos a los pocos segundos, así que tocar el título sin querer no cuesta nada.""";

  /// ```dart
  /// "Haz una compra"
  /// ```
  String get shoppingTitle => """Haz una compra""";

  /// ```dart
  /// "Recorre las tiendas con el teléfono en el bolsillo"
  /// ```
  String get shoppingSubtitle =>
      """Recorre las tiendas con el teléfono en el bolsillo""";

  /// ```dart
  /// "Una compra convierte el reloj en un acompañante. Las páginas pasan a ser las que quieres en un pasillo, y la casa puede seguirlo."
  /// ```
  String get shoppingBody =>
      """Una compra convierte el reloj en un acompañante. Las páginas pasan a ser las que quieres en un pasillo, y la casa puede seguirlo.""";

  /// ```dart
  /// "Toca el título y luego «Empezar a comprar». Elige las listas, las tiendas y si tus convivientes ven la compra."
  /// ```
  String get shoppingStep1 =>
      """Toca el título y luego «Empezar a comprar». Elige las listas, las tiendas y si tus convivientes ven la compra.""";

  /// ```dart
  /// "Las páginas pasan a ser la compra misma, una para el avance, otra para la lista, otra para lo comprado y otra para lo saltado."
  /// ```
  String get shoppingStep2 =>
      """Las páginas pasan a ser la compra misma, una para el avance, otra para la lista, otra para lo comprado y otra para lo saltado.""";

  /// ```dart
  /// "Ve marcando sobre la marcha. Lo saltado va a su propia página y vuelve a la lista con un toque."
  /// ```
  String get shoppingStep3 =>
      """Ve marcando sobre la marcha. Lo saltado va a su propia página y vuelve a la lista con un toque.""";

  /// ```dart
  /// "Al salir de una tienda, el reloj pregunta cuánto cobró la caja y te lleva a la siguiente."
  /// ```
  String get shoppingStep4 =>
      """Al salir de una tienda, el reloj pregunta cuánto cobró la caja y te lleva a la siguiente.""";

  /// ```dart
  /// "Tras la última tienda, «Terminar compra» muestra el total antes de cerrar nada."
  /// ```
  String get shoppingStep5 =>
      """Tras la última tienda, «Terminar compra» muestra el total antes de cerrar nada.""";

  /// ```dart
  /// "Tocar una tienda en la página de avance lleva la compra directamente allí, hacia atrás igual que hacia delante, así que equivocarse es una corrección y no volver a empezar."
  /// ```
  String get shoppingNote =>
      """Tocar una tienda en la página de avance lleva la compra directamente allí, hacia atrás igual que hacia delante, así que equivocarse es una corrección y no volver a empezar.""";

  /// ```dart
  /// "Gira la corona"
  /// ```
  String get crownTitle => """Gira la corona""";

  /// ```dart
  /// "Desplaza la lista o pasa las páginas"
  /// ```
  String get crownSubtitle => """Desplaza la lista o pasa las páginas""";

  /// ```dart
  /// "Girar la corona o el bisel giratorio desplaza la lista que tienes delante, lo que mantiene el dedo fuera de lo que estás leyendo."
  /// ```
  String get crownBody =>
      """Girar la corona o el bisel giratorio desplaza la lista que tienes delante, lo que mantiene el dedo fuera de lo que estás leyendo.""";

  /// ```dart
  /// "Gira la corona para recorrer la lista fila a fila. La fila en la que se detiene es la fila sobre la que actúa un toque."
  /// ```
  String get crownStep1 =>
      """Gira la corona para recorrer la lista fila a fila. La fila en la que se detiene es la fila sobre la que actúa un toque.""";

  /// ```dart
  /// "Para que un giro cambie de página, abre «Cuenta», luego «Ajustes» y luego «Corona» en el reloj."
  /// ```
  String get crownStep2 =>
      """Para que un giro cambie de página, abre «Cuenta», luego «Ajustes» y luego «Corona» en el reloj.""";

  /// ```dart
  /// "Un giro hace una sola cosa a la vez. Si le das la corona a las páginas, las listas se desplazan solo con el dedo."
  /// ```
  String get crownNote =>
      """Un giro hace una sola cosa a la vez. Si le das la corona a las páginas, las listas se desplazan solo con el dedo.""";

  /// ```dart
  /// "Funciona sin cobertura"
  /// ```
  String get offlineTitle => """Funciona sin cobertura""";

  /// ```dart
  /// "Sigue marcando en el pasillo de los congelados"
  /// ```
  String get offlineSubtitle =>
      """Sigue marcando en el pasillo de los congelados""";

  /// ```dart
  /// "El reloj guarda su propia copia de tu hogar, así que abre y funciona sin nada al alcance. Sin teléfono, sin wifi y sin tarifa de datos en el reloj."
  /// ```
  String get offlineBody =>
      """El reloj guarda su propia copia de tu hogar, así que abre y funciona sin nada al alcance. Sin teléfono, sin wifi y sin tarifa de datos en el reloj.""";

  /// ```dart
  /// "Un punto pequeño en la parte superior de la pantalla significa que todo lo que has hecho está guardado."
  /// ```
  String get offlineStep1 =>
      """Un punto pequeño en la parte superior de la pantalla significa que todo lo que has hecho está guardado.""";

  /// ```dart
  /// "Una nube con un número al lado significa que hay esos cambios esperando una conexión."
  /// ```
  String get offlineStep2 =>
      """Una nube con un número al lado significa que hay esos cambios esperando una conexión.""";

  /// ```dart
  /// "Salen solos en cuanto el reloj vuelve a tener alcance. No hay nada que pulsar."
  /// ```
  String get offlineStep3 =>
      """Salen solos en cuanto el reloj vuelve a tener alcance. No hay nada que pulsar.""";

  /// ```dart
  /// "Ten una lista a un deslizamiento"
  /// ```
  String get tileTitle => """Ten una lista a un deslizamiento""";

  /// ```dart
  /// "Añade el mosaico de Pantry"
  /// ```
  String get tileSubtitle => """Añade el mosaico de Pantry""";

  /// ```dart
  /// "Los mosaicos son las pantallas que hay junto a la esfera del reloj. Pantry publica uno que nombra tus listas, para que una lista esté a un deslizamiento y no a un arranque de app."
  /// ```
  String get tileBody =>
      """Los mosaicos son las pantallas que hay junto a la esfera del reloj. Pantry publica uno que nombra tus listas, para que una lista esté a un deslizamiento y no a un arranque de app.""";

  /// ```dart
  /// "Desde la esfera del reloj, desliza de lado hasta llegar a los mosaicos."
  /// ```
  String get tileStep1 =>
      """Desde la esfera del reloj, desliza de lado hasta llegar a los mosaicos.""";

  /// ```dart
  /// "Mantén pulsado, toca el más y elige Pantry en la lista."
  /// ```
  String get tileStep2 =>
      """Mantén pulsado, toca el más y elige Pantry en la lista.""";

  /// ```dart
  /// "Toca una lista en el mosaico para abrir la app directamente en ella."
  /// ```
  String get tileStep3 =>
      """Toca una lista en el mosaico para abrir la app directamente en ella.""";
}

class TourMessagesEs extends TourMessages {
  final MessagesEs _parent;
  const TourMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Cambia de lista aquí"
  /// ```
  String get switcherTitle => """Cambia de lista aquí""";

  /// ```dart
  /// "Toca el nombre de la lista para pasar a otra o crear una nueva."
  /// ```
  String get switcherBody =>
      """Toca el nombre de la lista para pasar a otra o crear una nueva.""";

  /// ```dart
  /// "Añade un artículo"
  /// ```
  String get composeTitle => """Añade un artículo""";

  /// ```dart
  /// "Escribe aquí algo que necesites y añádelo. Los chips de arriba fijan la categoría, la cantidad y más."
  /// ```
  String get composeBody =>
      """Escribe aquí algo que necesites y añádelo. Los chips de arriba fijan la categoría, la cantidad y más.""";

  /// ```dart
  /// "Todo en un solo menú"
  /// ```
  String get menuTitle => """Todo en un solo menú""";

  /// ```dart
  /// "Mantén pulsado el artículo para ver todo lo que puedes hacer con él."
  /// ```
  String get menuBodyTouch =>
      """Mantén pulsado el artículo para ver todo lo que puedes hacer con él.""";

  /// ```dart
  /// "Haz clic derecho en el artículo para ver todo lo que puedes hacer con él."
  /// ```
  String get menuBodyPointer =>
      """Haz clic derecho en el artículo para ver todo lo que puedes hacer con él.""";

  /// ```dart
  /// "Desliza para acciones rápidas"
  /// ```
  String get swipeTitle => """Desliza para acciones rápidas""";

  /// ```dart
  /// "Desliza el artículo a la derecha para marcarlo, o a la izquierda para quitarlo o archivarlo. Desliza hasta el final para hacerlo de una vez."
  /// ```
  String get swipeBody =>
      """Desliza el artículo a la derecha para marcarlo, o a la izquierda para quitarlo o archivarlo. Desliza hasta el final para hacerlo de una vez.""";

  /// ```dart
  /// "Acciones rápidas al pasar el ratón"
  /// ```
  String get hoverTitle => """Acciones rápidas al pasar el ratón""";

  /// ```dart
  /// "Pasa el puntero sobre el artículo y sus acciones rápidas aparecen en su esquina."
  /// ```
  String get hoverBody =>
      """Pasa el puntero sobre el artículo y sus acciones rápidas aparecen en su esquina.""";

  /// ```dart
  /// "El menú de tu lista"
  /// ```
  String get listMenuTitle => """El menú de tu lista""";

  /// ```dart
  /// "Toca ⋮ para el orden y la vista, seleccionar artículos, los ajustes de la lista y sus categorías, tiendas y etiquetas."
  /// ```
  String get listMenuBody =>
      """Toca ⋮ para el orden y la vista, seleccionar artículos, los ajustes de la lista y sus categorías, tiendas y etiquetas.""";

  /// ```dart
  /// "Cuenta lo que tienes"
  /// ```
  String get stockStepperTitle => """Cuenta lo que tienes""";

  /// ```dart
  /// "Toca − o + para contar de uno en uno. Mantén − cuando se acabe, o mantén + para reponer hasta el máximo."
  /// ```
  String get stockStepperBody =>
      """Toca − o + para contar de uno en uno. Mantén − cuando se acabe, o mantén + para reponer hasta el máximo.""";

  /// ```dart
  /// "Escribe una cantidad"
  /// ```
  String get stockAmountTitle => """Escribe una cantidad""";

  /// ```dart
  /// "Mantén pulsada la cantidad para escribirla a mano."
  /// ```
  String get stockAmountBody =>
      """Mantén pulsada la cantidad para escribirla a mano.""";

  /// ```dart
  /// "¿Ya en el carrito?"
  /// ```
  String get tripCheckTitle => """¿Ya en el carrito?""";

  /// ```dart
  /// "Desliza el artículo a la derecha para marcarlo."
  /// ```
  String get tripCheckBodyTouch =>
      """Desliza el artículo a la derecha para marcarlo.""";

  /// ```dart
  /// "Arrastra el artículo a la derecha para marcarlo."
  /// ```
  String get tripCheckBodyPointer =>
      """Arrastra el artículo a la derecha para marcarlo.""";

  /// ```dart
  /// "¿Esta vez no?"
  /// ```
  String get tripDropTitle => """¿Esta vez no?""";

  /// ```dart
  /// "Desliza el artículo a la izquierda para quitarlo de esta compra. Sigue en tu lista."
  /// ```
  String get tripDropBodyTouch =>
      """Desliza el artículo a la izquierda para quitarlo de esta compra. Sigue en tu lista.""";

  /// ```dart
  /// "Arrastra el artículo a la izquierda para quitarlo de esta compra. Sigue en tu lista."
  /// ```
  String get tripDropBodyPointer =>
      """Arrastra el artículo a la izquierda para quitarlo de esta compra. Sigue en tu lista.""";

  /// ```dart
  /// "Entendido"
  /// ```
  String get gotIt => """Entendido""";

  /// ```dart
  /// "¿Algo más que un nombre?"
  /// ```
  String get expandTitle => """¿Algo más que un nombre?""";

  /// ```dart
  /// "Amplía la barra para añadir al formulario completo con cantidad, categoría, notas y más."
  /// ```
  String get expandBody =>
      """Amplía la barra para añadir al formulario completo con cantidad, categoría, notas y más.""";

  /// ```dart
  /// "Todo para esta lista"
  /// ```
  String get gridMenuTitle => """Todo para esta lista""";

  /// ```dart
  /// "Cada mosaico es un grupo. Tócalo para ver lo que contiene o para hacerlo al momento."
  /// ```
  String get gridMenuBody =>
      """Cada mosaico es un grupo. Tócalo para ver lo que contiene o para hacerlo al momento.""";

  /// ```dart
  /// "Seleccionar"
  /// ```
  String get selectionTitle => """Seleccionar""";

  /// ```dart
  /// "Toca los artículos para seleccionarlos o quitarlos. La barra de abajo actúa sobre todo lo seleccionado."
  /// ```
  String get selectionBodyTouch =>
      """Toca los artículos para seleccionarlos o quitarlos. La barra de abajo actúa sobre todo lo seleccionado.""";

  /// ```dart
  /// "Haz clic en los artículos para seleccionarlos o quitarlos. Los botones de arriba actúan sobre todo lo seleccionado."
  /// ```
  String get selectionBodyPointer =>
      """Haz clic en los artículos para seleccionarlos o quitarlos. Los botones de arriba actúan sobre todo lo seleccionado.""";

  /// ```dart
  /// "La búsqueda está aquí abajo"
  /// ```
  String get navSearchTitle => """La búsqueda está aquí abajo""";

  /// ```dart
  /// "La búsqueda está abajo, al alcance del pulgar. Tócala para buscar en esta lista. Puedes elegir qué contienen estos botones en Ajustes."
  /// ```
  String get navSearchBody =>
      """La búsqueda está abajo, al alcance del pulgar. Tócala para buscar en esta lista. Puedes elegir qué contienen estos botones en Ajustes.""";

  /// ```dart
  /// "Busca y filtra"
  /// ```
  String get searchFieldTitle => """Busca y filtra""";

  /// ```dart
  /// "Escribe palabras en cualquier orden, con o sin acentos. Escribe un filtro como etiqueta:urgente o tienda:mercadona y pulsa espacio para convertirlo en filtro."
  /// ```
  String get searchFieldBody =>
      """Escribe palabras en cualquier orden, con o sin acentos. Escribe un filtro como etiqueta:urgente o tienda:mercadona y pulsa espacio para convertirlo en filtro.""";
}

class ImageActionsMessagesEs extends ImageActionsMessages {
  final MessagesEs _parent;
  const ImageActionsMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Descargar"
  /// ```
  String get download => """Descargar""";

  /// ```dart
  /// "Compartir"
  /// ```
  String get share => """Compartir""";

  /// ```dart
  /// "Obteniendo la imagen…"
  /// ```
  String get preparing => """Obteniendo la imagen…""";

  /// ```dart
  /// "Imagen guardada"
  /// ```
  String get saved => """Imagen guardada""";

  /// ```dart
  /// "No se pudo guardar la imagen"
  /// ```
  String get saveFailed => """No se pudo guardar la imagen""";

  /// ```dart
  /// "No se pudo compartir la imagen"
  /// ```
  String get shareFailed => """No se pudo compartir la imagen""";
}

class SharingMessagesEs extends SharingMessages {
  final MessagesEs _parent;
  const SharingMessagesEs(this._parent) : super(_parent);

  /// ```dart
  /// "Compartir con personas"
  /// ```
  String get action => """Compartir con personas""";

  /// ```dart
  /// "Compartido con"
  /// ```
  String get title => """Compartido con""";

  /// ```dart
  /// "Las personas con quienes compartes pueden ver esto aunque de otro modo no podrían. Solo se puede añadir a personas de esta casa."
  /// ```
  String get hint =>
      """Las personas con quienes compartes pueden ver esto aunque de otro modo no podrían. Solo se puede añadir a personas de esta casa.""";

  /// ```dart
  /// "Elige quién de la casa puede ver esta lista y si puede editarla"
  /// ```
  String get listHint =>
      """Elige quién de la casa puede ver esta lista y si puede editarla""";

  /// ```dart
  /// "No se comparte con nadie"
  /// ```
  String get empty => """No se comparte con nadie""";

  /// ```dart
  /// "Añadir a una persona"
  /// ```
  String get add => """Añadir a una persona""";

  /// ```dart
  /// "Compartir con"
  /// ```
  String get addTitle => """Compartir con""";

  /// ```dart
  /// "No hay nadie más en la casa con quien compartir"
  /// ```
  String get noOneToAdd =>
      """No hay nadie más en la casa con quien compartir""";

  /// ```dart
  /// "Puede ver"
  /// ```
  String get canView => """Puede ver""";

  /// ```dart
  /// "Puede editar"
  /// ```
  String get canEdit => """Puede editar""";

  /// ```dart
  /// "Dejar de compartir con ${name}"
  /// ```
  String remove(String name) => """Dejar de compartir con ${name}""";

  /// ```dart
  /// "Uso compartido actualizado"
  /// ```
  String get saved => """Uso compartido actualizado""";

  /// ```dart
  /// "No se pudo cargar con quién se comparte"
  /// ```
  String get loadFailed => """No se pudo cargar con quién se comparte""";

  /// ```dart
  /// "No se pudo cambiar con quién se comparte"
  /// ```
  String get saveFailed => """No se pudo cambiar con quién se comparte""";

  /// ```dart
  /// "No puedes cambiar con quién se comparte"
  /// ```
  String get notAllowed => """No puedes cambiar con quién se comparte""";

  /// ```dart
  /// "Solo puedes compartir con personas de esta casa"
  /// ```
  String get notMember => """Solo puedes compartir con personas de esta casa""";
}

Map<String, String> get messagesEsMap => {
  """common.scopeFilter""": """Mostrar""",
  """common.scopeEverything""": """Todo""",
  """common.scopeGlobalOnly""": """Solo globales""",
  """common.appTitle""": """Pantry""",
  """common.add""": """Añadir""",
  """common.cancel""": """Cancelar""",
  """common.delete""": """Eliminar""",
  """common.save""": """Guardar""",
  """common.retry""": """Reintentar""",
  """common.refresh""": """Actualizar""",
  """common.logout""": """Cerrar sesión""",
  """common.loading""": """Cargando...""",
  """common.error""": """Error""",
  """common.copy""": """Copiar""",
  """common.copied""": """Copiado""",
  """common.closeDialog""": """Listo""",
  """common.dismiss""": """Descartar""",
  """common.remove""": """Quitar""",
  """common.noSearchResults""": """Nada coincide con tu búsqueda.""",
  """common.selectAll""": """Seleccionar todo""",
  """common.clearSelection""": """Borrar selección""",
  """common.select""": """Seleccionar""",
  """common.search""": """Buscar""",
  """common.clear""": """Borrar""",
  """common.more""": """Más""",
  """common.sort""": """Ordenar""",
  """common.permissionDenied""": """No tienes permiso para hacer eso""",
  """common.noAccessTitle""": """Sin acceso""",
  """common.noAccessBody""":
      """Todavía no tienes acceso a nada en este hogar. Un administrador puede concederte permisos en la aplicación web de Pantry.""",
  """common.sessionExpiredTitle""": """Sesión caducada""",
  """common.sessionExpiredBody""":
      """El servidor ya no acepta tu inicio de sesión. Tus datos siguen aquí, y cualquier cambio esperará hasta que vuelvas a iniciar sesión.""",
  """common.signInAgain""": """Iniciar sesión de nuevo""",
  """common.serverMovedTitle""": """La dirección del servidor ha cambiado""",
  """common.serverMovedUnknownBody""":
      """Tu servidor envía los cambios a otra dirección, así que no se pueden guardar. Esperan aquí hasta que vuelvas a iniciar sesión con la dirección actual del servidor.""",
  """common.useNewAddress""": """Usar la nueva dirección""",
  """login.connectToNextcloud""": """Conéctate a tu instancia de Nextcloud""",
  """login.serverUrl""": """URL del servidor""",
  """login.serverUrlHint""": """cloud.example.com""",
  """login.connect""": """Conectar""",
  """login.waitingForAuth""": """Esperando autenticación...
Por favor, completa el inicio de sesión en tu navegador.""",
  """login.couldNotConnect""":
      """No se pudo conectar al servidor. Por favor, verifica la URL.""",
  """login.loginFailed""":
      """Inicio de sesión fallido. Por favor, inténtalo de nuevo.""",
  """login.seeDetails""": """Ver detalles""",
  """login.errorDetailsTitle""": """Detalles del error""",
  """login.untrustedCertTitle""": """Certificado no confiable""",
  """login.untrustedCertWarning""":
      """Confía en este certificado solo si reconoces la huella digital. Confiar en un certificado inesperado puede permitir que un atacante lea tu tráfico.""",
  """login.trustCertificate""": """Confiar en el certificado""",
  """login.certFingerprint""": """Huella SHA-256""",
  """login.certSubject""": """Sujeto""",
  """login.certIssuer""": """Emisor""",
  """login.certValidity""": """Válido""",
  """login.useAppPassword""":
      """Iniciar sesión con una contraseña de aplicación""",
  """login.useBrowserLogin""": """Iniciar sesión con el navegador""",
  """login.username""": """Nombre de usuario""",
  """login.appPassword""": """Contraseña de aplicación""",
  """login.appPasswordHelp""":
      """Crea una contraseña de aplicación en Nextcloud en Ajustes → Seguridad → Dispositivos y sesiones. Úsala si el inicio de sesión del navegador no se abre o tu servidor usa un certificado autofirmado.""",
  """login.appPasswordMissing""":
      """Introduce tu nombre de usuario y tu contraseña de aplicación.""",
  """login.signIn""": """Iniciar sesión""",
  """login.couldNotReachServer""":
      """No se pudo conectar con el servidor. Comprueba la dirección y tu conexión de red o VPN.""",
  """login.connectionTimeout""":
      """El servidor tardó demasiado en responder. Comprueba tu conexión de red o VPN e inténtalo de nuevo.""",
  """login.couldNotSaveSignIn""":
      """Has iniciado sesión, pero este dispositivo no pudo guardarla. Borra el almacenamiento de Pantry en los ajustes del dispositivo y vuelve a iniciar sesión.""",
  """login.certProbeFailed""":
      """No se pudo leer el certificado del servidor para verificarlo. La conexión puede ser inestable o el servidor no estar disponible.""",
  """home.noHouses""": """Aún no hay casas.""",
  """home.noHousesBody""":
      """Las casas son espacios compartidos para tu hogar. Crea tu primera casa para comenzar a agregar listas, fotos y notas.""",
  """home.createHouse""": """Crear casa""",
  """home.houseName""": """Nombre de la casa""",
  """home.houseDescription""": """Descripción (opcional)""",
  """home.createHouseFailed""": """No se pudo crear la casa.""",
  """home.failedToLoadHouses""": """No se pudieron cargar las casas.""",
  """home.serverAppMissingTitle""": """Pantry no está instalado""",
  """home.serverAppMissingBody""":
      """Esta app es un cliente para la app Pantry en Nextcloud. Parece que Pantry aún no está instalado en tu servidor. Pide a tu administrador que lo instale desde la tienda de apps de Nextcloud, o instálalo tú mismo si tienes acceso de administrador.""",
  """home.openAppStore""": """Abrir apps de Nextcloud""",
  """home.learnMore""": """Más información""",
  """nav.checklists""": """Listas""",
  """nav.checklist""": """Lista""",
  """nav.lists""": """Listas""",
  """nav.list""": """Lista""",
  """nav.photoBoard""": """Tablero de fotos""",
  """nav.notesWall""": """Muro de notas""",
  """widget.chooseListsTitle""": """Elegir listas""",
  """widget.chooseListsSubtitle""": """Elige qué listas muestra este widget.""",
  """widget.chooseListTitle""": """Elegir una lista""",
  """widget.chooseListSubtitle""":
      """Elige la lista que muestra este widget.""",
  """widget.noLists""": """No hay listas disponibles.""",
  """widget.hideCheckbox""": """Ocultar casillas""",
  """widget.hideCheckboxBody""":
      """Toca un elemento para marcarlo. Toca donde estaba la casilla para abrir el elemento.""",
  """onboarding.next""": """Siguiente""",
  """onboarding.back""": """Atrás""",
  """onboarding.skip""": """Omitir""",
  """onboarding.done""": """Empezar""",
  """onboarding.welcomeUpdateTitle""": """Novedades""",
  """onboarding.checklistsRedesignTitle""":
      """Las listas tienen un nuevo aspecto""",
  """onboarding.checklistsRedesignBody""":
      """La página de listas se ha rehecho desde cero: un diseño más limpio, una forma más rápida de añadir elementos y acciones rápidas en cada fila. Las próximas páginas te muestran las novedades.""",
  """onboarding.checklistSelectorTitle""": """Cambia de lista desde arriba""",
  """onboarding.checklistSelectorBody""":
      """Toca el nombre de la lista o su icono en la parte superior para cambiar entre listas o crear una nueva.""",
  """onboarding.checklistSelectorHint""": """Toca para cambiar de lista""",
  """onboarding.mockListGroceries""": """Compras""",
  """onboarding.mockListHardware""": """Ferretería""",
  """onboarding.mockListWeekend""": """Viaje de fin de semana""",
  """onboarding.newListLabel""": """Nueva lista""",
  """onboarding.swipeActionsTitle""": """Desliza para acciones rápidas""",
  """onboarding.swipeActionsBody""":
      """Desliza un artículo a la derecha para marcarlo, o a la izquierda para quitarlo o archivarlo. Desliza hasta el final para hacerlo de una vez, con Deshacer a mano por si no era tu intención.""",
  """onboarding.swipeActionsHint""": """Desliza a la izquierda""",
  """onboarding.swipeActionsHintBack""": """Desliza a la derecha""",
  """onboarding.swipeActionsHintFull""": """Desliza hasta el final""",
  """onboarding.contextMenuTitle""": """Todo en un solo menú""",
  """onboarding.contextMenuBody""":
      """Mantén pulsado un artículo, una lista, una nota o una foto para ver todo lo que puedes hacer con ello. Con ratón, haz clic derecho.""",
  """onboarding.contextMenuHintTouch""": """Mantén pulsado""",
  """onboarding.addItemsTitle""": """Una forma más rápida de añadir""",
  """onboarding.addItemsBody""":
      """Toca el campo de abajo para escribir un nuevo artículo, y luego etiquétalo con una categoría, cantidad, recurrencia o foto usando los chips de arriba.""",
  """onboarding.mockComposeListName""": """Compras""",
  """onboarding.progressHeroTitle""": """Oculta la tarjeta de progreso""",
  """onboarding.progressHeroBody""":
      """¿No necesitas el anillo de progreso arriba? Deslízalo para descartarlo.""",
  """onboarding.progressHeroHint""": """Desliza para descartar""",
  """onboarding.progressHeroDismissTitle""":
      """Oculta la tarjeta de progreso""",
  """onboarding.progressHeroDismissBody""":
      """¿No necesitas el anillo de progreso arriba? Pulsa la X en la tarjeta para ocultarla.""",
  """onboarding.widgetListsTitle""": """Elige las listas de tu widget""",
  """onboarding.widgetListsBody""":
      """Añade el widget de Pantry a tu pantalla de inicio para ver de un vistazo cuántos artículos quedan en cada lista, sin abrir la app.""",
  """onboarding.widgetListsActionLabel""": """Elegir listas""",
  """onboarding.widgetListsWidgetTitle""": """Pantry""",
  """onboarding.widgetListsWidgetEmpty""": """Todo hecho""",
  """onboarding.pinnedNotesTitle""": """Mantén tus notas importantes arriba""",
  """onboarding.pinnedNotesBody""":
      """Fija una nota desde su menú —mantenla pulsada o haz clic derecho— para que se mantenga en lo alto de tu muro de notas, por encima de las más nuevas.""",
  """onboarding.mockPinnedNoteTitle""": """Contraseña Wi-Fi""",
  """onboarding.mockPinnedNoteContent""": """Red: Casa
Contraseña: pantry-rocks""",
  """onboarding.mockItemName""": """Tomates""",
  """onboarding.mockItemQuantity""": """x2""",
  """onboarding.mockItemCategory""": """Verduras""",
  """onboarding.mockHardwareItemName""": """Bombillas""",
  """onboarding.mockBulkItemThird""": """Leche""",
  """onboarding.mockBulkItemFourth""": """Pan""",
  """onboarding.allListsTitle""": """Todo en una sola vista""",
  """onboarding.allListsBody""":
      """Abre la vista Todas las listas desde el selector para ver los elementos de todas tus listas juntos. Cuando añades un elemento desde aquí, el formulario te pide a qué lista enviarlo — elígela en el chip de lista.""",
  """onboarding.bulkAddTitle""": """Añade varios artículos a la vez""",
  """onboarding.bulkAddBody""":
      """Activa el interruptor Múltiple y el campo se convierte en un cuadro de varias líneas — cada línea se convierte en un artículo. Práctico cuando pegas una lista o anotas toda la compra de golpe.""",
  """onboarding.bulkSelectTitle""": """Actúa sobre varios artículos a la vez""",
  """onboarding.bulkSelectBody""":
      """Elige Seleccionar en el menú de un artículo —o Seleccionar artículos en el menú de la lista— para empezar a seleccionar, y luego mueve, copia, asigna una categoría o elimina todo lo elegido de una vez.""",
  """onboarding.barcodeScanTitle""":
      """Escanea un código de barras para añadir artículos""",
  """onboarding.barcodeScanBody""":
      """Toca el botón de escaneo en la barra de añadir y apunta la cámara al código de barras de un producto. Pantry busca el nombre, la categoría y la foto y los rellena por ti, o escribe el número a mano. El primer escaneo de un producto hace la búsqueda; después es instantáneo para toda tu casa.""",
  """onboarding.barcodeScanMockName""": """Coca-Cola Zero""",
  """onboarding.barcodeScanMockCategory""": """Bebidas""",
  """onboarding.priceTitle""": """Añade precios a tus artículos""",
  """onboarding.priceBody""":
      """Dale a cualquier artículo un precio, un importe único o un rango, en la moneda que prefieras. Aparece como una etiqueta en el artículo y puedes filtrar la lista por precio para ajustarte al presupuesto.""",
  """onboarding.priceMockName""": """Aceite de oliva""",
  """onboarding.shoppingIntroTitle""": """Compra tienda por tienda""",
  """onboarding.shoppingIntroBody""":
      """Inicia una compra con tus listas, recorre cada tienda en orden y marca los artículos sobre la marcha, con un total de precio en tiempo real.""",
  """onboarding.shoppingMockStoreActive""": """Supermercado""",
  """onboarding.shoppingMockStoreNext""": """Farmacia""",
  """onboarding.categoryScopeTitle""": """Categorías por lista""",
  """onboarding.categoryScopeBody""":
      """Mantén una categoría en una sola lista, o hazla global para que aparezca en todas las listas. Las categorías nuevas siguen siendo globales a menos que elijas una lista.""",
  """onboarding.categoryScopeGlobalCaption""":
      """Aparece en todas las listas""",
  """onboarding.categoryScopeScopedCaption""": """Aparece solo en esta lista""",
  """onboarding.customFieldsTitle""": """Campos a tu medida""",
  """onboarding.customFieldsBody""":
      """Anota los detalles que te importan: una fecha de caducidad, un pasillo, una talla. Crea un campo una vez para toda la casa o para una sola lista, y aparecerá en cada artículo.""",
  """onboarding.customFieldsMockExpiry""": """Caducidad""",
  """onboarding.customFieldsMockExpiryValue""": """12 sep""",
  """onboarding.customFieldsMockAisle""": """Pasillo""",
  """onboarding.customFieldsMockAisleValue""": """Lácteos""",
  """onboarding.customFieldsTypesCaption""":
      """Elige el tipo que encaje con lo que quieres anotar.""",
  """onboarding.watchTitle""": """Pantry en tu muñeca""",
  """onboarding.watchBody""":
      """Hay una app para Wear OS. Tus listas, notas y el tablón de fotos en el reloj, funcionando sin cobertura alguna, y compras que puedes hacer con el teléfono en el bolsillo.""",
  """onboarding.joinTripTitle""": """Comprad juntos""",
  """onboarding.joinTripBody""":
      """Cuando alguien de tu casa está comprando, un aviso te ofrece su compra en lugar de empezar otra tuya. La recorréis juntos: lo que marque uno desaparece para el otro.""",
  """onboarding.joinTripMockHousemate""": """Dana""",
  """onboarding.joinTripHow""":
      """¿Ya estabas comprando? Al unirte, tu compra se guarda primero en tu historial. Si sales de una compra a la que te uniste, sigue en marcha para quienes queden en ella.""",
  """onboarding.inventoryTitle""": """Sabe qué hay en la despensa""",
  """onboarding.inventoryBody""":
      """Los inventarios llevan la cuenta de cuánto tienes de cada cosa y de cuándo caduca. Ve bajando las cantidades a medida que las usas, y Pantry marca lo que escasea o está a punto de caducar.""",
  """onboarding.inventoryHow""":
      """Asigna a un inventario una lista de reposición en sus ajustes, y todo lo que escasee o caduque se añadirá a ella. Márcalo en la tienda y el inventario vuelve a llenarse.""",
  """onboarding.inventoryMockEggs""": """Huevos""",
  """onboarding.inventoryMockMilk""": """Leche""",
  """onboarding.inventoryMockFlour""": """Harina""",
  """onboarding.templateTitle""": """Plantillas para lo que siempre compras""",
  """onboarding.templateBody""":
      """Guarda en una plantilla los artículos que añades una y otra vez. Asóciala a una lista, y al escribir en ella se sugerirán sus artículos, con todos sus detalles.""",
  """onboarding.templateMockName""": """Compra semanal""",
  """onboarding.templateMockTyped""": """Le""",
  """onboarding.templateMockFirst""": """Leche""",
  """onboarding.templateMockSecond""": """Lechuga""",
  """onboarding.smartInputTitle""": """Escríbelo como lo dirías""",
  """onboarding.smartInputBody""":
      """Escribe "2 L de leche" y Pantry rellena la cantidad y sugiere una categoría según lo que tu hogar eligió antes para ese artículo. Lo que escribas o elijas tú siempre tiene prioridad.""",
  """onboarding.smartInputMockTyped""": """2 L de leche""",
  """onboarding.smartInputMockName""": """leche""",
  """onboarding.smartInputMockAmount""": """2 L""",
  """onboarding.smartInputMockCategory""": """Lácteos""",
  """onboarding.dev.showOnboarding""": """Mostrar introducción""",
  """onboarding.dev.pickLastSeenTitle""": """Ver novedades""",
  """onboarding.dev.pickLastSeenBody""":
      """Elige una plataforma y la versión: verás las novedades y los recorridos que recibe allí quien actualiza a ella.""",
  """onboarding.dev.neverSeen""": """Nunca vista (usuario nuevo)""",
  """onboarding.dev.platformAndroid""": """Android""",
  """onboarding.dev.platformIphone""": """iPhone""",
  """onboarding.dev.platformDesktop""": """Escritorio""",
  """onboarding.dev.previewNewUser""": """El recorrido completo""",
  """onboarding.dev.previewNoPages""": """Sin novedades""",
  """onboarding.dev.forceAllFeatures""": """Forzar todas las funciones""",
  """onboarding.dev.sendTestNotification""":
      """Enviar notificación de prueba""",
  """onboarding.dev.pretendTouch""": """Simular pantalla táctil""",
  """notificationsIntro.title""": """Mantente al día""",
  """notificationsIntro.body""":
      """Pantry puede notificarte cuando los miembros del hogar agreguen artículos a las listas, suban fotos o dejen notas. Las notificaciones se obtienen de tu propio servidor Nextcloud — nada pasa por Google ni terceros.""",
  """notificationsIntro.bullet1""": """Alertas de actividad del hogar""",
  """notificationsIntro.bullet2""": """Obtenidas directamente de tu servidor""",
  """notificationsIntro.bullet3""": """Funciona incluso con la app cerrada""",
  """notificationsIntro.enableButton""": """Activar notificaciones""",
  """notificationsIntro.skipButton""": """Ahora no""",
  """notificationsIntro.permissionDeniedTitle""": """Permiso denegado""",
  """notificationsIntro.permissionDeniedBody""":
      """Puedes activar las notificaciones más tarde en los ajustes de la app. Si tu dispositivo las bloquea, primero deberás permitirlas en los ajustes del sistema.""",
  """notificationsIntro.ok""": """OK""",
  """about.title""": """Acerca de""",
  """about.developer""": """Desarrollador""",
  """about.documentation""": """Documentación""",
  """about.tour""": """Ver el recorrido""",
  """about.tourConfirmBody""":
      """Esto te lleva de vuelta a tus listas y empieza allí el recorrido. Los demás consejos, como los de inventarios y compras, vuelven a aparecer cuando llegues a ellos.""",
  """about.tourConfirmStart""": """Empezar el recorrido""",
  """about.whatsNew""": """Novedades""",
  """about.repository""": """Código fuente""",
  """about.nextcloudApp""": """App de Nextcloud""",
  """about.privacyPolicy""": """Política de privacidad""",
  """about.feedback""": """Comentarios y problemas""",
  """about.serverVersion""": """Servidor Nextcloud""",
  """about.pantryServerVersion""": """Pantry en el servidor""",
  """about.versionUnknown""": """Desconocido""",
  """about.buyMeACoffee""": """Invítame a un café""",
  """settings.title""": """Ajustes de la app""",
  """settings.searchHint""": """Buscar en los ajustes""",
  """settings.searchEmpty""": """Ningún ajuste coincide con tu búsqueda.""",
  """settings.generalSection""": """General""",
  """settings.generalSectionBody""": """Idioma, tema y colores""",
  """settings.interfaceSection""": """Interfaz""",
  """settings.interfaceSectionBody""": """Navegación, listas, notas y fotos""",
  """settings.houseSection""": """Hogar""",
  """settings.houseSectionBody""":
      """Nombre, horarios, papelera, categorías, tiendas y más""",
  """settings.houseCategories""": """Categorías""",
  """settings.houseCategoriesBody""":
      """Agrupa elementos y fija el orden en que compras""",
  """settings.houseLabels""": """Etiquetas""",
  """settings.houseLabelsBody""": """Marca elementos en todas tus listas""",
  """settings.houseCustomFields""": """Campos personalizados""",
  """settings.houseCustomFieldsBody""":
      """Detalles extra que guardar en los elementos""",
  """settings.houseStores""": """Tiendas""",
  """settings.houseStoresBody""": """Dónde compras y qué compras allí""",
  """settings.houseReminders""": """Recordatorios de compra""",
  """settings.houseRemindersBody""": """Qué recordar al empezar una compra""",
  """settings.houseGeneral""": """General""",
  """settings.houseAdminOnly""":
      """Solo los administradores de la casa pueden cambiar esto.""",
  """settings.houseDescriptionTitle""": """Descripción""",
  """settings.houseNoDescription""": """Sin descripción""",
  """settings.houseTimes""": """Horarios""",
  """settings.houseTimezone""": """Zona horaria""",
  """settings.houseTimezoneBody""":
      """Las horas de reapertura y de recordatorio, y el inicio de cada día, siguen esta zona horaria.""",
  """settings.houseTimezoneSearch""": """Buscar zonas horarias""",
  """settings.houseRecurrenceTime""": """Los artículos recurrentes reabren""",
  """settings.houseRecurrenceTimeBody""":
      """Los artículos recurrentes vuelven a tocar hacia esta hora, en la zona horaria de la casa.""",
  """settings.houseRecurrenceTimeBodyServer""":
      """Los artículos recurrentes vuelven a tocar hacia esta hora, en la zona horaria del servidor.""",
  """settings.houseFieldReminderTime""": """Recordatorios de fecha""",
  """settings.houseFieldReminderTimeBody""":
      """Los recordatorios de los campos de fecha se envían hacia esta hora, en la zona horaria de la casa.""",
  """settings.houseFieldReminderTimeBodyServer""":
      """Los recordatorios de los campos de fecha se envían hacia esta hora, en la zona horaria del servidor.""",
  """settings.houseTrash""": """Papelera""",
  """settings.houseTrashRetention""": """Conservar en la papelera""",
  """settings.houseTrashRetentionBody""":
      """Cuánto tiempo se quedan en la papelera las listas, artículos, notas y fotos eliminados antes de borrarse para siempre.""",
  """settings.houseTrashRetentionForever""": """Hasta quitarlos""",
  """settings.houseTrashRetentionLabel""": """Días""",
  """settings.houseTrashRetentionHint""":
      """Con 0 se quedan hasta que los quites.""",
  """settings.houseTrashRetentionInvalid""":
      """Escribe un número entero de 0 a 3650.""",
  """settings.houseSaveFailed""":
      """No se pudieron guardar los ajustes de la casa.""",
  """settings.interfaceNavigationSection""": """Navegación""",
  """settings.interfaceListsSection""": """Listas""",
  """settings.interfaceItemActionsSection""": """Acciones de elementos""",
  """settings.interfaceAddingSection""": """Añadir elementos""",
  """settings.interfaceNotesSection""": """Notas""",
  """settings.interfacePhotosSection""": """Fotos""",
  """settings.interfaceNavigationPage""": """Navegación y menús""",
  """settings.interfaceNavigationPageBody""":
      """Orden de las pestañas, botones inferiores y estilo del menú""",
  """settings.interfaceListsPageBody""":
      """Filas de elementos, tocar, deslizar y añadir elementos""",
  """settings.interfaceNotesPageBody""": """Orden, tocar y mantener pulsado""",
  """settings.interfacePhotosPageBody""": """Tocar y mantener pulsado""",
  """settings.interfaceDevicePage""": """Dispositivo""",
  """settings.interfaceDevicePageBody""": """Mantener la pantalla encendida""",
  """settings.interfaceDisplaySection""": """Visualización""",
  """settings.noteTapAction""": """Tocar una nota""",
  """settings.noteTapActionBody""": """Qué ocurre al tocar una nota.""",
  """settings.noteLongPressAction""": """Mantener pulsada una nota""",
  """settings.noteLongPressActionBody""":
      """Qué ocurre al mantener pulsada una nota sin arrastrarla.""",
  """settings.photoTapAction""": """Tocar una foto""",
  """settings.photoTapActionBody""": """Qué ocurre al tocar una foto.""",
  """settings.photoLongPressAction""": """Mantener pulsada una foto""",
  """settings.photoLongPressActionBody""":
      """Qué ocurre al mantener pulsada una foto sin arrastrarla.""",
  """settings.gestureActionNames.open""": """Abrir""",
  """settings.gestureActionNames.edit""": """Editar""",
  """settings.gestureActionNames.menu""": """Mostrar acciones""",
  """settings.gestureActionNames.select""": """Seleccionar""",
  """settings.gestureActionNames.none""": """Nada""",
  """settings.mainButton""": """Botón principal""",
  """settings.mainButtonBody""":
      """El botón grande de la parte inferior de la pantalla.""",
  """settings.sideButton""": """Botón lateral""",
  """settings.sideButtonBody""":
      """El botón pequeño de encima, al alcance del pulgar.""",
  """settings.navButtonNames.search""": """Buscar""",
  """settings.navButtonNames.none""": """Nada""",
  """settings.navButtonNames.addNote""": """Nueva nota""",
  """settings.navButtonNames.addPhoto""": """Añadir foto""",
  """settings.interfaceBarcodeSection""": """Escaneo de códigos de barras""",
  """settings.interfaceFiltersSection""": """Filtros""",
  """settings.listFilters""": """Recordar filtros""",
  """settings.listFiltersBody""":
      """Si las listas y los inventarios guardan sus propios filtros.""",
  """settings.listFiltersSeparate""": """Separados para listas e inventarios""",
  """settings.listFiltersSeparateHint""":
      """Cada tipo de lista guarda los filtros que elijas en ella.""",
  """settings.listFiltersShared""": """Compartidos por todas las listas""",
  """settings.listFiltersSharedHint""":
      """Un filtro que elijas se aplica a todas las listas.""",
  """settings.defaultItemTapAction""": """Acción al tocar un elemento""",
  """settings.defaultItemTapActionBody""":
      """Qué ocurre al tocar la fila de un elemento.""",
  """settings.itemTapActionNames.done""": """Marcar como completado""",
  """settings.itemTapActionNames.view""": """Ver""",
  """settings.itemTapActionNames.edit""": """Editar""",
  """settings.itemTapActionNames.none""": """Ninguna""",
  """settings.defaultItemLongPressAction""":
      """Acción al mantener pulsado un elemento""",
  """settings.defaultItemLongPressActionBody""":
      """Qué ocurre al mantener pulsada la fila de un elemento.""",
  """settings.itemLongPressActionHints.menu""":
      """Abre las acciones del elemento. Mantén pulsado y arrastra para reordenar.""",
  """settings.itemLongPressActionHints.multiselect""":
      """Empieza a seleccionar elementos. Mantén pulsado y arrastra para reordenar.""",
  """settings.itemLongPressActionNames.menu""":
      """Mostrar acciones/Reordenar""",
  """settings.itemLongPressActionNames.multiselect""":
      """Selección múltiple/Reordenar""",
  """settings.itemLongPressActionNames.done""": """Marcar como completado""",
  """settings.itemLongPressActionNames.view""": """Ver""",
  """settings.itemLongPressActionNames.edit""": """Editar""",
  """settings.itemLongPressActionNames.none""": """Ninguna""",
  """settings.checkboxPosition""": """Posición de la casilla""",
  """settings.checkboxPositionBody""":
      """En qué lado de la fila aparece la casilla.""",
  """settings.checkboxPositionNames.start""": """Inicio""",
  """settings.checkboxPositionNames.end""": """Fin""",
  """settings.composeBarPosition""": """Posición de la barra para añadir""",
  """settings.composeBarPositionBody""":
      """En qué borde de la lista se sitúa la barra para añadir artículos.""",
  """settings.composeBarPositionNames.bottom""": """Abajo""",
  """settings.composeBarPositionNames.top""": """Arriba""",
  """settings.itemView""": """Vista de elementos""",
  """settings.itemViewBody""":
      """Muestra los elementos como filas o como una cuadrícula de tarjetas.""",
  """settings.itemViewNames.list""": """Lista""",
  """settings.itemViewNames.cards""": """Tarjetas""",
  """settings.density""": """Densidad de la lista""",
  """settings.densityBody""":
      """Cuánto espacio ocupa cada artículo en tus listas.""",
  """settings.densityHints.normal""": """Filas amplias, fáciles de tocar.""",
  """settings.densityHints.dense""":
      """Filas más juntas, para que quepan más en pantalla.""",
  """settings.densityHints.compact""":
      """El máximo de filas en pantalla, con zonas táctiles más pequeñas.""",
  """settings.densityNames.normal""": """Normal""",
  """settings.densityNames.dense""": """Compacta""",
  """settings.densityNames.compact""": """Muy compacta""",
  """settings.swipeActions""": """Acciones al deslizar""",
  """settings.swipeActionsBody""":
      """Desliza los elementos hacia cualquier lado para ver acciones rápidas. Si está desactivado, las acciones pasan a un botón de menú en cada elemento.""",
  """settings.swipeChecklistRight""": """Deslizar a la derecha en una lista""",
  """settings.swipeChecklistLeft""": """Deslizar a la izquierda en una lista""",
  """settings.swipeInventoryRight""":
      """Deslizar a la derecha en un inventario""",
  """settings.swipeInventoryLeft""":
      """Deslizar a la izquierda en un inventario""",
  """settings.swipeShoppingRight""": """Deslizar a la derecha al comprar""",
  """settings.swipeSideBody""":
      """Un deslizamiento completo lo ejecuta al instante.""",
  """settings.swipeActionNames.done""": """Marcar""",
  """settings.swipeActionNames.renew""": """Renovar""",
  """settings.swipeActionNames.view""": """Ver""",
  """settings.swipeActionNames.edit""": """Editar""",
  """settings.swipeActionNames.move""": """Mover""",
  """settings.swipeActionNames.copy""": """Copiar""",
  """settings.swipeActionNames.archive""": """Archivar""",
  """settings.swipeActionNames.delete""": """Quitar""",
  """settings.swipeActionNames.none""": """Nada""",
  """settings.itemActions""": """Acciones de elementos""",
  """settings.itemActionsBody""":
      """Muestra acciones rápidas al pasar el puntero sobre un elemento. Si se desactiva, las acciones pasan a un botón de menú en cada elemento.""",
  """settings.listMenuStyle""": """Estilo del menú de lista""",
  """settings.listMenuStyleBody""":
      """Cómo muestra el menú de lista sus acciones: tarjetas agrupadas por categoría o una lista con todas las acciones.""",
  """settings.listMenuStyleHints.grid""":
      """Acciones agrupadas en tarjetas según su uso.""",
  """settings.listMenuStyleHints.list""":
      """Todas las acciones en una sola lista desplazable.""",
  """settings.listMenuStyleNames.grid""": """Tarjetas""",
  """settings.listMenuStyleNames.list""": """Lista""",
  """settings.truncateItemNames""": """Truncar nombres de artículos largos""",
  """settings.truncateItemNamesBody""":
      """Mantén cada nombre de artículo en una sola línea, terminando con puntos suspensivos. Si se desactiva, los nombres largos se ajustan en varias líneas.""",
  """settings.notesCheckedToBottom""":
      """Mover los elementos marcados al final""",
  """settings.notesCheckedToBottomBody""":
      """Al marcar un elemento de la lista de una nota, se mueve debajo de los no marcados. Al desmarcarlo, vuelve a subir.""",
  """settings.keepScreenOnWhileShopping""":
      """Mantener la pantalla encendida al comprar""",
  """settings.keepScreenOnWhileShoppingBody""":
      """La pantalla no se apaga sola durante una compra. El botón de encendido la sigue apagando.""",
  """settings.itemDescription""": """Descripción en los artículos""",
  """settings.itemDescriptionBody""":
      """Dónde se muestra la descripción de un artículo en su fila. Una descripción demasiado larga termina con puntos suspensivos en ambos casos.""",
  """settings.itemDescriptionHints.off""":
      """Un pequeño icono indica que el elemento tiene descripción. Ábrelo para leerla.""",
  """settings.itemDescriptionHints.line""":
      """La descripción aparece debajo del nombre del elemento.""",
  """settings.itemDescriptionHints.chip""":
      """La descripción aparece dentro del chip de nota, entre los detalles del elemento.""",
  """settings.itemDescriptionNames.off""": """Solo el icono de nota""",
  """settings.itemDescriptionNames.line""": """En su propia línea""",
  """settings.itemDescriptionNames.chip""": """En la etiqueta de nota""",
  """settings.reuseExistingItems""":
      """Reutilizar artículos existentes al añadir""",
  """settings.reuseExistingItemsBody""":
      """Cuando intentes añadir un artículo que ya existe en la lista, reutiliza ese artículo.""",
  """settings.reuseExistingItemsHints.ask""":
      """Pregunta si reutilizar el elemento o añadir uno nuevo.""",
  """settings.reuseExistingItemsHints.reuse""":
      """Reutiliza el elemento que ya está en la lista sin preguntar.""",
  """settings.reuseExistingItemsHints.never""":
      """Siempre añade un elemento nuevo.""",
  """settings.reuseExistingItemsNames.ask""": """Preguntar siempre""",
  """settings.reuseExistingItemsNames.reuse""": """Reutilizar siempre""",
  """settings.reuseExistingItemsNames.never""": """Nunca reutilizar""",
  """settings.suggestArchivedItems""": """Sugerir artículos archivados""",
  """settings.suggestArchivedItemsBody""":
      """Al añadir un artículo, buscar también sugerencias de reutilización entre los artículos archivados. Reutilizar un artículo archivado lo desarchiva.""",
  """settings.smartItemInput""": """Entrada inteligente""",
  """settings.smartItemInputBody""":
      """Reconocer cantidades como «2 L leche» al escribir y sugerir la categoría y la cantidad usadas antes.""",
  """settings.barcodeFillName""": """Rellenar el nombre""",
  """settings.barcodeFillNameBody""":
      """Usar el nombre del producto de un código de barras escaneado como nombre del artículo.""",
  """settings.barcodeFillCategory""": """Rellenar la categoría""",
  """settings.barcodeFillCategoryBody""":
      """Elegir la categoría que mejor coincida con un producto escaneado.""",
  """settings.barcodeFillImage""": """Rellenar la imagen""",
  """settings.barcodeFillImageBody""":
      """Adjuntar al artículo la foto del producto de un código de barras escaneado.""",
  """settings.navOrderTitle""": """Orden de navegación""",
  """settings.navOrderSubtitle""":
      """Reordena las pestañas de navegación. El primer elemento se abre al iniciar la app.""",
  """settings.navOrderBody""":
      """Arrastra para reordenar las pestañas. La primera sección visible se abre al iniciar la app. Desactiva las secciones que no uses para ocultar su pestaña; al menos una debe permanecer activada.""",
  """settings.navOrderDefaultHint""": """Se abre al iniciar""",
  """settings.navOrderReset""": """Restablecer""",
  """settings.visibleChipsTitle""": """Detalles del artículo""",
  """settings.visibleChipsSubtitle""":
      """Elige qué detalles se muestran en cada artículo.""",
  """settings.visibleChipsBody""":
      """Desactiva cualquier detalle que no quieras mostrar como etiqueta en las filas de artículos.""",
  """settings.visibleChipsReset""": """Restablecer""",
  """settings.chipNames.category""": """Categoría""",
  """settings.chipNames.store""": """Tienda""",
  """settings.chipNames.label""": """Etiqueta""",
  """settings.chipNames.quantity""": """Cantidad""",
  """settings.chipNames.price""": """Precio""",
  """settings.chipNames.note""": """Descripción""",
  """settings.chipNames.oneTime""": """Único""",
  """settings.chipNames.recurring""": """Recurrente""",
  """settings.chipNames.list""": """Lista""",
  """settings.language""": """Idioma""",
  """settings.systemLanguage""": """Predeterminado del sistema""",
  """settings.theme""": """Tema""",
  """settings.themeNames.system""": """Predeterminado del sistema""",
  """settings.themeNames.light""": """Claro""",
  """settings.themeNames.dark""": """Oscuro""",
  """settings.useServerThemeColor""": """Usar el color del tema de Nextcloud""",
  """settings.useServerThemeColorBody""":
      """Colorea la aplicación con el color del tema de tu usuario de Nextcloud. Desactívalo para usar los colores propios de la aplicación.""",
  """settings.syncLastHouse""": """Sincronizar la casa abierta""",
  """settings.syncLastHouseBody""":
      """Abre la casa que usaste por última vez en cualquier dispositivo, y deja que la aplicación web y tus otros dispositivos sigan a este. Desactívalo para mantener aquí una casa propia.""",
  """settings.notificationsSection""": """Notificaciones""",
  """settings.notificationsSectionBody""":
      """Avisos y con qué frecuencia se busca actividad""",
  """settings.enableNotifications""": """Activar notificaciones""",
  """settings.enableNotificationsBody""":
      """Mostrar alertas cuando los miembros del hogar agreguen o actualicen contenido.""",
  """settings.pollInterval""": """Buscar nueva actividad""",
  """settings.pollInterval15m""": """Cada 15 minutos""",
  """settings.pollInterval30m""": """Cada 30 minutos""",
  """settings.pollInterval1h""": """Cada hora""",
  """settings.pollInterval2h""": """Cada 2 horas""",
  """settings.pollInterval6h""": """Cada 6 horas""",
  """settings.permissionDenied""":
      """El permiso de notificaciones fue denegado. Actívalo en los ajustes del sistema.""",
  """settings.delivery""": """Entrega""",
  """settings.deliveryPolling""": """Comprobaciones periódicas""",
  """settings.deliveryUnifiedPush""": """UnifiedPush""",
  """settings.deliveryPollingBody""":
      """Pantry comprueba periódicamente si hay actividad nueva en tu servidor.""",
  """settings.deliveryNoDistributor""":
      """No hay ningún distribuidor de UnifiedPush disponible. Pantry comprobará periódicamente hasta que configures uno.""",
  """settings.deliveryServerUnsupported""":
      """Tu servidor no admite web push. Pantry comprobará periódicamente en su lugar.""",
  """settings.deliveryFailed""":
      """No se pudo suscribir a las notificaciones push. Pantry comprobará periódicamente en su lugar.""",
  """settings.noDistributorTitle""": """Instala un distribuidor""",
  """settings.noDistributorBody""":
      """UnifiedPush entrega las notificaciones mediante una app distribuidora aparte, como ntfy, NextPush o Sunup. Instala una y vuelve a elegir UnifiedPush.""",
  """settings.chooseDistributor""": """Elige un distribuidor""",
  """settings.learnMore""": """Más información""",
  """settings.serverNoWebPush""":
      """Tu servidor no admite web push. Necesita Nextcloud 34 o posterior, con web push permitido en Configuración de administración → Notificaciones.""",
  """settings.deliveryEnabled""":
      """Las notificaciones instantáneas están activadas.""",
  """settings.pushSetup""": """Configurar UnifiedPush""",
  """settings.pushSetupSubtitle""":
      """Qué necesitan las notificaciones instantáneas""",
  """settings.pushSetupStep1""":
      """Instala una app distribuidora de UnifiedPush, como ntfy, NextPush o Sunup.""",
  """settings.pushSetupStep2""":
      """Tu servidor necesita Nextcloud 34 o posterior, con web push permitido por un administrador en Configuración de administración → Notificaciones.""",
  """settings.pushSetupStep3""":
      """Elige UnifiedPush en Entrega y luego tu distribuidor.""",
  """settings.pushSetupNote""":
      """Pantry sigue comprobando según la programación hasta que tu servidor confirme la suscripción.""",
  """settings.refreshSection""": """Actualización automática""",
  """settings.refreshSectionBody""":
      """Con qué frecuencia cada pantalla comprueba si hay cambios en el servidor mientras la estás viendo. Siempre puedes deslizar hacia abajo para actualizar manualmente.""",
  """settings.refreshSectionSubtitle""":
      """Con qué frecuencia cada pantalla busca cambios""",
  """settings.checklistRefresh""": """Listas""",
  """settings.notesRefresh""": """Notas""",
  """settings.photosRefresh""": """Fotos""",
  """settings.shoppingRefresh""": """Modo compra""",
  """settings.refreshOff""": """Desactivado""",
  """settings.refreshInherit""": """Igual que las listas""",
  """settings.refresh15s""": """Cada 15 segundos""",
  """settings.refresh30s""": """Cada 30 segundos""",
  """settings.refresh1m""": """Cada minuto""",
  """settings.refresh2m""": """Cada 2 minutos""",
  """settings.refresh5m""": """Cada 5 minutos""",
  """settings.watchSection""": """Reloj""",
  """settings.watchSubtitle""":
      """Vincula un reloj Wear OS e inicia sesión en él""",
  """settings.diagnostics.title""": """Registros de diagnóstico""",
  """settings.diagnostics.subtitle""":
      """Ver y compartir un registro anónimo para informar de errores""",
  """settings.diagnostics.body""":
      """Pantry guarda en este dispositivo un registro breve de sus solicitudes, sincronizaciones y errores. Las direcciones del servidor, los nombres de usuario, las contraseñas y los tokens se ocultan, y el contenido de tus listas, artículos y notas nunca se registra. Compártelo cuando informes de un problema.""",
  """settings.diagnostics.thisDevice""": """Este dispositivo""",
  """settings.diagnostics.watch""": """Reloj""",
  """settings.diagnostics.problemsOnly""": """Solo problemas""",
  """settings.diagnostics.empty""": """Aún no hay nada registrado""",
  """settings.diagnostics.copied""": """Registro copiado""",
  """settings.diagnostics.share""": """Compartir""",
  """settings.diagnostics.shareFailed""":
      """No se pudo compartir el registro""",
  """settings.diagnostics.clearTitle""": """¿Borrar el registro?""",
  """settings.diagnostics.clearBody""":
      """Esto elimina todo lo registrado hasta ahora en este dispositivo.""",
  """settings.diagnostics.watchLoading""": """Consultando tu reloj…""",
  """settings.diagnostics.watchUnavailable""":
      """No se pudo contactar con tu reloj. Abre Pantry en el reloj e inténtalo de nuevo.""",
  """notifications.title""": """Notificaciones""",
  """notifications.empty""": """No hay notificaciones nuevas.""",
  """notifications.failedToLoad""":
      """No se pudieron cargar las notificaciones.""",
  """notifications.dismissAll""": """Descartar todas""",
  """notifications.justNow""": """ahora mismo""",
  """notifications.dismissed""": """Notificación descartada""",
  """categories.manageTitle""": """Gestionar categorías""",
  """categories.noCategories""": """Aún no hay categorías.""",
  """categories.editTitle""": """Editar categoría""",
  """categories.addTitle""": """Nueva categoría""",
  """categories.name""": """Nombre""",
  """categories.icon""": """Icono""",
  """categories.color""": """Color""",
  """categories.saveFailed""": """No se pudo guardar la categoría.""",
  """categories.deleteFailed""": """No se pudo eliminar la categoría.""",
  """categories.deleteConfirm""": """¿Eliminar esta categoría?""",
  """categories.deleteConfirmBody""":
      """Los artículos en esta categoría quedarán sin categoría. Esta acción no se puede deshacer.""",
  """categories.list""": """Lista""",
  """categories.globalList""": """Todas las listas (global)""",
  """categories.nameTaken""": """Ya existe una categoría con este nombre""",
  """categories.sort.nameAZ""": """Nombre A–Z""",
  """categories.sort.nameZA""": """Nombre Z–A""",
  """categories.sort.custom""": """Personalizado""",
  """categories.storeOrder.title""": """Orden de pasillos""",
  """categories.storeOrder.hint""":
      """Ordena las categorías según recorres esta tienda. El modo compra sigue este orden mientras estás allí.""",
  """categories.storeOrder.store""": """Tienda""",
  """categories.storeOrder.noStores""":
      """Aún no hay tiendas. Añade una para darle un orden propio.""",
  """categories.storeOrder.dragHandle""": """Arrastra para reordenar""",
  """categories.storeOrder.useSharedOrder""": """Usar el orden compartido""",
  """categories.storeOrder.loadFailed""":
      """No se pudo cargar el orden de esta tienda.""",
  """customFields.manageTitle""": """Campos personalizados""",
  """customFields.empty""":
      """Aún no hay campos personalizados. Añade uno para adjuntar información adicional a los artículos.""",
  """customFields.addField""": """Añadir campo""",
  """customFields.addTitle""": """Nuevo campo""",
  """customFields.editTitle""": """Editar campo""",
  """customFields.allLists""": """Todas las listas""",
  """customFields.deleteTitle""": """Eliminar campo""",
  """customFields.deleteConfirm""":
      """¿Eliminar este campo? Los valores ya asignados a los artículos se conservan pero se ocultan.""",
  """customFields.optionDeleteFailed""": """No se pudo eliminar la opción.""",
  """customFields.types.text""": """Texto""",
  """customFields.types.number""": """Número""",
  """customFields.types.checkbox""": """Casilla""",
  """customFields.types.date""": """Fecha""",
  """customFields.types.select""": """Selección""",
  """customFields.name""": """Nombre""",
  """customFields.namePlaceholder""": """p. ej. Caducidad, Pasillo""",
  """customFields.type""": """Tipo""",
  """customFields.typeLocked""":
      """El tipo no se puede cambiar una vez creado el campo.""",
  """customFields.scope""": """Ámbito""",
  """customFields.hint""": """Texto de ayuda""",
  """customFields.hintPlaceholder""":
      """Se muestra como marcador de posición del valor""",
  """customFields.multiline""": """Área de texto multilínea""",
  """customFields.options""": """Opciones""",
  """customFields.optionPlaceholder""": """Etiqueta de la opción""",
  """customFields.addOption""": """Añadir opción""",
  """customFields.removeOption""": """Quitar opción""",
  """customFields.entryMode""": """Entrada de fecha""",
  """customFields.dateAbsolute""": """Absoluta""",
  """customFields.dateRelative""": """Relativa""",
  """customFields.defaultOffset""": """Desfase predeterminado (días)""",
  """customFields.defaultOffsetPlaceholder""": """p. ej. 7""",
  """customFields.notifyDefault""": """Recordar de forma predeterminada""",
  """customFields.leadTime""": """Recordar""",
  """customFields.leadOnDay""": """El mismo día""",
  """customFields.leadDay1""": """1 día antes""",
  """customFields.leadDay2""": """2 días antes""",
  """customFields.leadDay3""": """3 días antes""",
  """customFields.leadWeek1""": """1 semana antes""",
  """customFields.overridePolicy""": """Anulación del recordatorio""",
  """customFields.overrideFieldOnly""":
      """El mismo recordatorio para cada artículo""",
  """customFields.overrideItem""":
      """Cada artículo define su propio recordatorio""",
  """customFields.stopWhenDone""":
      """Dejar de recordar cuando el artículo esté completado""",
  """customFields.defaultValue""": """Valor predeterminado""",
  """customFields.defaultChecked""": """Activado de forma predeterminada""",
  """customFields.noDefault""": """Sin valor predeterminado""",
  """customFields.noValue""": """Sin valor""",
  """customFields.daysFromToday""": """Días desde hoy""",
  """customFields.reanchor""": """Reanclar fecha""",
  """customFields.remindMe""": """Recordármelo""",
  """customFields.customReminder""":
      """Recordatorio propio para este artículo""",
  """customFields.useFieldDefault""":
      """Usar el valor predeterminado del campo""",
  """customFields.done""": """Hecho""",
  """customFields.remapTitle""": """Opción en uso""",
  """customFields.remapClear""": """Quitarla de esos artículos""",
  """stores.manageTitle""": """Gestionar tiendas""",
  """stores.noStores""": """Aún no hay tiendas.""",
  """stores.itemStoresTitle""": """Tiendas""",
  """stores.editTitle""": """Editar tienda""",
  """stores.addTitle""": """Nueva tienda""",
  """stores.name""": """Nombre""",
  """stores.icon""": """Icono""",
  """stores.color""": """Color""",
  """stores.saveFailed""": """No se pudo guardar la tienda.""",
  """stores.deleteFailed""": """No se pudo eliminar la tienda.""",
  """stores.deleteConfirm""": """¿Eliminar esta tienda?""",
  """stores.deleteConfirmBody""":
      """Esta tienda se eliminará de todos los artículos. Esto no se puede deshacer.""",
  """stores.brand""": """Marca/cadena""",
  """stores.brandHint""": """p. ej. Walmart, IKEA""",
  """stores.location""": """Ubicación""",
  """stores.locationHint""": """p. ej. Calle Mayor 12""",
  """stores.openingHours""": """Horario de apertura""",
  """stores.aisleOrder""": """Orden de pasillos""",
  """stores.aisleOrderBody""":
      """El orden en que recorres los pasillos de esta tienda""",
  """stores.addOpeningHours""": """Añadir horario""",
  """stores.openingHoursStart""": """Desde""",
  """stores.openingHoursEnd""": """Hasta""",
  """stores.openingHoursAdd""": """Añadir""",
  """stores.contact""": """Contacto""",
  """stores.contactHint""": """p. ej. teléfono, sitio web, redes sociales""",
  """stores.responsible""": """Responsable""",
  """stores.responsibleHint""": """p. ej. encargado de la tienda""",
  """stores.notes""": """Notas""",
  """stores.notesHint""": """Cualquier otra cosa que convenga recordar""",
  """stores.noDetails""": """Aún no se han añadido detalles.""",
  """stores.editAction""": """Editar""",
  """stores.sort.nameAZ""": """Nombre A–Z""",
  """stores.sort.nameZA""": """Nombre Z–A""",
  """stores.sort.custom""": """Personalizado""",
  """labels.manageTitle""": """Gestionar etiquetas""",
  """labels.noLabels""": """Aún no hay etiquetas.""",
  """labels.editTitle""": """Editar etiqueta""",
  """labels.addTitle""": """Nueva etiqueta""",
  """labels.name""": """Nombre""",
  """labels.icon""": """Icono""",
  """labels.color""": """Color""",
  """labels.saveFailed""": """No se pudo guardar la etiqueta.""",
  """labels.deleteFailed""": """No se pudo eliminar la etiqueta.""",
  """labels.deleteConfirm""": """¿Eliminar esta etiqueta?""",
  """labels.deleteConfirmBody""":
      """Esta etiqueta se eliminará de todos los artículos. Esto no se puede deshacer.""",
  """labels.list""": """Lista""",
  """labels.globalList""": """Todas las listas (global)""",
  """labels.sort.nameAZ""": """Nombre A–Z""",
  """labels.sort.nameZA""": """Nombre Z–A""",
  """labels.sort.custom""": """Personalizado""",
  """checklists.categories""": """Categorías""",
  """checklists.noChecklists""": """Aún no hay listas.""",
  """checklists.noItems""": """No hay artículos en esta lista.""",
  """checklists.noSearchResults""":
      """Ningún artículo coincide con tu búsqueda.""",
  """checklists.searchHint""": """Escribe para filtrar...""",
  """checklists.search.clear""": """Borrar búsqueda""",
  """checklists.search.options""": """Opciones de búsqueda""",
  """checklists.search.includeArchived""": """Incluir archivados""",
  """checklists.search.allLists""": """Buscar en todas las listas""",
  """checklists.search.allInventories""": """Buscar en todos los inventarios""",
  """checklists.search.archived""": """Archivados""",
  """checklists.search.operators.category""": """cat""",
  """checklists.search.operators.label""": """etiqueta""",
  """checklists.search.operators.store""": """tienda""",
  """checklists.search.operators.list""": """lista""",
  """checklists.search.operators.isKeyword""": """es""",
  """checklists.search.operators.archived""": """archivado""",
  """checklists.search.operators.yes""": """sí""",
  """checklists.search.operators.no""": """no""",
  """checklists.barcode.scan""": """Escanear código de barras""",
  """checklists.barcode.scanTitle""": """Escanear código de barras""",
  """checklists.barcode.scanInstructions""":
      """Apunta la cámara a un código de barras de producto""",
  """checklists.barcode.torch""": """Alternar flash""",
  """checklists.barcode.enterManually""": """Introducir manualmente""",
  """checklists.barcode.manualTitle""": """Introducir código de barras""",
  """checklists.barcode.manualHint""": """Número de código de barras""",
  """checklists.barcode.invalidBarcode""":
      """Eso no parece un código de barras válido""",
  """checklists.barcode.notFound""":
      """No se encontró información de producto para ese código de barras""",
  """checklists.allCategories""": """Todos""",
  """checklists.allListsChip""": """Todos""",
  """checklists.filterByList""": """Filtrar por lista""",
  """checklists.filterByCategory""": """Filtrar por categoría""",
  """checklists.filters.clear""": """Borrar filtros""",
  """checklists.filters.lists""": """Listas""",
  """checklists.filters.categories""": """Categorías""",
  """checklists.filters.stores""": """Tiendas""",
  """checklists.filters.labels""": """Etiquetas""",
  """checklists.filters.allLists""": """Todas las listas""",
  """checklists.filters.allCategories""": """Todas las categorías""",
  """checklists.filters.allStores""": """Todas las tiendas""",
  """checklists.filters.allLabels""": """Todas las etiquetas""",
  """checklists.filters.noCategory""": """Sin categoría""",
  """checklists.filters.noStores""": """Sin tienda""",
  """checklists.filters.noLabels""": """Sin etiqueta""",
  """checklists.filters.price""": """Precio""",
  """checklists.filters.anyCurrency""": """Cualquier moneda""",
  """checklists.failedToLoad""": """No se pudieron cargar las listas.""",
  """checklists.failedToLoadItems""":
      """No se pudieron cargar los artículos.""",
  """checklists.editItem""": """Editar artículo""",
  """checklists.removeItem""": """Eliminar artículo""",
  """checklists.moveItem""": """Mover a lista""",
  """checklists.moveFailed""": """No se pudo mover el artículo.""",
  """checklists.copyItem""": """Copiar a lista""",
  """checklists.copyFailed""": """No se pudo copiar el artículo.""",
  """checklists.itemCopied""": """Artículo copiado""",
  """checklists.itemMarkedDone""": """Artículo marcado como hecho""",
  """checklists.itemRemoved""": """Artículo eliminado""",
  """checklists.undo""": """Deshacer""",
  """checklists.selectItems""": """Seleccionar""",
  """checklists.tasksSync.menuAction""": """Sincronizar con Tareas …""",
  """checklists.tasksSync.title""": """Sincronizar con Tareas""",
  """checklists.tasksSync.hint""":
      """Los elementos de esta lista aparecen en Nextcloud Tareas y en cualquier app de tareas conectada a tu cuenta. Solo tú los ves; otros miembros pueden activarlo para sí mismos.""",
  """checklists.tasksSync.taskListGone""":
      """La lista de tareas con la que se sincronizaba esta lista ya no existe o no se puede modificar. Elige otra.""",
  """checklists.tasksSync.taskList""": """Lista de tareas""",
  """checklists.tasksSync.newTaskList""": """Nueva lista de tareas""",
  """checklists.tasksSync.newName""": """Nombre de la nueva lista de tareas""",
  """checklists.tasksSync.scope""": """Elementos a sincronizar""",
  """checklists.tasksSync.scopeAll""": """Todos los elementos""",
  """checklists.tasksSync.scopeScheduled""": """Solo elementos programados""",
  """checklists.tasksSync.turnOn""": """Activar""",
  """checklists.tasksSync.save""": """Guardar""",
  """checklists.tasksSync.cancel""": """Cancelar""",
  """checklists.tasksSync.turnOff""": """Desactivar""",
  """checklists.tasksSync.back""": """Atrás""",
  """checklists.tasksSync.offQuestion""":
      """¿Qué debe pasar con las tareas sincronizadas?""",
  """checklists.tasksSync.removeTasks""": """Quitar las tareas sincronizadas""",
  """checklists.tasksSync.keepTasks""": """Conservarlas como tareas normales""",
  """checklists.tasksSync.removeTasksHint""":
      """Las tareas se quitan de Tareas. Una lista de tareas creada por Pantry también se quita cuando queda vacía.""",
  """checklists.tasksSync.keepTasksHint""":
      """Las tareas se quedan en Tareas como tuyas. Los cambios en Pantry ya no les llegan, y sus cambios ya no llegan a Pantry.""",
  """checklists.tasksSync.turnedOn""":
      """La sincronización con Tareas está activada""",
  """checklists.tasksSync.turnedOff""":
      """La sincronización con Tareas está desactivada""",
  """checklists.tasksSync.loadFailed""":
      """No se pudieron cargar tus listas de tareas.""",
  """checklists.tasksSync.saveFailed""":
      """No se pudo actualizar la sincronización con Tareas.""",
  """checklists.tasksSync.syncToTasks""": """Sincronizar con Tareas""",
  """checklists.tasksSync.swipeSyncToTasks""": """A Tareas""",
  """checklists.tasksSync.relinkFailed""":
      """No se pudo sincronizar el elemento con Tareas.""",
  """checklists.menu.sortAndView""": """Orden y vista""",
  """checklists.menu.moreDisplaySettings""":
      """Más ajustes de visualización…""",
  """checklists.menu.manage""": """Gestionar""",
  """checklists.menu.list""": """Lista""",
  """checklists.menu.shopping""": """Compras""",
  """checklists.menu.developer""": """Desarrollador""",
  """checklists.batch.moveTitle""": """Mover artículos a""",
  """checklists.batch.copyTitle""": """Copiar artículos a""",
  """checklists.batch.categoryTitle""": """Establecer categoría""",
  """checklists.batch.storesTitle""": """Establecer tiendas""",
  """checklists.batch.labelsTitle""": """Establecer etiquetas""",
  """checklists.batch.clearCategory""": """Sin categoría""",
  """checklists.batch.noSharedCategories""":
      """Los artículos seleccionados están en listas distintas que no comparten categorías.""",
  """checklists.batch.noSharedLabels""":
      """Los artículos seleccionados están en listas distintas que no comparten etiquetas.""",
  """checklists.batch.move""": """Mover""",
  """checklists.batch.copy""": """Copiar""",
  """checklists.batch.category""": """Categoría""",
  """checklists.batch.stores""": """Tiendas""",
  """checklists.batch.labels""": """Etiquetas""",
  """checklists.batch.delete""": """Eliminar""",
  """checklists.batch.archive""": """Archivar""",
  """checklists.batch.unarchive""": """Desarchivar""",
  """checklists.batch.deleteConfirmTitle""": """¿Eliminar artículos?""",
  """checklists.batch.failed""": """Algo salió mal. Inténtalo de nuevo.""",
  """checklists.viewTrash""": """Ver papelera""",
  """checklists.exitTrash""": """Salir de la papelera""",
  """checklists.showAddedBy""": """Mostrar quién añadió cada artículo""",
  """checklists.showProgressHero""":
      """Mostrar tarjeta de progreso en esta lista""",
  """checklists.trashTitle""": """Papelera""",
  """checklists.noTrashedItems""": """La papelera está vacía.""",
  """checklists.emptyTrash""": """Vaciar papelera""",
  """checklists.emptyTrashConfirm""": """¿Vaciar la papelera?""",
  """checklists.emptyTrashConfirmBody""":
      """Todos los artículos de la papelera se eliminarán permanentemente. Esta acción no se puede deshacer.""",
  """checklists.emptyTrashFailed""": """No se pudo vaciar la papelera.""",
  """checklists.restoreItem""": """Restaurar""",
  """checklists.permanentlyDeleteItem""": """Eliminar""",
  """checklists.permanentlyDeleteConfirm""":
      """¿Eliminar este artículo permanentemente?""",
  """checklists.permanentlyDeleteConfirmBody""":
      """Esta acción no se puede deshacer.""",
  """checklists.restoreFailed""": """No se pudo restaurar el artículo.""",
  """checklists.permanentlyDeleteFailed""":
      """No se pudo eliminar el artículo.""",
  """checklists.itemRestored""": """Artículo restaurado""",
  """checklists.viewArchive""": """Ver archivo""",
  """checklists.exitArchive""": """Salir del archivo""",
  """checklists.archiveTitle""": """Archivo""",
  """checklists.noCategory""": """Sin categoría""",
  """checklists.noStore""": """Sin tienda""",
  """checklists.noArchivedItems""": """El archivo está vacío.""",
  """checklists.archiveItem""": """Archivar""",
  """checklists.unarchiveItem""": """Desarchivar""",
  """checklists.archiveFailed""": """No se pudo archivar el artículo.""",
  """checklists.unarchiveFailed""": """No se pudo desarchivar el artículo.""",
  """checklists.itemArchived""": """Artículo archivado""",
  """checklists.itemUnarchived""": """Artículo desarchivado""",
  """checklists.failedToLoadArchive""": """No se pudo cargar el archivo.""",
  """checklists.viewListsTrash""": """Listas eliminadas""",
  """checklists.listsTrashTitle""": """Listas eliminadas""",
  """checklists.failedToLoadTrash""": """No se pudo cargar la papelera.""",
  """checklists.listTrashEmpty""": """No hay listas eliminadas.""",
  """checklists.copyLink""": """Copiar enlace""",
  """checklists.addToHomeScreen""": """Añadir a la pantalla de inicio""",
  """checklists.addToHomeScreenFailed""":
      """No se pudo añadir el acceso directo.""",
  """checklists.removeList""": """Quitar lista""",
  """checklists.editList""": """Editar lista""",
  """checklists.editListTitle""": """Editar lista""",
  """checklists.saveListButton""": """Guardar cambios""",
  """checklists.updateListFailed""": """No se pudo actualizar la lista.""",
  """checklists.removeListConfirm""": """¿Quitar la lista?""",
  """checklists.removeListFailed""": """No se pudo quitar la lista.""",
  """checklists.restoreList""": """Restaurar lista""",
  """checklists.permanentlyDeleteList""": """Eliminar para siempre""",
  """checklists.listRemoved""": """Lista eliminada""",
  """checklists.archivedLists""": """Listas archivadas""",
  """checklists.archivedListsTitle""": """Listas archivadas""",
  """checklists.archivedListsEmpty""":
      """Las listas archivadas aparecerán aquí.""",
  """checklists.failedToLoadArchivedLists""":
      """No se pudieron cargar las listas archivadas.""",
  """checklists.archiveList""": """Archivar""",
  """checklists.unarchiveList""": """Desarchivar""",
  """checklists.listArchived""": """Lista archivada""",
  """checklists.archiveListFailed""": """No se pudo archivar la lista.""",
  """checklists.unarchiveListFailed""": """No se pudo desarchivar la lista.""",
  """checklists.duplicateList""": """Duplicar""",
  """checklists.duplicateListTitle""": """Duplicar lista""",
  """checklists.duplicateListResetDone""":
      """Marcar todos los artículos como pendientes""",
  """checklists.duplicateListFailed""": """No se pudo duplicar la lista.""",
  """checklists.createList""": """Nueva lista""",
  """checklists.listName""": """Nombre de la lista""",
  """checklists.listDescription""": """Descripción (opcional)""",
  """checklists.listIcon""": """Icono""",
  """checklists.createListFailed""": """No se pudo crear la lista.""",
  """checklists.viewItem.quantity""": """Cantidad:""",
  """checklists.viewItem.category""": """Categoría:""",
  """checklists.viewItem.recurrence""": """Recurrencia:""",
  """checklists.viewItem.nextDue""": """Próximo vencimiento:""",
  """checklists.viewItem.nextDueFromCompletion""":
      """Próximo vencimiento (desde finalización):""",
  """checklists.viewItem.overdue""": """Vencido""",
  """checklists.viewItem.quantityLabel""": """Cantidad""",
  """checklists.viewItem.typeLabel""": """Recurrencia""",
  """checklists.viewItem.priceLabel""": """Precio""",
  """checklists.viewItem.barcodeLabel""": """Código de barras""",
  """checklists.viewItem.descriptionLabel""": """Descripción""",
  """checklists.viewItem.noDescription""": """Sin descripción.""",
  """checklists.viewItem.relJustNow""": """ahora mismo""",
  """checklists.viewItem.relToday""": """hoy""",
  """checklists.viewItem.relYesterday""": """ayer""",
  """checklists.itemForm.addTitle""": """Agregar artículo""",
  """checklists.itemForm.addDetails""": """Añadir detalles""",
  """checklists.itemForm.editTitle""": """Editar artículo""",
  """checklists.itemForm.name""": """Nombre del artículo""",
  """checklists.itemForm.description""": """Descripción""",
  """checklists.itemForm.quantity""": """Cantidad""",
  """checklists.itemForm.category""": """Categoría""",
  """checklists.itemForm.noCategory""": """Ninguna""",
  """checklists.itemForm.noCategories""": """No hay categorías disponibles.""",
  """checklists.itemForm.createCategory""": """Nueva categoría""",
  """checklists.itemForm.categoryName""": """Nombre""",
  """checklists.itemForm.categoryIcon""": """Icono""",
  """checklists.itemForm.categoryColor""": """Color""",
  """checklists.itemForm.categoryCreated""": """Categoría creada.""",
  """checklists.itemForm.categoryCreateFailed""":
      """No se pudo crear la categoría.""",
  """checklists.itemForm.stores""": """Tiendas""",
  """checklists.itemForm.noStores""": """Ninguna""",
  """checklists.itemForm.createStore""": """Nueva tienda""",
  """checklists.itemForm.storesChange""": """Cambiar""",
  """checklists.itemForm.storesPick""": """Elegir""",
  """checklists.itemForm.labels""": """Etiquetas""",
  """checklists.itemForm.noLabels""": """Ninguna""",
  """checklists.itemForm.createLabel""": """Nueva etiqueta""",
  """checklists.itemForm.labelsChange""": """Cambiar""",
  """checklists.itemForm.labelsPick""": """Elegir""",
  """checklists.itemForm.repeat""": """Repetir""",
  """checklists.itemForm.once""": """Una vez""",
  """checklists.itemForm.onceDescription""":
      """Eliminar este artículo cuando se marque como hecho.""",
  """checklists.itemForm.image""": """Imagen""",
  """checklists.itemForm.barcode""": """Código de barras""",
  """checklists.itemForm.barcodeHint""": """p. ej. 0062338016108""",
  """checklists.itemForm.addImage""": """Agregar imagen""",
  """checklists.itemForm.takePhoto""": """Tomar foto""",
  """checklists.itemForm.fromDevice""": """Del dispositivo""",
  """checklists.itemForm.fromComputer""": """Del ordenador""",
  """checklists.itemForm.fromNextcloud""": """De Nextcloud""",
  """checklists.itemForm.replaceImage""": """Reemplazar""",
  """checklists.itemForm.removeImage""": """Eliminar""",
  """checklists.itemForm.imageQueuedOffline""":
      """Sin conexión: la imagen se adjuntará cuando vuelvas a estar en línea.""",
  """checklists.itemForm.saveFailed""": """No se pudo guardar el artículo.""",
  """checklists.itemForm.deleteFailed""":
      """No se pudo eliminar el artículo.""",
  """checklists.itemForm.deleteConfirm""": """¿Eliminar este artículo?""",
  """checklists.itemForm.save""": """Guardar cambios""",
  """checklists.itemForm.descHint""": """Añadir una descripción (opcional)""",
  """checklists.itemForm.categoryChange""": """Cambiar""",
  """checklists.itemForm.categoryPick""": """Elige una""",
  """checklists.itemForm.untitledItem""": """Artículo sin título""",
  """checklists.itemForm.typeStaple""": """Artículo recurrente""",
  """checklists.itemForm.typeOnce""": """Artículo único""",
  """checklists.itemForm.typeRecurring""": """Recurrente""",
  """checklists.sort.newestFirst""": """Más recientes""",
  """checklists.sort.oldestFirst""": """Más antiguos""",
  """checklists.sort.nameAZ""": """Nombre A–Z""",
  """checklists.sort.nameZA""": """Nombre Z–A""",
  """checklists.sort.category""": """Por categoría""",
  """checklists.sort.store""": """Por tienda""",
  """checklists.sort.custom""": """Personalizado""",
  """checklists.allDone""": """Todo listo 🎉""",
  """checklists.hideProgressHero""": """Ocultar tarjeta de progreso""",
  """checklists.sortTooltip""": """Ordenar""",
  """checklists.estimatedTotal""": """Total estimado:""",
  """checklists.uncheckAll""": """Desmarcar todo""",
  """checklists.uncheckAllConfirm""": """¿Desmarcar todos los artículos?""",
  """checklists.uncheckAllConfirmBody""":
      """Todos los artículos marcados de esta lista volverán a la lista activa.""",
  """checklists.removeAll""": """Eliminar todo""",
  """checklists.removeAllConfirm""":
      """¿Eliminar todos los artículos marcados?""",
  """checklists.removeAllConfirmBody""":
      """Todos los artículos marcados de esta lista se moverán a la papelera. Podrás restaurarlos después.""",
  """checklists.archiveAll""": """Archivar todo""",
  """checklists.archiveAllConfirm""":
      """¿Archivar todos los artículos marcados?""",
  """checklists.archiveAllConfirmBody""":
      """Todos los artículos marcados de esta lista se moverán al archivo. Podrás desarchivarlos después.""",
  """checklists.resetOrder.menuLabel""": """Restablecer orden personalizado…""",
  """checklists.resetOrder.pickTitle""":
      """Restablecer orden personalizado a…""",
  """checklists.resetOrder.confirmTitle""":
      """¿Restablecer orden personalizado?""",
  """checklists.resetOrder.confirmBody""":
      """Esto sobrescribe el orden personalizado actual de esta lista. Puedes reordenar los artículos después.""",
  """checklists.resetOrder.action""": """Restablecer orden""",
  """checklists.resetOrder.success""": """Orden personalizado restablecido""",
  """checklists.resetOrder.basisDateAdded""": """Fecha de adición""",
  """checklists.resetOrder.basisNameAsc""": """Nombre A–Z""",
  """checklists.resetOrder.basisNameDesc""": """Nombre Z–A""",
  """checklists.addFirstItem""": """Agrega tu primer artículo…""",
  """checklists.noItemsTitle""": """Nada en esta lista todavía""",
  """checklists.noItemsBody""":
      """Agrega tu primer artículo con la barra de abajo — configura una categoría, cantidad o programación con los chips.""",
  """checklists.noListsTitle""": """Aún no hay listas""",
  """checklists.noListsBody""":
      """Crea tu primera lista para empezar a rastrear compras, recados, tareas o cualquier cosa que tu hogar necesite tener al día.""",
  """checklists.createFirstList""": """Crear tu primera lista""",
  """checklists.yourChecklists""": """Tus listas""",
  """checklists.allDoneSummary""": """Todo listo · 0 restantes""",
  """checklists.newChecklist""": """Nueva lista""",
  """checklists.createListButton""": """Crear lista""",
  """checklists.view""": """Ver""",
  """checklists.swipeView""": """Ver""",
  """checklists.swipeEdit""": """Editar""",
  """checklists.swipeMove""": """Mover""",
  """checklists.swipeCopy""": """Copiar""",
  """checklists.swipeDelete""": """Quitar""",
  """checklists.swipeArchive""": """Archivar""",
  """checklists.swipeCheck""": """Marcar""",
  """checklists.swipeUncheck""": """Desmarcar""",
  """checklists.progressHeroHidden""": """Tarjeta de progreso oculta""",
  """checklists.moreActions""": """Más acciones""",
  """checklists.listColor""": """Color""",
  """checklists.listRecurrence.label""": """Recurrencia predeterminada""",
  """checklists.listRecurrence.remember""": """Recordar la última""",
  """checklists.listRecurrence.rememberHint""":
      """Los artículos nuevos empiezan con la misma recurrencia que el último artículo añadido a esta lista.""",
  """checklists.listRecurrence.none""": """Ninguna""",
  """checklists.listRecurrence.noneHint""":
      """Los artículos nuevos permanecen en la lista después de completarlos.""",
  """checklists.listRecurrence.once""": """Una vez""",
  """checklists.listRecurrence.onceHint""":
      """Los artículos nuevos se eliminan de la lista al completarlos.""",
  """checklists.listRecurrence.recurring""": """Recurrente""",
  """checklists.listRecurrence.recurringHint""":
      """Los artículos nuevos vuelven según el horario de abajo.""",
  """checklists.listSettingsTitle""": """Ajustes de la lista""",
  """checklists.listSettingsBody""":
      """Los ajustes de esta lista y los valores con los que empiezan los elementos nuevos""",
  """checklists.privacy.label""": """Privada""",
  """checklists.privacy.hint""":
      """Solo tú y las personas con las que la compartas pueden verla. Los administradores de la casa tampoco pueden verla.""",
  """checklists.privacy.takeoverHint""":
      """La lista pasa a ser tuya. Los demás pierden el acceso a menos que la compartas con ellos.""",
  """checklists.privacy.badge""":
      """Privada: solo su propietario y las personas con las que la comparte pueden verla""",
  """checklists.privacy.giveTo""": """Dar a""",
  """checklists.privacy.giveToPlaceholder""": """Elige un miembro""",
  """checklists.privacy.giveToPrivateHint""":
      """Pasa a ser su propietario. Pierdes el acceso a menos que te la comparta.""",
  """checklists.privacy.giveToHouseHint""":
      """La lista pasa a ser privada para esa persona. Los demás, tú incluido, pierden el acceso a menos que la comparta.""",
  """checklists.privacy.keepOwner""": """No dársela a nadie""",
  """checklists.privacy.changeFailed""":
      """No se pudo cambiar quién puede ver esta lista""",
  """checklists.privacy.giveFailed""": """No se pudo dar esta lista""",
  """checklists.itemDefaults.title""":
      """Valores predeterminados de artículos""",
  """checklists.itemDefaults.intro""":
      """Los artículos nuevos de esta lista empiezan con estos valores.""",
  """checklists.itemDefaults.readOnly""":
      """Solo quien puede editar esta lista puede cambiar sus valores predeterminados.""",
  """checklists.itemDefaults.edit""": """Editar valores predeterminados""",
  """checklists.itemDefaults.modeNone""": """Sin definir""",
  """checklists.itemDefaults.modeFixed""": """Fijo""",
  """checklists.itemDefaults.modeRemember""": """Recordar el último""",
  """checklists.itemDefaults.modeFieldDefault""":
      """Predeterminado del campo""",
  """checklists.itemDefaults.noneHint""":
      """Los artículos nuevos empiezan sin valor.""",
  """checklists.itemDefaults.fixedHint""":
      """Los artículos nuevos siempre empiezan con el valor de abajo.""",
  """checklists.itemDefaults.rememberHint""":
      """Los artículos nuevos empiezan con el valor del último artículo añadido a esta lista.""",
  """checklists.itemDefaults.inheritEmpty""":
      """Usa el predeterminado del campo, que está vacío.""",
  """checklists.itemDefaults.checked""": """Marcado""",
  """checklists.itemTypes.label""": """Recurrencia""",
  """checklists.itemTypes.staple""": """Habitual""",
  """checklists.itemTypes.stapleBody""":
      """Permanece en la lista después de completarlo""",
  """checklists.itemTypes.onceTime""": """Una vez""",
  """checklists.itemTypes.onceTimeBody""": """Se elimina al completarlo""",
  """checklists.itemTypes.recurring""": """Recurrente""",
  """checklists.itemTypes.recurringBody""": """Vuelve según un horario""",
  """checklists.itemTypes.weekly""": """Semanal""",
  """checklists.compose.expand""": """Abrir el formulario completo""",
  """checklists.compose.chipCategory""": """Categoría""",
  """checklists.compose.chipStore""": """Tiendas""",
  """checklists.compose.chipLabel""": """Etiquetas""",
  """checklists.compose.chipQuantity""": """Cantidad""",
  """checklists.compose.chipType""": """Recurrencia""",
  """checklists.compose.chipImage""": """Imagen""",
  """checklists.compose.chipDescription""": """Descripción""",
  """checklists.compose.descHint""": """Notas, instrucciones, enlaces…""",
  """checklists.compose.qtyHint""": """p. ej. 2 L, 500 g""",
  """checklists.compose.qtyStepperHelp""":
      """＋ / − cambian el número y mantienen la unidad.""",
  """checklists.compose.none""": """Ninguna""",
  """checklists.compose.every""": """Cada""",
  """checklists.compose.week""": """semana""",
  """checklists.compose.weeks""": """semanas""",
  """checklists.compose.chipTargetList""": """Lista""",
  """checklists.compose.pickTargetList""": """Elige una lista""",
  """checklists.compose.multiple""": """Varios""",
  """checklists.compose.multipleHint""":
      """Separa los elementos con saltos de línea""",
  """checklists.compose.suggested""": """Sugerido""",
  """checklists.compose.dropSuggestion""": """Quitar sugerencia""",
  """checklists.price.label""": """Precio""",
  """checklists.price.set""": """Fijo""",
  """checklists.price.range""": """Rango""",
  """checklists.price.amount""": """Importe""",
  """checklists.price.min""": """Mín""",
  """checklists.price.max""": """Máx""",
  """checklists.price.currency""": """Moneda""",
  """checklists.price.clear""": """Borrar precio""",
  """checklists.price.anyStore""": """Cualquier tienda""",
  """checklists.price.store""": """Tienda""",
  """checklists.price.addPrice""": """Añadir precio""",
  """checklists.price.removePrice""": """Quitar precio""",
  """checklists.reuse.dialogTitle""": """El artículo ya existe""",
  """checklists.reuse.reuseExisting""": """Reutilizar existente""",
  """checklists.reuse.addAnyway""": """Añadir de todos modos""",
  """checklists.reuse.suggestionsHeader""": """Ya en esta lista""",
  """checklists.reuse.archivedBadge""": """Archivado""",
  """checklists.allLists""": """Todas las listas""",
  """checklists.allListsSubtitle""": """Elementos de todas las listas""",
  """checklists.addToAnyList""": """Añadir un elemento…""",
  """checklists.pickListTitle""": """¿A qué lista añadir?""",
  """checklists.markdown.uncategorized""": """Sin categoría""",
  """checklists.markdown.exportTitle""": """Exportar a Markdown""",
  """checklists.markdown.importTitle""": """Importar desde Markdown""",
  """checklists.markdown.importToLabel""": """Importar a""",
  """checklists.markdown.includeCompleted""":
      """Incluir elementos completados""",
  """checklists.markdown.editHint""":
      """Edita el texto de abajo para modificar la lista exportada""",
  """checklists.markdown.copy""": """Copiar""",
  """checklists.markdown.download""": """Descargar .md""",
  """checklists.markdown.copied""": """Copiado al portapapeles""",
  """checklists.markdown.copyFailed""": """No se pudo copiar al portapapeles""",
  """checklists.markdown.close""": """Cerrar""",
  """checklists.markdown.shareFailed""": """No se pudo exportar el archivo""",
  """checklists.markdown.uploadFile""": """Subir archivo .md""",
  """checklists.markdown.pasteLabel""": """Pegar Markdown""",
  """checklists.markdown.pastePlaceholder""":
      """Pega aquí una lista en Markdown…""",
  """checklists.markdown.noneFound""":
      """No se encontraron elementos de lista en el texto.""",
  """checklists.markdown.selectAll""": """Seleccionar todo""",
  """checklists.markdown.deselectAll""": """Deseleccionar todo""",
  """checklists.markdown.reuseExisting""":
      """Reutilizar elementos existentes en lugar de añadir duplicados""",
  """checklists.markdown.defaultFields""":
      """Valores aplicados a cada elemento importado""",
  """listKinds.duplicateAs""": """Duplicar como:""",
  """listKinds.checklist.title""": """Listas de verificación""",
  """listKinds.checklist.name""": """Lista de verificación""",
  """listKinds.checklist.newList""": """Nueva lista de verificación""",
  """listKinds.checklist.createTitle""": """Crear una lista de verificación""",
  """listKinds.checklist.editTitle""": """Editar lista de verificación""",
  """listKinds.checklist.duplicateTitle""":
      """Duplicar lista de verificación""",
  """listKinds.checklist.duplicateFailed""":
      """No se pudo duplicar la lista de verificación""",
  """listKinds.checklist.listMenu""":
      """Acciones de la lista de verificación""",
  """listKinds.checklist.deleteDialogTitle""":
      """Quitar lista de verificación""",
  """listKinds.checklist.emptyTitle""": """Aún no hay listas de verificación""",
  """listKinds.checklist.emptyBody""":
      """Crea tu primera lista de verificación para empezar a agregar artículos.""",
  """listKinds.checklist.trashTitle""":
      """Papelera de listas de verificación""",
  """listKinds.checklist.trashEmptyBody""":
      """Las listas de verificación eliminadas aparecerán aquí.""",
  """listKinds.checklist.archiveTitle""":
      """Listas de verificación archivadas""",
  """listKinds.checklist.archiveEmptyTitle""":
      """No hay listas de verificación archivadas""",
  """listKinds.checklist.archiveEmptyBody""":
      """Las listas de verificación archivadas aparecerán aquí.""",
  """listKinds.checklist.emptyTrashBody""":
      """Se eliminarán permanentemente todas las listas de verificación de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer.""",
  """listKinds.checklist.listRestored""":
      """Lista de verificación restaurada""",
  """listKinds.checklist.listMovedToTrash""":
      """Lista de verificación movida a la papelera""",
  """listKinds.checklist.listArchived""": """Lista de verificación archivada""",
  """listKinds.checklist.listUnarchived""":
      """Lista de verificación desarchivada""",
  """listKinds.inventory.title""": """Inventarios""",
  """listKinds.inventory.name""": """Inventario""",
  """listKinds.inventory.newList""": """Nuevo inventario""",
  """listKinds.inventory.createTitle""": """Crear un inventario""",
  """listKinds.inventory.editTitle""": """Editar inventario""",
  """listKinds.inventory.duplicateTitle""": """Duplicar inventario""",
  """listKinds.inventory.duplicateFailed""":
      """No se pudo duplicar el inventario""",
  """listKinds.inventory.listMenu""": """Acciones del inventario""",
  """listKinds.inventory.deleteDialogTitle""": """Quitar inventario""",
  """listKinds.inventory.emptyTitle""": """Aún no hay inventarios""",
  """listKinds.inventory.emptyBody""":
      """Crea tu primer inventario para empezar a agregar artículos.""",
  """listKinds.inventory.trashTitle""": """Papelera de inventarios""",
  """listKinds.inventory.trashEmptyBody""":
      """Los inventarios eliminados aparecerán aquí.""",
  """listKinds.inventory.archiveTitle""": """Inventarios archivados""",
  """listKinds.inventory.archiveEmptyTitle""":
      """No hay inventarios archivados""",
  """listKinds.inventory.archiveEmptyBody""":
      """Los inventarios archivados aparecerán aquí.""",
  """listKinds.inventory.emptyTrashBody""":
      """Se eliminarán permanentemente todos los inventarios de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer.""",
  """listKinds.inventory.listRestored""": """Inventario restaurado""",
  """listKinds.inventory.listMovedToTrash""":
      """Inventario movido a la papelera""",
  """listKinds.inventory.listArchived""": """Inventario archivado""",
  """listKinds.inventory.listUnarchived""": """Inventario desarchivado""",
  """listKinds.inventory.allTitle""": """Todos los inventarios""",
  """listKinds.inventory.allSubtitle""":
      """Elementos de todos los inventarios""",
  """listKinds.template.title""": """Plantillas""",
  """listKinds.template.name""": """Plantilla""",
  """listKinds.template.newList""": """Nueva plantilla""",
  """listKinds.template.createTitle""": """Crear una plantilla""",
  """listKinds.template.editTitle""": """Editar plantilla""",
  """listKinds.template.duplicateTitle""": """Duplicar plantilla""",
  """listKinds.template.duplicateFailed""":
      """No se pudo duplicar la plantilla""",
  """listKinds.template.listMenu""": """Acciones de la plantilla""",
  """listKinds.template.deleteDialogTitle""": """Quitar plantilla""",
  """listKinds.template.emptyTitle""": """Aún no hay plantillas""",
  """listKinds.template.emptyBody""":
      """Crea tu primera plantilla para empezar a agregar artículos.""",
  """listKinds.template.trashTitle""": """Papelera de plantillas""",
  """listKinds.template.trashEmptyBody""":
      """Las plantillas eliminadas aparecerán aquí.""",
  """listKinds.template.archiveTitle""": """Plantillas archivadas""",
  """listKinds.template.archiveEmptyTitle""":
      """No hay plantillas archivadas""",
  """listKinds.template.archiveEmptyBody""":
      """Las plantillas archivadas aparecerán aquí.""",
  """listKinds.template.emptyTrashBody""":
      """Se eliminarán permanentemente todas las plantillas de la papelera, junto con todos sus artículos. Esta acción no se puede deshacer.""",
  """listKinds.template.listRestored""": """Plantilla restaurada""",
  """listKinds.template.listMovedToTrash""":
      """Plantilla movida a la papelera""",
  """listKinds.template.listArchived""": """Plantilla archivada""",
  """listKinds.template.listUnarchived""": """Plantilla desarchivada""",
  """templates.suggestionsHeader""": """Sugerencias""",
  """templates.drawFailed""":
      """No se pudo añadir el artículo desde la plantilla""",
  """templates.attachedLabel""": """Plantillas:""",
  """templates.attachedPlaceholder""": """Sin plantillas""",
  """templates.attachedHint""":
      """Al escribir un artículo nuevo, se sugieren artículos coincidentes de estas plantillas.""",
  """templates.suggestInLabel""": """Sugerir en:""",
  """templates.everyList""": """Todas las listas""",
  """templates.suggestInPlaceholder""": """Sin listas""",
  """templates.suggestInHint""":
      """Al escribir un artículo nuevo en estas listas, se sugieren artículos coincidentes de esta plantilla. Al seleccionar "Todas las listas" también se incluyen las listas creadas más adelante.""",
  """templates.learnItems""":
      """Añadir automáticamente los artículos nuevos de las listas vinculadas""",
  """templates.learnItemsHint""":
      """Un artículo añadido en estas listas se copia a esta plantilla, salvo que una plantilla vinculada a esa lista ya tenga un artículo con el mismo nombre.""",
  """templates.learnLabel""": """Aprender de las listas:""",
  """templates.learnOff""": """No añadir artículos de las listas vinculadas""",
  """templates.updateItems""":
      """Añadir artículos nuevos y mantenerlos al día""",
  """templates.updateItemsHint""":
      """Un artículo añadido en estas listas se copia a esta plantilla, y cambiarlo allí cambia el artículo de la plantilla con el mismo nombre. Cada lista conserva sus propias cantidades recordadas, y la cantidad disponible de un inventario nunca se copia. Los detalles borrados nunca llegan a la plantilla, y solo se añade una imagen cuando el artículo de la plantilla no tiene ninguna. Solo quienes pueden editar esta plantilla la cambian así.""",
  """templates.updateFieldsLabel""": """Detalles que mantener al día""",
  """templates.updateFieldsAll""": """Todos los detalles""",
  """templates.updateFields.quantity""": """Cantidad""",
  """templates.updateFields.category""": """Categoría""",
  """templates.updateFields.description""": """Descripción""",
  """templates.updateFields.stores""": """Tiendas""",
  """templates.updateFields.prices""": """Precios""",
  """templates.updateFields.labels""": """Etiquetas""",
  """templates.updateFields.barcode""": """Código de barras""",
  """templates.updateFields.image""": """Imagen""",
  """templates.updateFields.customFields""": """Campos personalizados""",
  """templates.updateFields.recurrence""": """Repetir""",
  """templates.updateFields.stock""": """Ajustes de existencias""",
  """templates.updateTemplate""": """Actualizar plantilla""",
  """templates.updateNothing""": """No hay nada que cambiar""",
  """templates.updateEmpty""": """Ninguno""",
  """templates.updateHasImage""": """Tiene una imagen""",
  """templates.updateFailed""": """No se pudo actualizar la plantilla""",
  """templates.attachFailed""":
      """No se pudieron guardar las plantillas adjuntas""",
  """templates.fillLabel""":
      """Rellenar los artículos de plantillas con estos valores""",
  """templates.fillHint""":
      """Cuando se añade un artículo desde una plantilla, los detalles que deja vacíos empiezan con los valores de arriba. Cada persona puede cambiarlo en su configuración personal.""",
  """templates.fillPrefLabel""":
      """Rellenar los artículos de plantillas con los valores predeterminados""",
  """templates.fillPrefHint""":
      """Al añadir un artículo desde una plantilla, los detalles que deja vacíos se rellenan con los valores predeterminados de artículos de la lista. Cada lista puede desactivarlo en sus valores predeterminados.""",
  """templates.fillPrefNames.list""": """Según cada lista""",
  """templates.fillPrefNames.always""": """Rellenar siempre""",
  """templates.fillPrefNames.never""": """No rellenar nunca""",
  """templates.fillPrefFailed""": """No se pudo guardar la configuración""",
  """templates.applyToList""": """Aplicar a una lista""",
  """templates.applyTemplate""": """Aplicar plantilla""",
  """templates.attachedTemplates""": """Adjuntas a esta lista""",
  """templates.otherTemplates""": """Otras plantillas""",
  """templates.noTargets""":
      """No hay listas de verificación ni inventarios a los que aplicar esta plantilla.""",
  """templates.noItems""": """Esta plantilla no tiene artículos.""",
  """templates.alreadyOnList""": """Ya en la lista""",
  """templates.applyFailed""": """No se pudo aplicar la plantilla""",
  """templates.loadFailed""": """No se pudieron cargar las plantillas""",
  """templates.back""": """Atrás""",
  """stock.inStock""": """En existencia""",
  """stock.full""": """Lleno""",
  """stock.low""": """Bajo""",
  """stock.out""": """Agotado""",
  """stock.noTarget""": """Sin objetivo""",
  """stock.noAmount""": """Sin cantidad""",
  """stock.expiresToday""": """Caduca hoy""",
  """stock.expiresTomorrow""": """Caduca mañana""",
  """stock.decrease""": """Reducir la cantidad disponible""",
  """stock.increase""": """Aumentar la cantidad disponible""",
  """stock.onHandEdit""": """Cantidad disponible""",
  """stock.filter""": """Existencias""",
  """stock.filterAll""": """Todos los artículos""",
  """stock.filterNeedsRestock""": """Necesita reposición""",
  """stock.filterInStock""": """En existencia""",
  """stock.writeRefused""":
      """No se pudo guardar el cambio de existencias. El inventario muestra ahora lo que tiene el servidor.""",
  """stock.settings.action""": """Ajustes del inventario""",
  """stock.settings.summary""":
      """Avisos de caducidad y la lista de reposición""",
  """stock.settings.title""": """Ajustes del inventario""",
  """stock.settings.name""": """Nombre""",
  """stock.settings.nameHint""":
      """El icono, el color y el uso compartido funcionan igual que en las listas de verificación.""",
  """stock.settings.expiryWarning""": """Aviso de caducidad""",
  """stock.settings.daysBefore""": """Días antes de la caducidad""",
  """stock.settings.warnHint""":
      """Pon 0 para avisar el mismo día de la caducidad.""",
  """stock.settings.restockChecklist""": """Lista de reposición""",
  """stock.settings.restockNone""": """Ninguna""",
  """stock.settings.restockSetHint""":
      """Los artículos que se agotan o empiezan a caducar se añaden a esta lista de verificación.""",
  """stock.settings.restockUnsetHint""":
      """Sin ella, los artículos bajos o que caducan solo se marcan aquí.""",
  """stock.settings.notifications""": """Notificaciones""",
  """stock.settings.stockSummary""": """Resumen diario de existencias""",
  """stock.settings.stockSummaryHint""":
      """Una vez al día, avisa a los miembros de lo que se ha quedado bajo o empieza a caducar aquí. Cada miembro también puede desactivarlo en sus ajustes personales.""",
  """stock.settings.cancel""": """Cancelar""",
  """stock.settings.save""": """Guardar""",
  """stock.card.title""": """Existencias""",
  """stock.card.mode""": """Modo de existencias""",
  """stock.card.count""": """Cantidad""",
  """stock.card.level""": """Nivel""",
  """stock.card.countHint""":
      """Controla cuántos tienes, p. ej. 4 de 12 huevos.""",
  """stock.card.levelHint""":
      """Contrólalo como Lleno, Bajo o Agotado, p. ej. harina o especias.""",
  """stock.card.onHand""": """Disponible""",
  """stock.card.onHandPlaceholder""": """p. ej. 4""",
  """stock.card.target""": """Objetivo""",
  """stock.card.targetPlaceholder""": """p. ej. 12 huevos""",
  """stock.card.reorderPoint""": """Punto de reposición""",
  """stock.card.reorderPlaceholder""": """p. ej. 4""",
  """stock.card.stockLevel""": """Nivel de existencias""",
  """stock.card.restockAmount""": """Cantidad de reposición""",
  """stock.card.restockPlaceholder""": """p. ej. bolsa de 1 kg""",
  """stock.card.convertedBlank""":
      """Convertido a cantidad. Introduce la cantidad disponible y un objetivo.""",
  """stock.card.statusExpired""": """Caducado.""",
  """stock.card.statusExpiring""": """Caduca pronto.""",
  """stock.card.statusLow""": """Bajo.""",
  """stock.card.statusOut""": """Agotado.""",
  """stock.card.noTargetHint""":
      """Sin objetivo: indica cuánto quieres tener para que Pantry sepa cuándo se está acabando.""",
  """stock.card.noAmountHint""":
      """Sin cantidad: indica cuánto tienes para que Pantry sepa cuándo se está acabando.""",
  """stock.card.statusInStock""": """En existencia.""",
  """stock.card.templateDefaultMode""":
      """Si no se elige un modo de existencias, se usa el predeterminado del inventario.""",
  """stock.card.templateStartsLevel""":
      """Al añadirse a un inventario, empieza Lleno.""",
  """stock.card.templateUncounted""":
      """Al añadirse a un inventario sin objetivo, no se cuenta.""",
  """stock.expiry.title""": """Caducidad""",
  """stock.expiry.mode""": """Cómo caduca el artículo""",
  """stock.expiry.none""": """Ninguna""",
  """stock.expiry.date""": """Fecha""",
  """stock.expiry.keeps""": """Dura N días""",
  """stock.expiry.expiryDate""": """Fecha de caducidad""",
  """stock.expiry.daysItKeeps""": """Días que dura""",
  """stock.expiry.chip""": """Caducidad""",
  """stock.compose.chip""": """Existencias""",
  """stock.compose.count""": """Cantidad""",
  """stock.compose.level""": """Nivel""",
  """stock.compose.fullWhenEmpty""": """Lleno si está vacío""",
  """stock.noRestockChecklist""":
      """Este inventario no tiene lista de reposición, así que estos artículos solo se marcan aquí. Elige una en los ajustes del inventario.""",
  """stock.renewAction""": """Renovar caducidad""",
  """stock.summaryPref""": """Resumen diario de existencias""",
  """stock.summaryPrefHint""":
      """Una vez al día, lo que se ha quedado bajo o empieza a caducar en los inventarios de esta casa.""",
  """stock.summaryPrefFailed""":
      """No se pudo guardar el ajuste del resumen de existencias.""",
  """stock.links.caption""": """Lista de la compra""",
  """stock.links.tooltipAutoOn""":
      """Aún sin vincular: se añade a la lista de la compra cuando baja""",
  """stock.links.tooltipAutoOff""":
      """Sin vincular: nunca se añade a una lista de la compra""",
  """stock.links.stateOpen""": """pendiente""",
  """stock.links.stateChecked""": """marcado""",
  """stock.links.stateArchived""": """archivado""",
  """stock.links.stateTrashed""": """en la papelera""",
  """stock.links.unlink""": """Desvincular""",
  """stock.links.whichOne""": """¿Cuál es?""",
  """stock.links.autoLink""": """Añadir a la lista de la compra cuando baje""",
  """stock.links.linkByHand""": """Vincular a mano""",
  """stock.links.chipNotAdded""":
      """No se añade a ninguna lista de la compra""",
  """stock.links.linkDifferent""": """Vincular a otro artículo …""",
  """stock.links.linkedHint""":
      """Cuando baje o empiece a caducar, este artículo vuelve a esa lista.""",
  """stock.links.link""": """Vincular""",
  """stock.links.autoHintNoChecklist""":
      """Elige una lista de reposición en los ajustes del inventario para buscar o añadir este artículo allí.""",
  """stock.links.autoHintOff""":
      """Este artículo solo se marca aquí cuando baja.""",
  """stock.links.linkToItem""": """Vincular a un artículo …""",
  """stock.links.addToList""": """Añadir a una lista de la compra …""",
  """stock.links.addToListTitle""": """¿A qué lista añadirlo?""",
  """stock.links.addToListFailed""": """No se pudo añadir a la lista""",
  """stock.links.pickerTitle""": """Vincular a un artículo de una lista""",
  """stock.links.pickerField""": """Artículo de la lista""",
  """stock.links.pickerSearch""": """Buscar artículos de listas …""",
  """stock.links.pickerSearching""": """Buscando …""",
  """stock.links.pickerEmpty""": """No se encontraron artículos""",
  """stock.links.pickerArchived""": """archivado""",
  """stock.links.pickerFailed""":
      """No se pudieron cargar los artículos. Comprueba la conexión e inténtalo de nuevo.""",
  """stock.links.cancel""": """Cancelar""",
  """stock.restock.pinnedChipBare""": """Fijado""",
  """stock.restock.pinnedChipTooltip""":
      """Fijado, las existencias no lo cambian. Toca para soltarlo.""",
  """stock.restock.noLongerNeeded""": """Ya no hace falta""",
  """notesWall.noNotes""": """Aún no hay notas.""",
  """notesWall.failedToLoad""": """No se pudieron cargar las notas.""",
  """notesWall.saveFailed""": """No se pudo guardar la nota.""",
  """notesWall.deleteFailed""": """No se pudo eliminar la nota.""",
  """notesWall.deleteConfirm""": """¿Eliminar esta nota?""",
  """notesWall.selectNotes""": """Seleccionar notas""",
  """notesWall.viewTrash""": """Ver papelera""",
  """notesWall.noteSettings""": """Ajustes de notas""",
  """notesWall.exitTrash""": """Salir de la papelera""",
  """notesWall.trashTitle""": """Papelera""",
  """notesWall.trashEmpty""": """La papelera está vacía.""",
  """notesWall.emptyTrash""": """Vaciar papelera""",
  """notesWall.emptyTrashConfirm""": """¿Vaciar la papelera?""",
  """notesWall.emptyTrashConfirmBody""":
      """Todas las notas en la papelera se eliminarán permanentemente. Esta acción no se puede deshacer.""",
  """notesWall.emptyTrashFailed""": """No se pudo vaciar la papelera.""",
  """notesWall.failedToLoadTrash""": """No se pudo cargar la papelera.""",
  """notesWall.restore""": """Restaurar""",
  """notesWall.restoreFailed""": """No se pudo restaurar la nota.""",
  """notesWall.permanentlyDelete""": """Eliminar para siempre""",
  """notesWall.permanentlyDeleteConfirm""":
      """¿Eliminar esta nota permanentemente?""",
  """notesWall.permanentlyDeleteConfirmBody""":
      """Esta acción no se puede deshacer.""",
  """notesWall.newNote""": """Nueva nota""",
  """notesWall.editNote""": """Editar nota""",
  """notesWall.unsavedChanges""": """Cambios sin guardar""",
  """notesWall.unsavedChangesBody""":
      """Tienes cambios sin guardar. ¿Quieres guardarlos?""",
  """notesWall.discard""": """Descartar""",
  """notesWall.keepEditing""": """Seguir editando""",
  """notesWall.pinNote""": """Fijar nota""",
  """notesWall.unpinNote""": """Quitar fijación""",
  """notesWall.importToList""": """Importar a una lista""",
  """notesWall.importNoLists""": """No hay listas disponibles para importar.""",
  """notesWall.syncedFileMissing""": """Falta el archivo sincronizado""",
  """notesWall.startFileSync""": """Sincronizar con un archivo""",
  """notesWall.stopFileSync""": """Dejar de sincronizar con el archivo""",
  """notesWall.importFromNextcloud""": """Importar desde Nextcloud""",
  """notesWall.fileSyncStopped""": """Se dejó de sincronizar con el archivo""",
  """notesWall.startFileSyncFailed""":
      """No se pudo empezar a sincronizar con un archivo.""",
  """notesWall.stopFileSyncFailed""":
      """No se pudo dejar de sincronizar con el archivo.""",
  """notesWall.importFromFileFailed""": """No se pudo importar el archivo.""",
  """notesWall.stopFileSyncConfirm""":
      """¿Dejar de sincronizar con el archivo?""",
  """notesWall.stopFileSyncConfirmBody""":
      """La nota y el archivo conservan lo que tienen ahora, pero los cambios en uno ya no llegarán al otro.""",
  """notesWall.filePicker.chooseFolder""": """Elegir una carpeta""",
  """notesWall.filePicker.chooseFile""": """Elegir un archivo""",
  """notesWall.filePicker.chooseThisFolder""": """Elegir esta carpeta""",
  """notesWall.filePicker.root""": """Archivos""",
  """notesWall.filePicker.emptyFolder""": """Esta carpeta está vacía.""",
  """notesWall.filePicker.noTextFiles""":
      """No hay archivos de texto en esta carpeta.""",
  """notesWall.filePicker.failedToLoad""": """No se pudo abrir esta carpeta.""",
  """notesWall.filePicker.folderReadOnly""":
      """No puedes añadir archivos a esta carpeta.""",
  """notesWall.filePicker.chooseImage""": """Elegir una imagen""",
  """notesWall.filePicker.noImages""": """No hay imágenes en esta carpeta.""",
  """notesWall.filePicker.linkFile""": """Vincular al archivo""",
  """notesWall.filePicker.linkFileHint""":
      """Muestra el archivo desde tu Nextcloud. Sigue funcionando si lo renombras o lo mueves.""",
  """notesWall.filePicker.importCopy""": """Importar una copia""",
  """notesWall.filePicker.importCopyHint""":
      """Guarda una copia aparte en Pantry. Los cambios en el original no le afectan.""",
  """notesWall.title""": """Título""",
  """notesWall.content""": """Contenido""",
  """notesWall.color""": """Color""",
  """notesWall.sort.newestFirst""": """Más recientes""",
  """notesWall.sort.oldestFirst""": """Más antiguos""",
  """notesWall.sort.titleAZ""": """Título A–Z""",
  """notesWall.sort.titleZA""": """Título Z–A""",
  """notesWall.sort.custom""": """Personalizado""",
  """photoBoard.searchEverywhere""": """Buscar en todas partes""",
  """photoBoard.noPhotos""": """Aún no hay fotos.""",
  """photoBoard.failedToLoad""": """No se pudieron cargar las fotos.""",
  """photoBoard.uploadFailed""": """No se pudo subir la foto.""",
  """photoBoard.attachFromFilesFailed""": """No se pudo añadir ese archivo.""",
  """photoBoard.waitingForConnection""": """Esperando una conexión""",
  """photoBoard.deleteFailed""": """No se pudo eliminar la foto.""",
  """photoBoard.deleteConfirm""": """¿Eliminar esta foto?""",
  """photoBoard.selectPhotos""": """Seleccionar fotos""",
  """photoBoard.viewTrash""": """Ver papelera""",
  """photoBoard.photoSettings""": """Ajustes de fotos""",
  """photoBoard.exitTrash""": """Salir de la papelera""",
  """photoBoard.trashTitle""": """Papelera""",
  """photoBoard.trashEmpty""": """La papelera está vacía.""",
  """photoBoard.emptyTrash""": """Vaciar papelera""",
  """photoBoard.emptyTrashConfirm""": """¿Vaciar la papelera?""",
  """photoBoard.emptyTrashConfirmBody""":
      """Todas las fotos en la papelera se eliminarán permanentemente. Esta acción no se puede deshacer.""",
  """photoBoard.emptyTrashFailed""": """No se pudo vaciar la papelera.""",
  """photoBoard.failedToLoadTrash""": """No se pudo cargar la papelera.""",
  """photoBoard.restore""": """Restaurar""",
  """photoBoard.restoreFailed""": """No se pudo restaurar la foto.""",
  """photoBoard.permanentlyDelete""": """Eliminar para siempre""",
  """photoBoard.permanentlyDeleteConfirm""":
      """¿Eliminar esta foto permanentemente?""",
  """photoBoard.permanentlyDeleteConfirmBody""":
      """Esta acción no se puede deshacer.""",
  """photoBoard.deleteFolder""": """Eliminar carpeta""",
  """photoBoard.deleteFolderConfirm""": """¿Eliminar esta carpeta?""",
  """photoBoard.deleteFolderKeepPhotos""": """Mover fotos a la raíz""",
  """photoBoard.deleteFolderDeleteAll""": """Eliminar carpeta y fotos""",
  """photoBoard.newFolder""": """Nueva carpeta""",
  """photoBoard.folderName""": """Nombre de la carpeta""",
  """photoBoard.renameFolder""": """Renombrar carpeta""",
  """photoBoard.caption""": """Descripción""",
  """photoBoard.addMenu.fromDevice""": """Del dispositivo""",
  """photoBoard.addMenu.fromComputer""": """Del ordenador""",
  """photoBoard.addMenu.camera""": """Tomar foto""",
  """photoBoard.addMenu.fromFiles""": """De los archivos de Nextcloud""",
  """photoBoard.addMenu.newFolder""": """Nueva carpeta""",
  """photoBoard.sort.foldersFirst""": """Carpetas primero""",
  """photoBoard.sort.newestFirst""": """Más recientes""",
  """photoBoard.sort.oldestFirst""": """Más antiguos""",
  """photoBoard.sort.captionAZ""": """Descripción A–Z""",
  """photoBoard.sort.captionZA""": """Descripción Z–A""",
  """photoBoard.sort.custom""": """Personalizado""",
  """shopping.startShopping""": """Empezar a comprar""",
  """shopping.resumeShopping""": """Reanudar compra""",
  """shopping.shoppingHistory""": """Historial de compras""",
  """shopping.resume""": """Reanudar""",
  """shopping.bannerShoppingNow""": """Comprando ahora""",
  """shopping.join""": """Unirse""",
  """shopping.joinConfirmTitle""": """¿Unirte a esta compra?""",
  """shopping.endMineAndJoin""": """Terminar la mía y unirme""",
  """shopping.joinFailed""": """No se pudo unir a la compra.""",
  """shopping.leaveTrip""": """Salir de la compra""",
  """shopping.leaveTripFailed""": """No se pudo salir de la compra.""",
  """shopping.startTitle""": """Empezar a comprar""",
  """shopping.listsToShop""": """Listas para comprar""",
  """shopping.selectAll""": """Seleccionar todo""",
  """shopping.selectNone""": """No seleccionar nada""",
  """shopping.noListsToShop""": """Aún no hay listas para comprar.""",
  """shopping.shopAllStores""": """Comprar todo a la vez""",
  """shopping.shopAllStoresHint""":
      """Al activarlo, todas las tiendas se unifican en una sola pestaña para comprar de una vez""",
  """shopping.storesTitle""": """Tiendas""",
  """shopping.storesHint""":
      """Activa o desactiva las tiendas que visitarás y arrástralas para ordenarlas.""",
  """shopping.storesHintAll""":
      """Activa o desactiva las tiendas para las que compras.""",
  """shopping.allItems""": """Todos los artículos""",
  """shopping.noStoresWithItems""":
      """Ninguna de las listas seleccionadas tiene artículos asignados a una tienda.""",
  """shopping.includeUnassigned""": """Incluir artículos sin tienda asignada""",
  """shopping.itemsToShop""": """Artículos para comprar""",
  """shopping.selectInvert""": """Invertir""",
  """shopping.noItemsToShop""":
      """Las listas seleccionadas no tienen nada pendiente de comprar.""",
  """shopping.pickAtLeastOneItem""":
      """Elige al menos un artículo para comprar.""",
  """shopping.start""": """Empezar""",
  """shopping.startFailed""": """No se pudo empezar a comprar.""",
  """shopping.tripInProgress""": """Ya tienes una compra en curso.""",
  """shopping.tripWithHousemate""":
      """Estás compartiendo una compra con alguien de tu casa.""",
  """shopping.endPreviousTrip""": """Terminar compra anterior""",
  """shopping.endPreviousFailed""":
      """No se pudo terminar la compra anterior.""",
  """shopping.makePrivate""": """Ocultar compra a los convivientes""",
  """shopping.makePublic""": """Mostrar compra a los convivientes""",
  """shopping.privateBadge""": """Privada""",
  """shopping.nextStore""": """Siguiente tienda""",
  """shopping.finish""": """Terminar""",
  """shopping.finishTrip""": """Terminar compra""",
  """shopping.allCheckedHere""": """Todo marcado aquí""",
  """shopping.moveOnToNext""": """Pasa a la siguiente tienda.""",
  """shopping.allDone""": """Todo listo""",
  """shopping.everythingInCart""": """Todo está en el carrito.""",
  """shopping.nothingToBuyHere""": """Nada que comprar aquí.""",
  """shopping.checkFailed""": """No se pudo actualizar el artículo.""",
  """shopping.buyLess""": """Reducir la cantidad comprada""",
  """shopping.buyMore""": """Aumentar la cantidad comprada""",
  """shopping.quantityFailed""": """No se pudo cambiar la cantidad comprada.""",
  """shopping.loadItemsFailed""": """No se pudieron cargar los artículos.""",
  """shopping.tripEndedByHousemate""": """Esta compra ha terminado.""",
  """shopping.cancelTrip""": """Cancelar compra""",
  """shopping.reorderAisles""": """Reordenar pasillos""",
  """shopping.cancelTripTitle""": """¿Cancelar esta compra?""",
  """shopping.cancelTripBody""":
      """La compra termina para todos los que participan. Nada de lo marcado en esta compra se marca en tus listas, y no se cambia ningún stock.""",
  """shopping.keepShopping""": """Seguir comprando""",
  """shopping.tripCancelled""": """Compra cancelada""",
  """shopping.tripAlreadyEnded""": """Esta compra ya había terminado.""",
  """shopping.cancelTripFailed""": """No se pudo cancelar la compra.""",
  """shopping.removeFromTrip""": """Quitar de la compra""",
  """shopping.removedFromTrip""": """Quitado de esta compra""",
  """shopping.undo""": """Deshacer""",
  """shopping.undoRemoveFailed""": """No se pudo deshacer.""",
  """shopping.restore""": """Restaurar""",
  """shopping.restoreFailed""": """No se pudo restaurar el artículo.""",
  """shopping.reviewTitle""": """Resumen""",
  """shopping.advanceTitle""": """Siguiente tienda""",
  """shopping.actualPaid""": """Pagado real""",
  """shopping.grandTotal""": """Total""",
  """shopping.finishChecksOff""":
      """Al terminar la compra, estos artículos se marcan en sus listas.""",
  """shopping.anyStore""": """Cualquier tienda""",
  """shopping.editTotalsTitle""": """Editar los totales de la compra""",
  """shopping.editTotals""": """Editar totales""",
  """shopping.doneEditing""": """Listo""",
  """shopping.putAwayTitle""": """Guardar""",
  """shopping.putAwayFill""": """Rellenar""",
  """shopping.putAwayFillHint""":
      """Rellena el elemento hasta su objetivo. Toca para introducir una cantidad.""",
  """shopping.putAwayMoveTo""": """Mover a""",
  """shopping.putAwaySplitWith""": """Guardar también algo en""",
  """shopping.putAwayPutIn""": """Guardar en""",
  """shopping.putAwayRemove""": """Quitar de este inventario""",
  """shopping.notPutAway""": """Sin guardar""",
  """shopping.unknownInventory""": """Inventario desconocido""",
  """shopping.remindersTitle""": """Recordatorios""",
  """shopping.manageReminders""": """Gestionar recordatorios""",
  """shopping.reminderGroupStart""": """Al empezar""",
  """shopping.reminderGroupAdvance""": """Entre tiendas""",
  """shopping.reminderGroupEnd""": """Al terminar""",
  """shopping.noRemindersHere""": """Aún no hay recordatorios aquí.""",
  """shopping.noRemindersStep""":
      """Aún no hay recordatorios para este paso.""",
  """shopping.addReminders""": """Añadir recordatorios""",
  """shopping.addReminderHint""": """Añadir un recordatorio""",
  """shopping.reminderWhen""": """Cuándo mostrar""",
  """shopping.whenOnStart""": """Al empezar""",
  """shopping.whenOnStoreAdvance""": """Entre tiendas""",
  """shopping.whenOnClose""": """Al terminar""",
  """shopping.add""": """Añadir""",
  """shopping.reminderSaveFailed""": """No se pudo guardar el recordatorio.""",
  """shopping.reminderDeleteFailed""":
      """No se pudo eliminar el recordatorio.""",
  """shopping.historyTitle""": """Historial de compras""",
  """shopping.scopeMine""": """Mías""",
  """shopping.scopeHouse""": """Casa""",
  """shopping.noStorePath""": """Sin tienda""",
  """shopping.loadMore""": """Cargar más""",
  """shopping.noTripsYet""": """Aún no hay compras.""",
  """shopping.noHouseTripsYet""": """Aún no hay compras en esta casa.""",
  """shopping.loadHistoryFailed""": """No se pudo cargar el historial.""",
  """shopping.deleteTrip""": """Eliminar compra""",
  """shopping.deleteTripTitle""": """Eliminar compra""",
  """shopping.deleteTripBody""":
      """Esta compra y sus totales se eliminarán permanentemente del historial de compras. Esta acción no se puede deshacer.""",
  """shopping.tripDeleted""": """Compra eliminada""",
  """shopping.deleteTripFailed""": """No se pudo eliminar la compra.""",
  """shopping.cancelledBadge""": """Cancelada""",
  """shopping.undoTrip""": """Deshacer compra""",
  """shopping.undoTripTitle""": """¿Deshacer esta compra?""",
  """shopping.undoTripBody""":
      """Todo lo marcado en esta compra vuelve a su lista, y lo que añadió a tus inventarios se vuelve a quitar. Los artículos que cambiaron desde la compra se quedan como están.""",
  """shopping.undoTripDone""": """Compra deshecha""",
  """shopping.undoTripConflict""": """Esta compra ya no se puede deshacer""",
  """shopping.undoTripFailed""": """No se pudo deshacer la compra.""",
  """shopping.undoSkippedTitle""":
      """Algunos artículos se quedaron como estaban""",
  """shopping.undoSkippedBody""":
      """La compra se deshizo, pero estos artículos no se restauraron:""",
  """shopping.undoSkippedUnnamed""": """Un artículo""",
  """shopping.undoSkippedChanged""": """cambió después de la compra""",
  """shopping.undoSkippedGone""": """se eliminó""",
  """shopping.undoneBadge""": """Deshecha""",
  """shopping.loadFailed""": """Algo salió mal. Inténtalo de nuevo.""",
  """shopping.uncategorized""": """Sin categoría""",
  """share.title""": """Compartir con Pantry""",
  """share.chooseHouse""": """Elegir casa""",
  """share.choosePhotoDestination""": """Subir a""",
  """share.photoBoardRoot""": """Tablón de fotos""",
  """share.newFolder""": """Nueva carpeta""",
  """share.newFolderName""": """Nombre de la carpeta""",
  """share.failedToCreateFolder""": """No se pudo crear la carpeta.""",
  """share.failedToOpenShare""":
      """No se pudo abrir el contenido compartido.""",
  """share.noHouses""": """No hay casas disponibles. Crea una casa primero.""",
  """recurrence.title""": """Recurrencia""",
  """recurrence.presets""": """Preajustes""",
  """recurrence.daily""": """Diario""",
  """recurrence.weekly""": """Semanal""",
  """recurrence.monthly""": """Mensual""",
  """recurrence.everyLabel""": """Cada""",
  """recurrence.unit""": """Unidad""",
  """recurrence.unitDays""": """días""",
  """recurrence.unitWeeks""": """semanas""",
  """recurrence.unitMonths""": """meses""",
  """recurrence.unitYears""": """años""",
  """recurrence.repeatOn""": """Repetir en""",
  """recurrence.monthlyModeDays""": """Días del mes""",
  """recurrence.monthlyModeWeekday""": """Un día de la semana del mes""",
  """recurrence.monthDaysHint""":
      """Déjalo vacío para repetir el mismo día cada mes""",
  """recurrence.yearlyDate""": """Fecha""",
  """recurrence.yearlyDateHint""":
      """Déjalo vacío para repetir la misma fecha cada año""",
  """recurrence.pickDate""": """Elegir fecha""",
  """recurrence.ends""": """Termina""",
  """recurrence.never""": """Nunca""",
  """recurrence.after""": """Después de""",
  """recurrence.occurrences""": """repeticiones""",
  """recurrence.onDate""": """En fecha""",
  """recurrence.countFromCompletion""":
      """Contar intervalo desde que se marca el artículo""",
  """recurrence.countFromCompletionHintOff""":
      """El horario es fijo: el artículo reaparece en su próxima ocurrencia programada, sin importar cuándo lo marques.""",
  """recurrence.countFromCompletionHintOn""":
      """La próxima ocurrencia se cuenta desde el momento en que marcas el artículo, así que siempre vuelve un intervalo completo después de completarlo.""",
  """recurrence.summary""": """Resumen""",
  """recurrence.notSet""": """no establecido""",
  """recurrence.set""": """establecido""",
  """recurrence.dayNames.monday""": """Lunes""",
  """recurrence.dayNames.tuesday""": """Martes""",
  """recurrence.dayNames.wednesday""": """Miércoles""",
  """recurrence.dayNames.thursday""": """Jueves""",
  """recurrence.dayNames.friday""": """Viernes""",
  """recurrence.dayNames.saturday""": """Sábado""",
  """recurrence.dayNames.sunday""": """Domingo""",
  """recurrence.dayAbbr.mo""": """Lu""",
  """recurrence.dayAbbr.tu""": """Ma""",
  """recurrence.dayAbbr.we""": """Mi""",
  """recurrence.dayAbbr.th""": """Ju""",
  """recurrence.dayAbbr.fr""": """Vi""",
  """recurrence.dayAbbr.sa""": """Sá""",
  """recurrence.dayAbbr.su""": """Do""",
  """recurrence.ordinal.first""": """Primero""",
  """recurrence.ordinal.second""": """Segundo""",
  """recurrence.ordinal.third""": """Tercero""",
  """recurrence.ordinal.fourth""": """Cuarto""",
  """recurrence.ordinal.last""": """Último""",
  """recurrence.ordinalInline.first""": """primer""",
  """recurrence.ordinalInline.second""": """segundo""",
  """recurrence.ordinalInline.third""": """tercer""",
  """recurrence.ordinalInline.fourth""": """cuarto""",
  """recurrence.ordinalInline.last""": """último""",
  """sync.offline""": """Sin conexión""",
  """sync.syncing""": """Sincronizando cambios…""",
  """sync.synced""": """Todos los cambios guardados""",
  """sync.syncError""": """No se pudieron sincronizar los cambios""",
  """sync.failedOne""":
      """No se pudo guardar un cambio: el servidor siguió fallando.""",
  """sync.retry""": """Reintentar""",
  """markdownEditor.editSource""": """Markdown""",
  """markdownEditor.editRich""": """Texto enriquecido""",
  """markdownEditor.insertTable""": """Insertar tabla""",
  """markdownEditor.tableColumns""": """Columnas""",
  """markdownEditor.tableRows""": """Filas""",
  """markdownEditor.insert""": """Insertar""",
  """markdownEditor.addTableRow""": """Añadir fila""",
  """markdownEditor.addTableColumn""": """Añadir columna""",
  """markdownEditor.removeTableRow""": """Quitar fila""",
  """markdownEditor.removeTableColumn""": """Quitar columna""",
  """markdownEditor.deleteTable""": """Eliminar tabla""",
  """markdownEditor.editTable""": """Editar tabla""",
  """markdownEditor.doneEditingTable""": """Listo""",
  """wear.notSignedIn""": """Inicia sesión en tu teléfono""",
  """wear.changeList""": """Cambiar de lista""",
  """wear.progression""": """Recorrido""",
  """wear.done""": """Hecho""",
  """wear.skipped""": """Quitados""",
  """wear.account""": """Cuenta""",
  """wear.markDone""": """Marcar como hecho""",
  """wear.markUndone""": """Marcar como pendiente""",
  """wear.repeats""": """Recurrencia""",
  """wear.openOnPhone""": """Abrir en el teléfono""",
  """wear.openedOnPhone""": """Mira tu teléfono""",
  """wear.openOnPhoneFailed""": """No se pudo contactar con tu teléfono""",
  """wear.addedBy""": """Añadido por""",
  """wear.added""": """Añadido""",
  """wear.updated""": """Actualizado""",
  """wear.tasks""": """Tareas""",
  """wear.nothingToCheckOff""": """Nada que marcar""",
  """wear.nothingRemoved""": """No has quitado nada""",
  """wear.allTasksDone""": """Todo hecho""",
  """wear.emptyNote""": """Esta nota está vacía""",
  """wear.noLists""": """Aún no hay listas aquí""",
  """wear.setupTitle""": """Configurar Pantry""",
  """wear.setupBody""":
      """Inicia sesión desde tu teléfono: aquí no hay que escribir nada.""",
  """wear.setupNoLink""": """Sin conexión al teléfono""",
  """wear.setupNoLinkBody""":
      """Este reloj no alcanza ningún teléfono. Pantry necesita uno para iniciar sesión.""",
  """wear.setupNoPhone""": """Conecta tu teléfono""",
  """wear.setupNoPhoneBody""":
      """Acerca tu teléfono y deja esta pantalla abierta.""",
  """wear.setupPhoneSignedOut""": """Inicia sesión primero en tu teléfono""",
  """wear.setupPhoneSignedOutBody""":
      """Tu teléfono aún no ha iniciado sesión en Pantry.""",
  """wear.setupSyncing""": """Trayendo tus listas""",
  """wear.setupSyncingBody""": """Casi está.""",
  """wear.signOutWait""": """Enviar primero""",
  """wear.signOutSending""": """Enviando…""",
  """wear.signOutAnyway""": """Cerrar sesión igualmente""",
  """wear.signOutTitle""": """¿Cerrar sesión?""",
  """wear.signOutBody""":
      """Este reloj olvidará tu casa. Tu teléfono seguirá con la sesión iniciada.""",
  """wear.house""": """Casa""",
  """wear.noHouses""": """Aún no hay casas""",
  """wear.settings""": """Ajustes""",
  """wear.refreshInterval""": """Actualizar""",
  """wear.refreshOff""": """Desactivado""",
  """wear.allSaved""": """Todo guardado""",
  """wear.agoJustNow""": """ahora mismo""",
  """wear.setUpAgain""": """Configurar de nuevo""",
  """wear.sessionExpiredShort""":
      """Tu teléfono debe volver a iniciar sesión en este reloj.""",
  """wear.privateTrip""": """Compra privada""",
  """wear.needsConnection""": """Necesita conexión""",
  """wear.needsWifi""": """El servidor necesita Wi-Fi""",
  """wear.pickAList""": """Elige una lista primero""",
  """wear.chipsTitle""": """Chips en este reloj""",
  """wear.noStoresHere""": """Aún no hay tiendas""",
  """wear.hereNow""": """Aquí""",
  """wear.advanceFailed""": """No se pudo avanzar""",
  """wear.finishFailed""": """No se pudo terminar la compra""",
  """wear.startMyOwn""": """Empezar la mía""",
  """wear.joinFailed""": """No se pudo unir""",
  """wear.sharedTrip""": """Compra compartida""",
  """wear.leaveTripBody""": """La compra sigue para los demás.""",
  """wear.leaveFailed""": """No se pudo salir""",
  """wear.cancelTripBody""":
      """Termina para todos. Nada marcado llega a tus listas.""",
  """wear.cancelFailed""": """No se pudo cancelar""",
  """wear.notBilled""": """Sin definir""",
  """wear.currency""": """Moneda""",
  """wear.notANumber""": """Solo números""",
  """wear.crown""": """Corona""",
  """wear.crownScrollsList""": """Desplazar la lista""",
  """wear.crownTurnsPages""": """Cambiar de página""",
  """wear.undoWindow""": """Deshacer""",
  """wear.undoOff""": """Desactivado""",
  """wear.qrSignIn""": """Iniciar sesión con QR""",
  """wear.qrServer""": """Tu servidor""",
  """wear.qrServerHint""": """cloud.example.com""",
  """wear.qrShowCode""": """Mostrar código""",
  """wear.qrUnreachable""": """No se pudo contactar con ese servidor""",
  """wear.qrExpired""": """El código ha caducado""",
  """wear.qrNotSaved""":
      """No se pudo guardar el inicio de sesión en este reloj""",
  """wear.qrStartOver""": """Empezar de nuevo""",
  """wear.certUntrustedShort""": """Servidor sin verificar""",
  """wear.serverMovedShort""": """Dirección del servidor cambiada""",
  """wear.trustCertificate""": """Confiar en el certificado""",
  """wear.certTrust""": """Confiar""",
  """wear.certUnreadable""": """No se pudo leer el certificado del servidor""",
  """wear.notifications""": """Notificaciones""",
  """wear.notificationsAllowed""": """Permitidas""",
  """wear.notificationsBlocked""": """Bloqueadas""",
  """wear.shoppingTripChip""": """Compra""",
  """wear.followPhone""": """Seguir al teléfono""",
  """wear.accent""": """Color de acento""",
  """wear.accentServer""": """Tu color de Nextcloud""",
  """wear.accentApp""": """Color de Pantry""",
  """wear.stockClose""": """Terminar de ajustar""",
  """wear.nothingNeedsRestock""": """No hace falta reponer nada""",
  """watch.title""": """Reloj""",
  """watch.requestWarning""":
      """Permítelo solo si el reloj es tuyo. Tendrá el mismo acceso a tu hogar que este teléfono.""",
  """watch.allow""": """Permitir""",
  """watch.deny""": """Denegar""",
  """watch.transferring""": """Iniciando sesión en tu reloj""",
  """watch.transferringBody""":
      """Deja esta pantalla abierta hasta que termine.""",
  """watch.pairedSnack""": """Tu reloj ha iniciado sesión""",
  """watch.pairFailedSnack""": """No se pudo contactar con tu reloj""",
  """watch.waitingBody""":
      """Abre Pantry en tu reloj y toca Abrir en el teléfono. La solicitud aparecerá aquí.""",
  """watch.pairedBody""":
      """Tu reloj tiene sesión iniciada y se mantiene al día con este teléfono.""",
  """watch.pairedStatus""": """Sesión iniciada""",
  """watch.unnamedWatch""": """Tu reloj""",
  """watch.unpair""": """Desvincular reloj""",
  """watch.unpairSubtitle""":
      """Cerrar la sesión de este reloj y dejar de sincronizar con él""",
  """watch.unpairTitle""": """¿Desvincular este reloj?""",
  """watch.unpairBody""":
      """El reloj cerrará la sesión y olvidará tu hogar. Puedes configurarlo de nuevo cuando quieras.""",
  """watch.chipsTitle""": """Detalles del artículo en el reloj""",
  """watch.chipsBody""":
      """El reloj elige sus propios detalles del artículo, en Chips en este reloj dentro de sus ajustes. Cambiarlos en este teléfono no afecta al reloj.""",
  """watchTips.section""": """Consejos""",
  """watchTips.sectionBody""":
      """Recorridos breves de cómo funciona la app del reloj en tu muñeca.""",
  """watchTips.stepsLabel""": """Paso a paso""",
  """watchTips.pairTitle""": """Configura tu reloj""",
  """watchTips.pairSubtitle""":
      """Inicia sesión en el reloj desde este teléfono""",
  """watchTips.pairBody""":
      """Un reloj es mal sitio para escribir una contraseña, así que toma prestado el inicio de sesión de este teléfono. En la muñeca no se escribe nada.""",
  """watchTips.pairStep1""":
      """Abre Pantry en tu reloj. Mostrará una pantalla de configuración.""",
  """watchTips.pairStep2""":
      """Toca «Abrir en el teléfono». El reloj le pide a este teléfono que se encargue.""",
  """watchTips.pairStep3""":
      """Desbloquea este teléfono y toca «Permitir» en la solicitud que aparece aquí.""",
  """watchTips.pairStep4""":
      """Deja esta pantalla abierta hasta que diga que el reloj ha iniciado sesión.""",
  """watchTips.pairNote""":
      """¿No tienes el teléfono a mano? El reloj puede mostrar un código QR. Escanéalo con cualquier cámara y termina de iniciar sesión en el navegador que se abra.""",
  """watchTips.itemsTitle""": """Marca artículos""",
  """watchTips.itemsSubtitle""":
      """Toca para marcar, mantén para los detalles""",
  """watchTips.itemsBody""":
      """La fila del centro de la pantalla es sobre la que actúa tu toque. Todo lo que puedes hacer con un artículo cuelga de esa fila.""",
  """watchTips.itemsStep1""":
      """Toca la fila del centro para marcarla. Tócala otra vez para devolverla.""",
  """watchTips.itemsStep2""":
      """Un anillo se vacía alrededor de la fila mientras el cambio todavía es reversible. Toca de nuevo dentro de esa ventana y no se escribe nada.""",
  """watchTips.itemsStep3""":
      """Mantén pulsada una fila para abrirla. Ahí están la cantidad, el precio, la categoría y las notas, junto a un botón que abre el artículo en este teléfono.""",
  """watchTips.itemsNote""":
      """Tocar una fila que no está en el centro simplemente la trae al centro. El toque siguiente es el que actúa, así que fallar la puntería solo cuesta un desplazamiento.""",
  """watchTips.pagesTitle""": """Muévete por la app""",
  """watchTips.pagesSubtitle""":
      """Desliza entre páginas y desliza para salir""",
  """watchTips.pagesBody""":
      """La app del reloj es una fila de páginas a pantalla completa bajo un solo título. No hay ningún menú que abrir.""",
  """watchTips.pagesStep1""":
      """Desliza de lado para pasar entre tu lista, el tablón de fotos, el muro de notas y la página de cuenta.""",
  """watchTips.pagesStep2""":
      """Las barras bajo el título dicen cuántas páginas hay y en cuál estás.""",
  """watchTips.pagesStep3""":
      """Desliza desde el borde de la pantalla para salir de cualquier cosa que hayas abierto.""",
  """watchTips.pagesNote""":
      """El título siempre nombra la página en la que estás, y la línea de debajo nombra el grupo al que pertenece la fila central.""",
  """watchTips.listsTitle""": """Cambia de lista""",
  """watchTips.listsSubtitle""": """Toca el título de arriba""",
  """watchTips.listsBody""":
      """El nombre de arriba de la pantalla es un botón. Tocarlo abre las dos cosas por las que dejarías una lista.""",
  """watchTips.listsStep1""":
      """Toca el nombre de la lista en la parte superior de la pantalla.""",
  """watchTips.listsStep2""":
      """Debajo se despliegan dos botones, «Empezar a comprar» y «Cambiar de lista».""",
  """watchTips.listsStep3""":
      """Toca «Cambiar de lista» y elige otra, o «Todas las listas» para verlo todo a la vez.""",
  """watchTips.listsNote""":
      """Los botones se pliegan solos a los pocos segundos, así que tocar el título sin querer no cuesta nada.""",
  """watchTips.shoppingTitle""": """Haz una compra""",
  """watchTips.shoppingSubtitle""":
      """Recorre las tiendas con el teléfono en el bolsillo""",
  """watchTips.shoppingBody""":
      """Una compra convierte el reloj en un acompañante. Las páginas pasan a ser las que quieres en un pasillo, y la casa puede seguirlo.""",
  """watchTips.shoppingStep1""":
      """Toca el título y luego «Empezar a comprar». Elige las listas, las tiendas y si tus convivientes ven la compra.""",
  """watchTips.shoppingStep2""":
      """Las páginas pasan a ser la compra misma, una para el avance, otra para la lista, otra para lo comprado y otra para lo saltado.""",
  """watchTips.shoppingStep3""":
      """Ve marcando sobre la marcha. Lo saltado va a su propia página y vuelve a la lista con un toque.""",
  """watchTips.shoppingStep4""":
      """Al salir de una tienda, el reloj pregunta cuánto cobró la caja y te lleva a la siguiente.""",
  """watchTips.shoppingStep5""":
      """Tras la última tienda, «Terminar compra» muestra el total antes de cerrar nada.""",
  """watchTips.shoppingNote""":
      """Tocar una tienda en la página de avance lleva la compra directamente allí, hacia atrás igual que hacia delante, así que equivocarse es una corrección y no volver a empezar.""",
  """watchTips.crownTitle""": """Gira la corona""",
  """watchTips.crownSubtitle""": """Desplaza la lista o pasa las páginas""",
  """watchTips.crownBody""":
      """Girar la corona o el bisel giratorio desplaza la lista que tienes delante, lo que mantiene el dedo fuera de lo que estás leyendo.""",
  """watchTips.crownStep1""":
      """Gira la corona para recorrer la lista fila a fila. La fila en la que se detiene es la fila sobre la que actúa un toque.""",
  """watchTips.crownStep2""":
      """Para que un giro cambie de página, abre «Cuenta», luego «Ajustes» y luego «Corona» en el reloj.""",
  """watchTips.crownNote""":
      """Un giro hace una sola cosa a la vez. Si le das la corona a las páginas, las listas se desplazan solo con el dedo.""",
  """watchTips.offlineTitle""": """Funciona sin cobertura""",
  """watchTips.offlineSubtitle""":
      """Sigue marcando en el pasillo de los congelados""",
  """watchTips.offlineBody""":
      """El reloj guarda su propia copia de tu hogar, así que abre y funciona sin nada al alcance. Sin teléfono, sin wifi y sin tarifa de datos en el reloj.""",
  """watchTips.offlineStep1""":
      """Un punto pequeño en la parte superior de la pantalla significa que todo lo que has hecho está guardado.""",
  """watchTips.offlineStep2""":
      """Una nube con un número al lado significa que hay esos cambios esperando una conexión.""",
  """watchTips.offlineStep3""":
      """Salen solos en cuanto el reloj vuelve a tener alcance. No hay nada que pulsar.""",
  """watchTips.tileTitle""": """Ten una lista a un deslizamiento""",
  """watchTips.tileSubtitle""": """Añade el mosaico de Pantry""",
  """watchTips.tileBody""":
      """Los mosaicos son las pantallas que hay junto a la esfera del reloj. Pantry publica uno que nombra tus listas, para que una lista esté a un deslizamiento y no a un arranque de app.""",
  """watchTips.tileStep1""":
      """Desde la esfera del reloj, desliza de lado hasta llegar a los mosaicos.""",
  """watchTips.tileStep2""":
      """Mantén pulsado, toca el más y elige Pantry en la lista.""",
  """watchTips.tileStep3""":
      """Toca una lista en el mosaico para abrir la app directamente en ella.""",
  """tour.switcherTitle""": """Cambia de lista aquí""",
  """tour.switcherBody""":
      """Toca el nombre de la lista para pasar a otra o crear una nueva.""",
  """tour.composeTitle""": """Añade un artículo""",
  """tour.composeBody""":
      """Escribe aquí algo que necesites y añádelo. Los chips de arriba fijan la categoría, la cantidad y más.""",
  """tour.menuTitle""": """Todo en un solo menú""",
  """tour.menuBodyTouch""":
      """Mantén pulsado el artículo para ver todo lo que puedes hacer con él.""",
  """tour.menuBodyPointer""":
      """Haz clic derecho en el artículo para ver todo lo que puedes hacer con él.""",
  """tour.swipeTitle""": """Desliza para acciones rápidas""",
  """tour.swipeBody""":
      """Desliza el artículo a la derecha para marcarlo, o a la izquierda para quitarlo o archivarlo. Desliza hasta el final para hacerlo de una vez.""",
  """tour.hoverTitle""": """Acciones rápidas al pasar el ratón""",
  """tour.hoverBody""":
      """Pasa el puntero sobre el artículo y sus acciones rápidas aparecen en su esquina.""",
  """tour.listMenuTitle""": """El menú de tu lista""",
  """tour.listMenuBody""":
      """Toca ⋮ para el orden y la vista, seleccionar artículos, los ajustes de la lista y sus categorías, tiendas y etiquetas.""",
  """tour.stockStepperTitle""": """Cuenta lo que tienes""",
  """tour.stockStepperBody""":
      """Toca − o + para contar de uno en uno. Mantén − cuando se acabe, o mantén + para reponer hasta el máximo.""",
  """tour.stockAmountTitle""": """Escribe una cantidad""",
  """tour.stockAmountBody""":
      """Mantén pulsada la cantidad para escribirla a mano.""",
  """tour.tripCheckTitle""": """¿Ya en el carrito?""",
  """tour.tripCheckBodyTouch""":
      """Desliza el artículo a la derecha para marcarlo.""",
  """tour.tripCheckBodyPointer""":
      """Arrastra el artículo a la derecha para marcarlo.""",
  """tour.tripDropTitle""": """¿Esta vez no?""",
  """tour.tripDropBodyTouch""":
      """Desliza el artículo a la izquierda para quitarlo de esta compra. Sigue en tu lista.""",
  """tour.tripDropBodyPointer""":
      """Arrastra el artículo a la izquierda para quitarlo de esta compra. Sigue en tu lista.""",
  """tour.gotIt""": """Entendido""",
  """tour.expandTitle""": """¿Algo más que un nombre?""",
  """tour.expandBody""":
      """Amplía la barra para añadir al formulario completo con cantidad, categoría, notas y más.""",
  """tour.gridMenuTitle""": """Todo para esta lista""",
  """tour.gridMenuBody""":
      """Cada mosaico es un grupo. Tócalo para ver lo que contiene o para hacerlo al momento.""",
  """tour.selectionTitle""": """Seleccionar""",
  """tour.selectionBodyTouch""":
      """Toca los artículos para seleccionarlos o quitarlos. La barra de abajo actúa sobre todo lo seleccionado.""",
  """tour.selectionBodyPointer""":
      """Haz clic en los artículos para seleccionarlos o quitarlos. Los botones de arriba actúan sobre todo lo seleccionado.""",
  """tour.navSearchTitle""": """La búsqueda está aquí abajo""",
  """tour.navSearchBody""":
      """La búsqueda está abajo, al alcance del pulgar. Tócala para buscar en esta lista. Puedes elegir qué contienen estos botones en Ajustes.""",
  """tour.searchFieldTitle""": """Busca y filtra""",
  """tour.searchFieldBody""":
      """Escribe palabras en cualquier orden, con o sin acentos. Escribe un filtro como etiqueta:urgente o tienda:mercadona y pulsa espacio para convertirlo en filtro.""",
  """imageActions.download""": """Descargar""",
  """imageActions.share""": """Compartir""",
  """imageActions.preparing""": """Obteniendo la imagen…""",
  """imageActions.saved""": """Imagen guardada""",
  """imageActions.saveFailed""": """No se pudo guardar la imagen""",
  """imageActions.shareFailed""": """No se pudo compartir la imagen""",
  """sharing.action""": """Compartir con personas""",
  """sharing.title""": """Compartido con""",
  """sharing.hint""":
      """Las personas con quienes compartes pueden ver esto aunque de otro modo no podrían. Solo se puede añadir a personas de esta casa.""",
  """sharing.listHint""":
      """Elige quién de la casa puede ver esta lista y si puede editarla""",
  """sharing.empty""": """No se comparte con nadie""",
  """sharing.add""": """Añadir a una persona""",
  """sharing.addTitle""": """Compartir con""",
  """sharing.noOneToAdd""":
      """No hay nadie más en la casa con quien compartir""",
  """sharing.canView""": """Puede ver""",
  """sharing.canEdit""": """Puede editar""",
  """sharing.saved""": """Uso compartido actualizado""",
  """sharing.loadFailed""": """No se pudo cargar con quién se comparte""",
  """sharing.saveFailed""": """No se pudo cambiar con quién se comparte""",
  """sharing.notAllowed""": """No puedes cambiar con quién se comparte""",
  """sharing.notMember""":
      """Solo puedes compartir con personas de esta casa""",
};
