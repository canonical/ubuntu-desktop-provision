// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_bootstrap_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class UbuntuBootstrapLocalizationsSv extends UbuntuBootstrapLocalizations {
  UbuntuBootstrapLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appTitle => 'Installationsprogram för Ubuntu-skrivbordet';

  @override
  String windowTitle(String RELEASE) {
    return 'Installera $RELEASE';
  }

  @override
  String get autoinstallDirectTitle => 'Automatisk installation';

  @override
  String get autoinstallDirectHeader => 'Importera automatisk installationsfil';

  @override
  String get autoinstallDirectUrlLabel =>
      'Du kan ange webbadressen till en autoinstall-fil:';

  @override
  String get autoinstallDirectFileLabel => 'Eller välj en lokal fil:';

  @override
  String get autoinstallDirectFileButtonLabel => 'Välj fil...';

  @override
  String get autoinstallDirectFileClearButtonLabel => 'Töm fil';

  @override
  String get autoinstallDirectFilePickerTitle => 'Välj fil';

  @override
  String get autoinstallDirectFilePickerFilterLabel => 'YAML-filer';

  @override
  String get autoinstallDirectImportButtonLabel => 'Importera';

  @override
  String get autoinstallDirectErrorNetworkTitle =>
      'Autoinstall-filen kan inte nås';

  @override
  String get autoinstallDirectErrorNetworkBody =>
      'Kontrollera att webbadressen är korrekt, testa din internetanslutning eller försök senare.';

  @override
  String get autoinstallDirectErrorInvalidUrlTitle => 'Ogiltig webbadress';

  @override
  String get autoinstallDirectErrorInvalidUrlBody =>
      'Kontrollera att webbadressen är korrekt eller välj en lokal fil.';

  @override
  String get autoinstallDirectErrorInvalidContentTitle =>
      'Ogiltig autoinstall-fil';

  @override
  String get autoinstallDirectErrorInvalidContentBody =>
      'Kontrollera filen eller ange en annan.';

  @override
  String get autoinstallDirectErrorFileSystemTitle =>
      'Autoinstall-filen är inte läsbar';

  @override
  String get autoinstallDirectErrorFileSystemBody =>
      'Kontrollera dina behörigheter eller ange en annan fil.';

  @override
  String get autoinstallDirectErrorUnkownTitle => 'Okänt fel';

  @override
  String get autoinstallTitle => 'Installationstyp';

  @override
  String autoinstallHeader(String DISTRO) {
    return 'Hur vill du installera $DISTRO?';
  }

  @override
  String get autoinstallInstructions =>
      'Ange webbadressen till autoinstall.yaml eller en lokal filsökväg:';

  @override
  String get autoinstallInteractiveOption => 'Interaktiv installation';

  @override
  String get autoinstallInteractiveDescription =>
      'För användare som vill bli guidade steg för steg genom installationen.';

  @override
  String get autoinstallDirectOption =>
      'Automatiserad installation med en autoinstall-fil';

  @override
  String get autoinstallDirectDescription =>
      'För avancerade användare med en autoinstall.yaml för enhetliga och upprepningsbara systemkonfigurationer.';

  @override
  String get autoinstallLandscapeOption => 'Automatiserad med Landscape';

  @override
  String get autoinstallLandscapeDescription =>
      'För användare i organisationer som tillhandahåller en autoinstall-fil via Landscape.';

  @override
  String get autoinstallErrorMessage =>
      'Ett kommando i autoinstall-filen kunde inte köras under installationen.';

  @override
  String get autoinstallGenericErrorMessage =>
      'Installationen kan inte fortsätta med den angivna autoinstall-filen.';

  @override
  String get autoinstallValidationErrorMessage =>
      'Det finns ett problem med den angivna autoinstall-filen.';

  @override
  String get autoinstallCloudInitSchemaValidationErrorMessage =>
      'Det finns ett problem med cloud-init-användardatan i autoinstall-filen.';

  @override
  String get autoinstallErrorInstructions =>
      'Du måste starta om installationen. Kontrollera autoinstall-filen, välj en annan installationstyp eller kontakta IT-supporten.';

  @override
  String get changeButtonText => 'Ändra';

  @override
  String get quitButtonText => 'Avbryt installation';

  @override
  String loadingPageTitle(String DISTRO) {
    return 'Välkommen till $DISTRO';
  }

  @override
  String loadingHeader(String DISTRO) {
    return 'Förbereder $DISTRO…';
  }

  @override
  String get warningLabel => 'Varning:';

  @override
  String tryOrInstallTitle(String DISTRO) {
    return 'Testa eller installera $DISTRO';
  }

  @override
  String tryOrInstallHeader(String DISTRO) {
    return 'Vad vill du göra med $DISTRO?';
  }

  @override
  String get tryOrInstallRepairOption => 'Reparera installation';

  @override
  String get tryOrInstallRepairDescription =>
      'En reparation installerar om all installerad programvara utan att påverka dokument eller inställningar.';

  @override
  String tryOption(String RELEASE) {
    return 'Testa $RELEASE';
  }

  @override
  String tryDescription(String RELEASE) {
    return 'Du kan testa $RELEASE utan att göra några ändringar på datorn.';
  }

  @override
  String installOption(String RELEASE) {
    return 'Installera $RELEASE';
  }

  @override
  String installDescription(String RELEASE) {
    return 'Installera $RELEASE bredvid (eller i stället för) ditt nuvarande operativsystem. Det bör inte ta särskilt lång tid.';
  }

  @override
  String tryOrInstallReleaseNotesLabel(String url) {
    return 'Du kanske vill läsa <a href=\"$url\">versionsinformationen</a>.';
  }

  @override
  String get rstTitle => 'RST upptäcktes';

  @override
  String get rstHeader =>
      'Du måste inaktivera RST för att fortsätta installationen';

  @override
  String get rstDisable =>
      'Din dator använder Intel RST (Rapid Storage Technology). Du kan inaktivera RST antingen i:';

  @override
  String get rstDisableWindows =>
      'Windows om du har en dubbelstartskonfiguration med Windows';

  @override
  String get rstDisableBios => 'BIOS-inställningarna';

  @override
  String rstInstructions(String url) {
    return 'För instruktioner, skanna QR-koden på en annan enhet eller besök: <a href=\"https://$url\">$url</a>';
  }

  @override
  String get configureSecureBootTitle => 'Konfigurera Secure Boot';

  @override
  String get configureSecureBootDescription =>
      'Du har valt att installera drivrutinsprogramvara från tredje part. Det kräver att Secure Boot stängs av.\nFör att göra det måste du välja en säkerhetsnyckel nu och ange den när systemet startas om.';

  @override
  String get configureSecureBootOption => 'Konfigurera Secure Boot';

  @override
  String get chooseSecurityKey => 'Välj en säkerhetsnyckel';

  @override
  String get confirmSecurityKey => 'Bekräfta säkerhetsnyckeln';

  @override
  String get dontInstallDriverSoftwareNow =>
      'Installera inte drivrutinsprogramvara för tillfället';

  @override
  String get dontInstallDriverSoftwareNowDescription =>
      'Du kan installera det senare från Programvara och uppdateringar.';

  @override
  String get configureSecureBootSecurityKeyRequired => 'Säkerhetsnyckel krävs';

  @override
  String get secureBootSecurityKeysDontMatch =>
      'Säkerhetsnycklarna matchar inte';

  @override
  String get showSecurityKey => 'Visa';

  @override
  String get hideSecurityKey => 'Dölj';

  @override
  String get updatesOtherSoftwarePageTitle => 'Program';

  @override
  String get updatesOtherSoftwarePageDescription =>
      'Vilka program vill du installera från början?';

  @override
  String get codecsAndDriversPageTitle => 'Optimera din dator';

  @override
  String get codecsAndDriversPageDescription =>
      'Installera rekommenderad proprietär programvara?';

  @override
  String codecsAndDriversPageBody(String DISTRO) {
    return '$DISTRO levereras som standard utan proprietär programvara. Att installera ytterligare programvara kan förbättra din dators prestanda.';
  }

  @override
  String get codecsAndDriversNvidiaNote => 'NVIDIA-grafikkort har upptäckts';

  @override
  String get codecsAndDriversNvidiaBody =>
      'För bästa prestanda för NVIDIA-grafikkort rekommenderas starkt att du installerar ytterligare drivrutiner.';

  @override
  String get fullInstallationTitle => 'Utökat urval';

  @override
  String get fullInstallationSubtitle =>
      'Ett urval av kontorsverktyg, verktygsprogram och webbläsare som fungerar utan internetanslutning.';

  @override
  String get minimalInstallationTitle => 'Standardurval';

  @override
  String get minimalInstallationSubtitle =>
      'Endast det nödvändigaste: webbläsare och grundläggande verktyg.';

  @override
  String get otherOptions => 'Andra alternativ';

  @override
  String get installThirdPartyTitle =>
      'Installera tredjepartsprogramvara för grafik och Wi-Fi-maskinvara samt ytterligare medieformat';

  @override
  String get installThirdPartySubtitle =>
      'Denna programvara är föremål för licensvillkor som ingår i dess dokumentation. Vissa är proprietära.';

  @override
  String get installDriversTitle =>
      'Installera tredjepartsprogramvara för grafik och Wi-Fi-maskinvara';

  @override
  String get installDriversSubtitle =>
      'Inklusive, men inte begränsat till, NVIDIA-drivrutiner och liknande';

  @override
  String get installCodecsTitle =>
      'Hämta och installera stöd för ytterligare medieformat';

  @override
  String get installCodecsSubtitle =>
      'Inklusive, men inte begränsat till, MP3, MP4, MOV och liknande';

  @override
  String get batteryWarning => 'Datorn är inte ansluten till en strömkälla.';

  @override
  String get offlineWarning => 'Du är för närvarande frånkopplad';

  @override
  String get choosePassphraseHeader => 'Skapa en lösenfras';

  @override
  String get choosePassphraseBody =>
      'Du måste ange din lösenfras varje gång du startar datorn. Denna lösenfras skiljer sig från ditt användarlösenord.';

  @override
  String get choosePassphraseInfoHeader => 'Se till att spara lösenfrasen';

  @override
  String get choosePassphraseInfoBody =>
      'Om du förlorar den förlorar du all data.';

  @override
  String get chooseOptionalPassphraseInfoHeader =>
      'Förvara din lösenfras och återställningsnyckel på ett säkert ställe';

  @override
  String get chooseOptionalPassphraseInfoBody =>
      'Om du tappar bort din lösenfras kommer du att förlora all din data. Lösenfrasen ersätter inte återställningsnyckeln eller ditt användarlösenord.';

  @override
  String get passphrasePageTitle => 'Kryptering';

  @override
  String get passphrasePageHeaderPassphrase =>
      'Ställ in en krypteringslösenfras';

  @override
  String get passphrasePageHeaderPin => 'Ställ in en krypterings-PIN';

  @override
  String get passphrasePageBodyPassphrase =>
      'Du måste ange lösenfrasen varje gång du startar datorn. Denna lösenfras skiljer sig från ditt användarlösenord. Du kan ändra den senare i Säkerhetscenter.';

  @override
  String get passphrasePageBodyPin =>
      'Du måste ange PIN-koden varje gång du startar datorn. Denna PIN-kod skiljer sig från ditt användarlösenord. Du kan ändra den senare i Säkerhetscenter.';

  @override
  String get passphrasePageChoosePassphraseHint => 'Lösenfras';

  @override
  String get passphrasePageConfirmPassphraseHint => 'Bekräfta lösenfras';

  @override
  String get passphrasePageRequiredPassphrase => 'En lösenfras krävs';

  @override
  String get passphrasePageMismatchPassphrase => 'Lösenfraserna matchar inte';

  @override
  String get passphrasePageChoosePinHint => 'PIN-kod';

  @override
  String get passphrasePageConfirmPinHint => 'Bekräfta PIN-kod';

  @override
  String get passphrasePageRequiredPin => 'En PIN-kod krävs';

  @override
  String get passphrasePageMismatchPin => 'PIN-koderna matchar inte';

  @override
  String get passphraseTypePassphraseTileTitle => 'Kräv lösenfras vid uppstart';

  @override
  String get passphraseTypePassphraseTileSubTitle =>
      'Mest säker. Du måste ange en längre lösenfras varje gång du startar datorn.';

  @override
  String get passphraseTypePinTileTitle => 'Kräv PIN-kod vid uppstart';

  @override
  String get passphraseTypePinTileSubTitle =>
      'Mer säker. Du måste ange en numerisk PIN-kod varje gång du startar datorn.';

  @override
  String get passphraseTypeNoneTileTitle => 'Lås upp disken automatiskt';

  @override
  String get passphraseTypePageHeader => 'Ytterligare säkerhet';

  @override
  String get passphraseTypePageBody =>
      'Som standard låses disken upp automatiskt vid uppstart. Du kan också välja ytterligare skydd för dina data.';

  @override
  String get passphraseTypePageBodyAuthRequired =>
      'Hårdvarubaserad kryptering kräver ytterligare säkerhet i den här datorn.';

  @override
  String get passphrasePagePassphraseEntropyBelowMin =>
      'Svag lösenfras, gör den längre eller mer komplex';

  @override
  String get passphrasePagePassphraseEntropyBelowOptimal =>
      'Godtagbar lösenfras. Gör den längre eller mer komplex för bättre säkerhet';

  @override
  String get passphrasePagePassphraseEntropyOptimal => 'Stark lösenfras';

  @override
  String get passphrasePagePinEntropyBelowMin =>
      'Svag PIN-kod, gör den längre eller mindre förutsägbar';

  @override
  String get passphrasePagePinEntropyBelowOptimal =>
      'Godtagbar PIN-kod. Gör den längre eller mindre förutsägbar för bättre säkerhet';

  @override
  String get passphrasePagePinEntropyOptimal =>
      'PIN-koden är tillräckligt lång';

  @override
  String get installationTypeTitle => 'Diskkonfiguration';

  @override
  String installationTypeHeader(String DISTRO) {
    return 'Hur vill du installera $DISTRO?';
  }

  @override
  String installationTypeOSDetected(String os) {
    return 'Datorn har för närvarande $os installerat. Vad vill du göra?';
  }

  @override
  String installationTypeDualOSDetected(String os1, String os2) {
    return 'Datorn har för närvarande $os1 och $os2 installerade. Vad vill du göra?';
  }

  @override
  String get installationTypeMultiOSDetected =>
      'Datorn har för närvarande flera operativsystem installerade. Vad vill du göra?';

  @override
  String get installationTypeNoOSDetected =>
      'Datorn har för närvarande inga identifierade operativsystem. Vad vill du göra?';

  @override
  String installationTypeErase(String DISTRO) {
    return 'Radera disken och installera $DISTRO';
  }

  @override
  String get installationTypeEraseInfo =>
      'All data och partitioner på disken kommer att raderas, inklusive operativsystem.';

  @override
  String get installationTypeAdvancedLabel => 'Avancerade alternativ';

  @override
  String get installationTypeAdvancedTitle => 'Kryptering och filsystem';

  @override
  String get installationTypeExperimental => 'Experimentell';

  @override
  String get installationTypeNone => 'Ingen kryptering';

  @override
  String get installationTypeNoneInfo => 'Standardfilsystem utan kryptering.';

  @override
  String get installationTypeNoneSelected => 'Inget valt';

  @override
  String get installationTypeLVM => 'Använd LVM utan kryptering';

  @override
  String get installationTypeLVMSelected => 'LVM valt';

  @override
  String get installationTypeLVMEncryption => 'Kryptera med en lösenfras';

  @override
  String installationTypeLVMEncryptionInfoResolute(String advancedHint) {
    return 'Du måste ange en lösenfras varje gång du startar datorn. $advancedHint';
  }

  @override
  String get installationTypeLVMEncryptionInfo2 =>
      'Detta använder LVM med LUKS-kryptering.';

  @override
  String get installationTypeLVMEncryptionSelected => 'LVM och kryptering valt';

  @override
  String get installationTypeEncryptInfo =>
      'Du väljer en säkerhetsnyckel i nästa steg.';

  @override
  String get installationTypeZFS => 'Använd ZFS utan kryptering';

  @override
  String get installationTypeZFSEncryption => 'Kryptera ZFS med en lösenfras';

  @override
  String get installationTypeZFSEncryptionInfo =>
      'Inbyggd ZFS-kryptering. Du måste ange en lösenfras varje gång du startar datorn.';

  @override
  String get installationTypeZFSSelected => 'ZFS valt';

  @override
  String get installationTypeZFSEncryptionSelected => 'ZFS och kryptering valt';

  @override
  String get installationTypeTPM => 'Använd hårdvarustödd kryptering';

  @override
  String get installationTypeTPMInfoResolute =>
      'Disken kommer att låsas upp automatiskt under uppstart.';

  @override
  String get installationTypeTPMInfoUnavailable =>
      'Ej tillgänglig på den här datorn.';

  @override
  String get installationTypeTPMSelected => 'TPM valt';

  @override
  String installationTypeReinstall(String os) {
    return 'Radera $os och installera om';
  }

  @override
  String installationTypeReinstallWarning(String color, String os) {
    return '<font color=\"$color\">Varning:</font> Detta raderar alla dina program, dokument, foton, musik och andra filer i $os.';
  }

  @override
  String installationTypeAlongside(String product, String os) {
    return 'Installera $product vid sidan av $os';
  }

  @override
  String installationTypeAlongsideDual(String product, String os1, String os2) {
    return 'Installera $product vid sidan av $os1 och $os2';
  }

  @override
  String installationTypeAlongsideMulti(String product) {
    return 'Installera $product vid sidan av befintliga operativsystem';
  }

  @override
  String installationTypeAlongsideUnknown(String product) {
    return 'Installera $product vid sidan av andra partitioner';
  }

  @override
  String installationTypeAlongsideInfo(String product) {
    return 'Välj en partition att ändra storlek på och skapa utrymme för $product. Du kan välja ditt operativsystem under uppstart.';
  }

  @override
  String installationTypeEraseAndInstall(String os, String product) {
    return 'Radera $os och installera $product';
  }

  @override
  String installationTypeEraseAndInstallInfo(String os) {
    return 'Alla filer och data från din befintliga $os-installation kommer att raderas permanent.';
  }

  @override
  String get installationTypeManual => 'Manuell installation';

  @override
  String installationTypeManualInfo(String DISTRO) {
    return 'För avancerade användare som söker anpassade diskkonfigurationer.';
  }

  @override
  String selectGuidedStoragePageTitle(String DISTRO) {
    return 'Radera disken och installera $DISTRO';
  }

  @override
  String get selectGuidedStorageInfo =>
      'Börja från början på den valda disken.';

  @override
  String get selectGuidedStorageDriveDropdownLabel => 'Välj disk:';

  @override
  String get selectGuidedStoragePartitionDropdownLabel => 'Välj partition:';

  @override
  String get selectGuidedStorageInfoLabel => 'Hela disken kommer att användas:';

  @override
  String get selectGuidedStorageInstallNow => 'Installera nu';

  @override
  String guidedStoragePageHeader(String DISTRO) {
    return 'Välj var du vill installera $DISTRO';
  }

  @override
  String get installAlongsideSpaceDivider =>
      'Tilldela diskutrymme genom att dra i listen nedan:';

  @override
  String installAlongsideHiddenPartitions(int num, String url) {
    return '$num mindre partitioner är dolda. Använd det <a href=\"$url\">avancerade partitioneringsverktyget</a> för mer kontroll';
  }

  @override
  String get installAlongsideResizePartition => 'Ändra storlek på partition';

  @override
  String get installAlongsideAllocateSpace => 'Tilldela utrymme';

  @override
  String get installAlongsideFiles => 'Filer';

  @override
  String get installAlongsidePartition => 'Partition:';

  @override
  String get installAlongsideSize => 'Storlek:';

  @override
  String get installAlongsideAvailable => 'Tillgängligt:';

  @override
  String get allocateDiskSpace => 'Manuell partitionering';

  @override
  String get allocateDiskSpaceInvalidMountPointSlash =>
      'Monteringspunkter måste börja med \"/\"';

  @override
  String get allocateDiskSpaceInvalidMountPointSpace =>
      'Monteringspunkter får inte innehålla mellanslag';

  @override
  String allocateDiskSpaceInvalidMountPointFormat(
      String mountpoint, String format) {
    return '$format är inte ett filsystem som stöds för $mountpoint';
  }

  @override
  String get allocateDiskSpaceBootMustBeExt4 =>
      '/boot måste monteras på en ext4-partition';

  @override
  String get allocateDiskSpaceBootMustBeExt4Info =>
      'Använd en ext4-partition för / eller skapa en separat ext4-partition för /boot';

  @override
  String get diskHeadersDevice => 'Enhet';

  @override
  String get diskHeadersType => 'Typ';

  @override
  String get diskHeadersMountPoint => 'Monteringspunkt';

  @override
  String get diskHeadersSize => 'Storlek';

  @override
  String get diskHeadersUsed => 'Använt';

  @override
  String get diskHeadersSystem => 'System';

  @override
  String get diskHeadersFormat => 'Formatera';

  @override
  String get freeDiskSpace => 'Ledigt utrymme';

  @override
  String get newPartitionTable => 'Ny partitionstabell';

  @override
  String get newPartitionTableConfirmationTitle => 'Ny tom partition';

  @override
  String get newPartitionTableConfirmationMessage =>
      'Om du skapar en ny partitionstabell på en hel enhet tas alla befintliga partitioner bort. Åtgärden kan ångras vid behov.';

  @override
  String get tooManyPrimaryPartitions => 'För många primära partitioner';

  @override
  String get partitionLimitReached => 'Gränsen uppnådd';

  @override
  String get bootLoaderDevice => 'Enhet för installation av starthanteraren';

  @override
  String get partitionCreateTitle => 'Skapa partition';

  @override
  String get partitionEditTitle => 'Redigera partition';

  @override
  String get partitionSizeLabel => 'Storlek:';

  @override
  String get partitionTypeLabel => 'Typ för nya partitionen:';

  @override
  String get partitionTypePrimary => 'Primär';

  @override
  String get partitionTypeLogical => 'Logisk';

  @override
  String get partitionLocationLabel => 'Plats för nya partitionen:';

  @override
  String get partitionLocationBeginning => 'Början av detta utrymme';

  @override
  String get partitionLocationEnd => 'Slutet av detta utrymme';

  @override
  String get partitionFormatLabel => 'Används som:';

  @override
  String get partitionFormatNone => 'Lämna oformaterad';

  @override
  String partitionFormatKeep(String format) {
    return 'Lämna formaterat som $format';
  }

  @override
  String get partitionErase => 'Formatera partitionen';

  @override
  String get partitionMountPointLabel => 'Monteringspunkt:';

  @override
  String get confirmPageTitle => 'Redo att installera';

  @override
  String get confirmHeader => 'Granska dina val';

  @override
  String get confirmDiskEncryptionLVM => 'LUKS (LVM)';

  @override
  String get confirmDiskEncryptionZFS => 'LUKS (ZFS)';

  @override
  String get confirmDiskEncryptionTPM => 'TPM';

  @override
  String get confirmDiskEncryptionNone => 'Ingen';

  @override
  String get confirmDevicesTitle => 'Enheter';

  @override
  String get confirmEntryApplications => 'Program';

  @override
  String get confirmEntryDiskSetup => 'Installationstyp';

  @override
  String get confirmEntryDiskEncryption => 'Diskkryptering';

  @override
  String get confirmEntryInstallationDisk => 'Installationsdisk';

  @override
  String get confirmEntryProprietarySoftware => 'Proprietär programvara';

  @override
  String get confirmSectionGeneralTitle => 'Allmänt';

  @override
  String get confirmSectionSecurityAndMoreTitle => 'Säkerhet & mer';

  @override
  String get confirmPartitionsTitle => 'Partitioner';

  @override
  String get confirmPartitionTables =>
      'Partitionstabellerna för följande enheter är ändrade:';

  @override
  String confirmPartitionTable(String serial, String path) {
    return '$serial ($path)';
  }

  @override
  String get confirmProprietarySoftwareCodecs => 'Kodekar';

  @override
  String get confirmProprietarySoftwareCodecsDrivers => 'Kodekar & drivrutiner';

  @override
  String get confirmProprietarySoftwareDrivers => 'Drivrutiner';

  @override
  String get confirmInstallButton => 'Installera';

  @override
  String get confirmTableErased => 'Raderad';

  @override
  String get confirmTableUnchanged => 'Oförändrad';

  @override
  String confirmTableResized(String oldsize, String newsize) {
    return 'Storleken ändrades från $oldsize till $newsize';
  }

  @override
  String confirmTableCreatedFormattedMounted(String format, String mountpoint) {
    return 'Skapad och formaterad som $format; används för $mountpoint';
  }

  @override
  String confirmTableFormattedMounted(String format, String mountpoint) {
    return 'Formaterad som $format; används för $mountpoint';
  }

  @override
  String confirmTableMounted(String mountpoint) {
    return 'Används för $mountpoint';
  }

  @override
  String confirmTableFormatted(String format) {
    return 'Formaterad som $format';
  }

  @override
  String get installationCompleteTitle => 'Installationen är klar';

  @override
  String readyToUse(String system) {
    return '$system är installerat och redo att användas';
  }

  @override
  String rebootToConfigure(String system) {
    return '**$system** har kopierats till disken';
  }

  @override
  String restartInto(String system) {
    return 'Starta om till $system';
  }

  @override
  String get restartWarningBody =>
      'Starta om för att slutföra installationen eller fortsätt att testa.\nEventuella ändringar du gör kommer inte att sparas.';

  @override
  String get rebootToConfigureWarning =>
      'Du måste starta om datorn för att fortsätta installationsprocessen.';

  @override
  String get shutdown => 'Stäng av';

  @override
  String get restartNow => 'Starta om nu';

  @override
  String get continueTesting => 'Fortsätt att testa';

  @override
  String get bitlockerInfoTitle => 'BitLocker upptäckt';

  @override
  String get bitlockerInfoDescription =>
      'En eller flera partitioner är krypterade med BitLocker.';

  @override
  String get bitlockerInfoDisable =>
      'För att installera vid sidan av Windows måste du inaktivera BitLocker i Windows.';

  @override
  String get bitlockerInfoRecovery =>
      'Windows kan begära återställningsnycklar vid uppstart efter installationen.';

  @override
  String bitlockerInfoInstructions(String url) {
    return 'För instruktioner, besök vår <a href=\"$url\">BitLocker-guide</a>.';
  }

  @override
  String get bitlockerWarningTitle =>
      'Du kan förlora all din data utan BitLocker-återställningsnycklar';

  @override
  String get restartComputer => 'Starta om datorn';

  @override
  String get restartComputerTitle => 'Starta om datorn?';

  @override
  String get restartInstaller => 'Starta om installationsprogram';

  @override
  String get restartIntoWindows => 'Starta om till Windows';

  @override
  String get restartIntoWindowsTitle => 'Starta om till Windows?';

  @override
  String restartIntoWindowsDescription(String DISTRO) {
    return 'Är du säker på att du vill starta om din dator? Du kommer att behöva starta om $DISTRO-installationen senare för att slutföra installationen av $DISTRO.';
  }

  @override
  String installationSlidesTitle(String RELEASE) {
    return 'Välkommen till $RELEASE';
  }

  @override
  String get installationSlidesAvailable => 'Tillgängligt:';

  @override
  String get installationSlidesIncluded => 'Inkluderat:';

  @override
  String get installationSlidesWelcomeTitle =>
      'Snabb, gratis och full av nya funktioner';

  @override
  String installationSlidesWelcomeHeader(String DISTRO) {
    return 'Den senaste versionen av $DISTRO gör datoranvändning enklare än någonsin.';
  }

  @override
  String installationSlidesWelcomeBody(String RELEASE) {
    return 'Oavsett om du utvecklar program, skapar innehåll, spelar eller administrerar system får du nya verktyg som förbättrar produktiviteten och upplevelsen i $RELEASE.';
  }

  @override
  String get installationSlidesSoftwareTitle => 'Alla program du behöver';

  @override
  String installationSlidesSoftwareBody(String DISTRO) {
    return 'Installera, hantera och uppdatera alla program i Ubuntu Software, inklusive tusentals program från både Snap Store och $DISTRO-arkivet.';
  }

  @override
  String get installationSlidesDevelopmentTitle =>
      'Utveckla med det bästa av öppen källkod';

  @override
  String installationSlidesDevelopmentBody(String DISTRO, Object OS) {
    return '$DISTRO är en idealisk arbetsstation för app- och webbutveckling, datavetenskap, AI/ML, DevOps och administration. Varje $DISTRO-utgåva innehåller de senaste verktygskedjorna och har stöd för alla större IDE:er.';
  }

  @override
  String get installationSlidesCreativityTitle => 'Förbättra din kreativitet';

  @override
  String installationSlidesCreativityBody(String DISTRO) {
    return 'Om du arbetar med animation, design, video eller spelutveckling är det enkelt att använda dina arbetsflöden i $DISTRO, med stöd för programvara med öppen källkod och branschstandarder.';
  }

  @override
  String get installationSlidesGamingTitle => 'Perfekt för spel';

  @override
  String installationSlidesGamingBody(String DISTRO) {
    return '$DISTRO har stöd för de senaste NVIDIA- och Mesa-drivrutinerna för att förbättra prestanda och kompatibilitet. Tusentals Windows-spel fungerar bra att spela på $DISTRO via program som Steam utan ytterligare konfiguration.';
  }

  @override
  String get installationSlidesSecurityTitle => 'Privat och säker';

  @override
  String installationSlidesSecurityBody(String DISTRO) {
    return '$DISTRO tillhandahåller verktygen du behöver för att skydda integriteten och säkerheten på nätet. Med inbyggd brandvägg, VPN-stöd och många integritetsinriktade program har du full kontroll över dina data.';
  }

  @override
  String installationSlidesSecurityLts(String DISTRO) {
    return 'Alla LTS-utgåvor av $DISTRO innehåller fem års säkerhetsuppdateringar, vilket kan utökas till tio år med en Ubuntu Pro-prenumeration.';
  }

  @override
  String get installationSlidesProductivityTitle => 'Öka din produktivitet';

  @override
  String installationSlidesProductivityBody(String DISTRO) {
    return '$DISTRO-skrivbordet innehåller LibreOffice, en samling program med öppen källkod för dokument, kalkylblad och presentationer som är kompatibla med Microsoft Office. Det finns också populära samarbetsverktyg.';
  }

  @override
  String get installationSlidesAccessibilityTitle => 'Åtkomst för alla';

  @override
  String installationSlidesAccessibilityBody(String DISTRO) {
    return 'Kärnan i ${DISTRO}s filosofi är övertygelsen att datorer är till för alla. Med avancerade hjälpmedel och alternativ för att ändra språk, färger och textstorlek gör $DISTRO det enkelt att använda datorer – oavsett vem du är och var du befinner dig.';
  }

  @override
  String get installationSlidesAccessibilityOrca => 'Skärmläsaren Orca';

  @override
  String get installationSlidesAccessibilityLanguages => 'Språkstöd';

  @override
  String get installationSlidesSupportTitle => 'Hjälp och support';

  @override
  String installationSlidesSupportHeader(String DISTRO) {
    return 'Den officiella dokumentationen för $DISTRO finns både på nätet och via ikonen Hjälp i dockan.';
  }

  @override
  String get installationSlidesSupportCommunity =>
      'Ask Ubuntu innehåller många frågor och svar och Ubuntu Discourse erbjuder guider och diskussioner för både nya och erfarna användare.';

  @override
  String get installationSlidesSupportEnterprise =>
      'För företagsanvändare tillhandahåller Canonical kommersiell support för att göra det enkelt att installera och hantera Ubuntu säkert på arbetsplatsen.';

  @override
  String get installationSlidesSupportResources => 'Användbara resurser:';

  @override
  String get installationSlidesSupportDocumentation =>
      'Officiell dokumentation';

  @override
  String get installationSlidesSupportUbuntuPro =>
      'Support i företagsklass 24/7 med Ubuntu Pro';

  @override
  String get nextSlideSemanticLabel => 'Nästa bild';

  @override
  String get previousSlideSemanticLabel => 'Föregående bild';

  @override
  String get playSlideshowSemanticLabel => 'Visa bildspel';

  @override
  String get pauseSlideshowSemanticLabel => 'Pausa bildspel';

  @override
  String get toggleLogsSemanticLabel => 'Växla installationsloggar';

  @override
  String get copyingFiles => 'Kopierar filer…';

  @override
  String get installingSystem => 'Installerar systemet…';

  @override
  String get configuringSystem => 'Ställer in systemet…';

  @override
  String get installationFailed => 'Installationen misslyckades';

  @override
  String get notEnoughDiskSpaceTitle => 'Inte tillräckligt med diskutrymme';

  @override
  String notEnoughDiskSpaceUbuntu(String DISTRO) {
    return 'Inte tillräckligt med diskutrymme för att installera $DISTRO';
  }

  @override
  String notEnoughDiskSpaceBody(String DISTRO) {
    return 'Den valda disken har inte tillräckligt med diskutrymme för att installera $DISTRO. Avsluta installationsprogrammet för att frigöra utrymme eller välj en annan disk.';
  }

  @override
  String get notEnoughDiskSpaceAvailable => 'Tillgängligt:';

  @override
  String get notEnoughDiskSpaceRequired => 'Krävs:';

  @override
  String get refreshPageTitle => 'Uppdatering tillgänglig';

  @override
  String get refreshHeader =>
      'En uppdatering är tillgänglig för installationsprogrammet';

  @override
  String get refreshUpdateNow => 'Uppdatera nu';

  @override
  String get refreshInfo =>
      'Uppdatera till den senaste versionen för förbättrad tillförlitlighet och fler funktioner.';

  @override
  String get refreshReady => 'Uppdateringen är klar';

  @override
  String refreshCurrent(String snap, String version) {
    return 'Din nuvarande $snap-version är $version.';
  }

  @override
  String refreshInstall(String version) {
    return 'Uppdatera till version $version';
  }

  @override
  String refreshUpToDate(String version) {
    return 'Den aktuella versionen $version är aktuell.';
  }

  @override
  String refreshUpdating(String snap) {
    return 'Uppdaterar $snap...';
  }

  @override
  String get refreshRestart =>
      'Stäng installationsprogrammet och starta det igen för att fortsätta';

  @override
  String get refreshCloseLabel => 'Stäng installationsprogrammet';

  @override
  String refreshSnapPrerequisites(String snap) {
    return 'Säkerställer förutsättningar för $snap...';
  }

  @override
  String refreshSnapRefresh(String snap) {
    return 'Uppdaterar $snap...';
  }

  @override
  String refreshSnapCheckRerefresh(String snap) {
    return 'Kontrollerar $snap efter uppdateringen...';
  }

  @override
  String refreshSnapPrepare(String snap) {
    return 'Förbereder $snap...';
  }

  @override
  String refreshSnapDownload(String snap) {
    return 'Hämtar $snap...';
  }

  @override
  String refreshSnapValidate(String snap) {
    return 'Validerar $snap...';
  }

  @override
  String refreshSnapMount(String snap) {
    return 'Monterar $snap...';
  }

  @override
  String refreshSnapStopServices(String snap) {
    return 'Stoppar $snap-tjänster...';
  }

  @override
  String refreshSnapRemoveAliases(String snap) {
    return 'Tar bort $snap-alias...';
  }

  @override
  String refreshSnapUnlink(String snap) {
    return 'Avlänkar $snap...';
  }

  @override
  String refreshSnapUpdateAssets(String snap) {
    return 'Uppdaterar $snap-tillgångar...';
  }

  @override
  String refreshSnapUpdateKernelCommandLine(String snap) {
    return 'Uppdaterar $snap-kärnans kommandorad...';
  }

  @override
  String refreshSnapCopyData(String snap) {
    return 'Kopierar $snap-data...';
  }

  @override
  String refreshSnapSetupProfiles(String snap) {
    return 'Ställer in $snap-säkerhetsprofiler...';
  }

  @override
  String refreshSnapLink(String snap) {
    return 'Länkar $snap...';
  }

  @override
  String refreshSnapAutoConnect(String snap) {
    return 'Ansluter $snap-pluggar och -platser...';
  }

  @override
  String refreshSnapSetAutoAliases(String snap) {
    return 'Ställer in automatiska $snap-alias...';
  }

  @override
  String refreshSnapSetupAliases(String snap) {
    return 'Ställer in $snap-alias...';
  }

  @override
  String refreshSnapStartServices(String snap) {
    return 'Startar $snap-tjänster...';
  }

  @override
  String refreshSnapCleanup(String snap) {
    return 'Städar upp $snap...';
  }

  @override
  String get recoveryKeyTitle => 'Återställningsnyckel';

  @override
  String get recoveryKeyTitleBadgeLabel => 'Viktigt';

  @override
  String get recoveryKeyHeader => 'Spara din återställningsnyckel';

  @override
  String get recoveryKeyInfoHeader =>
      'Du kan förlora all din data utan en återställningsnyckel';

  @override
  String get recoveryKeyTextFieldLabel => 'Återställningsnyckel';

  @override
  String get recoveryKeyStorageAdvice =>
      'Du måste ange denna återställningsnyckel om avkrypteringen misslyckas under uppstarten. Utan nyckeln förlorar du åtkomst till all din data. Spara den någonstans säkert, till exempel i en lösenordshanterare.';

  @override
  String get recoveryKeyConfirmation =>
      'Jag har sparat min återställningsnyckel någonstans säkert';

  @override
  String get recoveryKeyLinkLabel => 'Läs mer';

  @override
  String get recoveryKeySaveToFileLabel => 'Spara till fil';

  @override
  String get recoveryKeyShowQrCodeLabel => 'Visa QR-kod';

  @override
  String recoveryKeyQrDialogTitle(String DISTRO) {
    return '$DISTRO-skrivbordet – återställningsnyckel';
  }

  @override
  String get recoveryKeyQrDialogBody =>
      'Skanna QR-koden för att kopiera återställningsnyckeln och spara den på ett säkert ställe, till exempel i en lösenordshanterare. Du kan också ta ett foto för senare användning.';

  @override
  String get recoveryKeyClipboardNotifiaction => 'Kopierad till urklipp';

  @override
  String get recoveryKeyExceptionFileSystemTitle =>
      'Återställningsnyckelfilen sparades inte';

  @override
  String get recoveryKeyExceptionDisallowedPathTitle =>
      'Återställningsnyckelfilen kan inte sparas på en temporär plats';

  @override
  String get recoveryKeyExceptionUnknownTitle => 'Okänt fel';

  @override
  String get recoveryKeyExceptionFileSystemBody =>
      'Du har inte behörighet att skriva till den mappen. Försök med en annan plats eller använd en annan metod.';

  @override
  String get recoveryKeyExceptionDisallowedPathBody =>
      'Försök med en annan plats, till exempel en flyttbar enhet, eller använd en annan metod.';

  @override
  String get recoveryKeyFilePickerTitle => 'Spara återställningsnyckelfil';

  @override
  String get recoveryKeyFilePickerFilter => 'Textfiler';

  @override
  String landscapeMagicAttachInstructions(String url) {
    return 'Skanna QR-koden eller ange koden nedan på <a href=\"https://$url\">$url</a>';
  }

  @override
  String get landscapePageTitle => 'Automatisk installation';

  @override
  String get landscapeHeader => 'Logga in på Landscape';

  @override
  String get landscapeDomainHeader => 'Ange Landscape-domän (FQDN)';

  @override
  String get landscapeDomainHintText => 'Landscape-domän (FQDN)';

  @override
  String get landscapeDomainInstructions =>
      'Ange din organisations Landscape-domän för att logga in och hämta en autoinstallationsfil. Du kan få FQDN från din IT-support.';

  @override
  String get landscapeDomainTextField => 'Landscape-domän (FQDN)';

  @override
  String get next => 'Nästa';

  @override
  String get landscapeDomainInvalidDomainWarning =>
      'Ogiltig domän. Kontrollera den eller kontakta IT-supporten';

  @override
  String get landscapeDomainNoInternetTitleWarning =>
      'Anslut till internet för att fortsätta';

  @override
  String get landscapeDomainNoInternetDescriptionWarning =>
      'Internet behövs för att hämta autoinstallationsfilen från Landscape';

  @override
  String get landscapeCodeExpiredWarning => 'Koden har löpt ut. Försök igen';

  @override
  String get landscapeLoginFailedWarning =>
      'Inloggningen misslyckades. Försök igen';

  @override
  String get landscapeErrorPageTitle =>
      'Automatisk installation är inte tillgänglig för ditt konto';

  @override
  String get landscapeErrorPageBody =>
      'Kontakta din IT-support eller prova ett annat installationsalternativ.';

  @override
  String landscapeErrorPageCode(String code) {
    return 'Felkod: $code';
  }

  @override
  String get landscapeConfirmPageSuccessInfoTitle =>
      'Ubuntu kommer att installeras med den konfiguration som tillhandahålls av din organisation';

  @override
  String get landscapeConfirmPageSuccessInfoContent =>
      'Du kan granska autoinstall-filen som har importerats från Landscape nedan.';

  @override
  String get successIconSemanticLabel => 'Lyckades';

  @override
  String get errorIconSemanticLabel => 'Fel';

  @override
  String get closeIconSemanticLabel => 'Stäng';

  @override
  String get maximizeIconSemanticLabel => 'Maximera';

  @override
  String get minimizeIconSemanticLabel => 'Minimera';

  @override
  String get tpmActionPageTitle =>
      'Hårdvarubaserad kryptering kunde inte aktiveras';

  @override
  String get tpmActionPageTitleActionable =>
      'Det finns ett problem med hårdvarubaserad kryptering';

  @override
  String get tpmActionBadgeLabel => 'Åtgärd krävs';

  @override
  String get tpmActionDetailsLabel => 'Tekniska detaljer';

  @override
  String get tpmActionConfirmLabel => 'Bekräfta';

  @override
  String tpmActionSolutionLabel(int n, String text) {
    return 'Lösning $n: $text';
  }

  @override
  String tpmActionSingleSolutionLabel(String text) {
    return 'Lösning: $text';
  }

  @override
  String get tpmActionDocumentationLinkLabel =>
      'Läs mer om hårdvarustödd kryptering';

  @override
  String get tpmActionErrorSupportLabel =>
      'Prova lösningarna nedan, kontakta IT-supporten eller välj en annan krypteringsmetod.';

  @override
  String get tpmActionErrorSupportSingleLabel =>
      'Prova lösningen nedan, kontakta IT-supporten eller välj en annan krypteringsmetod.';

  @override
  String get tpmActionErrorSupportNoActionLabel =>
      'Kontakta IT-supporten eller välj en annan krypteringsmetod.';

  @override
  String get tpmActionErrorKindInternal => 'Internt fel.';

  @override
  String get tpmActionErrorKindShutdownRequired => 'Avstängning krävs.';

  @override
  String get tpmActionErrorKindRebootRequired => 'Omstart krävs.';

  @override
  String get tpmActionErrorKindUnexpectedAction => 'Oväntad åtgärd.';

  @override
  String get tpmActionErrorKindMissingArgument => 'Saknar argument.';

  @override
  String get tpmActionErrorKindInvalidArgument => 'Ogiltigt argument.';

  @override
  String get tpmActionErrorKindActionFailed => 'Åtgärd misslyckades.';

  @override
  String get tpmActionErrorKindRunningInVm =>
      'Den aktuella miljön är en virtuell maskin.';

  @override
  String get tpmActionErrorKindSystemNotEfi =>
      'Den här datorn använder äldre fast programvara (gammalt BIOS) som inte är kompatibel med den här krypteringsmetoden.';

  @override
  String get tpmActionErrorKindEfiVariableAccess =>
      'Det finns ett problem med den här datorns fasta programvara.';

  @override
  String get tpmActionErrorKindNoSuitableTpm2Device =>
      'Den här datorn har inte den nödvändiga säkerhetshårdvaran (TPM 2.0) som behövs för den här krypteringsmetoden.';

  @override
  String get tpmActionErrorKindTpmDeviceDisabled =>
      'Den här datorns TPM är avaktiverad.';

  @override
  String get tpmActionErrorKindTpmHierarchiesOwned =>
      'Den här datorns TPM används redan av ett annat system eller program.';

  @override
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut =>
      'Den här datorns TPM är låst just nu.';

  @override
  String get tpmActionErrorKindInsufficientTpmStorage =>
      'Den här datorns TPM har inte tillräckligt mycket ledigt lagringsutrymme.';

  @override
  String get tpmActionErrorKindUnsupportedPlatform =>
      'Den här datorn är inte kompatibel med hårdvarubaserad kryptering.';

  @override
  String get tpmActionErrorKindUefiDebuggingEnabled =>
      'UEFI-felsökning är aktiverad.';

  @override
  String get tpmActionErrorKindInsufficientDmaProtection =>
      'Den här datorn saknar en nödvändig säkerhetsfunktion (DMA-skydd).';

  @override
  String get tpmActionErrorKindNoKernelIommu =>
      'Den här datorn saknar en nödvändig säkerhetsfunktion (IOMMU).';

  @override
  String get tpmActionErrorKindHostSecurity =>
      'Det finns ett problem med den här datorns säkerhetskonfiguration.';

  @override
  String get tpmActionErrorKindSysPrepApplicationsPresent =>
      'Det finns programvara som körs vid uppstart som kan blockera en säker anslutning till datorns TPM.';

  @override
  String get tpmActionErrorKindAbsolutePresent =>
      'Absolute Persistence Module är aktiverad i den här datorn.';

  @override
  String get tpmActionErrorKindInvalidSecureBootMode =>
      'Secure boot är avaktiverad i den här datorn, eller är inte satt till deployed mode.';

  @override
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected =>
      'Vissa av certifikaten för att verifiera programvara i den här datorn har löpt ut eller använder svagt skydd.';

  @override
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests =>
      'Den här datorn använder en manuell vitlista för att verifiera programvara vid uppstart.';

  @override
  String get tpmActionErrorKindAddonDriversPresent =>
      'Tilläggsdrivrutiner finns.';

  @override
  String get tpmActionErrorKindNoHardwareRootOfTrust =>
      'Den här datorn saknar en nödvändig säklerhetsfunktion (root of trust i hårdvara).';

  @override
  String get tpmActionErrorKindGenericTpm =>
      'Det finns ett problem med den här datorns TPM.';

  @override
  String get tpmActionErrorKindGenericFirmware =>
      'Det finns ett problem med den här datorns fasta programvara.';

  @override
  String get tpmActionFixActionReboot => 'Starta om';

  @override
  String get tpmActionFixActionShutdown => 'Stäng av';

  @override
  String get tpmActionFixActionRebootToFwSettings =>
      'Starta om till inställningar för fast programvara';

  @override
  String get tpmActionFixActionRebootToFwSettingsInstructions =>
      'Om inställningarna för fast programvara inte öppnas automatiskt startar du om och trycker upprepade gånger på inställningstangenten under uppstarten (vanligen F2, F10 eller Delete).';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection =>
      'Aktivera DMA-skydd manuellt';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage =>
      'Rensa TPM manuellt';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode =>
      'Aktivera secure boot manuellt';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu =>
      'Aktivera IOMMU manuellt';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank =>
      'Aktivera PCR-bankar manuellt';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled =>
      'Aktivera TPM manuellt';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut =>
      'Rensa TPM manuellt';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned =>
      'Rensa TPM manuellt';

  @override
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent =>
      'Avaktivera Absolute Persistence Module manuellt';

  @override
  String get tpmActionFixActionContactOem => 'Kontakta OEM';

  @override
  String get tpmActionFixActionContactOsVendor => 'Kontakta OS-leverantören';

  @override
  String get tpmActionFixActionEnableTpmViaFirmware =>
      'Aktivera TPM vid omstart';

  @override
  String get tpmActionFixActionEnableAndClearTpmViaFirmware =>
      'Aktivera och rensa TPM vid omstart';

  @override
  String get tpmActionFixActionClearTpmViaFirmware => 'Rensa TPM vid omstart';

  @override
  String get tpmActionFixActionClearTpm => 'Rensa TPM';

  @override
  String get tpmActionFixActionProceed => 'Ignorera';

  @override
  String get tpmActionFixActionRebootDescription =>
      'Starta om datorn för att slutföra föregående åtgärder.';

  @override
  String get tpmActionFixActionRebootTpmDeviceFailureDescription =>
      'Att starta om datorn kan lösa problemet.';

  @override
  String get tpmActionFixActionShutdownDescription =>
      'Stäng av datorn för att slutföra föregående åtgärder.';

  @override
  String get tpmActionFixActionRebootToFwSettingsDescription =>
      'Du kan göra det här i din dators inställningar för fast programvara.';

  @override
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription =>
      'Du kanske kan göra det här i din dators inställningar för fast programvara. Kontrollera dokumentationen från processorleverantören för vägledning.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint =>
      'Kontrollera att secure boot-läge är satt till ”deployed”.';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint =>
      'Den här funktionen kan kallas ”Virtualization Technology”, ”VT-d” eller ”AMD-Vi”.';

  @override
  String get tpmActionFixActionProceedDescription =>
      'Att ignorera detta problem kan leda till en mindre säker installation.';

  @override
  String get tpmActionRestartLabel => 'Starta om';

  @override
  String get tpmActionRestartAndEnableTpmLabel => 'Starta om och aktivera TPM';

  @override
  String get tpmActionRestartAndClearTpmLabel => 'Starta om och rensa TPM';

  @override
  String get tpmActionIgnoreAndContinueLabel => 'Ignorera och fortsätt';

  @override
  String get tpmActionFixActionClearTpmWarningTitle =>
      'Att rensa TPM:en kommer att radera alla krypteringsnycklar';

  @override
  String get tpmActionFixActionClearTpmWarningBody =>
      'Du kommer att förlora åtkomst till all data på krypterade enheter om du saknar återställningsnycklar. Det kommer också att störa andra funktioner som beror på TPM:en, som autentisering och certifikat.';

  @override
  String get tpmActionFixActionClearTpmConfirmationLabel =>
      'Jag förstår konsekvenserna av att rensa TPM';

  @override
  String get tpmActionFixActionCaveatConfirm =>
      'Du kan bli ombedd att bekräfta åtgärden vid omstart.';

  @override
  String get tpmActionFixActionCaveatRetry =>
      'Du måste då starta installationen på nytt.';

  @override
  String get tpmActionErrorTitle => 'Lösningen misslyckades';

  @override
  String get tpmActionErrorDescription =>
      'Testa en annan lösning eller kontakta IT-support.';

  @override
  String get installationLogSemanticLabel => 'Installationslogg';

  @override
  String get manualPartitioningWarningBody =>
      'Prova något annat. Du kan också <a href=\"\">skicka en felrapport</a>.';

  @override
  String get manualPartitioningBootMustBeExt4WarningTitle =>
      '/boot måste monteras på en ext4-partition';

  @override
  String get manualPartitioningBootMustBeExt4WarningBody =>
      'Använd en ext4-partition för / eller skapa en separat ext4-partition för /boot';

  @override
  String stepIndicatorLabel(int CURRENT_STEP, int TOTAL_STEPS) {
    return 'Steg $CURRENT_STEP av $TOTAL_STEPS';
  }
}
