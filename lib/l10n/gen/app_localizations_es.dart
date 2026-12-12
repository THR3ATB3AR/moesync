// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get homeScreen => 'Pantalla de inicio';

  @override
  String get homeScreenCustomizationHint =>
      'Elige los widgets y arrástralos para cambiar su orden.';

  @override
  String get showDisabledWidgetsMessage =>
      'Mostrar aviso de widgets desactivados';

  @override
  String get showDisabledWidgetsMessageHint =>
      'Mostrar un aviso en la pantalla de inicio cuando todos los widgets estén desactivados.';

  @override
  String get allHomeScreenWidgetsDisabled =>
      'Todos los widgets de la pantalla de inicio están desactivados';

  @override
  String get enableHomeWidgetsInSettings =>
      'Activa los widgets en los ajustes de la pantalla de inicio para verlos aquí.';

  @override
  String get configureHomeWidgets => 'Configurar widgets';

  @override
  String get resetHomeScreen => 'Restablecer pantalla de inicio';

  @override
  String get homeWidgetSyncStatus => 'Estado de sincronización';

  @override
  String get homeWidgetServiceStatus => 'Estado de servicios';

  @override
  String get homeWidgetStats => 'Estadísticas';

  @override
  String get homeWidgetWelcome => 'Bienvenida y configuración de cuentas';

  @override
  String get currentSeason => 'Temporada actual';

  @override
  String get nextSeason => 'Próxima temporada';

  @override
  String get mostPopular => 'Más populares';

  @override
  String get newlyAdded => 'Añadidos recientemente';

  @override
  String get seasonAndYear => 'Temporada y año';

  @override
  String get previous => 'Anterior';

  @override
  String get current => 'Actual';

  @override
  String get next => 'Siguiente';

  @override
  String get year => 'Año';

  @override
  String get apply => 'Aplicar';

  @override
  String get retry => 'Reintentar';

  @override
  String get failedToLoadMedia =>
      'No se pudieron cargar los títulos. Inténtalo de nuevo.';

  @override
  String get noAccountsConnected => 'No hay cuentas conectadas';

  @override
  String get noAnimeFound => 'No se encontró anime';

  @override
  String
  get connectYourMyanimelistAnilistKitsuShikimoriOrSimklAccountInSettingsToViewYourAnime =>
      'Conecta tu cuenta de MyAnimeList, AniList, Kitsu, Shikimori o Simkl en Ajustes para ver tu anime.';

  @override
  String get tryAdjustingTheSearchOrFilterSettings =>
      'Prueba a cambiar la búsqueda o los filtros';

  @override
  String get addAnime => 'Añadir anime';

  @override
  String get allServices => 'Todos los servicios';

  @override
  String get allServicesUnified => 'Todos los servicios (unificados)';

  @override
  String get filterByService => 'Filtrar por servicio';

  @override
  String get searchAnimeTitles => 'Buscar títulos de anime...';

  @override
  String get refresh => 'Actualizar';

  @override
  String get searchAddAnime => 'Buscar y añadir anime';

  @override
  String get searchMediaHint => 'Buscar anime o manga...';

  @override
  String get searchHistory => 'Búsquedas recientes';

  @override
  String get clearSearchHistory => 'Borrar';

  @override
  String get noSearchHistory => 'Tus búsquedas recientes aparecerán aquí';

  @override
  String get searchByTitle => 'Buscar por título';

  @override
  String get showingCachedResults => 'Mostrando resultados guardados';

  @override
  String get noSearchResults => 'No se encontraron resultados';

  @override
  String get seasonWinter => 'Invierno';

  @override
  String get seasonSpring => 'Primavera';

  @override
  String get seasonSummer => 'Verano';

  @override
  String get seasonFall => 'Otoño';

  @override
  String get switchToListView => 'Cambiar a vista de lista';

  @override
  String get switchToGridView => 'Cambiar a vista de cuadrícula';

  @override
  String get animeCollection => 'Colección de anime';

  @override
  String get connectAccountsInSettings => 'Conectar cuentas en Ajustes';

  @override
  String get watching => 'Viendo';

  @override
  String get done => 'Hecho';

  @override
  String get dropped => 'Abandonado';

  @override
  String get onHold => 'En pausa';

  @override
  String get planToWatch => 'Pendiente';

  @override
  String detectedServiceErrors(Object count) {
    return 'Errores de servicio detectados ($count)';
  }

  @override
  String sortLabel(Object label) {
    return 'Ordenar: $label';
  }

  @override
  String get reading => 'Leyendo';

  @override
  String get planToRead => 'Pendiente de lectura';

  @override
  String get completed => 'Completado';

  @override
  String get all => 'Todo';

  @override
  String get mangaCollection => 'Colección de manga';

  @override
  String get searchAddManga => 'Buscar y añadir manga';

  @override
  String get searchMangaTitles => 'Buscar títulos de manga...';

  @override
  String get addManga => 'Añadir manga';

  @override
  String get noMangaFound => 'No se encontró manga';

  @override
  String
  get connectYourMyanimelistAnilistKitsuOrShikimoriAccountInSettingsToViewYourManga =>
      'Conecta tu cuenta de MyAnimeList, AniList, Kitsu o Shikimori en Ajustes para ver tu manga.';

  @override
  String get text => 'Texto';

  @override
  String get title => 'Título';

  @override
  String get score => 'Puntuación';

  @override
  String get progress => 'Progreso';

  @override
  String get updatedAt => 'Actualizado';

  @override
  String get createdAt => 'Creado';

  @override
  String get startDate => 'Fecha de inicio';

  @override
  String get finishDate => 'Fecha de finalización';

  @override
  String get repeats => 'Repeticiones';

  @override
  String get priority => 'Prioridad';

  @override
  String characterShared(Object characterName) {
    return 'Personaje compartido: $characterName';
  }

  @override
  String get back => 'Atrás';

  @override
  String get favorites => 'Favoritos';

  @override
  String get share => 'Compartir';

  @override
  String get information => 'Información';

  @override
  String get appearances => 'Apariciones';

  @override
  String get voiceActors => 'Actores de voz';

  @override
  String get biographyDescription => 'Biografía / descripción';

  @override
  String get dateOfBirth => 'Fecha de nacimiento';

  @override
  String get age => 'Edad';

  @override
  String get gender => 'Género';

  @override
  String get bloodType => 'Grupo sanguíneo';

  @override
  String get unknown => 'Desconocido';

  @override
  String get noRelatedProductions => 'No hay producciones relacionadas';

  @override
  String personShared(Object personName) {
    return 'Persona compartida: $personName';
  }

  @override
  String get characters => 'Personajes';

  @override
  String get performancesAndProductions => 'Interpretaciones y producciones';

  @override
  String get website => 'Sitio web';

  @override
  String get voiceActor => 'Actor de voz';

  @override
  String get birthday => 'Cumpleaños';

  @override
  String get deathday => 'Fecha de fallecimiento';

  @override
  String get yearsActive => 'Años en activo';

  @override
  String get hometown => 'Lugar de origen';

  @override
  String get occupations => 'Profesiones';

  @override
  String get onMyList => 'En mi lista';

  @override
  String get anime => 'Anime';

  @override
  String get noProductionsForSelectedFilter =>
      'No hay producciones para el filtro seleccionado';

  @override
  String get noCharactersForSelectedFilter =>
      'No hay personajes para el filtro seleccionado';

  @override
  String get openInBrowser => 'Abrir en el navegador';

  @override
  String get allInOneUnifiedAnimeManga => 'Anime y manga, todo en uno';

  @override
  String get refreshLibrary => 'Actualizar biblioteca';

  @override
  String get settingsAccounts => 'Ajustes y cuentas';

  @override
  String get welcomeToMoeSync => 'Te damos la bienvenida a MoeSync';

  @override
  String
  get connectAtLeastOneServiceAccountMyanimelistAnilistKitsuShikimoriOrSimklToDisplayAndSynchronizeYourAnimeMangaLists =>
      'Conecta al menos una cuenta de servicio (MyAnimeList, AniList, Kitsu, Shikimori o Simkl) para mostrar y sincronizar tus listas de anime y manga.';

  @override
  String get configureAccounts => 'Configurar cuentas';

  @override
  String get continueWatching => 'Seguir viendo';

  @override
  String get continueReading => 'Seguir leyendo';

  @override
  String pendingUpdatesCount(Object count) {
    return '$count actualizaciones pendientes';
  }

  @override
  String get listsFullySynchronized =>
      'Las listas están totalmente sincronizadas';

  @override
  String get connectYourListServicesInSettingsToStartSynchronizing =>
      'Conecta tus servicios de listas en Ajustes para empezar a sincronizar';

  @override
  String differencesDetectedAgainstPrimaryservice(Object primaryService) {
    return 'Diferencias detectadas respecto a $primaryService';
  }

  @override
  String get allYourConnectedServicesAreUpToDate =>
      'Todos tus servicios conectados están actualizados';

  @override
  String get reviewDiffs => 'Revisar diferencias';

  @override
  String get syncAll => 'Sincronizar todo';

  @override
  String get scanLists => 'Analizar listas';

  @override
  String get manage => 'Gestionar';

  @override
  String get connectedServices => 'Servicios conectados';

  @override
  String serviceConnected(Object serviceName) {
    return '\$$serviceName (conectado)';
  }

  @override
  String serviceNotConnected(Object serviceName) {
    return '\$$serviceName (no conectado)';
  }

  @override
  String get viewAll => 'Ver todo';

  @override
  String get addToList => 'Añadir a la lista';

  @override
  String get notOnList => 'No está en la lista';

  @override
  String get episodes => 'Episodios';

  @override
  String get chapters => 'Capítulos';

  @override
  String get watchedEpisodes => 'Episodios vistos';

  @override
  String get readChapters => 'Capítulos leídos';

  @override
  String get scoreOutOfTen => 'Puntuación (0–10)';

  @override
  String get saveAndSync => 'Guardar y sincronizar';

  @override
  String removedFromConnectedServices(Object title) {
    return 'Se eliminó \"$title\" de los servicios conectados';
  }

  @override
  String updatedOnConnectedServices(Object title) {
    return 'Se actualizó \"$title\" en los servicios conectados';
  }

  @override
  String couldNotUpdateConnectedServices(Object error) {
    return 'No se pudieron actualizar los servicios conectados: $error';
  }

  @override
  String failedToSearch(Object error) {
    return 'No se pudo buscar: $error';
  }

  @override
  String get enterTitleExample =>
      'Introduce un título (p. ej., Frieren, Berserk)...';

  @override
  String get typeNameAndPressSearch => 'Escribe un nombre y pulsa buscar';

  @override
  String get ongoing => 'En curso';

  @override
  String addedToConnectedServices(Object title) {
    return 'Se añadió \"$title\" a los servicios conectados';
  }

  @override
  String couldNotAddToConnectedServices(Object error) {
    return 'No se pudo añadir a los servicios conectados: $error';
  }

  @override
  String get openBrowserManually =>
      'No se pudo abrir el navegador del sistema automáticamente. Abre la URL manualmente.';

  @override
  String failedToInitiateAuthorization(Object error) {
    return 'No se pudo iniciar la autorización: $error';
  }

  @override
  String get enterCodeOrUrl => 'Introduce o pega el código o la URL';

  @override
  String get openLoginPageFirst => 'Abre primero la página de inicio de sesión';

  @override
  String get enterEmailUsernamePassword =>
      'Introduce el correo o nombre de usuario y la contraseña';

  @override
  String get enterUsernamePassword =>
      'Introduce el nombre de usuario y la contraseña';

  @override
  String savedDeveloperCredentials(Object serviceName) {
    return 'Se guardaron las credenciales de desarrollador de $serviceName';
  }

  @override
  String get tokenCannotBeEmpty => 'El token no puede estar vacío';

  @override
  String successfullyConnectedToService(Object serviceName) {
    return 'Se conectó correctamente a $serviceName';
  }

  @override
  String successfullyConnectedToServiceAs(Object serviceName, Object username) {
    return 'Se conectó correctamente a $serviceName como $username';
  }

  @override
  String connectService(Object serviceName) {
    return 'Conectar $serviceName';
  }

  @override
  String connectionError(Object error) {
    return 'Error de conexión: $error';
  }

  @override
  String connectedAsUser(Object username) {
    return 'Conectado como $username';
  }

  @override
  String get loginToSyncLists =>
      'Inicia sesión para sincronizar tus listas de anime y manga';

  @override
  String get advancedConfigurationManualEntry =>
      'Configuración avanzada y entrada manual';

  @override
  String get customClientIdOptional => 'ID de cliente personalizado (opcional)';

  @override
  String get configuredInEnvByDefault =>
      'Configurado en .env de forma predeterminada';

  @override
  String get customClientSecretOptional =>
      'Secreto de cliente personalizado (opcional)';

  @override
  String get saveCustomClientCredentials => 'Guardar ID y secreto de cliente';

  @override
  String get accessToken => 'Token de acceso';

  @override
  String get pasteToken => 'Pega el token aquí';

  @override
  String get usernameOptional => 'Nombre de usuario (opcional)';

  @override
  String get exampleUsername => 'p. ej., nombre de usuario';

  @override
  String get saveManualToken => 'Guardar token manual';

  @override
  String loggedOutFromService(Object serviceName) {
    return 'Se cerró la sesión de $serviceName';
  }

  @override
  String logoutService(Object serviceName) {
    return 'Cerrar sesión en $serviceName';
  }

  @override
  String logoutFromServiceTooltip(Object serviceName) {
    return 'Cerrar sesión en $serviceName';
  }

  @override
  String logoutFromServiceQuestion(Object serviceName) {
    return '¿Cerrar sesión en $serviceName?';
  }

  @override
  String confirmDisconnectService(Object serviceName) {
    return '¿Seguro que quieres desconectar $serviceName?';
  }

  @override
  String get notConnectedTapToConfigure =>
      'No conectado (pulsa para configurar)';

  @override
  String get connectedWithToken => 'Conectado con un token';

  @override
  String reopenServiceInBrowser(Object serviceName) {
    return 'Volver a abrir $serviceName en el navegador';
  }

  @override
  String get openLoginPageInBrowser =>
      '1. Abrir la página de inicio de sesión en el navegador';

  @override
  String get copiedAuthorizationLink =>
      '¡Enlace de autorización copiado al portapapeles!';

  @override
  String get copyAuthLink => 'Copiar enlace de autorización';

  @override
  String get howToConnect => 'Cómo conectarse:';

  @override
  String get clickToLoginOnShikimori =>
      'Pulsa arriba para iniciar sesión en Shikimori.';

  @override
  String get allowOnAuthorizationPage =>
      'Pulsa \"Permitir\" en la página de autorización.';

  @override
  String get shikimoriDisplayCode =>
      'Shikimori mostrará tu código. Cópialo y pégalo abajo.';

  @override
  String get clickLoginApproveBrowser =>
      'Pulsa arriba para iniciar sesión y aprobar el acceso en el navegador.';

  @override
  String get redirectLocalhostExpected =>
      'Se te redirigirá a localhost (puede aparecer \"No se puede conectar\"; es normal).';

  @override
  String get copyEntireUrlOrCode =>
      'Copia la URL completa de la barra del navegador (o solo el código) y pégala abajo.';

  @override
  String get pasteAuthorizationCodeOrRedirectUrl =>
      '2. Pega el código de autorización o la URL de redirección:';

  @override
  String get exampleAuthorizationCode => 'p. ej., 783ab29... o código';

  @override
  String get localhostCodeExample => 'http://localhost/?code=... o código';

  @override
  String get pasteFromClipboard => 'Pegar desde el portapapeles';

  @override
  String get completeConnection => 'Completar conexión';

  @override
  String get hikkaCompleteAuthorization =>
      'Después de aprobar, copia la URL de redirección o la referencia de la solicitud y pégala aquí.';

  @override
  String get hikkaPasteRedirectUrl =>
      '2. Pega la URL de redirección o la referencia de la solicitud:';

  @override
  String get hikkaRedirectUrlHint =>
      'URL de redirección o UUID de la solicitud';

  @override
  String get hikkaMissingRequestReference =>
      'No se encontró la referencia. Pega la URL completa de redirección de Hikka o su UUID.';

  @override
  String get loginWithKitsuCredentials =>
      'Inicia sesión en Kitsu con tu correo/nombre de usuario y contraseña:';

  @override
  String get emailOrUsername => 'Correo o nombre de usuario';

  @override
  String get password => 'Contraseña';

  @override
  String get loginToKitsu => 'Iniciar sesión en Kitsu';

  @override
  String get loginWithMangaUpdatesCredentials =>
      'Inicia sesión en MangaUpdates con tu nombre de usuario y contraseña:';

  @override
  String get username => 'Nombre de usuario';

  @override
  String get loginToMangaUpdates => 'Iniciar sesión en MangaUpdates';

  @override
  String get serviceLoadErrorsTitle => 'Errores al cargar los servicios';

  @override
  String get antiPhantomProtectionDescription =>
      'La protección contra listas fantasma está activa: los servicios con errores se excluyeron de la comparación para evitar que datos vacíos sobrescriban tus listas.';

  @override
  String get close => 'Cerrar';

  @override
  String get themeModeSystem => 'Sistema';

  @override
  String get themeModeLight => 'Claro';

  @override
  String get themeModeDark => 'Oscuro';

  @override
  String get displayStyle => 'Estilo de visualización';

  @override
  String get setDisplayStyleForCollections =>
      'Establecer el estilo de visualización de las colecciones de anime y manga';

  @override
  String get iconStyle => 'Icono';

  @override
  String get monoIconStyle => 'Icono monocromático';

  @override
  String get livePreview => 'Vista previa:';

  @override
  String get setLayoutStyleForCollections =>
      'Establecer el diseño de las colecciones de anime y manga';

  @override
  String get gridView => 'Cuadrícula';

  @override
  String get listView => 'Lista';

  @override
  String get colorTheme => 'Tema de color';

  @override
  String get dynamicFromWallpaper => 'Dinámico desde el fondo de pantalla';

  @override
  String get dynamicFromWallpaperMaterialYou =>
      'Dinámico desde el fondo de pantalla (Material You)';

  @override
  String get material3Variant => 'Variante de Material 3';

  @override
  String get material3VariantDescription =>
      'Controla el algoritmo de generación de tono y contraste';

  @override
  String get variantTonalSpot => 'Tonal Spot';

  @override
  String get variantFidelity => 'Fidelidad';

  @override
  String get variantVibrant => 'Vibrante';

  @override
  String get variantExpressive => 'Expresivo';

  @override
  String get variantNeutral => 'Neutro';

  @override
  String get variantMonochrome => 'Monocromo';

  @override
  String get variantFruitSalad => 'Ensalada de frutas';

  @override
  String get variantRainbow => 'Arcoíris';

  @override
  String get variantContent => 'Contenido';

  @override
  String get colorPurpleM3 => 'Morado (M3)';

  @override
  String get colorIndigo => 'Índigo';

  @override
  String get colorBlue => 'Azul';

  @override
  String get colorCyan => 'Cian';

  @override
  String get colorTeal => 'Verde azulado';

  @override
  String get colorGreen => 'Verde';

  @override
  String get colorLime => 'Lima';

  @override
  String get colorAmber => 'Ámbar';

  @override
  String get colorOrange => 'Naranja';

  @override
  String get colorDeepOrange => 'Naranja oscuro';

  @override
  String get colorRed => 'Rojo';

  @override
  String get colorPink => 'Rosa';

  @override
  String get colorSakuraRose => 'Rosa sakura';

  @override
  String get colorDeepPurple => 'Morado oscuro';

  @override
  String get colorBlueGrey => 'Azul grisáceo';

  @override
  String get colorBrown => 'Marrón';

  @override
  String get searchSettingsPlaceholder => 'Buscar en ajustes...';

  @override
  String serviceErrorMessage(Object error) {
    return 'Error: $error';
  }

  @override
  String get themeModeDescription => 'Claro, oscuro o sistema';

  @override
  String get user => 'Usuario';

  @override
  String watchingProgressTotal(Object progress, Object total) {
    return 'Viendo ($progress/$total)';
  }

  @override
  String watchingProgress(Object progress) {
    return 'Viendo ($progress)';
  }

  @override
  String readingProgressTotal(Object progress, Object total) {
    return 'Leyendo ($progress/$total)';
  }

  @override
  String readingProgress(Object progress) {
    return 'Leyendo ($progress)';
  }

  @override
  String get edit => 'Editar';

  @override
  String mediaLinkShared(Object liveItemTitle) {
    return 'Enlace multimedia compartido: $liveItemTitle';
  }

  @override
  String openOnSelectedservice(Object selectedService) {
    return 'Abrir en $selectedService';
  }

  @override
  String get tryAgain => 'Volver a intentarlo';

  @override
  String failedToLoadDetailsFromService(Object selectedService) {
    return 'No se pudieron cargar los detalles de $selectedService';
  }

  @override
  String dataChaptersChapters(Object count) {
    return '$count capítulos';
  }

  @override
  String dataEpisodesEpisodes(Object count) {
    return '$count episodios';
  }

  @override
  String dataVolumesVolumes(Object count) {
    return '$count volúmenes';
  }

  @override
  String get inProgress => 'En curso';

  @override
  String get tv => 'TV';

  @override
  String get manga => 'Manga';

  @override
  String get serviceScores => 'Puntuaciones de servicios';

  @override
  String dataScoresServiceWithData(
    Object servicesWithData,
    Object supportedServices,
  ) {
    return '$servicesWithData de $supportedServices servicios';
  }

  @override
  String get available => 'Disponible';

  @override
  String get noData => 'Sin datos';

  @override
  String get descriptionSummary => 'Descripción / resumen';

  @override
  String swipeHorizontallyDescriptionsCount(
    Object currentDescPage,
    Object totalDescriptions,
  ) {
    return 'Desliza horizontalmente ($currentDescPage/$totalDescriptions)';
  }

  @override
  String descriptionFromService(Object service) {
    return 'Descripción de $service';
  }

  @override
  String copyDescriptionFromService(Object service) {
    return 'Copiar descripción de $service';
  }

  @override
  String descriptionFromServiceCopiedToClipboard(Object service) {
    return 'Descripción de $service copiada al portapapeles';
  }

  @override
  String get swipeLeftRightToCompareDescriptions =>
      'Desliza a izquierda o derecha para comparar descripciones';

  @override
  String get shrinkDescription => 'Contraer descripción';

  @override
  String get expandDescription => 'Expandir descripción';

  @override
  String get stats => 'Estadísticas';

  @override
  String get ranking => 'Clasificación';

  @override
  String get popularity => 'Popularidad';

  @override
  String get trending => 'Tendencias';

  @override
  String get duration => 'Duración';

  @override
  String get endDate => 'Fecha de finalización';

  @override
  String get season => 'Temporada';

  @override
  String get broadcast => 'Emisión';

  @override
  String get source => 'Fuente';

  @override
  String get studios => 'Estudios';

  @override
  String get synonyms => 'Sinónimos';

  @override
  String get japanese => 'Japonés';

  @override
  String get roman => 'Romanizado';

  @override
  String get english => 'Inglés';

  @override
  String get moreInformation => 'Más información';

  @override
  String get staff => 'Equipo';

  @override
  String voiceActorsCName(Object name) {
    return 'Actores de voz ($name)';
  }

  @override
  String voiceActorsCharacterName(Object characterName) {
    return 'Actores de voz: $characterName';
  }

  @override
  String get noVoiceActorInformationAvailableForThisCharacter =>
      'No hay información de actores de voz para este personaje';

  @override
  String get rankings => 'Clasificaciones';

  @override
  String get statusDistribution => 'Distribución por estado';

  @override
  String get scoreDistribution => 'Distribución de puntuaciones';

  @override
  String get planning => 'Planeado';

  @override
  String totalCount(Object count) {
    return 'Total: $count';
  }

  @override
  String get openingThemes => 'Temas de apertura';

  @override
  String get endingThemes => 'Temas de cierre';

  @override
  String get inLibrary => 'En la biblioteca';

  @override
  String get add => 'Añadir';

  @override
  String get recommended => 'Recomendado';

  @override
  String recommendationsCount(Object count) {
    return 'Recomendaciones ($count)';
  }

  @override
  String relatedCount(Object count) {
    return 'Relacionados ($count)';
  }

  @override
  String get appearance => 'Apariencia';

  @override
  String get themeMode => 'Modo del tema';

  @override
  String get m3Variant => 'Variante M3';

  @override
  String get displayBadges => 'Visualización y distintivos';

  @override
  String get animeDataSourcesSynchronization =>
      'Anime: fuentes de datos y sincronización';

  @override
  String get mangaDataSourcesSynchronization =>
      'Manga: fuentes de datos y sincronización';

  @override
  String get databaseIdMapping => 'Base de datos y asignación de ID';

  @override
  String get animeApiDatabase => 'Base de datos multiplataforma AnimeApi';

  @override
  String get animeApiDatabaseNotDownloaded =>
      'La base de datos local aún no se ha descargado';

  @override
  String animeApiRecordCount(Object count) {
    return '$count registros de anime disponibles';
  }

  @override
  String animeApiBuiltAt(Object date) {
    return 'Base de datos creada: $date';
  }

  @override
  String animeApiDownloadedAt(Object date) {
    return 'Descargada localmente: $date';
  }

  @override
  String get animeApiAutoRefreshDaily =>
      'Se actualiza automáticamente cada día';

  @override
  String get animeApiSource =>
      'Fuente: nattadasu/animeApi v3, incluye datos de Fribb y Anime Offline Database';

  @override
  String get animeApiLicense => 'Licencias de datos: ODbL 1.0 y DbCL 1.0';

  @override
  String get downloadingAnimeApiDatabase =>
      'Descargando la base de datos AnimeApi...';

  @override
  String get successfullyUpdatedMappingDatabase =>
      '¡Base de datos de asignaciones actualizada!';

  @override
  String get failedToDownloadMappingUsingLocalCache =>
      'No se pudo descargar la base; se conserva la copia local existente.';

  @override
  String get failedToDownloadMappingNoLocalDatabase =>
      'No se pudo descargar la base y no hay una copia local.';

  @override
  String get sourcesDatabase => 'Fuentes y base de datos';

  @override
  String get updateMappingDatabase =>
      'Actualizar base de datos de asignaciones';

  @override
  String get cattleDatabase => 'Base de datos de Cattle';

  @override
  String countCrossReferencedMangaTitlesCachedMalMangaupdatesAnilistKitsu(
    Object count,
  ) {
    return '$count títulos de manga relacionados guardados en caché (MAL, MangaUpdates, AniList, Kitsu)';
  }

  @override
  String get animePreferences => 'Preferencias de anime';

  @override
  String get mangaPreferences => 'Preferencias de manga';

  @override
  String get defaultSourceForInformationDescriptionAndSynchronization =>
      'Fuente predeterminada de información, descripciones y sincronización';

  @override
  String get defaultInformationSource => 'Fuente de información predeterminada';

  @override
  String get usedAsTheFirstSourceWhenOpeningDetailsOf =>
      'Se usa como primera fuente al abrir los detalles de';

  @override
  String get defaultDescriptionSource => 'Fuente de descripción predeterminada';

  @override
  String get selectTheServiceWhoseDescriptionShouldBeDisplayedFirst =>
      'Selecciona el servicio cuya descripción se mostrará primero';

  @override
  String get automaticSameAsInfoSource =>
      'Automática (igual que la fuente de información)';

  @override
  String get defaultSynchronizationSource =>
      'Fuente de sincronización predeterminada';

  @override
  String get defaultPrimaryServiceDuringSynchronizationOf =>
      'Servicio principal predeterminado al sincronizar';

  @override
  String get about => 'Acerca de';

  @override
  String get aboutMoeSync => 'Acerca de MoeSync';

  @override
  String get accounts => 'Cuentas';

  @override
  String get serviceAccounts => 'Cuentas de servicios';

  @override
  String get logoutFromAllServices => '¿Cerrar sesión en todos los servicios?';

  @override
  String get areYouSureYouWantToDisconnectAllConnectedServiceAccounts =>
      '¿Seguro que quieres desconectar todas las cuentas de servicios conectadas?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get logOut => 'Cerrar sesión';

  @override
  String get loggedOutOfAllServices =>
      '✓ Se cerró sesión en todos los servicios';

  @override
  String logoutFromAllServicesCount(Object count) {
    return 'Cerrar sesión en todos los servicios (\$$count)';
  }

  @override
  String get tapToViewDetailsOrRetryOperations =>
      'Toca para ver los detalles o volver a intentar las operaciones';

  @override
  String get appearanceTrackingAccounts => 'Apariencia, seguimiento y cuentas';

  @override
  String get listSynchronization => 'Sincronización de listas';

  @override
  String get rescanDifferences => 'Volver a buscar diferencias';

  @override
  String get primarySourceOfTruth => 'Fuente principal de referencia';

  @override
  String get searchPendingSyncTitles =>
      'Buscar títulos pendientes de sincronización...';

  @override
  String get filterByTargetService => 'Filtrar por servicio de destino';

  @override
  String get allTargets => 'Todos los destinos';

  @override
  String toAddCountActions(Object pendingActionsAddCount) {
    return 'Por añadir ($pendingActionsAddCount)';
  }

  @override
  String toUpdateCountActions(Object pendingActionsUpdateCount) {
    return 'Por actualizar ($pendingActionsUpdateCount)';
  }

  @override
  String filteredCountOfSyncPendingActions(
    Object countOfSync,
    Object syncPendingActions,
  ) {
    return '$countOfSync de $syncPendingActions';
  }

  @override
  String pendingActionsCount(Object count) {
    return '$count acciones pendientes';
  }

  @override
  String get selectFiltered => 'Seleccionar filtrados';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get none => 'Ninguno';

  @override
  String get analyzingDiffsAcrossYourServices =>
      'Analizando diferencias entre tus servicios...';

  @override
  String get connectAtLeast2Services => 'Conecta al menos 2 servicios';

  @override
  String
  get connectYourListAccountsInSettingsToStartSynchronizingAnimeAndManga =>
      'Conecta tus cuentas de listas en Ajustes para empezar a sincronizar anime y manga.';

  @override
  String get connectAtLeastOneMoreServiceInSettingsToCompareAndSyncYourLists =>
      'Conecta al menos otro servicio en Ajustes para comparar y sincronizar tus listas.';

  @override
  String get goToSettings => 'Ir a Ajustes';

  @override
  String get everythingIsInSync => '¡Todo está sincronizado!';

  @override
  String noDifferencesDetectedWithPrimaryservice(Object primaryService) {
    return 'No se detectaron diferencias respecto a $primaryService';
  }

  @override
  String get noActionsMatchActiveFilters =>
      'Ninguna acción coincide con los filtros activos';

  @override
  String get resetFilters => 'Restablecer filtros';

  @override
  String applyingChangesSyncCountSyncTotalToSync(
    Object syncCount,
    Object syncTotalToSync,
  ) {
    return 'Aplicando cambios... ($syncCount/$syncTotalToSync)';
  }

  @override
  String get syncingInProgress => 'Sincronización en curso...';

  @override
  String get scanningDifferences => 'Analizando diferencias...';

  @override
  String applyChangesToTargetServices(Object selectedCount) {
    return 'Aplicar cambios a los servicios de destino ($selectedCount)';
  }

  @override
  String get update => 'Actualizar';

  @override
  String get episodesShort => 'Ep.';

  @override
  String get chaptersShort => 'Cap.';

  @override
  String get status => 'Estado';

  @override
  String get differenceShort => 'Dif.';

  @override
  String get noMusicServicesFound => 'No se encontraron servicios de música';

  @override
  String get home => 'Inicio';

  @override
  String get sync => 'Sincronizar';

  @override
  String get more => 'Más';

  @override
  String get mediaMappings => 'Mapeos de medios';

  @override
  String get mediaMappingsSubtitle =>
      'Vincula anime y manga coincidentes entre servicios';

  @override
  String get suggestedMatches => 'Coincidencias sugeridas';

  @override
  String get chooseManually => 'Elegir manualmente';

  @override
  String get savedMappings => 'Medios vinculados';

  @override
  String get searchMediaLibrary => 'Buscar en tu biblioteca';

  @override
  String get noSuggestedMatches => 'No se encontraron posibles coincidencias.';

  @override
  String get selectTwoMediaToMap => 'Selecciona dos entradas para vincularlas.';

  @override
  String get mapSelectedMedia => 'Vincular medios seleccionados';

  @override
  String get mappingSaved => 'Entradas de medios vinculadas.';

  @override
  String get mappingRemoved => 'Mapeo eliminado.';

  @override
  String get noMediaInLibrary => 'No se encontraron medios en tu biblioteca.';

  @override
  String get noSavedMappings => 'No tienes mapeos manuales.';

  @override
  String get removeMapping => 'Eliminar mapeo';

  @override
  String get possibleMatchHint =>
      'Los títulos coincidentes son sugerencias; revísalos antes de vincularlos.';

  @override
  String get mappingRequiresDifferentServices =>
      'Las entradas vinculadas deben proceder de servicios distintos.';

  @override
  String mappingMediaCount(int count) {
    return '$count elementos';
  }

  @override
  String mappingSavedWithError(int savedCount, Object error) {
    return 'Se vincularon $savedCount sugerencias, pero falló otro mapeo: $error';
  }

  @override
  String get settings => 'Ajustes';

  @override
  String get searchSettings => 'Buscar en ajustes';

  @override
  String get themeDisplayModeBadgeStyle =>
      'Tema, modo de visualización y estilo de distintivos';

  @override
  String get themeDisplayModeBadgeStyleLivePreview =>
      'Tema, modo de visualización, estilo de distintivos y vista previa';

  @override
  String get dataSourcesSync => 'Fuentes de datos y sincronización';

  @override
  String get defaultInformationDescriptionSyncSourceForAnimeManga =>
      'Fuente predeterminada de información, descripciones y sincronización de anime y manga';

  @override
  String get trackingAccounts => 'Seguimiento y cuentas';

  @override
  String get myanimelistAnilistKitsuShikimoriSimkl =>
      'MyAnimeList, AniList, Kitsu, Shikimori, Simkl';

  @override
  String get dataAndStorage => 'Datos y almacenamiento';

  @override
  String get moesyncInfo => 'Información de MoeSync';

  @override
  String get layoutStyle => 'Estilo de diseño';

  @override
  String get gridOrListViewForAnimeAndManga =>
      'Vista de cuadrícula o lista para anime y manga';

  @override
  String get displayStyleBadges => 'Estilo de visualización y distintivos';

  @override
  String get pillTextOrIconBadgesWithLivePreview =>
      'Distintivos tipo píldora, de texto o icono con vista previa';

  @override
  String get defaultInformationDescriptionAndSyncServices =>
      'Servicios predeterminados de información, descripciones y sincronización';

  @override
  String get animeDataSourceDescription =>
      'Fuente de datos y descripción de anime';

  @override
  String get chooseDefaultInfoSynopsisAndSyncSourceForAnime =>
      'Elige la fuente predeterminada de información, sinopsis y sincronización de anime';

  @override
  String get mangaDataSourceDescription =>
      'Fuente de datos y descripción de manga';

  @override
  String get chooseDefaultInfoSynopsisAndSyncSourceForManga =>
      'Elige la fuente predeterminada de información, sinopsis y sincronización de manga';

  @override
  String get syncServicesAndAccountConnections =>
      'Servicios de sincronización y cuentas conectadas';

  @override
  String get connectAndManageMalCredentials =>
      'Conectar y gestionar las credenciales de MAL';

  @override
  String get connectAndManageAnilistToken =>
      'Conectar y gestionar el token de AniList';

  @override
  String get connectAndManageKitsuCredentials =>
      'Conectar y gestionar las credenciales de Kitsu';

  @override
  String get connectAndManageShikimoriToken =>
      'Conectar y gestionar el token de Shikimori';

  @override
  String get connectAndManageSimklOauth =>
      'Conectar y gestionar la autorización OAuth de Simkl';

  @override
  String get crossPlatformAnimeAndMangaIdMapping =>
      'Asignación multiplataforma de ID de anime y manga';

  @override
  String get aboutMoesync => 'Acerca de MoeSync';

  @override
  String get aboutMoesyncDescription =>
      'Tus listas de anime y manga, en un solo lugar.';

  @override
  String appVersionPlatform(Object platform, Object version) {
    return 'Versión $version · $platform';
  }

  @override
  String appBuildNumber(Object buildNumber) {
    return 'Compilación $buildNumber';
  }

  @override
  String get appCreatedBy => 'Creado por THR3ATB3AR';

  @override
  String get versionUnavailable => 'Información de la versión no disponible';

  @override
  String get socialLinks => 'Redes sociales';

  @override
  String get github => 'GitHub';

  @override
  String get errorLogs => 'Registros de errores';

  @override
  String get noServiceErrors => 'No hay errores de servicio actuales.';

  @override
  String get releaseNotesAndUpdates => 'Novedades y actualizaciones';

  @override
  String get updateCheckFrequency => 'Buscar actualizaciones';

  @override
  String get updateCheckManual => 'Manualmente';

  @override
  String get updateCheckDaily => 'Una vez al día';

  @override
  String get updateCheckOnAppOpen => 'Cada vez que se abre la aplicación';

  @override
  String get checkNightlyUpdates => 'Buscar también versiones nightly';

  @override
  String get checkNightlyUpdatesDescription =>
      'Incluir versiones nightly experimentales al buscar actualizaciones';

  @override
  String get checkForUpdatesNow => 'Buscar ahora';

  @override
  String get latestVersion => 'Última versión';

  @override
  String get currentVersion => 'Versión actual';

  @override
  String get updateAvailable => 'Hay una actualización disponible';

  @override
  String get updateLater => 'Más tarde';

  @override
  String get appIsUpToDate => 'La aplicación está actualizada';

  @override
  String get releaseChangelog => 'Cambios';

  @override
  String get noReleaseChangelog =>
      'No se proporcionó un registro de cambios para esta versión.';

  @override
  String get releaseDownloads => 'Descargar';

  @override
  String get noReleasesAvailable => 'Todavía no hay versiones disponibles.';

  @override
  String releaseLoadFailed(Object error) {
    return 'No se pudieron cargar las notas: $error';
  }

  @override
  String get noDownloadForThisDevice =>
      'No hay una descarga disponible para este dispositivo.';

  @override
  String get preRelease => 'Versión preliminar';

  @override
  String publishedOn(Object date) {
    return 'Publicado el $date';
  }

  @override
  String get couldNotOpenLink => 'No se pudo abrir este enlace.';

  @override
  String couldNotOpenLinkWithError(Object error) {
    return 'No se pudo abrir este enlace: $error';
  }

  @override
  String get versionArchitectureLicenses => 'Versión, arquitectura y licencias';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String get moesyncGplLicense =>
      'El código original de MoeSync está sujeto a la licencia GNU GPL versión 3 o posterior.';

  @override
  String get noMatchingSettingsFound =>
      'No se encontraron ajustes coincidentes';

  @override
  String get languageSettings => 'Idioma';

  @override
  String get languageSettingsDescription =>
      'Idioma de la aplicación y de los títulos de anime y manga';

  @override
  String get appLanguage => 'Idioma de la aplicación';

  @override
  String get appLanguageDescription =>
      'Elige el idioma que se usará en toda la aplicación';

  @override
  String get titleLanguage => 'Idioma de los títulos';

  @override
  String get titleLanguageDescription =>
      'Idioma preferido para los títulos de anime y manga';

  @override
  String get useSystemLanguage => 'Idioma del sistema';

  @override
  String get englishLanguage => 'Inglés';

  @override
  String get polishLanguage => 'Polaco';

  @override
  String get spanishLanguage => 'Español';

  @override
  String get titleLanguageSource => 'El que proporciona el servicio';

  @override
  String get titleLanguageEnglish => 'Inglés';

  @override
  String get titleLanguageJapanese => 'Japonés';

  @override
  String get titleLanguageRomaji => 'Rōmaji';

  @override
  String get moesyncNewestReleasesAndMore =>
      'MoeSync, las últimas versiones y mucho más.';
}
