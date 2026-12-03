// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_bootstrap_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Macedonian (`mk`).
class UbuntuBootstrapLocalizationsMk extends UbuntuBootstrapLocalizations {
  UbuntuBootstrapLocalizationsMk([String locale = 'mk']) : super(locale);

  @override
  String get appTitle => 'Инсталер на Ubuntu Desktop';

  @override
  String windowTitle(String RELEASE) {
    return 'Инсталирај $RELEASE';
  }

  @override
  String get autoinstallDirectTitle => 'Автоматска инсталација';

  @override
  String get autoinstallDirectHeader => 'Увези датотека autoinstall';

  @override
  String get autoinstallDirectUrlLabel =>
      'Можете да внесете URL на датотека autoinstall:';

  @override
  String get autoinstallDirectFileLabel => 'Или изберете локална датотека:';

  @override
  String get autoinstallDirectFileButtonLabel => 'Избери датотека...';

  @override
  String get autoinstallDirectFileClearButtonLabel => 'Исчисти датотека';

  @override
  String get autoinstallDirectFilePickerTitle => 'Изберете датотека';

  @override
  String get autoinstallDirectFilePickerFilterLabel => 'YAML датотеки';

  @override
  String get autoinstallDirectImportButtonLabel => 'Увези';

  @override
  String get autoinstallDirectErrorNetworkTitle =>
      'Датотеката autoinstall не е достапна';

  @override
  String get autoinstallDirectErrorNetworkBody =>
      'Проверете дали URL-то е точно, проверете ја интернет врската или обидете се подоцна.';

  @override
  String get autoinstallDirectErrorInvalidUrlTitle => 'Неважечко URL';

  @override
  String get autoinstallDirectErrorInvalidUrlBody =>
      'Проверете дали URL-то е точно или изберете локална датотека.';

  @override
  String get autoinstallDirectErrorInvalidContentTitle =>
      'Неважечка датотека autoinstall';

  @override
  String get autoinstallDirectErrorInvalidContentBody =>
      'Проверете ја датотеката или дајте друга.';

  @override
  String get autoinstallDirectErrorFileSystemTitle =>
      'Датотеката autoinstall не може да се прочита';

  @override
  String get autoinstallDirectErrorFileSystemBody =>
      'Проверете ги дозволите или дајте друга датотека.';

  @override
  String get autoinstallDirectErrorUnkownTitle => 'Непозната грешка';

  @override
  String get autoinstallTitle => 'Тип на инсталација';

  @override
  String autoinstallHeader(String DISTRO) {
    return 'Како сакате да го инсталирате $DISTRO?';
  }

  @override
  String get autoinstallInstructions =>
      'Внесете URL или локална патека до autoinstall.yaml:';

  @override
  String get autoinstallInteractiveOption => 'Интерактивна инсталација';

  @override
  String get autoinstallInteractiveDescription =>
      'За корисници што сакаат да бидат водени чекор по чекор низ инсталацијата.';

  @override
  String get autoinstallDirectOption => 'Автоматски со датотека autoinstall';

  @override
  String get autoinstallDirectDescription =>
      'За напредни корисници што имаат autoinstall.yaml за доследно и повторливо поставување на системот.';

  @override
  String get autoinstallLandscapeOption => 'Автоматски со Landscape';

  @override
  String get autoinstallLandscapeDescription =>
      'За корисници во организации што даваат датотека autoinstall преку Landscape.';

  @override
  String get autoinstallErrorMessage =>
      'Една команда во датотеката autoinstall не успеа да се изврши за време на инсталацијата.';

  @override
  String get autoinstallGenericErrorMessage =>
      'Инсталацијата не може да продолжи со дадената датотека autoinstall.';

  @override
  String get autoinstallValidationErrorMessage =>
      'Има проблем со дадената датотека autoinstall.';

  @override
  String get autoinstallCloudInitSchemaValidationErrorMessage =>
      'Има проблем со корисничките податоци за cloud-init дадени во датотеката autoinstall.';

  @override
  String get autoinstallErrorInstructions =>
      'Ќе треба повторно да ја стартувате инсталацијата. Проверете ја датотеката autoinstall, изберете друг тип на инсталација или контактирајте со ИТ-поддршката.';

  @override
  String get changeButtonText => 'Промени';

  @override
  String get quitButtonText => 'Напушти ја инсталацијата';

  @override
  String loadingPageTitle(String DISTRO) {
    return 'Добредојдовте во $DISTRO';
  }

  @override
  String loadingHeader(String DISTRO) {
    return 'Се подготвува $DISTRO…';
  }

  @override
  String get warningLabel => 'Предупредување:';

  @override
  String tryOrInstallTitle(String DISTRO) {
    return 'Испробај или инсталирај го $DISTRO';
  }

  @override
  String tryOrInstallHeader(String DISTRO) {
    return 'Што сакате да направите со $DISTRO?';
  }

  @override
  String get tryOrInstallRepairOption => 'Поправи ја инсталацијата';

  @override
  String get tryOrInstallRepairDescription =>
      'Поправката повторно ќе го инсталира целиот инсталиран софтвер без да ги допира документите или поставките.';

  @override
  String tryOption(String RELEASE) {
    return 'Испробај $RELEASE';
  }

  @override
  String tryDescription(String RELEASE) {
    return 'Можете да го испробате $RELEASE без никакви промени на компјутерот.';
  }

  @override
  String installOption(String RELEASE) {
    return 'Инсталирај $RELEASE';
  }

  @override
  String installDescription(String RELEASE) {
    return 'Инсталирајте го $RELEASE покрај (или наместо) тековниот оперативен систем. Ова не би требало да трае долго.';
  }

  @override
  String tryOrInstallReleaseNotesLabel(String url) {
    return 'Можеби ќе сакате да ги прочитате <a href=\"$url\">белешките за изданието</a>.';
  }

  @override
  String get rstTitle => 'Откриен е RST';

  @override
  String get rstHeader =>
      'Мора да го оневозможите RST за да продолжи инсталацијата';

  @override
  String get rstDisable =>
      'Вашиот компјутер користи Intel RST (Rapid Storage Technology). RST можете да го оневозможите во:';

  @override
  String get rstDisableWindows =>
      'Windows, ако користите двојно подигнување со Windows';

  @override
  String get rstDisableBios => 'Поставките на BIOS';

  @override
  String rstInstructions(String url) {
    return 'За упатства, скенирајте го QR-кодот со друг уред или посетете: <a href=\"https://$url\">$url</a>';
  }

  @override
  String get configureSecureBootTitle => 'Конфигурирај Secure Boot';

  @override
  String get configureSecureBootDescription =>
      'Избравте да инсталирате драјвери од трети страни. За тоа треба да се исклучи Secure Boot.\nЗа таа цел, сега треба да изберете безбедносен клуч и да го внесете кога системот ќе се рестартира.';

