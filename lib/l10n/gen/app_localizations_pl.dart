// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get homeScreen => 'Ekran główny';

  @override
  String get homeScreenCustomizationHint =>
      'Wybierz widżety i przeciągnij je, aby zmienić ich kolejność.';

  @override
  String get showDisabledWidgetsMessage =>
      'Pokazuj komunikat o wyłączonych widżetach';

  @override
  String get showDisabledWidgetsMessageHint =>
      'Wyświetlaj komunikat na ekranie głównym, gdy wszystkie widżety są wyłączone.';

  @override
  String get allHomeScreenWidgetsDisabled =>
      'Wszystkie widżety ekranu głównego są wyłączone';

  @override
  String get enableHomeWidgetsInSettings =>
      'Włącz widżety w ustawieniach ekranu głównego, aby je tutaj zobaczyć.';

  @override
  String get configureHomeWidgets => 'Skonfiguruj widżety';

  @override
  String get resetHomeScreen => 'Przywróć domyślny ekran główny';

  @override
  String get homeWidgetSyncStatus => 'Status synchronizacji';

  @override
  String get homeWidgetServiceStatus => 'Status serwisów';

  @override
  String get homeWidgetStats => 'Statystyki';

  @override
  String get homeWidgetWelcome => 'Powitanie i konfiguracja kont';

  @override
  String get currentSeason => 'Aktualny sezon';

  @override
  String get nextSeason => 'Następny sezon';

  @override
  String get mostPopular => 'Najpopularniejsze';

  @override
  String get newlyAdded => 'Ostatnio dodane';

  @override
  String get seasonAndYear => 'Sezon i rok';

  @override
  String get previous => 'Poprzedni';

  @override
  String get current => 'Bieżące';

  @override
  String get next => 'Następny';

  @override
  String get year => 'Rok';

  @override
  String get apply => 'Zastosuj';

  @override
  String get retry => 'Ponów';

  @override
  String get failedToLoadMedia =>
      'Nie udało się wczytać mediów. Spróbuj ponownie.';

  @override
  String get noAccountsConnected => 'Nie połączono żadnych kont';

  @override
  String get noAnimeFound => 'Nie znaleziono anime';

  @override
  String
  get connectYourMyanimelistAnilistKitsuShikimoriOrSimklAccountInSettingsToViewYourAnime =>
      'Połącz konto MyAnimeList, AniList, Kitsu, Shikimori lub Simkl w Ustawieniach, aby wyświetlić swoje anime.';

  @override
  String get tryAdjustingTheSearchOrFilterSettings =>
      'Spróbuj zmienić wyszukiwanie lub ustawienia filtrów';

  @override
  String get addAnime => 'Dodaj anime';

  @override
  String get allServices => 'Wszystkie usługi';

  @override
  String get allServicesUnified => 'Wszystkie usługi (łącznie)';

  @override
  String get filterByService => 'Filtruj według usługi';

  @override
  String get searchAnimeTitles => 'Szukaj tytułów anime...';

  @override
  String get refresh => 'Odśwież';

  @override
  String get searchAddAnime => 'Szukaj i dodaj anime';

  @override
  String get searchMediaHint => 'Szukaj anime lub mangi...';

  @override
  String get searchHistory => 'Ostatnie wyszukiwania';

  @override
  String get clearSearchHistory => 'Wyczyść';

  @override
  String get noSearchHistory => 'Ostatnie wyszukiwania pojawią się tutaj';

  @override
  String get searchByTitle => 'Szukaj według tytułu';

  @override
  String get showingCachedResults => 'Wyświetlam zapisane wyniki';

  @override
  String get noSearchResults => 'Nie znaleziono wyników';

  @override
  String get seasonWinter => 'Zima';

  @override
  String get seasonSpring => 'Wiosna';

  @override
  String get seasonSummer => 'Lato';

  @override
  String get seasonFall => 'Jesień';

  @override
  String get switchToListView => 'Przełącz na widok listy';

  @override
  String get switchToGridView => 'Przełącz na widok siatki';

  @override
  String get animeCollection => 'Kolekcja anime';

  @override
  String get connectAccountsInSettings => 'Połącz konta w Ustawieniach';

  @override
  String get watching => 'Oglądam';

  @override
  String get done => 'Gotowe';

  @override
  String get dropped => 'Porzucone';

  @override
  String get onHold => 'Wstrzymane';

  @override
  String get planToWatch => 'Do obejrzenia';

  @override
  String detectedServiceErrors(Object count) {
    return 'Wykryte błędy usług ($count)';
  }

  @override
  String sortLabel(Object label) {
    return 'Sortuj: $label';
  }

  @override
  String get reading => 'Czytam';

  @override
  String get planToRead => 'Do przeczytania';

  @override
  String get completed => 'Ukończone';

  @override
  String get all => 'Wszystkie';

  @override
  String get mangaCollection => 'Kolekcja mangi';

  @override
  String get searchAddManga => 'Szukaj i dodaj mangę';

  @override
  String get searchMangaTitles => 'Szukaj tytułów mang...';

  @override
  String get addManga => 'Dodaj mangę';

  @override
  String get noMangaFound => 'Nie znaleziono mang';

  @override
  String
  get connectYourMyanimelistAnilistKitsuOrShikimoriAccountInSettingsToViewYourManga =>
      'Połącz konto MyAnimeList, AniList, Kitsu lub Shikimori w Ustawieniach, aby wyświetlić swoją mangę.';

  @override
  String get text => 'Tekst';

  @override
  String get title => 'Tytuł';

  @override
  String get score => 'Ocena';

  @override
  String get progress => 'Postęp';

  @override
  String get updatedAt => 'Data aktualizacji';

  @override
  String get createdAt => 'Data utworzenia';

  @override
  String get startDate => 'Data rozpoczęcia';

  @override
  String get finishDate => 'Data zakończenia';

  @override
  String get repeats => 'Powtórki';

  @override
  String get priority => 'Priorytet';

  @override
  String characterShared(Object characterName) {
    return 'Udostępniono postać: $characterName';
  }

  @override
  String get back => 'Wstecz';

  @override
  String get favorites => 'Ulubione';

  @override
  String get share => 'Udostępnij';

  @override
  String get information => 'Informacje';

  @override
  String get appearances => 'Występy';

  @override
  String get voiceActors => 'Aktorzy głosowi';

  @override
  String get biographyDescription => 'Biografia / opis';

  @override
  String get dateOfBirth => 'Data urodzenia';

  @override
  String get age => 'Wiek';

  @override
  String get gender => 'Płeć';

  @override
  String get bloodType => 'Grupa krwi';

  @override
  String get unknown => 'Nieznane';

  @override
  String get noRelatedProductions => 'Brak powiązanych produkcji';

  @override
  String personShared(Object personName) {
    return 'Udostępniono osobę: $personName';
  }

  @override
  String get characters => 'Postacie';

  @override
  String get performancesAndProductions => 'Role i produkcje';

  @override
  String get website => 'Strona internetowa';

  @override
  String get voiceActor => 'Aktor głosowy';

  @override
  String get birthday => 'Urodziny';

  @override
  String get deathday => 'Data śmierci';

  @override
  String get yearsActive => 'Lata aktywności';

  @override
  String get hometown => 'Miejsce pochodzenia';

  @override
  String get occupations => 'Zawody';

  @override
  String get onMyList => 'Na mojej liście';

  @override
  String get anime => 'Anime';

  @override
  String get noProductionsForSelectedFilter =>
      'Brak produkcji dla wybranego filtra';

  @override
  String get noCharactersForSelectedFilter =>
      'Brak postaci dla wybranego filtra';

  @override
  String get openInBrowser => 'Otwórz w przeglądarce';

  @override
  String get allInOneUnifiedAnimeManga => 'Anime i manga w jednym miejscu';

  @override
  String get refreshLibrary => 'Odśwież bibliotekę';

  @override
  String get settingsAccounts => 'Ustawienia i konta';

  @override
  String get welcomeToMoeSync => 'Witamy w MoeSync';

  @override
  String
  get connectAtLeastOneServiceAccountMyanimelistAnilistKitsuShikimoriOrSimklToDisplayAndSynchronizeYourAnimeMangaLists =>
      'Połącz co najmniej jedno konto usługi (MyAnimeList, AniList, Kitsu, Shikimori lub Simkl), aby wyświetlać i synchronizować listy anime i mang.';

  @override
  String get configureAccounts => 'Skonfiguruj konta';

  @override
  String get continueWatching => 'Oglądaj dalej';

  @override
  String get continueReading => 'Czytaj dalej';

  @override
  String pendingUpdatesCount(Object count) {
    return 'Oczekujące aktualizacje: $count';
  }

  @override
  String get listsFullySynchronized => 'Listy są w pełni zsynchronizowane';

  @override
  String get connectYourListServicesInSettingsToStartSynchronizing =>
      'Połącz usługi list w Ustawieniach, aby rozpocząć synchronizację';

  @override
  String differencesDetectedAgainstPrimaryservice(Object primaryService) {
    return 'Wykryto różnice względem $primaryService';
  }

  @override
  String get allYourConnectedServicesAreUpToDate =>
      'Wszystkie połączone usługi są aktualne';

  @override
  String get reviewDiffs => 'Pokaż różnice';

  @override
  String get syncAll => 'Synchronizuj wszystko';

  @override
  String get scanLists => 'Skanuj listy';

  @override
  String get manage => 'Zarządzaj';

  @override
  String get connectedServices => 'Połączone usługi';

  @override
  String serviceConnected(Object serviceName) {
    return '\$$serviceName (połączono)';
  }

  @override
  String serviceNotConnected(Object serviceName) {
    return '\$$serviceName (nie połączono)';
  }

  @override
  String get viewAll => 'Wyświetl wszystkie';

  @override
  String get addToList => 'Dodaj do listy';

  @override
  String get notOnList => 'Nie ma na liście';

  @override
  String get episodes => 'Odcinki';

  @override
  String get chapters => 'Rozdziały';

  @override
  String get watchedEpisodes => 'Obejrzane odcinki';

  @override
  String get readChapters => 'Przeczytane rozdziały';

  @override
  String get scoreOutOfTen => 'Ocena (0–10)';

  @override
  String get saveAndSync => 'Zapisz i synchronizuj';

  @override
  String removedFromConnectedServices(Object title) {
    return '„$title” usunięto z połączonych serwisów';
  }

  @override
  String updatedOnConnectedServices(Object title) {
    return 'Zaktualizowano „$title” w połączonych serwisach';
  }

  @override
  String couldNotUpdateConnectedServices(Object error) {
    return 'Nie udało się zaktualizować połączonych serwisów: $error';
  }

  @override
  String failedToSearch(Object error) {
    return 'Nie udało się wyszukać: $error';
  }

  @override
  String get enterTitleExample => 'Wpisz tytuł (np. Frieren, Berserk)...';

  @override
  String get typeNameAndPressSearch => 'Wpisz nazwę i rozpocznij wyszukiwanie';

  @override
  String get ongoing => 'W trakcie';

  @override
  String addedToConnectedServices(Object title) {
    return 'Dodano „$title” do połączonych serwisów';
  }

  @override
  String couldNotAddToConnectedServices(Object error) {
    return 'Nie udało się dodać do połączonych serwisów: $error';
  }

  @override
  String get openBrowserManually =>
      'Nie udało się automatycznie otworzyć przeglądarki. Otwórz ręcznie podany adres URL.';

  @override
  String failedToInitiateAuthorization(Object error) {
    return 'Nie udało się rozpocząć autoryzacji: $error';
  }

  @override
  String get enterCodeOrUrl => 'Wpisz lub wklej kod albo adres URL';

  @override
  String get openLoginPageFirst => 'Najpierw otwórz stronę logowania';

  @override
  String get enterEmailUsernamePassword =>
      'Wpisz adres e-mail lub nazwę użytkownika oraz hasło';

  @override
  String get enterUsernamePassword => 'Wpisz nazwę użytkownika i hasło';

  @override
  String savedDeveloperCredentials(Object serviceName) {
    return 'Zapisano dane deweloperskie serwisu $serviceName';
  }

  @override
  String get tokenCannotBeEmpty => 'Token nie może być pusty';

  @override
  String successfullyConnectedToService(Object serviceName) {
    return 'Połączono z serwisem $serviceName!';
  }

  @override
  String successfullyConnectedToServiceAs(Object serviceName, Object username) {
    return 'Połączono z serwisem $serviceName jako $username!';
  }

  @override
  String connectService(Object serviceName) {
    return 'Połącz z serwisem $serviceName';
  }

  @override
  String connectionError(Object error) {
    return 'Błąd połączenia: $error';
  }

  @override
  String connectedAsUser(Object username) {
    return 'Połączono jako $username';
  }

  @override
  String get loginToSyncLists =>
      'Zaloguj się, aby synchronizować listy anime i mang';

  @override
  String get advancedConfigurationManualEntry =>
      'Zaawansowana konfiguracja i ręczne wprowadzanie';

  @override
  String get customClientIdOptional =>
      'Własny identyfikator klienta (opcjonalne nadpisanie)';

  @override
  String get configuredInEnvByDefault =>
      'Domyślnie skonfigurowano w pliku .env';

  @override
  String get customClientSecretOptional =>
      'Własny klucz klienta (opcjonalne nadpisanie)';

  @override
  String get saveCustomClientCredentials =>
      'Zapisz własny identyfikator i klucz klienta';

  @override
  String get accessToken => 'Token dostępu';

  @override
  String get pasteToken => 'Wklej token';

  @override
  String get usernameOptional => 'Nazwa użytkownika (opcjonalnie)';

  @override
  String get exampleUsername => 'np. nazwa użytkownika';

  @override
  String get saveManualToken => 'Zapisz token';

  @override
  String loggedOutFromService(Object serviceName) {
    return 'Wylogowano z serwisu $serviceName';
  }

  @override
  String logoutService(Object serviceName) {
    return 'Wyloguj z serwisu $serviceName';
  }

  @override
  String logoutFromServiceTooltip(Object serviceName) {
    return 'Wyloguj z serwisu $serviceName';
  }

  @override
  String logoutFromServiceQuestion(Object serviceName) {
    return 'Wylogować z serwisu $serviceName?';
  }

  @override
  String confirmDisconnectService(Object serviceName) {
    return 'Czy na pewno chcesz rozłączyć serwis $serviceName?';
  }

  @override
  String get notConnectedTapToConfigure =>
      'Nie połączono (dotknij, aby skonfigurować)';

  @override
  String get connectedWithToken => 'Połączono za pomocą tokenu';

  @override
  String reopenServiceInBrowser(Object serviceName) {
    return 'Otwórz ponownie $serviceName w przeglądarce';
  }

  @override
  String get openLoginPageInBrowser =>
      '1. Otwórz stronę logowania w przeglądarce';

  @override
  String get copiedAuthorizationLink =>
      'Skopiowano link autoryzacyjny do schowka!';

  @override
  String get copyAuthLink => 'Kopiuj link autoryzacyjny';

  @override
  String get howToConnect => 'Jak się połączyć:';

  @override
  String get clickToLoginOnShikimori =>
      'Kliknij powyżej, aby zalogować się do Shikimori.';

  @override
  String get allowOnAuthorizationPage =>
      'Kliknij „Zezwól” na stronie autoryzacji.';

  @override
  String get shikimoriDisplayCode =>
      'Shikimori wyświetli kod. Skopiuj go i wklej poniżej.';

  @override
  String get clickLoginApproveBrowser =>
      'Kliknij powyżej, aby zalogować się i zatwierdzić dostęp w przeglądarce.';

  @override
  String get redirectLocalhostExpected =>
      'Nastąpi przekierowanie na localhost (strona może wyświetlić „Nie można połączyć” — to oczekiwane).';

  @override
  String get copyEntireUrlOrCode =>
      'Skopiuj cały adres z paska przeglądarki (lub sam kod) i wklej go poniżej.';

  @override
  String get pasteAuthorizationCodeOrRedirectUrl =>
      '2. Wklej kod autoryzacyjny lub przekierowany adres URL:';

  @override
  String get exampleAuthorizationCode => 'np. 783ab29... lub kod';

  @override
  String get localhostCodeExample => 'http://localhost/?code=... lub sam kod';

  @override
  String get pasteFromClipboard => 'Wklej ze schowka';

  @override
  String get completeConnection => 'Zakończ łączenie';

  @override
  String get hikkaCompleteAuthorization =>
      'Po zatwierdzeniu skopiuj przekierowany adres URL lub identyfikator żądania i wklej go tutaj.';

  @override
  String get hikkaPasteRedirectUrl =>
      '2. Wklej przekierowany adres URL lub identyfikator żądania:';

  @override
  String get hikkaRedirectUrlHint => 'Przekierowany adres URL lub UUID żądania';

  @override
  String get hikkaMissingRequestReference =>
      'Nie znaleziono identyfikatora żądania. Wklej cały przekierowany adres Hikka lub jego UUID.';

  @override
  String get loginWithKitsuCredentials =>
      'Zaloguj się do Kitsu za pomocą adresu e-mail/nazwy użytkownika i hasła:';

  @override
  String get emailOrUsername => 'Adres e-mail lub nazwa użytkownika';

  @override
  String get password => 'Hasło';

  @override
  String get loginToKitsu => 'Zaloguj do Kitsu';

  @override
  String get loginWithMangaUpdatesCredentials =>
      'Zaloguj się do MangaUpdates za pomocą nazwy użytkownika i hasła:';

  @override
  String get username => 'Nazwa użytkownika';

  @override
  String get loginToMangaUpdates => 'Zaloguj do MangaUpdates';

  @override
  String get serviceLoadErrorsTitle => 'Błędy wczytywania serwisów';

  @override
  String get antiPhantomProtectionDescription =>
      'Ochrona przed pustymi listami jest aktywna: serwisy z błędami wyłączono z porównywania, aby nie nadpisały list pustymi danymi.';

  @override
  String get close => 'Zamknij';

  @override
  String get themeModeSystem => 'Systemowy';

  @override
  String get themeModeLight => 'Jasny';

  @override
  String get themeModeDark => 'Ciemny';

  @override
  String get displayStyle => 'Styl wyświetlania';

  @override
  String get setDisplayStyleForCollections =>
      'Ustaw styl wyświetlania kolekcji anime i mang';

  @override
  String get iconStyle => 'Ikona';

  @override
  String get monoIconStyle => 'Ikona monochromatyczna';

  @override
  String get livePreview => 'Podgląd na żywo:';

  @override
  String get setLayoutStyleForCollections =>
      'Ustaw układ kolekcji anime i mang';

  @override
  String get gridView => 'Siatka';

  @override
  String get listView => 'Lista';

  @override
  String get colorTheme => 'Motyw kolorystyczny';

  @override
  String get dynamicFromWallpaper => 'Dynamiczne z tapety';

  @override
  String get dynamicFromWallpaperMaterialYou =>
      'Dynamiczne z tapety (Material You)';

  @override
  String get material3Variant => 'Wariant Material 3';

  @override
  String get material3VariantDescription =>
      'Steruje algorytmem generowania tonu i kontrastu';

  @override
  String get variantTonalSpot => 'Tonal Spot';

  @override
  String get variantFidelity => 'Wierność';

  @override
  String get variantVibrant => 'Żywy';

  @override
  String get variantExpressive => 'Ekspresyjny';

  @override
  String get variantNeutral => 'Neutralny';

  @override
  String get variantMonochrome => 'Monochromatyczny';

  @override
  String get variantFruitSalad => 'Sałatka owocowa';

  @override
  String get variantRainbow => 'Tęcza';

  @override
  String get variantContent => 'Treść';

  @override
  String get colorPurpleM3 => 'Fioletowy (M3)';

  @override
  String get colorIndigo => 'Indygo';

  @override
  String get colorBlue => 'Niebieski';

  @override
  String get colorCyan => 'Cyjan';

  @override
  String get colorTeal => 'Morski';

  @override
  String get colorGreen => 'Zielony';

  @override
  String get colorLime => 'Limonkowy';

  @override
  String get colorAmber => 'Bursztynowy';

  @override
  String get colorOrange => 'Pomarańczowy';

  @override
  String get colorDeepOrange => 'Ciemnopomarańczowy';

  @override
  String get colorRed => 'Czerwony';

  @override
  String get colorPink => 'Różowy';

  @override
  String get colorSakuraRose => 'Róż sakury';

  @override
  String get colorDeepPurple => 'Ciemnofioletowy';

  @override
  String get colorBlueGrey => 'Niebieskoszary';

  @override
  String get colorBrown => 'Brązowy';

  @override
  String get searchSettingsPlaceholder => 'Szukaj w ustawieniach...';

  @override
  String serviceErrorMessage(Object error) {
    return 'Błąd: $error';
  }

  @override
  String get themeModeDescription => 'Jasny, ciemny lub systemowy';

  @override
  String get user => 'Użytkownik';

  @override
  String watchingProgressTotal(Object progress, Object total) {
    return 'Oglądam ($progress/$total)';
  }

  @override
  String watchingProgress(Object progress) {
    return 'Oglądam ($progress)';
  }

  @override
  String readingProgressTotal(Object progress, Object total) {
    return 'Czytam ($progress/$total)';
  }

  @override
  String readingProgress(Object progress) {
    return 'Czytam ($progress)';
  }

  @override
  String get edit => 'Edytuj';

  @override
  String mediaLinkShared(Object liveItemTitle) {
    return 'Udostępniono link do tytułu: $liveItemTitle';
  }

  @override
  String openOnSelectedservice(Object selectedService) {
    return 'Otwórz w usłudze $selectedService';
  }

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String failedToLoadDetailsFromService(Object selectedService) {
    return 'Nie udało się wczytać szczegółów z usługi $selectedService';
  }

  @override
  String dataChaptersChapters(Object count) {
    return '$count rozdz.';
  }

  @override
  String dataEpisodesEpisodes(Object count) {
    return '$count odc.';
  }

  @override
  String dataVolumesVolumes(Object count) {
    return '$count tomów';
  }

  @override
  String get inProgress => 'W trakcie';

  @override
  String get tv => 'TV';

  @override
  String get manga => 'Manga';

  @override
  String get serviceScores => 'Oceny z usług';

  @override
  String dataScoresServiceWithData(
    Object servicesWithData,
    Object supportedServices,
  ) {
    return '$servicesWithData z $supportedServices usług';
  }

  @override
  String get available => 'Dostępne';

  @override
  String get noData => 'Brak danych';

  @override
  String get descriptionSummary => 'Opis / streszczenie';

  @override
  String swipeHorizontallyDescriptionsCount(
    Object currentDescPage,
    Object totalDescriptions,
  ) {
    return 'Przesuń w bok ($currentDescPage/$totalDescriptions)';
  }

  @override
  String descriptionFromService(Object service) {
    return 'Opis z usługi $service';
  }

  @override
  String copyDescriptionFromService(Object service) {
    return 'Skopiuj opis z usługi $service';
  }

  @override
  String descriptionFromServiceCopiedToClipboard(Object service) {
    return 'Skopiowano opis z usługi $service do schowka';
  }

  @override
  String get swipeLeftRightToCompareDescriptions =>
      'Przesuń w lewo lub w prawo, aby porównać opisy';

  @override
  String get shrinkDescription => 'Zwiń opis';

  @override
  String get expandDescription => 'Rozwiń opis';

  @override
  String get stats => 'Statystyki';

  @override
  String get ranking => 'Ranking';

  @override
  String get popularity => 'Popularność';

  @override
  String get trending => 'Na topie';

  @override
  String get duration => 'Czas trwania';

  @override
  String get endDate => 'Data zakończenia';

  @override
  String get season => 'Sezon';

  @override
  String get broadcast => 'Emisja';

  @override
  String get source => 'Źródło';

  @override
  String get studios => 'Studia';

  @override
  String get synonyms => 'Synonimy';

  @override
  String get japanese => 'Japoński';

  @override
  String get roman => 'Zapis łaciński';

  @override
  String get english => 'Angielski';

  @override
  String get moreInformation => 'Więcej informacji';

  @override
  String get staff => 'Ekipa';

  @override
  String voiceActorsCName(Object name) {
    return 'Aktorzy głosowi ($name)';
  }

  @override
  String voiceActorsCharacterName(Object characterName) {
    return 'Aktorzy głosowi: $characterName';
  }

  @override
  String get noVoiceActorInformationAvailableForThisCharacter =>
      'Brak informacji o aktorach głosowych tej postaci';

  @override
  String get rankings => 'Rankingi';

  @override
  String get statusDistribution => 'Rozkład statusów';

  @override
  String get scoreDistribution => 'Rozkład ocen';

  @override
  String get planning => 'Planowane';

  @override
  String totalCount(Object count) {
    return 'Łącznie: $count';
  }

  @override
  String get openingThemes => 'Utwory otwierające';

  @override
  String get endingThemes => 'Utwory końcowe';

  @override
  String get inLibrary => 'W bibliotece';

  @override
  String get add => 'Dodaj';

  @override
  String get recommended => 'Polecane';

  @override
  String recommendationsCount(Object count) {
    return 'Polecenia ($count)';
  }

  @override
  String relatedCount(Object count) {
    return 'Powiązane ($count)';
  }

  @override
  String get appearance => 'Wygląd';

  @override
  String get themeMode => 'Tryb motywu';

  @override
  String get m3Variant => 'Wariant M3';

  @override
  String get displayBadges => 'Wyświetlanie i oznaczenia';

  @override
  String get animeDataSourcesSynchronization =>
      'Anime — źródła danych i synchronizacja';

  @override
  String get mangaDataSourcesSynchronization =>
      'Manga — źródła danych i synchronizacja';

  @override
  String get databaseIdMapping => 'Baza danych i mapowanie ID';

  @override
  String get animeApiDatabase => 'Wieloplatformowa baza danych AnimeApi';

  @override
  String get animeApiDatabaseNotDownloaded =>
      'Lokalna baza nie została jeszcze pobrana';

  @override
  String animeApiRecordCount(Object count) {
    return 'Dostępne rekordy anime: $count';
  }

  @override
  String animeApiBuiltAt(Object date) {
    return 'Baza źródłowa zbudowana: $date';
  }

  @override
  String animeApiDownloadedAt(Object date) {
    return 'Pobrano lokalnie: $date';
  }

  @override
  String get animeApiAutoRefreshDaily => 'Automatyczne odświeżanie codziennie';

  @override
  String get animeApiSource =>
      'Źródło: nattadasu/animeApi v3, w tym mapowania Fribb i Anime Offline Database';

  @override
  String get animeApiLicense => 'Licencje danych: ODbL 1.0 i DbCL 1.0';

  @override
  String get downloadingAnimeApiDatabase =>
      'Pobieranie bazy danych AnimeApi...';

  @override
  String get successfullyUpdatedMappingDatabase =>
      'Pomyślnie zaktualizowano bazę mapowań!';

  @override
  String get failedToDownloadMappingUsingLocalCache =>
      'Nie udało się pobrać bazy. Zachowano istniejącą lokalną kopię.';

  @override
  String get failedToDownloadMappingNoLocalDatabase =>
      'Nie udało się pobrać bazy i nie ma lokalnej kopii.';

  @override
  String get sourcesDatabase => 'Źródła i baza danych';

  @override
  String get updateMappingDatabase => 'Zaktualizuj bazę mapowań';

  @override
  String get cattleDatabase => 'Baza Cattle';

  @override
  String countCrossReferencedMangaTitlesCachedMalMangaupdatesAnilistKitsu(
    Object count,
  ) {
    return 'Zapisano w pamięci podręcznej $count powiązanych tytułów mang (MAL, MangaUpdates, AniList, Kitsu)';
  }

  @override
  String get animePreferences => 'Preferencje anime';

  @override
  String get mangaPreferences => 'Preferencje mangi';

  @override
  String get defaultSourceForInformationDescriptionAndSynchronization =>
      'Domyślne źródło informacji, opisów i synchronizacji';

  @override
  String get defaultInformationSource => 'Domyślne źródło informacji';

  @override
  String get usedAsTheFirstSourceWhenOpeningDetailsOf =>
      'Używane jako pierwsze źródło przy otwieraniu szczegółów';

  @override
  String get defaultDescriptionSource => 'Domyślne źródło opisów';

  @override
  String get selectTheServiceWhoseDescriptionShouldBeDisplayedFirst =>
      'Wybierz usługę, której opis ma być wyświetlany jako pierwszy';

  @override
  String get automaticSameAsInfoSource =>
      'Automatycznie (takie samo jak źródło informacji)';

  @override
  String get defaultSynchronizationSource => 'Domyślne źródło synchronizacji';

  @override
  String get defaultPrimaryServiceDuringSynchronizationOf =>
      'Domyślna usługa główna podczas synchronizacji';

  @override
  String get about => 'Informacje';

  @override
  String get aboutMoeSync => 'Informacje o MoeSync';

  @override
  String get accounts => 'Konta';

  @override
  String get serviceAccounts => 'Konta usług';

  @override
  String get logoutFromAllServices => 'Wylogować ze wszystkich usług?';

  @override
  String get areYouSureYouWantToDisconnectAllConnectedServiceAccounts =>
      'Czy na pewno chcesz rozłączyć wszystkie połączone konta usług?';

  @override
  String get cancel => 'Anuluj';

  @override
  String get logOut => 'Wyloguj';

  @override
  String get loggedOutOfAllServices => '✓ Wylogowano ze wszystkich usług';

  @override
  String logoutFromAllServicesCount(Object count) {
    return 'Wyloguj ze wszystkich usług (\$$count)';
  }

  @override
  String get tapToViewDetailsOrRetryOperations =>
      'Dotknij, aby zobaczyć szczegóły lub ponowić operacje';

  @override
  String get appearanceTrackingAccounts => 'Wygląd, śledzenie i konta';

  @override
  String get listSynchronization => 'Synchronizacja list';

  @override
  String get rescanDifferences => 'Ponownie wyszukaj różnice';

  @override
  String get primarySourceOfTruth => 'Główne źródło prawdy';

  @override
  String get searchPendingSyncTitles =>
      'Szukaj tytułów oczekujących na synchronizację...';

  @override
  String get filterByTargetService => 'Filtruj według usługi docelowej';

  @override
  String get allTargets => 'Wszystkie cele';

  @override
  String toAddCountActions(Object pendingActionsAddCount) {
    return 'Do dodania ($pendingActionsAddCount)';
  }

  @override
  String toUpdateCountActions(Object pendingActionsUpdateCount) {
    return 'Do aktualizacji ($pendingActionsUpdateCount)';
  }

  @override
  String filteredCountOfSyncPendingActions(
    Object countOfSync,
    Object syncPendingActions,
  ) {
    return '$countOfSync z $syncPendingActions';
  }

  @override
  String pendingActionsCount(Object count) {
    return 'Oczekujące działania: $count';
  }

  @override
  String get selectFiltered => 'Zaznacz przefiltrowane';

  @override
  String get selectAll => 'Zaznacz wszystko';

  @override
  String get none => 'Brak';

  @override
  String get analyzingDiffsAcrossYourServices =>
      'Analizowanie różnic między usługami...';

  @override
  String get connectAtLeast2Services => 'Połącz co najmniej 2 usługi';

  @override
  String
  get connectYourListAccountsInSettingsToStartSynchronizingAnimeAndManga =>
      'Połącz konta list w Ustawieniach, aby rozpocząć synchronizację anime i mangi.';

  @override
  String get connectAtLeastOneMoreServiceInSettingsToCompareAndSyncYourLists =>
      'Połącz co najmniej jeszcze jedną usługę w Ustawieniach, aby porównać i zsynchronizować listy.';

  @override
  String get goToSettings => 'Przejdź do Ustawień';

  @override
  String get everythingIsInSync => 'Wszystko jest zsynchronizowane!';

  @override
  String noDifferencesDetectedWithPrimaryservice(Object primaryService) {
    return 'Nie wykryto różnic względem $primaryService';
  }

  @override
  String get noActionsMatchActiveFilters =>
      'Żadne działania nie pasują do aktywnych filtrów';

  @override
  String get resetFilters => 'Wyczyść filtry';

  @override
  String applyingChangesSyncCountSyncTotalToSync(
    Object syncCount,
    Object syncTotalToSync,
  ) {
    return 'Wprowadzanie zmian... ($syncCount/$syncTotalToSync)';
  }

  @override
  String get syncingInProgress => 'Trwa synchronizacja...';

  @override
  String get scanningDifferences => 'Skanowanie różnic...';

  @override
  String applyChangesToTargetServices(Object selectedCount) {
    return 'Zastosuj zmiany w usługach docelowych ($selectedCount)';
  }

  @override
  String get update => 'Aktualizuj';

  @override
  String get episodesShort => 'Odc.';

  @override
  String get chaptersShort => 'Rozdz.';

  @override
  String get status => 'Status';

  @override
  String get differenceShort => 'Różn.';

  @override
  String get noMusicServicesFound => 'Nie znaleziono usług muzycznych';

  @override
  String get home => 'Główna';

  @override
  String get sync => 'Sync';

  @override
  String get more => 'Więcej';

  @override
  String get mediaMappings => 'Mapowanie mediów';

  @override
  String get mediaMappingsSubtitle =>
      'Łącz pasujące anime i mangi z różnych serwisów';

  @override
  String get suggestedMatches => 'Podobne tytuły';

  @override
  String get chooseManually => 'Wybierz ręcznie';

  @override
  String get savedMappings => 'Zmapowane media';

  @override
  String get searchMediaLibrary => 'Szukaj w bibliotece';

  @override
  String get noSuggestedMatches => 'Nie znaleziono propozycji mapowania.';

  @override
  String get selectTwoMediaToMap => 'Wybierz dwa wpisy, aby je połączyć.';

  @override
  String get mapSelectedMedia => 'Mapuj wybrane media';

  @override
  String get mappingSaved => 'Połączono wpisy mediów.';

  @override
  String get mappingRemoved => 'Usunięto mapowanie.';

  @override
  String get noMediaInLibrary => 'Nie znaleziono mediów w bibliotece.';

  @override
  String get noSavedMappings => 'Nie masz ręcznych mapowań.';

  @override
  String get removeMapping => 'Usuń mapowanie';

  @override
  String get possibleMatchHint =>
      'Pasujące tytuły to tylko propozycje — sprawdź je przed mapowaniem.';

  @override
  String get mappingRequiresDifferentServices =>
      'Mapowane wpisy muszą pochodzić z różnych serwisów.';

  @override
  String mappingMediaCount(int count) {
    return '$count wpisy';
  }

  @override
  String mappingSavedWithError(int savedCount, Object error) {
    return 'Zmapowano $savedCount propozycji, ale kolejne mapowanie się nie powiodło: $error';
  }

  @override
  String get settings => 'Ustawienia';

  @override
  String get searchSettings => 'Szukaj w ustawieniach';

  @override
  String get themeDisplayModeBadgeStyle =>
      'Motyw, tryb wyświetlania, styl oznaczeń';

  @override
  String get themeDisplayModeBadgeStyleLivePreview =>
      'Motyw, tryb wyświetlania, styl oznaczeń i podgląd na żywo';

  @override
  String get dataSourcesSync => 'Źródła danych i synchronizacja';

  @override
  String get defaultInformationDescriptionSyncSourceForAnimeManga =>
      'Domyślne źródło informacji, opisów i synchronizacji anime i mangi';

  @override
  String get trackingAccounts => 'Śledzenie i konta';

  @override
  String get myanimelistAnilistKitsuShikimoriSimkl =>
      'MyAnimeList, AniList, Kitsu, Shikimori, Simkl';

  @override
  String get dataAndStorage => 'Dane i pamięć';

  @override
  String get moesyncInfo => 'Informacje o MoeSync';

  @override
  String get layoutStyle => 'Układ';

  @override
  String get gridOrListViewForAnimeAndManga =>
      'Widok siatki lub listy dla anime i mangi';

  @override
  String get displayStyleBadges => 'Styl wyświetlania i oznaczenia';

  @override
  String get pillTextOrIconBadgesWithLivePreview =>
      'Oznaczenia w formie pigułek, tekstu lub ikon z podglądem na żywo';

  @override
  String get defaultInformationDescriptionAndSyncServices =>
      'Domyślne usługi informacji, opisów i synchronizacji';

  @override
  String get animeDataSourceDescription => 'Źródło danych i opisów anime';

  @override
  String get chooseDefaultInfoSynopsisAndSyncSourceForAnime =>
      'Wybierz domyślne źródło informacji, streszczeń i synchronizacji anime';

  @override
  String get mangaDataSourceDescription => 'Źródło danych i opisów mangi';

  @override
  String get chooseDefaultInfoSynopsisAndSyncSourceForManga =>
      'Wybierz domyślne źródło informacji, streszczeń i synchronizacji mangi';

  @override
  String get syncServicesAndAccountConnections =>
      'Usługi synchronizacji i połączone konta';

  @override
  String get connectAndManageMalCredentials =>
      'Połącz i zarządzaj danymi logowania MAL';

  @override
  String get connectAndManageAnilistToken =>
      'Połącz i zarządzaj tokenem AniList';

  @override
  String get connectAndManageKitsuCredentials =>
      'Połącz i zarządzaj danymi logowania Kitsu';

  @override
  String get connectAndManageShikimoriToken =>
      'Połącz i zarządzaj tokenem Shikimori';

  @override
  String get connectAndManageSimklOauth =>
      'Połącz i zarządzaj autoryzacją OAuth Simkl';

  @override
  String get crossPlatformAnimeAndMangaIdMapping =>
      'Międzyplatformowe mapowanie ID anime i mangi';

  @override
  String get aboutMoesync => 'Informacje o MoeSync';

  @override
  String get aboutMoesyncDescription =>
      'Twoje listy anime i mang w jednym miejscu.';

  @override
  String appVersionPlatform(Object platform, Object version) {
    return 'Wersja $version · $platform';
  }

  @override
  String appBuildNumber(Object buildNumber) {
    return 'Kompilacja $buildNumber';
  }

  @override
  String get appCreatedBy => 'Autor: THR3ATB3AR';

  @override
  String get versionUnavailable => 'Informacje o wersji są niedostępne';

  @override
  String get socialLinks => 'Media społecznościowe';

  @override
  String get github => 'GitHub';

  @override
  String get errorLogs => 'Dzienniki błędów';

  @override
  String get noServiceErrors => 'Brak bieżących błędów usług.';

  @override
  String get releaseNotesAndUpdates => 'Historia wydań i aktualizacje';

  @override
  String get updateCheckFrequency => 'Sprawdzanie aktualizacji';

  @override
  String get updateCheckManual => 'Ręcznie';

  @override
  String get updateCheckDaily => 'Raz dziennie';

  @override
  String get updateCheckOnAppOpen => 'Przy każdym otwarciu aplikacji';

  @override
  String get checkNightlyUpdates => 'Sprawdzaj też nightly';

  @override
  String get checkNightlyUpdatesDescription =>
      'Uwzględniaj eksperymentalne kompilacje nightly podczas sprawdzania aktualizacji';

  @override
  String get checkForUpdatesNow => 'Sprawdź teraz';

  @override
  String get latestVersion => 'Najnowsza wersja';

  @override
  String get currentVersion => 'Obecna wersja';

  @override
  String get updateAvailable => 'Dostępna jest aktualizacja';

  @override
  String get updateLater => 'Później';

  @override
  String get appIsUpToDate => 'Aplikacja jest aktualna';

  @override
  String get releaseChangelog => 'Co się zmieniło';

  @override
  String get noReleaseChangelog => 'Brak opisu zmian dla tego wydania.';

  @override
  String get releaseDownloads => 'Pobierz';

  @override
  String get noReleasesAvailable => 'Nie ma jeszcze dostępnych wydań.';

  @override
  String releaseLoadFailed(Object error) {
    return 'Nie udało się wczytać historii wydań: $error';
  }

  @override
  String get noDownloadForThisDevice =>
      'Brak pliku do pobrania dla tego urządzenia.';

  @override
  String get preRelease => 'Wersja testowa';

  @override
  String publishedOn(Object date) {
    return 'Opublikowano $date';
  }

  @override
  String get couldNotOpenLink => 'Nie można otworzyć tego odnośnika.';

  @override
  String couldNotOpenLinkWithError(Object error) {
    return 'Nie można otworzyć tego odnośnika: $error';
  }

  @override
  String get versionArchitectureLicenses => 'Wersja, architektura i licencje';

  @override
  String get openSourceLicenses => 'Licencje open source';

  @override
  String get moesyncGplLicense =>
      'Oryginalny kod MoeSync jest objęty licencją GNU GPL w wersji 3 lub nowszej.';

  @override
  String get noMatchingSettingsFound => 'Nie znaleziono pasujących ustawień';

  @override
  String get languageSettings => 'Język';

  @override
  String get languageSettingsDescription =>
      'Język aplikacji oraz tytułów anime i mang';

  @override
  String get appLanguage => 'Język aplikacji';

  @override
  String get appLanguageDescription =>
      'Wybierz język używany w całej aplikacji';

  @override
  String get titleLanguage => 'Język tytułów';

  @override
  String get titleLanguageDescription =>
      'Preferowany język tytułów anime i mang';

  @override
  String get useSystemLanguage => 'Domyślny język systemu';

  @override
  String get englishLanguage => 'Angielski';

  @override
  String get polishLanguage => 'Polski';

  @override
  String get spanishLanguage => 'Hiszpański';

  @override
  String get titleLanguageSource => 'Zgodnie z usługą';

  @override
  String get titleLanguageEnglish => 'Angielski';

  @override
  String get titleLanguageJapanese => 'Japoński';

  @override
  String get titleLanguageRomaji => 'Rōmaji';

  @override
  String get moesyncNewestReleasesAndMore =>
      'MoeSync, najnowsze wydania i nie tylko.';
}