  @override
  String get configureSecureBootOption => 'Конфигурирај Secure Boot';

  @override
  String get chooseSecurityKey => 'Изберете безбедносен клуч';

  @override
  String get confirmSecurityKey => 'Потврдете го безбедносниот клуч';

  @override
  String get dontInstallDriverSoftwareNow =>
      'Не го инсталирај софтверот за драјвери засега';

  @override
  String get dontInstallDriverSoftwareNowDescription =>
      'Можете да го инсталирате подоцна од Software & Updates.';

  @override
  String get configureSecureBootSecurityKeyRequired =>
      'Безбедносниот клуч е задолжителен';

  @override
  String get secureBootSecurityKeysDontMatch =>
      'Безбедносните клучеви не се совпаѓаат';

  @override
  String get showSecurityKey => 'Прикажи';

  @override
  String get hideSecurityKey => 'Скриј';

  @override
  String get updatesOtherSoftwarePageTitle => 'Апликации';

  @override
  String get updatesOtherSoftwarePageDescription =>
      'Со кои апликации сакате да започнете?';

  @override
  String get codecsAndDriversPageTitle => 'Оптимизирајте го компјутерот';

  @override
  String get codecsAndDriversPageDescription =>
      'Да се инсталира препорачаниот сопственички софтвер?';

  @override
  String codecsAndDriversPageBody(String DISTRO) {
    return '$DISTRO стандардно не доаѓа со сопственички софтвер. Инсталирањето дополнителен софтвер може да ги подобри перформансите на компјутерот.';
  }

  @override
  String get codecsAndDriversNvidiaNote =>
      'Откриена е графичка картичка NVIDIA';

  @override
  String get codecsAndDriversNvidiaBody =>
      'За најдобри перформанси на графичките картички NVIDIA, силно се препорачува да инсталирате дополнителни драјвери.';

  @override
  String get fullInstallationTitle => 'Проширен избор';

  @override
  String get fullInstallationSubtitle =>
      'Избор на канцелариски алатки, помошни програми и веб-прелистувач што работи и без интернет.';

  @override
  String get minimalInstallationTitle => 'Стандарден избор';

  @override
  String get minimalInstallationSubtitle =>
      'Само основното, веб-прелистувач и основни алатки.';

  @override
  String get otherOptions => 'Други опции';

  @override
  String get installThirdPartyTitle =>
      'Инсталирај софтвер од трети страни за графички и Wi-Fi хардвер, како и дополнителни медиумски формати';

  @override
  String get installThirdPartySubtitle =>
      'За овој софтвер важат условите на лиценцата приложени со неговата документација. Дел од него е сопственички.';

  @override
  String get installDriversTitle =>
      'Инсталирај софтвер од трети страни за графички и Wi-Fi хардвер';

  @override
  String get installDriversSubtitle =>
      'Меѓу другото, драјвери за NVIDIA и слично';

  @override
  String get installCodecsTitle =>
      'Преземи и инсталирај поддршка за дополнителни медиумски формати';

  @override
  String get installCodecsSubtitle => 'Меѓу другото, MP3, MP4, MOV и слично';

  @override
  String get batteryWarning => 'Компјутерот не е приклучен на струја.';

  @override
  String get offlineWarning => 'Моментално сте без интернет';

  @override
  String get choosePassphraseHeader => 'Создајте тајна фраза';

  @override
  String get choosePassphraseBody =>
      'Тајната фраза ќе треба да ја внесувате секогаш кога ќе го вклучите компјутерот. Таа е различна од лозинката на вашиот корисник.';

  @override
  String get choosePassphraseInfoHeader =>
      'Задолжително зачувајте ја тајната фраза';

  @override
  String get choosePassphraseInfoBody =>
      'Ако ја изгубите, ќе ги изгубите сите податоци.';

  @override
  String get chooseOptionalPassphraseInfoHeader =>
      'Чувајте ги тајната фраза и клучот за обновување на безбедно место';

  @override
  String get chooseOptionalPassphraseInfoBody =>
      'Ако ја изгубите тајната фраза, ќе ги изгубите сите податоци. Тајната фраза не ги заменува клучот за обновување ниту лозинката на вашиот корисник.';

  @override
  String get passphrasePageTitle => 'Шифрирање';

  @override
  String get passphrasePageHeaderPassphrase =>
      'Поставете тајна фраза за шифрирање';

  @override
  String get passphrasePageHeaderPin => 'Поставете PIN за шифрирање';

  @override
  String get passphrasePageBodyPassphrase =>
      'Тајната фраза ќе треба да ја внесувате секогаш кога ќе го стартувате компјутерот. Таа е различна од лозинката на вашиот корисник. Можете да ја промените подоцна во Центарот за безбедност.';

  @override
  String get passphrasePageBodyPin =>
      'PIN-от ќе треба да го внесувате секогаш кога ќе го стартувате компјутерот. Тој е различен од лозинката на вашиот корисник. Можете да го промените подоцна во Центарот за безбедност.';

  @override
  String get passphrasePageChoosePassphraseHint => 'Тајна фраза';

  @override
  String get passphrasePageConfirmPassphraseHint => 'Потврда на тајната фраза';

  @override
  String get passphrasePageRequiredPassphrase => 'Тајната фраза е задолжителна';

  @override
  String get passphrasePageMismatchPassphrase =>
      'Тајните фрази не се совпаѓаат';

  @override
  String get passphrasePageChoosePinHint => 'PIN';

  @override
  String get passphrasePageConfirmPinHint => 'Потврда на PIN';

  @override
  String get passphrasePageRequiredPin => 'PIN-от е задолжителен';

  @override
  String get passphrasePageMismatchPin => 'PIN-овите не се совпаѓаат';

  @override
  String get passphraseTypePassphraseTileTitle =>
      'Барај тајна фраза при подигнување';

  @override
  String get passphraseTypePassphraseTileSubTitle =>
      'Најбезбедно. Ќе треба да внесувате подолга тајна фраза секогаш кога ќе го вклучите компјутерот.';

  @override
  String get passphraseTypePinTileTitle => 'Барај PIN при подигнување';

  @override
  String get passphraseTypePinTileSubTitle =>
      'Побезбедно. Ќе треба да внесувате нумерички PIN секогаш кога ќе го вклучите компјутерот.';

  @override
  String get passphraseTypeNoneTileTitle => 'Отклучувај го дискот автоматски';

  @override
  String get passphraseTypePageHeader => 'Дополнителна безбедност';

  @override
  String get passphraseTypePageBody =>
      'Стандардно, дискот автоматски се отклучува при стартување. Имате и опции за дополнителна заштита на податоците.';

  @override
  String get passphraseTypePageBodyAuthRequired =>
      'Хардверското шифрирање бара дополнителна безбедност на овој компјутер.';

  @override
  String get passphrasePagePassphraseEntropyBelowMin =>
      'Слаба тајна фраза, направете ја подолга или посложена';

  @override
  String get passphrasePagePassphraseEntropyBelowOptimal =>
      'Прифатлива тајна фраза, направете ја подолга или посложена за поголема безбедност';

  @override
  String get passphrasePagePassphraseEntropyOptimal => 'Силна тајна фраза';

  @override
  String get passphrasePagePinEntropyBelowMin =>
      'Слаб PIN, направете го подолг или помалку предвидлив';

  @override
  String get passphrasePagePinEntropyBelowOptimal =>
      'Прифатлив PIN, направете го подолг или помалку предвидлив за поголема безбедност';

  @override
  String get passphrasePagePinEntropyOptimal => 'PIN-от е доволно долг';

  @override
  String get installationTypeTitle => 'Поставување на дискот';

  @override
  String installationTypeHeader(String DISTRO) {
    return 'Како сакате да го инсталирате $DISTRO?';
  }

  @override
  String installationTypeOSDetected(String os) {
    return 'На овој компјутер моментално има $os. Што сакате да направите?';
  }

  @override
  String installationTypeDualOSDetected(String os1, String os2) {
    return 'На овој компјутер моментално има $os1 и $os2. Што сакате да направите?';
  }

  @override
  String get installationTypeMultiOSDetected =>
      'На овој компјутер моментално има повеќе оперативни системи. Што сакате да направите?';

  @override
  String get installationTypeNoOSDetected =>
      'На овој компјутер не е откриен ниту еден оперативен систем. Што сакате да направите?';

  @override
  String installationTypeErase(String DISTRO) {
    return 'Избриши го дискот и инсталирај го $DISTRO';
  }

  @override
  String get installationTypeEraseInfo =>
      'Сите податоци и партиции на дискот ќе бидат избришани, вклучително и оперативните системи.';

  @override
  String get installationTypeAdvancedLabel => 'Напредни опции';

  @override
  String get installationTypeAdvancedTitle => 'Шифрирање и датотечен систем';

  @override
  String get installationTypeExperimental => 'Експериментално';

  @override
  String get installationTypeNone => 'Без шифрирање';

  @override
  String get installationTypeNoneInfo =>
      'Стандарден датотечен систем без шифрирање.';

  @override
  String get installationTypeNoneSelected => 'Ништо не е избрано';

  @override
  String get installationTypeLVM => 'Користи LVM без шифрирање';

  @override
  String get installationTypeLVMSelected => 'Избрано е LVM';

  @override
  String get installationTypeLVMEncryption => 'Шифрирај со тајна фраза';

  @override
  String installationTypeLVMEncryptionInfoResolute(String advancedHint) {
    return 'Ќе треба да внесувате тајна фраза секогаш кога ќе го вклучите компјутерот. $advancedHint';
  }

  @override
  String get installationTypeLVMEncryptionInfo2 =>
      'Се користи LVM со LUKS шифрирање.';

  @override
  String get installationTypeLVMEncryptionSelected =>
      'Избрани се LVM и шифрирање';

  @override
  String get installationTypeEncryptInfo =>
      'Безбедносниот клуч ќе го изберете во следниот чекор.';

  @override
  String get installationTypeZFS => 'Користи ZFS без шифрирање';

  @override
  String get installationTypeZFSEncryption =>
      'Шифрирај со тајна фраза преку ZFS';

  @override
  String get installationTypeZFSEncryptionInfo =>
      'Вградено шифрирање со ZFS. Ќе треба да внесувате тајна фраза секогаш кога ќе го вклучите компјутерот.';

  @override
  String get installationTypeZFSSelected => 'Избрано е ZFS';

  @override
  String get installationTypeZFSEncryptionSelected =>
      'Избрани се ZFS и шифрирање';

  @override
  String get installationTypeTPM => 'Користи хардверско шифрирање';

  @override
  String get installationTypeTPMInfoResolute =>
      'Дискот автоматски ќе се отклучува при стартувањето.';

  @override
  String get installationTypeTPMInfoUnavailable =>
      'Не е достапно на овој компјутер.';

  @override
  String get installationTypeTPMSelected => 'Избрано е TPM';

  @override
  String installationTypeReinstall(String os) {
    return 'Избриши го $os и инсталирај повторно';
  }

  @override
  String installationTypeReinstallWarning(String color, String os) {
    return '<font color=\"$color\">Предупредување:</font> Ова ќе ги избрише сите ваши програми, документи, фотографии, музика и сите други датотеки од $os.';
  }

  @override
  String installationTypeAlongside(String product, String os) {
    return 'Инсталирај го $product покрај $os';
  }

  @override
  String installationTypeAlongsideDual(String product, String os1, String os2) {
    return 'Инсталирај го $product покрај $os1 и $os2';
  }

  @override
  String installationTypeAlongsideMulti(String product) {
    return 'Инсталирај го $product покрај постојните оперативни системи';
  }

  @override
  String installationTypeAlongsideUnknown(String product) {
    return 'Инсталирај го $product покрај другите партиции';
  }

  @override
  String installationTypeAlongsideInfo(String product) {
    return 'Изберете партиција на која ќе ѝ се намали големината за да се направи простор за $product. Оперативниот систем можете да го избирате при подигнувањето.';
  }

  @override
  String installationTypeEraseAndInstall(String os, String product) {
    return 'Избриши го $os и инсталирај го $product';
  }

  @override
  String installationTypeEraseAndInstallInfo(String os) {
    return 'Сите датотеки и податоци од постојната инсталација на $os ќе бидат трајно избришани.';
  }

  @override
  String get installationTypeManual => 'Рачна инсталација';

  @override
  String installationTypeManualInfo(String DISTRO) {
    return 'За напредни корисници што сакаат прилагодено поставување на дисковите.';
  }

  @override
  String selectGuidedStoragePageTitle(String DISTRO) {
    return 'Избриши го дискот и инсталирај го $DISTRO';
  }

  @override
  String get selectGuidedStorageInfo => 'Почнете од нула на избраниот диск.';

  @override
  String get selectGuidedStorageDriveDropdownLabel => 'Изберете диск:';

  @override
  String get selectGuidedStoragePartitionDropdownLabel => 'Изберете партиција:';

  @override
  String get selectGuidedStorageInfoLabel => 'Ќе се користи целиот диск:';

  @override
  String get selectGuidedStorageInstallNow => 'Инсталирај сега';

  @override
  String guidedStoragePageHeader(String DISTRO) {
    return 'Изберете каде да се инсталира $DISTRO';
  }

  @override
  String get installAlongsideSpaceDivider =>
      'Распределете го просторот на дискот со влечење на делителот подолу:';

  @override
  String installAlongsideHiddenPartitions(int num, String url) {
    return 'Скриени се помали партиции ($num), користете ја <a href=\"$url\">напредната алатка за партиционирање</a> за поголема контрола';
  }

  @override
  String get installAlongsideResizePartition =>
      'Промени ја големината на партицијата';

  @override
  String get installAlongsideAllocateSpace => 'Распредели простор';

  @override
  String get installAlongsideFiles => 'Датотеки';

  @override
  String get installAlongsidePartition => 'Партиција:';

  @override
  String get installAlongsideSize => 'Големина:';

  @override
  String get installAlongsideAvailable => 'Достапно:';

  @override
  String get allocateDiskSpace => 'Рачно партиционирање';

  @override
  String get allocateDiskSpaceInvalidMountPointSlash =>
      'Точките за монтирање мора да почнуваат со \"/\"';

  @override
  String get allocateDiskSpaceInvalidMountPointSpace =>
      'Точките за монтирање не смеат да содржат празни места';

  @override
  String allocateDiskSpaceInvalidMountPointFormat(
      String mountpoint, String format) {
    return '$format не е поддржан датотечен систем за $mountpoint';
  }

  @override
  String get allocateDiskSpaceBootMustBeExt4 =>
      '/boot мора да биде монтиран на ext4 партиција';

  @override
  String get allocateDiskSpaceBootMustBeExt4Info =>
      'Користете ext4 партиција за / или создајте посебна ext4 партиција за /boot';

  @override
  String get diskHeadersDevice => 'Уред';

  @override
  String get diskHeadersType => 'Тип';

  @override
  String get diskHeadersMountPoint => 'Точка за монтирање';

  @override
  String get diskHeadersSize => 'Големина';

  @override
  String get diskHeadersUsed => 'Зафатено';

  @override
  String get diskHeadersSystem => 'Систем';

  @override
  String get diskHeadersFormat => 'Форматирај';

  @override
  String get freeDiskSpace => 'Слободен простор';

  @override
  String get newPartitionTable => 'Нова табела на партиции';

  @override
  String get newPartitionTableConfirmationTitle => 'Нова празна партиција';

  @override
  String get newPartitionTableConfirmationMessage =>
      'Создавањето нова табела на партиции на цел уред ќе ги отстрани сите негови тековни партиции. Ова дејство може да се поништи ако треба.';

  @override
  String get tooManyPrimaryPartitions => 'Премногу примарни партиции';

  @override
  String get partitionLimitReached => 'Достигнато е ограничувањето';

  @override
  String get bootLoaderDevice => 'Уред за инсталирање на подигнувачот';

  @override
  String get partitionCreateTitle => 'Создај партиција';

  @override
  String get partitionEditTitle => 'Уреди партиција';

  @override
  String get partitionSizeLabel => 'Големина:';

  @override
  String get partitionTypeLabel => 'Тип на новата партиција:';

  @override
  String get partitionTypePrimary => 'Примарна';

  @override
  String get partitionTypeLogical => 'Логичка';

  @override
  String get partitionLocationLabel => 'Локација на новата партиција:';

  @override
  String get partitionLocationBeginning => 'Почеток на овој простор';

  @override
  String get partitionLocationEnd => 'Крај на овој простор';

  @override
  String get partitionFormatLabel => 'Користи како:';

  @override
  String get partitionFormatNone => 'Остави неформатирано';

  @override
  String partitionFormatKeep(String format) {
    return 'Остави форматирано како $format';
  }

  @override
  String get partitionErase => 'Форматирај ја партицијата';

  @override
  String get partitionMountPointLabel => 'Точка за монтирање:';

  @override
  String get confirmPageTitle => 'Подготвено за инсталирање';

  @override
  String get confirmHeader => 'Прегледајте ги изборите';

  @override
  String get confirmDiskEncryptionLVM => 'LUKS (LVM)';

  @override
  String get confirmDiskEncryptionZFS => 'LUKS (ZFS)';

  @override
  String get confirmDiskEncryptionTPM => 'TPM';

  @override
  String get confirmDiskEncryptionNone => 'Ништо';

  @override
  String get confirmDevicesTitle => 'Уреди';

  @override
  String get confirmEntryApplications => 'Апликации';

  @override
  String get confirmEntryDiskSetup => 'Тип на инсталација';

  @override
  String get confirmEntryDiskEncryption => 'Шифрирање на дискот';

  @override
  String get confirmEntryInstallationDisk => 'Диск за инсталација';

  @override
  String get confirmEntryProprietarySoftware => 'Сопственички софтвер';

  @override
  String get confirmSectionGeneralTitle => 'Општо';

  @override
  String get confirmSectionSecurityAndMoreTitle => 'Безбедност и друго';

  @override
  String get confirmPartitionsTitle => 'Партиции';

  @override
  String get confirmPartitionTables =>
      'Табелите на партиции на следниве уреди се променети:';

  @override
  String confirmPartitionTable(String serial, String path) {
    return '$serial ($path)';
  }

  @override
  String get confirmProprietarySoftwareCodecs => 'Кодеци';

  @override
  String get confirmProprietarySoftwareCodecsDrivers => 'Кодеци и драјвери';

  @override
  String get confirmProprietarySoftwareDrivers => 'Драјвери';

  @override
  String get confirmInstallButton => 'Инсталирај';

  @override
  String get confirmTableErased => 'Избришано';

  @override
  String get confirmTableUnchanged => 'Непроменето';

  @override
  String confirmTableResized(String oldsize, String newsize) {
    return 'Големината е променета од $oldsize на $newsize';
  }

  @override
  String confirmTableCreatedFormattedMounted(String format, String mountpoint) {
    return 'Создадено и форматирано како $format, се користи за $mountpoint';
  }

  @override
  String confirmTableFormattedMounted(String format, String mountpoint) {
    return 'Форматирано како $format, се користи за $mountpoint';
  }

  @override
  String confirmTableMounted(String mountpoint) {
    return 'Се користи за $mountpoint';
  }

  @override
  String confirmTableFormatted(String format) {
    return 'Форматирано како $format';
  }

  @override
  String get installationCompleteTitle => 'Инсталацијата е завршена';

  @override
  String readyToUse(String system) {
    return '$system е инсталиран и подготвен за користење';
  }

  @override
  String rebootToConfigure(String system) {
    return '**$system** е копиран на дискот';
  }

  @override
  String restartInto(String system) {
    return 'Рестартирај во $system';
  }

  @override
  String get restartWarningBody =>
      'Рестартирајте за да заврши инсталацијата или продолжете со испробување.\nПромените што ќе ги направите нема да бидат зачувани.';

  @override
  String get rebootToConfigureWarning =>
      'Мора да го рестартирате компјутерот за да продолжи процесот на инсталација.';

  @override
  String get shutdown => 'Исклучи';

  @override
  String get restartNow => 'Рестартирај сега';

  @override
  String get continueTesting => 'Продолжи со испробување';

  @override
  String get bitlockerInfoTitle => 'Откриен е BitLocker';

  @override
  String get bitlockerInfoDescription =>
      'Една или повеќе партиции се шифрирани со BitLocker.';

  @override
  String get bitlockerInfoDisable =>
      'За да инсталирате покрај Windows, оневозможете го BitLocker во Windows.';

  @override
  String get bitlockerInfoRecovery =>
      'По инсталацијата, Windows може да бара клучеви за обновување при подигнувањето.';

  @override
  String bitlockerInfoInstructions(String url) {
    return 'За упатства, посетете го <a href=\"$url\">водичот за BitLocker</a>.';
  }

  @override
  String get bitlockerWarningTitle =>
      'Без клучевите за обновување на BitLocker може да ги изгубите сите податоци';

  @override
  String get restartComputer => 'Рестартирај го компјутерот';

  @override
  String get restartComputerTitle => 'Да се рестартира компјутерот?';

  @override
  String get restartInstaller => 'Рестартирај го инсталерот';

  @override
  String get restartIntoWindows => 'Рестартирај во Windows';

  @override
  String get restartIntoWindowsTitle => 'Да се рестартира во Windows?';

  @override
  String restartIntoWindowsDescription(String DISTRO) {
    return 'Дали сигурно сакате да го рестартирате компјутерот? Подоцна ќе треба повторно да ја стартувате инсталацијата на $DISTRO за да заврши инсталирањето на $DISTRO.';
  }

  @override
  String installationSlidesTitle(String RELEASE) {
    return 'Добредојдовте во $RELEASE';
  }

  @override
  String get installationSlidesAvailable => 'Достапно:';

  @override
  String get installationSlidesIncluded => 'Вклучено:';

  @override
  String get installationSlidesWelcomeTitle =>
      'Брз, бесплатен и полн со нови функции';

  @override
  String installationSlidesWelcomeHeader(String DISTRO) {
    return 'Најновата верзија на $DISTRO ја прави работата со компјутер полесна од кога било.';
  }

  @override
  String installationSlidesWelcomeBody(String RELEASE) {
    return 'Без разлика дали сте развивач, креатор, гејмер или администратор, во $RELEASE ќе најдете нови алатки што ќе ја зголемат вашата продуктивност и ќе го подобрат вашето искуство.';
  }

  @override
  String get installationSlidesSoftwareTitle => 'Сите апликации што ви требаат';

  @override
  String installationSlidesSoftwareBody(String DISTRO) {
    return 'Инсталирајте ги, управувајте со нив и ажурирајте ги сите апликации во Ubuntu Software, вклучително и илјадници апликации од Snap Store и од архивата на $DISTRO.';
  }

  @override
  String get installationSlidesDevelopmentTitle =>
      'Развивајте со најдоброто од отворениот код';

  @override
  String installationSlidesDevelopmentBody(String DISTRO, Object OS) {
    return '$DISTRO е идеална работна станица за развој на апликации и веб, наука за податоци и AI/ML, како и за devops и администрација. Секое издание на $DISTRO ги содржи најновите алатки за развој и ги поддржува сите поголеми IDE.';
  }

  @override
  String get installationSlidesCreativityTitle => 'Поттикнете ја креативноста';

  @override
  String installationSlidesCreativityBody(String DISTRO) {
    return 'Ако сте аниматор, дизајнер, видео креатор или развивач на игри, лесно ќе ги пренесете работните процеси на $DISTRO со поддршката за софтвер и апликации со отворен код и стандардни во индустријата.';
  }

  @override
  String get installationSlidesGamingTitle => 'Одличен за игри';

  @override
  String installationSlidesGamingBody(String DISTRO) {
    return '$DISTRO ги поддржува најновите драјвери за NVIDIA и Mesa за подобри перформанси и компатибилност. Илјадници наслови за Windows одлично се играат на $DISTRO преку апликации како Steam, без дополнително конфигурирање.';
  }

  @override
  String get installationSlidesSecurityTitle => 'Приватен и безбеден';

  @override
  String installationSlidesSecurityBody(String DISTRO) {
    return '$DISTRO ги нуди сите алатки што ви требаат за да останете приватни и безбедни на интернет. Со вграден заштитен ѕид, поддршка за VPN и мноштво апликации насочени кон приватноста, вие имате целосна контрола врз своите податоци.';
  }

  @override
  String installationSlidesSecurityLts(String DISTRO) {
    return 'Сите LTS изданија на $DISTRO доаѓаат со пет години безбедносни закрпи, а со претплата на Ubuntu Pro и до десет години.';
  }

  @override
  String get installationSlidesProductivityTitle =>
      'Зголемете ја продуктивноста';

  @override
  String installationSlidesProductivityBody(String DISTRO) {
    return '$DISTRO Desktop го содржи LibreOffice, пакет апликации со отворен код компатибилни со Microsoft Office за документи, табели и презентации. Достапни се и популарни алатки за соработка.';
  }

  @override
  String get installationSlidesAccessibilityTitle => 'Пристап за секого';

  @override
  String installationSlidesAccessibilityBody(String DISTRO) {
    return 'Во срцето на филозофијата на $DISTRO е верувањето дека компјутерите се за секого. Со напредни алатки за пристапност и опции за промена на јазикот, боите и големината на текстот, $DISTRO ја олеснува работата со компјутер, без разлика кој сте и каде сте.';
  }

  @override
  String get installationSlidesAccessibilityOrca => 'Читач на екран Orca';

  @override
  String get installationSlidesAccessibilityLanguages => 'Јазична поддршка';

  @override
  String get installationSlidesSupportTitle => 'Помош и поддршка';

  @override
  String installationSlidesSupportHeader(String DISTRO) {
    return 'Официјалната документација на $DISTRO е достапна и на интернет и преку иконата Помош во докот.';
  }

  @override
  String get installationSlidesSupportCommunity =>
      'Ask Ubuntu нуди широк спектар прашања и одговори, а Ubuntu Discourse нуди водичи и дискусии за нови и искусни корисници.';

  @override
  String get installationSlidesSupportEnterprise =>
      'За деловните корисници, Canonical нуди комерцијална поддршка што го олеснува воведувањето и безбедното управување со Ubuntu на работното место.';

  @override
  String get installationSlidesSupportResources => 'Корисни ресурси:';

  @override
  String get installationSlidesSupportDocumentation =>
      'Официјална документација';

  @override
  String get installationSlidesSupportUbuntuPro =>
      'Поддршка 24/7 на деловно ниво со Ubuntu Pro';

  @override
  String get nextSlideSemanticLabel => 'Следен слајд';

  @override
  String get previousSlideSemanticLabel => 'Претходен слајд';

  @override
  String get playSlideshowSemanticLabel => 'Пушти ги слајдовите';

  @override
  String get pauseSlideshowSemanticLabel => 'Паузирај ги слајдовите';

  @override
  String get toggleLogsSemanticLabel =>
      'Прикажи или скриј ги дневниците на инсталацијата';

  @override
  String get copyingFiles => 'Копирам датотеки…';

  @override
  String get installingSystem => 'Го инсталирам системот…';

  @override
  String get configuringSystem => 'Го поставувам системот…';

  @override
  String get installationFailed => 'Инсталацијата не успеа';

  @override
  String get notEnoughDiskSpaceTitle => 'Нема доволно простор на дискот';

  @override
  String notEnoughDiskSpaceUbuntu(String DISTRO) {
    return 'Нема доволно простор на дискот за да се инсталира $DISTRO';
  }

  @override
  String notEnoughDiskSpaceBody(String DISTRO) {
    return 'Избраниот диск нема доволно простор за да се инсталира $DISTRO. Излезете од инсталерот за да ослободите простор или изберете друг диск.';
  }

  @override
  String get notEnoughDiskSpaceAvailable => 'Достапно:';

  @override
  String get notEnoughDiskSpaceRequired => 'Потребно:';

  @override
  String get refreshPageTitle => 'Достапно е ажурирање';

  @override
  String get refreshHeader => 'Достапно е ажурирање за инсталерот';

  @override
  String get refreshUpdateNow => 'Ажурирај сега';

  @override
  String get refreshInfo =>
      'Ажурирајте на најновата верзија за поголема сигурност и повеќе функции.';

  @override
  String get refreshReady => 'Ажурирањето е подготвено';

  @override
  String refreshCurrent(String snap, String version) {
    return 'Тековната верзија на $snap е $version.';
  }

  @override
  String refreshInstall(String version) {
    return 'Ажурирај на верзијата $version';
  }

  @override
  String refreshUpToDate(String version) {
    return 'Тековната верзија $version е ажурна.';
  }

  @override
  String refreshUpdating(String snap) {
    return 'Го ажурирам $snap...';
  }

  @override
  String get refreshRestart =>
      'Затворете го инсталерот и стартувајте го повторно за да продолжите';

  @override
  String get refreshCloseLabel => 'Затвори го инсталерот';

  @override
  String refreshSnapPrerequisites(String snap) {
    return 'Ги обезбедувам предусловите за $snap...';
  }

  @override
  String refreshSnapRefresh(String snap) {
    return 'Го освежувам $snap...';
  }

  @override
  String refreshSnapCheckRerefresh(String snap) {
    return 'Проверувам дали $snap треба повторно да се освежи...';
  }

  @override
  String refreshSnapPrepare(String snap) {
    return 'Го подготвувам $snap...';
  }

  @override
  String refreshSnapDownload(String snap) {
    return 'Го преземам $snap...';
  }

  @override
  String refreshSnapValidate(String snap) {
    return 'Го валидирам $snap...';
  }

  @override
  String refreshSnapMount(String snap) {
    return 'Го монтирам $snap...';
  }

  @override
  String refreshSnapStopServices(String snap) {
    return 'Ги запирам услугите на $snap...';
  }

  @override
  String refreshSnapRemoveAliases(String snap) {
    return 'Ги отстранувам алијасите на $snap...';
  }

  @override
  String refreshSnapUnlink(String snap) {
    return 'Ги прекинувам врските на $snap...';
  }

  @override
  String refreshSnapUpdateAssets(String snap) {
    return 'Ги ажурирам ресурсите на $snap...';
  }

  @override
  String refreshSnapUpdateKernelCommandLine(String snap) {
    return 'Ја ажурирам командната линија на кернелот за $snap...';
  }

  @override
  String refreshSnapCopyData(String snap) {
    return 'Ги копирам податоците на $snap...';
  }

  @override
  String refreshSnapSetupProfiles(String snap) {
    return 'Ги поставувам безбедносните профили на $snap...';
  }

  @override
  String refreshSnapLink(String snap) {
    return 'Го поврзувам $snap...';
  }

  @override
  String refreshSnapAutoConnect(String snap) {
    return 'Ги поврзувам приклучоците и лежиштата на $snap...';
  }

  @override
  String refreshSnapSetAutoAliases(String snap) {
    return 'Поставувам автоматски алијаси за $snap...';
  }

  @override
  String refreshSnapSetupAliases(String snap) {
    return 'Ги поставувам алијасите на $snap...';
  }

  @override
  String refreshSnapStartServices(String snap) {
    return 'Ги стартувам услугите на $snap...';
  }

  @override
  String refreshSnapCleanup(String snap) {
    return 'Го расчистувам $snap...';
  }

  @override
  String get recoveryKeyTitle => 'Клуч за обновување';

  @override
  String get recoveryKeyTitleBadgeLabel => 'Важно';

  @override
  String get recoveryKeyHeader => 'Зачувајте го клучот за обновување';

  @override
  String get recoveryKeyInfoHeader =>
      'Без клуч за обновување може да ги изгубите сите податоци';

  @override
  String get recoveryKeyTextFieldLabel => 'Клуч за обновување';

  @override
  String get recoveryKeyStorageAdvice =>
      'Овој клуч за обновување ќе треба да го внесете ако дешифрирањето не успее при стартувањето. Без клучот ќе го изгубите пристапот до сите податоци. Зачувајте го на безбедно место, на пример во управувач со лозинки.';

  @override
  String get recoveryKeyConfirmation =>
      'Го зачував клучот за обновување на безбедно место';

  @override
  String get recoveryKeyLinkLabel => 'Дознај повеќе';

  @override
  String get recoveryKeySaveToFileLabel => 'Зачувај во датотека';

  @override
  String get recoveryKeyShowQrCodeLabel => 'Прикажи QR-код';

  @override
  String recoveryKeyQrDialogTitle(String DISTRO) {
    return '$DISTRO Desktop - Клуч за обновување';
  }

  @override
  String get recoveryKeyQrDialogBody =>
      'Скенирајте го QR-кодот за да го копирате клучот за обновување и зачувајте го на безбедно место, на пример во управувач со лозинки. Можете и да го фотографирате за подоцна.';

  @override
  String get recoveryKeyClipboardNotifiaction =>
      'Копирано во таблата со исечоци';

  @override
  String get recoveryKeyExceptionFileSystemTitle =>
      'Датотеката со клучот за обновување не е зачувана';

  @override
  String get recoveryKeyExceptionDisallowedPathTitle =>
      'Датотеката со клучот за обновување не може да се зачува на привремена локација';

  @override
  String get recoveryKeyExceptionUnknownTitle => 'Непозната грешка';

  @override
  String get recoveryKeyExceptionFileSystemBody =>
      'Немате дозвола за запишување во таа папка. Обидете се со друга локација или користете друг начин.';

  @override
  String get recoveryKeyExceptionDisallowedPathBody =>
      'Обидете се со друга локација, на пример преносен диск, или користете друг начин.';

  @override
  String get recoveryKeyFilePickerTitle =>
      'Зачувај ја датотеката со клучот за обновување';

  @override
  String get recoveryKeyFilePickerFilter => 'Текстуални датотеки';

  @override
  String landscapeMagicAttachInstructions(String url) {
    return 'Скенирајте го QR-кодот или внесете го кодот подолу на <a href=\"https://$url\">$url</a>';
  }

  @override
  String get landscapePageTitle => 'Автоматска инсталација';

  @override
  String get landscapeHeader => 'Најавете се во Landscape';

  @override
  String get landscapeDomainHeader => 'Внесете домен на Landscape (FQDN)';

  @override
  String get landscapeDomainHintText => 'Домен на Landscape (FQDN)';

  @override
  String get landscapeDomainInstructions =>
      'Внесете го доменот на Landscape на вашата организација за да се најавите и да преземете датотека autoinstall. FQDN можете да го добиете од ИТ-поддршката.';

  @override
  String get landscapeDomainTextField => 'Домен на Landscape (FQDN)';

  @override
  String get next => 'Следно';

  @override
  String get landscapeDomainInvalidDomainWarning =>
      'Неважечки домен, проверете го или контактирајте со ИТ-поддршката';

  @override
  String get landscapeDomainNoInternetTitleWarning =>
      'Поврзете се на интернет за да продолжите';

  @override
  String get landscapeDomainNoInternetDescriptionWarning =>
      'Потребен е интернет за да се преземе датотеката autoinstall од Landscape';

  @override
  String get landscapeCodeExpiredWarning => 'Кодот истече, обидете се повторно';

  @override
  String get landscapeLoginFailedWarning =>
      'Најавата не успеа, обидете се повторно';

  @override
  String get landscapeErrorPageTitle =>
      'Автоматската инсталација не е достапна за вашата сметка';

  @override
  String get landscapeErrorPageBody =>
      'Контактирајте со ИТ-поддршката или обидете се со друга опција за инсталација.';

  @override
  String landscapeErrorPageCode(String code) {
    return 'Код на грешка: $code';
  }

  @override
  String get landscapeConfirmPageSuccessInfoTitle =>
      'Ubuntu ќе се инсталира со конфигурацијата што ја дала вашата организација';

  @override
  String get landscapeConfirmPageSuccessInfoContent =>
      'Подолу можете да ја прегледате датотеката autoinstall увезена од Landscape.';

  @override
  String get successIconSemanticLabel => 'Успешно';

  @override
  String get errorIconSemanticLabel => 'Грешка';

  @override
  String get closeIconSemanticLabel => 'Затвори';

  @override
  String get maximizeIconSemanticLabel => 'Максимизирај';

  @override
  String get minimizeIconSemanticLabel => 'Минимизирај';

  @override
  String get tpmActionPageTitle =>
      'Хардверското шифрирање не можеше да се овозможи';

  @override
  String get tpmActionPageTitleActionable =>
      'Има проблем со хардверското шифрирање';

  @override
  String get tpmActionBadgeLabel => 'Потребно е дејство';

  @override
  String get tpmActionDetailsLabel => 'Технички детали';

  @override
  String get tpmActionConfirmLabel => 'Потврди';

  @override
  String tpmActionSolutionLabel(int n, String text) {
    return 'Решение $n: $text';
  }

  @override
  String tpmActionSingleSolutionLabel(String text) {
    return 'Решение: $text';
  }

  @override
  String get tpmActionDocumentationLinkLabel =>
      'Дознај повеќе за хардверското шифрирање';

  @override
  String get tpmActionErrorSupportLabel =>
      'Обидете се со решенијата подолу, контактирајте со ИТ-поддршката или изберете друг начин на шифрирање.';

  @override
  String get tpmActionErrorSupportSingleLabel =>
      'Обидете се со решението подолу, контактирајте со ИТ-поддршката или изберете друг начин на шифрирање.';

  @override
  String get tpmActionErrorSupportNoActionLabel =>
      'Контактирајте со ИТ-поддршката или изберете друг начин на шифрирање.';

  @override
  String get tpmActionErrorKindInternal => 'Внатрешна грешка.';

  @override
  String get tpmActionErrorKindShutdownRequired => 'Потребно е исклучување.';

  @override
  String get tpmActionErrorKindRebootRequired => 'Потребно е рестартирање.';

  @override
  String get tpmActionErrorKindUnexpectedAction => 'Неочекувано дејство.';

  @override
  String get tpmActionErrorKindMissingArgument => 'Недостасува аргумент.';

  @override
  String get tpmActionErrorKindInvalidArgument => 'Неважечки аргумент.';

  @override
  String get tpmActionErrorKindActionFailed => 'Дејството не успеа.';

  @override
  String get tpmActionErrorKindRunningInVm =>
      'Тековната средина е виртуелна машина.';

  @override
  String get tpmActionErrorKindSystemNotEfi =>
      'Овој компјутер користи постар фирмвер (legacy BIOS) што не е компатибилен со овој начин на шифрирање.';

  @override
  String get tpmActionErrorKindEfiVariableAccess =>
      'Има проблем со фирмверот на овој компјутер.';

  @override
  String get tpmActionErrorKindNoSuitableTpm2Device =>
      'Овој компјутер го нема потребниот безбедносен хардвер (TPM 2.0) за овој начин на шифрирање.';

  @override
  String get tpmActionErrorKindTpmDeviceDisabled =>
      'TPM на овој компјутер е исклучен.';

  @override
  String get tpmActionErrorKindTpmHierarchiesOwned =>
      'TPM на овој компјутер веќе го користи друг систем или апликација.';

  @override
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut =>
      'TPM на овој компјутер моментално е заклучен.';

  @override
  String get tpmActionErrorKindInsufficientTpmStorage =>
      'TPM на овој компјутер нема доволно слободен простор.';

  @override
  String get tpmActionErrorKindUnsupportedPlatform =>
      'Овој компјутер не е компатибилен со хардверско шифрирање.';

  @override
  String get tpmActionErrorKindUefiDebuggingEnabled =>
      'Дебагирањето на UEFI е овозможено.';

  @override
  String get tpmActionErrorKindInsufficientDmaProtection =>
      'На овој компјутер му недостасува потребна безбедносна функција (заштита од DMA).';

  @override
  String get tpmActionErrorKindNoKernelIommu =>
      'На овој компјутер му недостасува потребна безбедносна функција (IOMMU).';

  @override
  String get tpmActionErrorKindHostSecurity =>
      'Има проблем со безбедносната конфигурација на овој компјутер.';

  @override
  String get tpmActionErrorKindSysPrepApplicationsPresent =>
      'При подигнувањето работи софтвер што може да ја спречи безбедната врска со TPM на компјутерот.';

  @override
  String get tpmActionErrorKindAbsolutePresent =>
      'На овој компјутер е вклучен Absolute Persistence Module.';

  @override
  String get tpmActionErrorKindInvalidSecureBootMode =>
      'Secure Boot е исклучен на овој компјутер или не е поставен во режимот deployed.';

  @override
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected =>
      'Некои од сертификатите со кои се проверува софтверот на овој компјутер се застарени или користат слаба заштита.';

  @override
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests =>
      'Овој компјутер користи рачно составена листа на дозволени ставки за проверка на софтверот при подигнување.';

  @override
  String get tpmActionErrorKindAddonDriversPresent =>
      'Присутни се додатни драјвери.';

  @override
  String get tpmActionErrorKindNoHardwareRootOfTrust =>
      'На овој компјутер му недостасува потребна безбедносна функција (хардверски корен на доверба).';

  @override
  String get tpmActionErrorKindGenericTpm =>
      'Има проблем со TPM на овој компјутер.';

  @override
  String get tpmActionErrorKindGenericFirmware =>
      'Има проблем со фирмверот на овој компјутер.';

  @override
  String get tpmActionFixActionReboot => 'Рестартирај';

  @override
  String get tpmActionFixActionShutdown => 'Исклучи';

  @override
  String get tpmActionFixActionRebootToFwSettings =>
      'Рестартирај во поставките на фирмверот';

  @override
  String get tpmActionFixActionRebootToFwSettingsInstructions =>
      'Ако поставките на фирмверот не се вчитаат автоматски, рестартирајте и при стартувањето притискајте го повеќепати копчето за поставки (обично F2, F10 или Delete).';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection =>
      'Рачно вклучете ја заштитата од DMA';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage =>
      'Рачно исчистете го TPM';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode =>
      'Рачно вклучете го Secure Boot';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu =>
      'Рачно вклучете го IOMMU';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank =>
      'Рачно вклучете ги PCR-банките';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled =>
      'Рачно вклучете го TPM';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut =>
      'Рачно исчистете го TPM';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned =>
      'Рачно исчистете го TPM';

  @override
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent =>
      'Рачно исклучете го Absolute Persistence Module';

  @override
  String get tpmActionFixActionContactOem =>
      'Контактирајте го производителот на компјутерот';

  @override
  String get tpmActionFixActionContactOsVendor =>
      'Контактирајте го издавачот на оперативниот систем';

  @override
  String get tpmActionFixActionEnableTpmViaFirmware =>
      'Вклучи го TPM при рестартирање';

  @override
  String get tpmActionFixActionEnableAndClearTpmViaFirmware =>
      'Вклучи го и исчисти го TPM при рестартирање';

  @override
  String get tpmActionFixActionClearTpmViaFirmware =>
      'Исчисти го TPM при рестартирање';

  @override
  String get tpmActionFixActionClearTpm => 'Исчисти го TPM';

  @override
  String get tpmActionFixActionProceed => 'Игнорирај';

  @override
  String get tpmActionFixActionRebootDescription =>
      'Рестартирајте го компјутерот за да се завршат претходните дејства.';

  @override
  String get tpmActionFixActionRebootTpmDeviceFailureDescription =>
      'Рестартирањето на компјутерот може да го реши проблемот.';

  @override
  String get tpmActionFixActionShutdownDescription =>
      'Исклучете го компјутерот за да се завршат претходните дејства.';

  @override
  String get tpmActionFixActionRebootToFwSettingsDescription =>
      'Ова можете да го направите во поставките на фирмверот на компјутерот.';

  @override
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription =>
      'Ова можеби ќе можете да го направите во поставките на фирмверот на компјутерот. Упатства побарајте во документацијата на производителот на процесорот.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint =>
      'Проверете дали режимот на Secure Boot е поставен на \"deployed\".';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint =>
      'Оваа функција може да се нарекува \"Virtualization Technology\", \"VT-d\" или \"AMD-Vi\".';

  @override
  String get tpmActionFixActionProceedDescription =>
      'Ако го игнорирате овој проблем, инсталацијата може да биде помалку безбедна.';

  @override
  String get tpmActionRestartLabel => 'Рестартирај';

  @override
  String get tpmActionRestartAndEnableTpmLabel => 'Рестартирај и овозможи TPM';

  @override
  String get tpmActionRestartAndClearTpmLabel => 'Рестартирај и исчисти TPM';

  @override
  String get tpmActionIgnoreAndContinueLabel => 'Игнорирај и продолжи';

  @override
  String get tpmActionFixActionClearTpmWarningTitle =>
      'Чистењето на TPM ги брише сите клучеви за шифрирање';

  @override
  String get tpmActionFixActionClearTpmWarningBody =>
      'Ќе го изгубите пристапот до сите податоци на шифрираните дискови за кои немате клучеви за обновување. Ќе престанат да работат и другите функции што зависат од TPM, како автентикацијата и сертификатите.';

  @override
  String get tpmActionFixActionClearTpmConfirmationLabel =>
      'Ги разбирам последиците од чистењето на TPM';

  @override
  String get tpmActionFixActionCaveatConfirm =>
      'При рестартирањето можеби ќе треба да го потврдите ова дејство.';

  @override
  String get tpmActionFixActionCaveatRetry =>
      'Потоа ќе треба повторно да ја започнете инсталацијата.';

  @override
  String get tpmActionErrorTitle => 'Ова решение не успеа';

  @override
  String get tpmActionErrorDescription =>
      'Обидете се со друго решение или контактирајте со ИТ-поддршката.';

  @override
  String get installationLogSemanticLabel => 'Дневник на инсталацијата';

  @override
  String get manualPartitioningWarningBody =>
      'Обидете се со нешто друго. Можете и да <a href=\"\">испратите извештај за грешка</a>.';

  @override
  String get manualPartitioningBootMustBeExt4WarningTitle =>
      '/boot мора да биде монтиран на ext4 партиција';

  @override
  String get manualPartitioningBootMustBeExt4WarningBody =>
      'Користете ext4 партиција за / или создајте посебна ext4 партиција за /boot';

  @override
  String stepIndicatorLabel(int CURRENT_STEP, int TOTAL_STEPS) {
    return 'Чекор $CURRENT_STEP од $TOTAL_STEPS';
  }
}
