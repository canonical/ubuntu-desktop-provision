// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_bootstrap_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class UbuntuBootstrapLocalizationsRu extends UbuntuBootstrapLocalizations {
  UbuntuBootstrapLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Установщик Ubuntu Desktop';

  @override
  String windowTitle(String RELEASE) {
    return 'Установить $RELEASE';
  }

  @override
  String get autoinstallDirectTitle => 'Автоматизированая установка';

  @override
  String get autoinstallDirectHeader => 'Импортировать файл autoinstall';

  @override
  String get autoinstallDirectUrlLabel =>
      'Вы можете ввести URL-адрес файла autoinstall:';

  @override
  String get autoinstallDirectFileLabel => 'Или выбрать локальный файл:';

  @override
  String get autoinstallDirectFileButtonLabel => 'Выбрать файл…';

  @override
  String get autoinstallDirectFileClearButtonLabel => 'Очистить файл';

  @override
  String get autoinstallDirectFilePickerTitle => 'Выберите файл';

  @override
  String get autoinstallDirectFilePickerFilterLabel => 'Файлы YAML';

  @override
  String get autoinstallDirectImportButtonLabel => 'Импортировать';

  @override
  String get autoinstallDirectErrorNetworkTitle =>
      'Файл автоматической установки недоступен';

  @override
  String get autoinstallDirectErrorNetworkBody =>
      'Проверьте правильность URL-адреса, проверьте подключение к Интернету или попробуйте позже.';

  @override
  String get autoinstallDirectErrorInvalidUrlTitle => 'Недопустимый URL';

  @override
  String get autoinstallDirectErrorInvalidUrlBody =>
      'Проверьте правильность URL-адреса или выберите локальный файл.';

  @override
  String get autoinstallDirectErrorInvalidContentTitle =>
      'Неверный файл автоустановки';

  @override
  String get autoinstallDirectErrorInvalidContentBody =>
      'Проверьте файл или предоставьте другой.';

  @override
  String get autoinstallDirectErrorFileSystemTitle =>
      'Файл автоустановки не доступен для чтения';

  @override
  String get autoinstallDirectErrorFileSystemBody =>
      'Проверьте права доступа или предоставьте другой файл.';

  @override
  String get autoinstallDirectErrorUnkownTitle => 'Неизвестная ошибка';

  @override
  String get autoinstallTitle => 'Тип установки';

  @override
  String autoinstallHeader(String DISTRO) {
    return 'Как Вы хотели бы установить $DISTRO?';
  }

  @override
  String get autoinstallInstructions =>
      'Введите URL-адрес autoinstall.yaml или путь к локальному файлу:';

  @override
  String get autoinstallInteractiveOption => 'Интерактивная установка';

  @override
  String get autoinstallInteractiveDescription =>
      'Для пользователей, которые хотят получить пошаговое руководство по установке.';

  @override
  String get autoinstallDirectOption =>
      'Автоматизированно с помощью файла автоустановки';

  @override
  String get autoinstallDirectDescription =>
      'Для опытных пользователей, у которых есть autoinstall.yaml для последовательной и повторяемой настройки системы.';

  @override
  String get autoinstallLandscapeOption => 'Автоматизированно с Landscape';

  @override
  String get autoinstallLandscapeDescription =>
      'Для пользователей организаций, которые предоставляют файл автоматической установки через Landscape.';

  @override
  String get autoinstallErrorMessage =>
      'В процессе установки не удалось выполнить команду в файле autoinstall.';

  @override
  String get autoinstallGenericErrorMessage =>
      'Установка не может быть продолжена с использованием предоставленного файла autoinstall.';

  @override
  String get autoinstallValidationErrorMessage =>
      'В файле autoinstall обнаружена проблема.';

  @override
  String get autoinstallCloudInitSchemaValidationErrorMessage =>
      'Возникла проблема с данными пользователя cloud-init, указанными в файле autoinstall.';

  @override
  String get autoinstallErrorInstructions =>
      'Вам необходимо перезапустить установку. Проверьте файл autoinstall, выберите другой тип установки или обратитесь в службу IT-поддержки.';

  @override
  String get changeButtonText => 'Изменить';

  @override
  String get quitButtonText => 'Отменить установку';

  @override
  String loadingPageTitle(String DISTRO) {
    return 'Добро пожаловать в $DISTRO';
  }

  @override
  String loadingHeader(String DISTRO) {
    return 'Подготовка $DISTRO…';
  }

  @override
  String get warningLabel => 'Предупреждение:';

  @override
  String tryOrInstallTitle(String DISTRO) {
    return 'Попробовать или установить $DISTRO';
  }

  @override
  String tryOrInstallHeader(String DISTRO) {
    return 'Что хотите сделать с $DISTRO?';
  }

  @override
  String get tryOrInstallRepairOption => 'Исправить установку';

  @override
  String get tryOrInstallRepairDescription =>
      'Исправление повторно устанавливает все установленные программы, не трогая документы и настройки.';

  @override
  String tryOption(String RELEASE) {
    return 'Попробовать $RELEASE';
  }

  @override
  String tryDescription(String RELEASE) {
    return 'Вы можете попробовать $RELEASE без каких-либо изменений на вашем компьютере.';
  }

  @override
  String installOption(String RELEASE) {
    return 'Установить $RELEASE';
  }

  @override
  String installDescription(String RELEASE) {
    return 'Установить $RELEASE рядом (или вместо) вашей текущей операционной системы. Это не займёт много времени.';
  }

  @override
  String tryOrInstallReleaseNotesLabel(String url) {
    return 'Вы также можете прочитать <a href=\"$url\">заметки о выпуске</a>.';
  }

  @override
  String get rstTitle => 'Обнаружен RST';

  @override
  String get rstHeader => 'Для продолжения установки отключите RST';

  @override
  String get rstDisable =>
      'На вашем компьютере используется Intel RST (технология быстрого хранения). Вы можете отключить RST через:';

  @override
  String get rstDisableWindows =>
      'Windows, если у вас установлено несколько операционных систем, включая Windows';

  @override
  String get rstDisableBios => 'Настройки BIOS';

  @override
  String rstInstructions(String url) {
    return 'Для получения справки отсканируйте QR-код на другом устройстве или посетите: <a href=\"https://$url\">$url</a>';
  }

  @override
  String get configureSecureBootTitle => 'Настройте Secure Boot';

  @override
  String get configureSecureBootDescription =>
      'Вы выбрали установку стороннего драйвера. Для этого необходимо отключить Secure Boot.\nДля этого вам нужно сейчас выбрать ключ безопасности и ввести его при перезагрузке системы.';

  @override
  String get configureSecureBootOption => 'Настроить Secure Boot';

  @override
  String get chooseSecurityKey => 'Выберите ключ безопасности';

  @override
  String get confirmSecurityKey => 'Подтвердите ключ безопасности';

  @override
  String get dontInstallDriverSoftwareNow => 'Пока не устанавливать драйверы';

  @override
  String get dontInstallDriverSoftwareNowDescription =>
      'Вы можете установить их позже в приложении «Программы и обновления».';

  @override
  String get configureSecureBootSecurityKeyRequired =>
      'Требуется ключ безопасности';

  @override
  String get secureBootSecurityKeysDontMatch =>
      'Ключи безопасности не совпадают';

  @override
  String get showSecurityKey => 'Показать';

  @override
  String get hideSecurityKey => 'Скрыть';

  @override
  String get updatesOtherSoftwarePageTitle => 'Приложения';

  @override
  String get updatesOtherSoftwarePageDescription =>
      'Какие приложения хотели бы установить для начала?';

  @override
  String get codecsAndDriversPageTitle => 'Оптимизируйте свой компьютер';

  @override
  String get codecsAndDriversPageDescription =>
      'Установить рекомендованное проприетарное ПО?';

  @override
  String codecsAndDriversPageBody(String DISTRO) {
    return 'По умолчанию $DISTRO поставляется без проприетарного программного обеспечения. Установка дополнительного ПО может повысить производительность компьютера.';
  }

  @override
  String get codecsAndDriversNvidiaNote => 'Обнаружена видеокарта NVIDIA';

  @override
  String get codecsAndDriversNvidiaBody =>
      'Для достижения максимальной производительности графических карт NVIDIA настоятельно рекомендуется установить доп. драйверы.';

  @override
  String get fullInstallationTitle => 'Расширенная установка';

  @override
  String get fullInstallationSubtitle =>
      'Удобный для работы в офлайн-режиме набор офисных программ, утилиты и веб-браузер.';

  @override
  String get minimalInstallationTitle => 'Стандартная установка';

  @override
  String get minimalInstallationSubtitle =>
      'Только некоторые инструменты, веб-браузер и базовые утилиты.';

  @override
  String get otherOptions => 'Другие опции';

  @override
  String get installThirdPartyTitle =>
      'Установка стороннего программного обеспечения для графики и Wi-Fi, а также дополнительные форматы мультимедиа';

  @override
  String get installThirdPartySubtitle =>
      'На это программное обеспечение распространяются условиями лицензии, содержащиеся в документации. Часть из них является проприетарной.';

  @override
  String get installDriversTitle =>
      'Установить ПО сторонних производителей для графики и Wi-Fi';

  @override
  String get installDriversSubtitle =>
      'Включая, но не ограничиваясь драйверами NVIDIA и другими подобными устройствами';

  @override
  String get installCodecsTitle =>
      'Загрузить и установить поддержку дополнительных медиаформатов';

  @override
  String get installCodecsSubtitle =>
      'Включая, но не ограничиваясь, MP3, MP4, MOV и подобными им';

  @override
  String get batteryWarning => 'Компьютер не подключён к источнику питания.';

  @override
  String get offlineWarning => 'Вы сейчас не в сети';

  @override
  String get choosePassphraseHeader => 'Создание парольной фразы';

  @override
  String get choosePassphraseBody =>
      'Каждый раз при включении компьютера вам нужно будет вводить свою парольную фразу. Эта парольная фраза отличается от вашего пароля пользователя.';

  @override
  String get choosePassphraseInfoHeader =>
      'Убедитесь, что вы сохранили свою парольную фразу';

  @override
  String get choosePassphraseInfoBody =>
      'Если вы потеряете её, то потеряете все свои данные.';

  @override
  String get chooseOptionalPassphraseInfoHeader =>
      'Храните парольную фразу и ключ восстановления в безопасном месте';

  @override
  String get chooseOptionalPassphraseInfoBody =>
      'Если потеряете парольную фразу, Вы потеряете все свои данные. Парольная фраза не заменяет ключ восстановления или пароль пользователя.';

  @override
  String get passphrasePageTitle => 'Шифрование';

  @override
  String get passphrasePageHeaderPassphrase =>
      'Установить парольную фразу шифрования';

  @override
  String get passphrasePageHeaderPin => 'Установить PIN-код шифрования';

  @override
  String get passphrasePageBodyPassphrase =>
      'Вам потребуется вводить парольную фразу каждый раз при запуске компьютера. Эта парольная фраза отличается от пароля пользователя. Вы сможете изменить её позже в Центре безопасности.';

  @override
  String get passphrasePageBodyPin =>
      'Вам потребуется вводить PIN-код каждый раз при включении компьютера. Этот PIN-код отличается от пароля пользователя. Вы сможете изменить его позже в Центре безопасности.';

  @override
  String get passphrasePageChoosePassphraseHint => 'Парольная фраза';

  @override
  String get passphrasePageConfirmPassphraseHint =>
      'Подтвердить парольную фразу';

  @override
  String get passphrasePageRequiredPassphrase => 'Требуется парольная фраза';

  @override
  String get passphrasePageMismatchPassphrase => 'Парольные фразы не совпадают';

  @override
  String get passphrasePageChoosePinHint => 'PIN';

  @override
  String get passphrasePageConfirmPinHint => 'Подтвердить PIN-код';

  @override
  String get passphrasePageRequiredPin => 'Требуется PIN-код';

  @override
  String get passphrasePageMismatchPin => 'PIN-коды не совпадают';

  @override
  String get passphraseTypePassphraseTileTitle =>
      'Требовать ввод парольной фразы при запуске';

  @override
  String get passphraseTypePassphraseTileSubTitle =>
      'Наиболее безопасно. Вам придётся вводить более длинную парольную фразу каждый раз при включении компьютера.';

  @override
  String get passphraseTypePinTileTitle =>
      'Требовать ввод PIN-кода при запуске';

  @override
  String get passphraseTypePinTileSubTitle =>
      'Наиболее безопасно. Вам придется вводить числовой PIN-код каждый раз при включении компьютера.';

  @override
  String get passphraseTypeNoneTileTitle => 'Разблокировать диск автоматически';

  @override
  String get passphraseTypePageHeader => 'Дополнительная безопасность';

  @override
  String get passphraseTypePageBody =>
      'По умолчанию диск будет автоматически разблокироваться при запуске. Вы также можете настроить дополнительные параметры для защиты своих данных.';

  @override
  String get passphraseTypePageBodyAuthRequired =>
      'Для аппаратного шифрования на этом компьютере требуется дополнительная защита.';

  @override
  String get passphrasePagePassphraseEntropyBelowMin =>
      'Слабая парольная фраза, сделайте её длиннее или сложнее';

  @override
  String get passphrasePagePassphraseEntropyBelowOptimal =>
      'Подходящая парольная фраза, но для большей безопасности можете сделать её длиннее или более сложной';

  @override
  String get passphrasePagePassphraseEntropyOptimal =>
      'Надежная парольная фраза';

  @override
  String get passphrasePagePinEntropyBelowMin =>
      'Слабый PIN-код, сделайте его длиннее или менее предсказуемым';

  @override
  String get passphrasePagePinEntropyBelowOptimal =>
      'Подходящий PIN-код, но для большей безопасности можете сделать его длиннее или менее предсказуемым';

  @override
  String get passphrasePagePinEntropyOptimal => 'PIN-код достаточно длинный';

  @override
  String get installationTypeTitle => 'Настройка диска';

  @override
  String installationTypeHeader(String DISTRO) {
    return 'Как Вы хотите установить $DISTRO?';
  }

  @override
  String installationTypeOSDetected(String os) {
    return 'На этом компьютере установлена операционная система $os. Что хотите сделать?';
  }

  @override
  String installationTypeDualOSDetected(String os1, String os2) {
    return 'На этом компьютере установлены $os1 и $os2. Что хотите сделать?';
  }

  @override
  String get installationTypeMultiOSDetected =>
      'На этом компьютере установлено несколько операционных систем. Что хотите сделать?';

  @override
  String get installationTypeNoOSDetected =>
      'На этом компьютере не обнаружено установленных операционных систем. Что хотите сделать?';

  @override
  String installationTypeErase(String DISTRO) {
    return 'Стереть диск и установить $DISTRO';
  }

  @override
  String get installationTypeEraseInfo =>
      'Будут удалены все данные и разделы на диске, в том числе операционные системы.';

  @override
  String get installationTypeAdvancedLabel => 'Дополнительные возможности';

  @override
  String get installationTypeAdvancedTitle => 'Файловая система и шифрование';

  @override
  String get installationTypeExperimental => 'Экспериментально';

  @override
  String get installationTypeNone => 'Без шифрования';

  @override
  String get installationTypeNoneInfo =>
      'Стандартная файловая система без шифрования.';

  @override
  String get installationTypeNoneSelected => 'Ничего не выбрано';

  @override
  String get installationTypeLVM => 'Использовать LVM без шифрования';

  @override
  String get installationTypeLVMSelected => 'Выбран LVM';

  @override
  String get installationTypeLVMEncryption =>
      'Использовать шифрование с паролем';

  @override
  String installationTypeLVMEncryptionInfoResolute(String advancedHint) {
    return 'Вам нужно будет вводить пароль каждый раз при включении компьютера. $advancedHint';
  }

  @override
  String get installationTypeLVMEncryptionInfo2 =>
      'Эта опция использует LVM с шифрованием LUKS.';

  @override
  String get installationTypeLVMEncryptionSelected =>
      'LVM и шифрование выбраны';

  @override
  String get installationTypeEncryptInfo =>
      'На следующем шаге выберите ключ безопасности.';

  @override
  String get installationTypeZFS => 'Использовать ZFS без шифрования';

  @override
  String get installationTypeZFSEncryption =>
      'Зашифровать с паролем, используя ZFS';

  @override
  String get installationTypeZFSEncryptionInfo =>
      'Встроенное шифрование с помощью ZFS. Вам нужно будет вводить кодовую фразу каждый раз при включении компьютера.';

  @override
  String get installationTypeZFSSelected => 'Выбрана ZFS';

  @override
  String get installationTypeZFSEncryptionSelected =>
      'Выбраны ZFS и шифрование';

  @override
  String get installationTypeTPM => 'Использовать аппаратное шифрование диска';

  @override
  String get installationTypeTPMInfoResolute =>
      'Диск будет автоматически разблокирован во время запуска.';

  @override
  String get installationTypeTPMInfoUnavailable =>
      'Недоступно на этом компьютере.';

  @override
  String get installationTypeTPMSelected => 'TPM выбран';

  @override
  String installationTypeReinstall(String os) {
    return 'Удалить $os и переустановить';
  }

  @override
  String installationTypeReinstallWarning(String color, String os) {
    return '<font color=\"$color\">Внимание:</font> При этом будут удалены все имевшиеся в $os программы, документы, фото, музыка и другие файлы.';
  }

  @override
  String installationTypeAlongside(String product, String os) {
    return 'Установить $product вместе с $os';
  }

  @override
  String installationTypeAlongsideDual(String product, String os1, String os2) {
    return 'Установить $product вместе с $os1 и $os2';
  }

  @override
  String installationTypeAlongsideMulti(String product) {
    return 'Установить $product вместе с другими установленными системами';
  }

  @override
  String installationTypeAlongsideUnknown(String product) {
    return 'Установить $product рядом с другими разделами';
  }

  @override
  String installationTypeAlongsideInfo(String product) {
    return 'Выберите раздел для выделения места под $product. Вы сможете выбирать операционную систему во время загрузки.';
  }

  @override
  String installationTypeEraseAndInstall(String os, String product) {
    return 'Стереть $os и установить $product';
  }

  @override
  String installationTypeEraseAndInstallInfo(String os) {
    return 'Будут навсегда удалены все данные с существующей системы $os.';
  }

  @override
  String get installationTypeManual => 'Ручная установка';

  @override
  String installationTypeManualInfo(String DISTRO) {
    return 'Для опытных пользователей, которым требуется особая настройка дисков.';
  }

  @override
  String selectGuidedStoragePageTitle(String DISTRO) {
    return 'Стереть диск и установить $DISTRO';
  }

  @override
  String get selectGuidedStorageInfo => 'Начните с нуля на выбранном диске.';

  @override
  String get selectGuidedStorageDriveDropdownLabel => 'Выберите диск:';

  @override
  String get selectGuidedStoragePartitionDropdownLabel => 'Выберите раздел:';

  @override
  String get selectGuidedStorageInfoLabel => 'Диск будет использован целиком:';

  @override
  String get selectGuidedStorageInstallNow => 'Установить сейчас';

  @override
  String guidedStoragePageHeader(String DISTRO) {
    return 'Выберите, куда установить $DISTRO';
  }

  @override
  String get installAlongsideSpaceDivider =>
      'Выделите место на диске, переместив разделитель:';

  @override
  String installAlongsideHiddenPartitions(int num, String url) {
    return '$num более мелких разделов скрыто, для большего контроля используйте <a href=\"$url\">расширенный инструмент для разбиения на разделы</a>';
  }

  @override
  String get installAlongsideResizePartition => 'Изменить размер раздела';

  @override
  String get installAlongsideAllocateSpace => 'Выделить место';

  @override
  String get installAlongsideFiles => 'Файлы';

  @override
  String get installAlongsidePartition => 'Раздел:';

  @override
  String get installAlongsideSize => 'Размер:';

  @override
  String get installAlongsideAvailable => 'Доступно:';

  @override
  String get allocateDiskSpace => 'Создание разделов вручную';

  @override
  String get allocateDiskSpaceInvalidMountPointSlash =>
      'Точки монтирования должны начинаться с «/»';

  @override
  String get allocateDiskSpaceInvalidMountPointSpace =>
      'Точки монтирования не могут содержать пробелы';

  @override
  String allocateDiskSpaceInvalidMountPointFormat(
      String mountpoint, String format) {
    return '$format не является поддерживаемой файловой системой для $mountpoint';
  }

  @override
  String get allocateDiskSpaceBootMustBeExt4 =>
      '/boot должна быть смонтирована на разделе ext4';

  @override
  String get allocateDiskSpaceBootMustBeExt4Info =>
      'Используйте раздел ext4 для / или создайте отдельный раздел ext4 для /boot';

  @override
  String get diskHeadersDevice => 'Устройство';

  @override
  String get diskHeadersType => 'Тип';

  @override
  String get diskHeadersMountPoint => 'Точка монтирования';

  @override
  String get diskHeadersSize => 'Размер';

  @override
  String get diskHeadersUsed => 'Использовано';

  @override
  String get diskHeadersSystem => 'Система';

  @override
  String get diskHeadersFormat => 'Формат';

  @override
  String get freeDiskSpace => 'Свободное место';

  @override
  String get newPartitionTable => 'Новая таблица разделов';

  @override
  String get newPartitionTableConfirmationTitle => 'Новый пустой раздел';

  @override
  String get newPartitionTableConfirmationMessage =>
      'Создание новой таблицы разделов на этом устройстве удалит все его текущие разделы. При необходимости эту операцию можно отменить.';

  @override
  String get tooManyPrimaryPartitions => 'Слишком много первичных разделов';

  @override
  String get partitionLimitReached => 'Достигнут предел';

  @override
  String get bootLoaderDevice => 'Устройство для установки загрузчика';

  @override
  String get partitionCreateTitle => 'Создать раздел';

  @override
  String get partitionEditTitle => 'Изменить раздел';

  @override
  String get partitionSizeLabel => 'Размер:';

  @override
  String get partitionTypeLabel => 'Тип нового раздела:';

  @override
  String get partitionTypePrimary => 'Первичный';

  @override
  String get partitionTypeLogical => 'Логический';

  @override
  String get partitionLocationLabel => 'Расположение нового раздела:';

  @override
  String get partitionLocationBeginning => 'Начало этого пространства';

  @override
  String get partitionLocationEnd => 'Конец этого пространства';

  @override
  String get partitionFormatLabel => 'Исп. как:';

  @override
  String get partitionFormatNone => 'Оставить неформатированным';

  @override
  String partitionFormatKeep(String format) {
    return 'Оставить в формате $format';
  }

  @override
  String get partitionErase => 'Форматировать раздел';

  @override
  String get partitionMountPointLabel => 'Точка монтирования:';

  @override
  String get confirmPageTitle => 'Всё готово к установке';

  @override
  String get confirmHeader => 'Просмотрите свой выбор';

  @override
  String get confirmDiskEncryptionLVM => 'LUKS (LVM)';

  @override
  String get confirmDiskEncryptionZFS => 'LUKS (ZFS)';

  @override
  String get confirmDiskEncryptionTPM => 'TPM';

  @override
  String get confirmDiskEncryptionNone => 'Нет';

  @override
  String get confirmDevicesTitle => 'Устройства';

  @override
  String get confirmEntryApplications => 'Приложения';

  @override
  String get confirmEntryDiskSetup => 'Тип установки';

  @override
  String get confirmEntryDiskEncryption => 'Шифрование дисков';

  @override
  String get confirmEntryInstallationDisk => 'Установочный диск';

  @override
  String get confirmEntryProprietarySoftware => 'Проприетарное ПО';

  @override
  String get confirmSectionGeneralTitle => 'Общие';

  @override
  String get confirmSectionSecurityAndMoreTitle => 'Безопасность и другое';

  @override
  String get confirmPartitionsTitle => 'Разделы';

  @override
  String get confirmPartitionTables =>
      'Изменены таблицы разделов на следующих устройствах:';

  @override
  String confirmPartitionTable(String serial, String path) {
    return '$serial ($path)';
  }

  @override
  String get confirmProprietarySoftwareCodecs => 'Кодеки';

  @override
  String get confirmProprietarySoftwareCodecsDrivers => 'Кодеки и драйверы';

  @override
  String get confirmProprietarySoftwareDrivers => 'Драйверы';

  @override
  String get confirmInstallButton => 'Установить';

  @override
  String get confirmTableErased => 'Очищено';

  @override
  String get confirmTableUnchanged => 'Без изменений';

  @override
  String confirmTableResized(String oldsize, String newsize) {
    return 'Размер изменён с $oldsize на $newsize';
  }

  @override
  String confirmTableCreatedFormattedMounted(String format, String mountpoint) {
    return 'Создан и отформатирован как $format, использован для $mountpoint';
  }

  @override
  String confirmTableFormattedMounted(String format, String mountpoint) {
    return 'Отформатирован как $format, использован для $mountpoint';
  }

  @override
  String confirmTableMounted(String mountpoint) {
    return 'Использован для $mountpoint';
  }

  @override
  String confirmTableFormatted(String format) {
    return 'Отформатирован как $format';
  }

  @override
  String get installationCompleteTitle => 'Установка завершена';

  @override
  String readyToUse(String system) {
    return '$system установлена и готова к использованию';
  }

  @override
  String rebootToConfigure(String system) {
    return '**$system** была скопирована на диск';
  }

  @override
  String restartInto(String system) {
    return 'Перезагрузка в $system';
  }

  @override
  String get restartWarningBody =>
      'Перезагрузите устройство, чтобы завершить установку, или продолжайте тестирование.\nЛюбые внесенные вами изменения не будут сохранены.';

  @override
  String get rebootToConfigureWarning =>
      'Чтобы продолжить процесс установки, необходимо перезагрузить компьютер.';

  @override
  String get shutdown => 'Выключить';

  @override
  String get restartNow => 'Перезагрузить';

  @override
  String get continueTesting => 'Продолжить тестирование';

  @override
  String get bitlockerInfoTitle => 'Обнаружен BitLocker';

  @override
  String get bitlockerInfoDescription =>
      'Один или несколько разделов зашифрованы с помощью Bitlocker.';

  @override
  String get bitlockerInfoDisable =>
      'Чтобы выполнить установку рядом с Windows, отключите в Windows функцию Bitlocker.';

  @override
  String get bitlockerInfoRecovery =>
      'Windows может запросить ключи восстановления во время загрузки после завершения установки.';

  @override
  String bitlockerInfoInstructions(String url) {
    return 'Инструкции можно найти в <a href=\"$url\">Руководстве по использованию BitLocker</a>.';
  }

  @override
  String get bitlockerWarningTitle =>
      'Без ключей восстановления BitLocker вы можете потерять все свои данные';

  @override
  String get restartComputer => 'Перезагрузить компьютер';

  @override
  String get restartComputerTitle => 'Перезагрузить компьютер?';

  @override
  String get restartInstaller => 'Перезапустить установку';

  @override
  String get restartIntoWindows => 'Перезагрузить в Windows';

  @override
  String get restartIntoWindowsTitle => 'Перезагрузить в Windows?';

  @override
  String restartIntoWindowsDescription(String DISTRO) {
    return 'Вы уверены, что хотите перезагрузить компьютер? Вам потребуется позже перезапустить установку $DISTRO, чтобы завершить установку $DISTRO.';
  }

  @override
  String installationSlidesTitle(String RELEASE) {
    return 'Добро пожаловать в $RELEASE';
  }

  @override
  String get installationSlidesAvailable => 'Доступно:';

  @override
  String get installationSlidesIncluded => 'Включено:';

  @override
  String get installationSlidesWelcomeTitle =>
      'Скорость, безопасность и новые функции';

  @override
  String installationSlidesWelcomeHeader(String DISTRO) {
    return 'Последняя версия $DISTRO делает использование вашего компьютера проще, чем когда-либо.';
  }

  @override
  String installationSlidesWelcomeBody(String RELEASE) {
    return 'Независимо от того, являетесь ли вы разработчиком, создателем, игроком или администратором, $RELEASE предлагает новые инструменты для повышения вашей производительности и опыта.';
  }

  @override
  String get installationSlidesSoftwareTitle => 'Все необходимые приложения';

  @override
  String installationSlidesSoftwareBody(String DISTRO) {
    return 'Устанавливайте, управляйте и обновляйте все свои приложения в Ubuntu Software, включая тысячи приложений из Snap Store и архива $DISTRO.';
  }

  @override
  String get installationSlidesDevelopmentTitle =>
      'Разрабатывайте с использованием лучшего из открытого исходного кода';

  @override
  String installationSlidesDevelopmentBody(String DISTRO, Object OS) {
    return '$DISTRO - это идеальная рабочая станция для разработки приложений и веб-приложений, data science и AI/ML, а также devops и администрирования. Каждый выпуск $DISTRO включает новейшие инструментальные цепочки и поддерживает все основные IDE.';
  }

  @override
  String get installationSlidesCreativityTitle => 'Повышайте свою креативность';

  @override
  String installationSlidesCreativityBody(String DISTRO) {
    return 'Если вы аниматор, дизайнер, создатель видео или разработчик игр, вам будет легко перенести свои рабочие процессы в $DISTRO благодаря поддержке программного обеспечения и приложений с открытым исходным кодом и промышленных стандартов.';
  }

  @override
  String get installationSlidesGamingTitle => 'Отлично подходит для игр';

  @override
  String installationSlidesGamingBody(String DISTRO) {
    return '$DISTRO поддерживает последние версии драйверов NVIDIA и Mesa для повышения производительности и совместимости. Тысячи игр для Windows отлично воспроизводятся на $DISTRO через такие приложения, как Steam, без дополнительной настройки.';
  }

  @override
  String get installationSlidesSecurityTitle =>
      'Конфиденциальность и безопасность';

  @override
  String installationSlidesSecurityBody(String DISTRO) {
    return '$DISTRO предоставляет все инструменты, необходимые для обеспечения конфиденциальности и безопасности в Интернете. Благодаря встроенному брандмауэру и поддержке VPN, а также множеству приложений, ориентированных на конфиденциальность, вы полностью контролируете свои данные.';
  }

  @override
  String installationSlidesSecurityLts(String DISTRO) {
    return 'Все выпуски $DISTRO LTS предоставляют исправления безопасности в течение пяти лет, которые могут быть продлены до десяти лет с подпиской Ubuntu Pro.';
  }

  @override
  String get installationSlidesProductivityTitle =>
      'Повысьте свою производительность';

  @override
  String installationSlidesProductivityBody(String DISTRO) {
    return '$DISTRO Рабочий стол включает LibreOffice, набор совместимых с Microsoft Office приложений с открытым исходным кодом для работы с документами, электронными таблицами и презентациями. Также доступны популярные инструменты для совместной работы.';
  }

  @override
  String get installationSlidesAccessibilityTitle => 'Доступна для каждого';

  @override
  String installationSlidesAccessibilityBody(String DISTRO) {
    return 'В основе философии $DISTRO лежит убеждение в том, что компьютер - для всех. Благодаря расширенным инструментам доступности и возможности изменения языка, цветов и размера текста, $DISTRO делает работу с компьютером простой - где бы и кем бы вы ни были.';
  }

  @override
  String get installationSlidesAccessibilityOrca =>
      'Программа чтения с экрана Orca';

  @override
  String get installationSlidesAccessibilityLanguages => 'Языковая поддержка';

  @override
  String get installationSlidesSupportTitle => 'Помощь и поддержка';

  @override
  String installationSlidesSupportHeader(String DISTRO) {
    return 'Официальная документация $DISTRO доступна как в Интернете, так и через значок справки в док-панели.';
  }

  @override
  String get installationSlidesSupportCommunity =>
      'Ask Ubuntu охватывает ряд вопросов и ответов, а Ubuntu Discourse содержит руководства и обсуждения для новых и опытных пользователей.';

  @override
  String get installationSlidesSupportEnterprise =>
      'Для корпоративных пользователей Canonical предоставляет коммерческую поддержку, чтобы упростить внедрение и безопасное управление Ubuntu на рабочем месте.';

  @override
  String get installationSlidesSupportResources => 'Полезные ресурсы:';

  @override
  String get installationSlidesSupportDocumentation =>
      'Официальная документация';

  @override
  String get installationSlidesSupportUbuntuPro =>
      'Поддержка корпоративных пользователей в режиме 24/7 в Ubuntu Pro';

  @override
  String get nextSlideSemanticLabel => 'Следующий слайд';

  @override
  String get previousSlideSemanticLabel => 'Предыдущий слайд';

  @override
  String get playSlideshowSemanticLabel => 'Начать показ слайдов';

  @override
  String get pauseSlideshowSemanticLabel => 'Приостановить показ слайдов';

  @override
  String get toggleLogsSemanticLabel => 'Включить ведение журнала установки';

  @override
  String get copyingFiles => 'Копирование файлов…';

  @override
  String get installingSystem => 'Установка системы…';

  @override
  String get configuringSystem => 'Настройка системы…';

  @override
  String get installationFailed => 'Ошибка установки';

  @override
  String get notEnoughDiskSpaceTitle => 'Недостаточно места на диске';

  @override
  String notEnoughDiskSpaceUbuntu(String DISTRO) {
    return 'Недостаточно места на диске для установки $DISTRO';
  }

  @override
  String notEnoughDiskSpaceBody(String DISTRO) {
    return 'На выбранном диске недостаточно места для установки $DISTRO. Выйдите из программы установки и освободите место, или выберите другой диск.';
  }

  @override
  String get notEnoughDiskSpaceAvailable => 'Доступно:';

  @override
  String get notEnoughDiskSpaceRequired => 'Требуется:';

  @override
  String get refreshPageTitle => 'Доступно обновление';

  @override
  String get refreshHeader => 'Доступно обновление для программы установки';

  @override
  String get refreshUpdateNow => 'Обновить сейчас';

  @override
  String get refreshInfo =>
      'Выполните обновление, чтобы повысить надёжность и расширить возможности.';

  @override
  String get refreshReady => 'Обновление готово';

  @override
  String refreshCurrent(String snap, String version) {
    return 'Текущей версией $snap является $version.';
  }

  @override
  String refreshInstall(String version) {
    return 'Обновить до версии $version';
  }

  @override
  String refreshUpToDate(String version) {
    return 'Текущая версия ($version) является последней.';
  }

  @override
  String refreshUpdating(String snap) {
    return 'Обновление $snap…';
  }

  @override
  String get refreshRestart =>
      'Закройте и перезапустите установщик, чтобы продолжить';

  @override
  String get refreshCloseLabel => 'Закрыть установщик';

  @override
  String refreshSnapPrerequisites(String snap) {
    return 'Обеспечение предварительных условий $snap...';
  }

  @override
  String refreshSnapRefresh(String snap) {
    return 'Обновление данных $snap…';
  }

  @override
  String refreshSnapCheckRerefresh(String snap) {
    return 'Проверка обновления данных $snap…';
  }

  @override
  String refreshSnapPrepare(String snap) {
    return 'Подготовка $snap…';
  }

  @override
  String refreshSnapDownload(String snap) {
    return 'Скачивание $snap…';
  }

  @override
  String refreshSnapValidate(String snap) {
    return 'Проверка $snap…';
  }

  @override
  String refreshSnapMount(String snap) {
    return 'Монтирование $snap…';
  }

  @override
  String refreshSnapStopServices(String snap) {
    return 'Остановка сервисов $snap…';
  }

  @override
  String refreshSnapRemoveAliases(String snap) {
    return 'Удаление псевдонимов $snap...';
  }

  @override
  String refreshSnapUnlink(String snap) {
    return 'Отсоединение $snap...';
  }

  @override
  String refreshSnapUpdateAssets(String snap) {
    return 'Обновление ассетов $snap…';
  }

  @override
  String refreshSnapUpdateKernelCommandLine(String snap) {
    return 'Обновление командной строки ядра $snap...';
  }

  @override
  String refreshSnapCopyData(String snap) {
    return 'Копирование данных $snap…';
  }

  @override
  String refreshSnapSetupProfiles(String snap) {
    return 'Настройка профилей безопасности $snap…';
  }

  @override
  String refreshSnapLink(String snap) {
    return 'Соединение $snap…';
  }

  @override
  String refreshSnapAutoConnect(String snap) {
    return 'Подключение разъёмов и слотов $snap...';
  }

  @override
  String refreshSnapSetAutoAliases(String snap) {
    return 'Настройка автоматических псевдонимов $snap...';
  }

  @override
  String refreshSnapSetupAliases(String snap) {
    return 'Настройка псевдонимов $snap...';
  }

  @override
  String refreshSnapStartServices(String snap) {
    return 'Запуск сервисов $snap…';
  }

  @override
  String refreshSnapCleanup(String snap) {
    return 'Очистка $snap…';
  }

  @override
  String get recoveryKeyTitle => 'Ключ восстановления';

  @override
  String get recoveryKeyTitleBadgeLabel => 'Важное';

  @override
  String get recoveryKeyHeader => 'Сохраните ключ восстановления';

  @override
  String get recoveryKeyInfoHeader =>
      'Без ключа восстановления Вы можете потерять все свои данные';

  @override
  String get recoveryKeyTextFieldLabel => 'Ключ восстановления';

  @override
  String get recoveryKeyStorageAdvice =>
      'Вам нужно будет предоставить этот ключ восстановления, если во время запуска не удаётся провести расшифровку. Без ключа вы потеряете доступ ко всем своим данным. Сохраните его в безопасном месте, например, в менеджере паролей.';

  @override
  String get recoveryKeyConfirmation =>
      'Ключ восстановления сохранён в безопасном месте';

  @override
  String get recoveryKeyLinkLabel => 'Подробнее';

  @override
  String get recoveryKeySaveToFileLabel => 'Сохранить в файл';

  @override
  String get recoveryKeyShowQrCodeLabel => 'Показать QR-код';

  @override
  String recoveryKeyQrDialogTitle(String DISTRO) {
    return '$DISTRO Desktop - Ключ восстановления';
  }

  @override
  String get recoveryKeyQrDialogBody =>
      'Отсканируйте QR-код, чтобы скопировать ключ восстановления и сохранить его в безопасном месте, например, в менеджере паролей. Также вы можете сделать фотографию и использовать её позже.';

  @override
  String get recoveryKeyClipboardNotifiaction => 'Скопировано в буфер обмена';

  @override
  String get recoveryKeyExceptionFileSystemTitle =>
      'Файл ключа восстановления не сохранён';

  @override
  String get recoveryKeyExceptionDisallowedPathTitle =>
      'Файл ключа восстановления не может быть сохранён во временном месте';

  @override
  String get recoveryKeyExceptionUnknownTitle => 'Неизвестная ошибка';

  @override
  String get recoveryKeyExceptionFileSystemBody =>
      'У вас нет разрешения на запись в эту папку. Попробуйте другое место или воспользуйтесь другим способом.';

  @override
  String get recoveryKeyExceptionDisallowedPathBody =>
      'Попробуйте иное место, например съёмный диск, или воспользуйтесь другим способом.';

  @override
  String get recoveryKeyFilePickerTitle =>
      'Сохранить файл ключа восстановления';

  @override
  String get recoveryKeyFilePickerFilter => 'Текстовые файлы';

  @override
  String landscapeMagicAttachInstructions(String url) {
    return 'Отсканируйте QR-код или введите код ниже на сайте <a href=\"https://$url\">$url</a>';
  }

  @override
  String get landscapePageTitle => 'Автоматическая установка';

  @override
  String get landscapeHeader => 'Войдите в систему, чтобы узнать о Landscape';

  @override
  String get landscapeDomainHeader => 'Введите домен Landscape (FQDN)';

  @override
  String get landscapeDomainHintText => 'Домен Landscape (FQDN)';

  @override
  String get landscapeDomainInstructions =>
      'Укажите домен Landscape вашей организации для входа в систему и получения файла автоматической установки. FQDN можно получить в службе технической поддержки.';

  @override
  String get landscapeDomainTextField => 'Домен Landscape (FQDN)';

  @override
  String get next => 'Следующий';

  @override
  String get landscapeDomainInvalidDomainWarning =>
      'Неверный домен, проверьте или обратитесь в службу технической поддержки';

  @override
  String get landscapeDomainNoInternetTitleWarning =>
      'Подключитесь к Интернету, чтобы продолжить';

  @override
  String get landscapeDomainNoInternetDescriptionWarning =>
      'Интернет необходим для получения файла автоустановки из Landscape';

  @override
  String get landscapeCodeExpiredWarning =>
      'Код устарел, пожалуйста, попробуйте ещё раз';

  @override
  String get landscapeLoginFailedWarning =>
      'Вход в систему не удался, попробуйте ещё раз';

  @override
  String get landscapeErrorPageTitle =>
      'Автоматическая установка недоступна для вашей учётной записи';

  @override
  String get landscapeErrorPageBody =>
      'Обратитесь в службу технической поддержки или попробуйте другой вариант установки.';

  @override
  String landscapeErrorPageCode(String code) {
    return 'Код ошибки: $code';
  }

  @override
  String get landscapeConfirmPageSuccessInfoTitle =>
      'Ubuntu будет установлена с конфигурацией, предоставленной вашей организацией';

  @override
  String get landscapeConfirmPageSuccessInfoContent =>
      'Ниже вы можете просмотреть файл автоматической установки, импортированный из Landscape.';

  @override
  String get successIconSemanticLabel => 'Успех';

  @override
  String get errorIconSemanticLabel => 'Ошибка';

  @override
  String get closeIconSemanticLabel => 'Закрыть';

  @override
  String get maximizeIconSemanticLabel => 'Развернуть';

  @override
  String get minimizeIconSemanticLabel => 'Свернуть';

  @override
  String get tpmActionPageTitle => 'Не удалось включить аппаратное шифрование';

  @override
  String get tpmActionPageTitleActionable =>
      'Возникла проблема с аппаратным шифрованием';

  @override
  String get tpmActionBadgeLabel => 'Требуется действие';

  @override
  String get tpmActionDetailsLabel => 'Технические сведения';

  @override
  String get tpmActionConfirmLabel => 'Подтвердить';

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
      'Подробнее об аппаратном шифровании';

  @override
  String get tpmActionErrorSupportLabel =>
      'Попробуйте следующие решения, обратитесь в службу IT-поддержки или выберите другой метод шифрования.';

  @override
  String get tpmActionErrorSupportSingleLabel =>
      'Попробуйте приведенное ниже решение, обратитесь в службу IT-поддержки или выберите другой метод шифрования.';

  @override
  String get tpmActionErrorSupportNoActionLabel =>
      'Обратитесь в службу IT-поддержки или выберите другой метод шифрования.';

  @override
  String get tpmActionErrorKindInternal => 'Внутренняя ошибка.';

  @override
  String get tpmActionErrorKindShutdownRequired =>
      'Необходимо выключить устройство.';

  @override
  String get tpmActionErrorKindRebootRequired => 'Необходима перезагрузка.';

  @override
  String get tpmActionErrorKindUnexpectedAction => 'Неожиданное действие.';

  @override
  String get tpmActionErrorKindMissingArgument => 'Отсутствует аргумент.';

  @override
  String get tpmActionErrorKindInvalidArgument => 'Недопустимый аргумент.';

  @override
  String get tpmActionErrorKindActionFailed => 'Действие не выполнено.';

  @override
  String get tpmActionErrorKindRunningInVm =>
      'Текущая среда является виртуальной машиной.';

  @override
  String get tpmActionErrorKindSystemNotEfi =>
      'На этом компьютере установлена устаревшая версия прошивки (legacy BIOS), которая несовместима с данным методом шифрования.';

  @override
  String get tpmActionErrorKindEfiVariableAccess =>
      'В прошивке этого компьютера обнаружена проблема.';

  @override
  String get tpmActionErrorKindNoSuitableTpm2Device =>
      'На этом компьютере отсутствует необходимое аппаратное обеспечение безопасности (TPM 2.0) для данного метода шифрования.';

  @override
  String get tpmActionErrorKindTpmDeviceDisabled =>
      'Модуль TPM на этом компьютере отключен.';

  @override
  String get tpmActionErrorKindTpmHierarchiesOwned =>
      'Модуль TPM этого компьютера уже используется другой системой или приложением.';

  @override
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut =>
      'Модуль TPM этого компьютера в настоящее время заблокирован.';

  @override
  String get tpmActionErrorKindInsufficientTpmStorage =>
      'В модуле TPM этого компьютера недостаточно свободного места.';

  @override
  String get tpmActionErrorKindUnsupportedPlatform =>
      'Этот компьютер не поддерживает аппаратное шифрование.';

  @override
  String get tpmActionErrorKindUefiDebuggingEnabled => 'Включена отладка UEFI.';

  @override
  String get tpmActionErrorKindInsufficientDmaProtection =>
      'В этом компьютере отсутствует необходимая функция безопасности (защита DMA).';

  @override
  String get tpmActionErrorKindNoKernelIommu =>
      'На этом компьютере отсутствует необходимая функция безопасности (IOMMU).';

  @override
  String get tpmActionErrorKindHostSecurity =>
      'Проблема с конфигурацией безопасности этого компьютера.';

  @override
  String get tpmActionErrorKindSysPrepApplicationsPresent =>
      'При запуске системы загружается другое ПО, которое может препятствовать безопасному соединению с модулем TPM компьютера.';

  @override
  String get tpmActionErrorKindAbsolutePresent =>
      'Модуль Absolute Persistence включен на этом компьютере.';

  @override
  String get tpmActionErrorKindInvalidSecureBootMode =>
      'Безопасная загрузка отключена на этом компьютере или не настроена в режиме «развернуто».';

  @override
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected =>
      'Некоторые сертификаты, подтверждающие ПО на этом компьютере, устарели или используют слабую защиту.';

  @override
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests =>
      'Этот компьютер использует ручной список разрешенных программ для проверки ПО при запуске.';

  @override
  String get tpmActionErrorKindAddonDriversPresent =>
      'Присутствуют доп. драйверы.';

  @override
  String get tpmActionErrorKindNoHardwareRootOfTrust =>
      'На этом компьютере отсутствует необходимая функция безопасности (аппаратный корень доверия).';

  @override
  String get tpmActionErrorKindGenericTpm =>
      'Проблема с модулем TPM этого компьютера.';

  @override
  String get tpmActionErrorKindGenericFirmware =>
      'В прошивке этого компьютера обнаружена проблема.';

  @override
  String get tpmActionFixActionReboot => 'Перезагрузить';

  @override
  String get tpmActionFixActionShutdown => 'Выключить';

  @override
  String get tpmActionFixActionRebootToFwSettings =>
      'Перезагрузить в настройки прошивки';

  @override
  String get tpmActionFixActionRebootToFwSettingsInstructions =>
      'Если настройки прошивки не загружаются автоматически, перезапустите компьютер и несколько раз нажмите клавишу настроек во время запуска (обычно F2, F10 или Delete).';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection =>
      'Включить защиту DMA вручную';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage =>
      'Очистить TPM вручную';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode =>
      'Включить безопасную загрузку вручную';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu =>
      'Включить IOMMU вручную';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank =>
      'Включить банки PCR вручную';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled =>
      'Включить TPM вручную';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut =>
      'Очистить TPM вручную';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned =>
      'Очистить TPM вручную';

  @override
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent =>
      'Отключить модуль Absolute Persistence вручную';

  @override
  String get tpmActionFixActionContactOem => 'Связаться с OEM';

  @override
  String get tpmActionFixActionContactOsVendor => 'Связаться с поставщиком ОС';

  @override
  String get tpmActionFixActionEnableTpmViaFirmware =>
      'Включить TPM при перезапуске';

  @override
  String get tpmActionFixActionEnableAndClearTpmViaFirmware =>
      'Включить и очистить TPM при перезапуске';

  @override
  String get tpmActionFixActionClearTpmViaFirmware =>
      'Очистить TPM при перезапуске';

  @override
  String get tpmActionFixActionClearTpm => 'Очистить TPM';

  @override
  String get tpmActionFixActionProceed => 'Игнорировать';

  @override
  String get tpmActionFixActionRebootDescription =>
      'Перезагрузите компьютер, чтобы завершить предыдущие действия.';

  @override
  String get tpmActionFixActionRebootTpmDeviceFailureDescription =>
      'Перезагрузка компьютера может решить проблему.';

  @override
  String get tpmActionFixActionShutdownDescription =>
      'Выключите компьютер, чтобы завершить предыдущие действия.';

  @override
  String get tpmActionFixActionRebootToFwSettingsDescription =>
      'Это можно сделать в настройках прошивки компьютера.';

  @override
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription =>
      'Вы можете сделать это в настройках прошивки компьютера. Обратитесь к документации поставщика процессора за инструкциями.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint =>
      'Убедитесь, что режим безопасной загрузки установлен на «развернуто».';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint =>
      'Эта функция может называться «Технология виртуализации», «VT-d» или «AMD-Vi».';

  @override
  String get tpmActionFixActionProceedDescription =>
      'Игнорирование этой проблемы может привести к снижению безопасности установки.';

  @override
  String get tpmActionRestartLabel => 'Перезагрузить';

  @override
  String get tpmActionRestartAndEnableTpmLabel =>
      'Перезагрузить и включить TPM';

  @override
  String get tpmActionRestartAndClearTpmLabel => 'Перезагрузить и очистить TPM';

  @override
  String get tpmActionIgnoreAndContinueLabel => 'Игнорировать и продолжить';

  @override
  String get tpmActionFixActionClearTpmWarningTitle =>
      'Очистка TPM приведёт к удалению всех ключей шифрования';

  @override
  String get tpmActionFixActionClearTpmWarningBody =>
      'Вы лишитесь доступа ко всем данным на зашифрованных дисках, для которых у Вас нет ключей восстановления. Кроме того, это приведет к сбою других функций, зависящих от модуля TPM, таких как аутентификация и сертификаты.';

  @override
  String get tpmActionFixActionClearTpmConfirmationLabel =>
      'Я понимаю последствия очистки TPM';

  @override
  String get tpmActionFixActionCaveatConfirm =>
      'При перезапуске может быть предложено подтвердить это действие.';

  @override
  String get tpmActionFixActionCaveatRetry =>
      'Затем вам нужно будет начать установку заново.';

  @override
  String get tpmActionErrorTitle => 'Это решение не сработало';

  @override
  String get tpmActionErrorDescription =>
      'Попробуйте другое решение или обратитесь в службу IT-поддержки.';

  @override
  String get installationLogSemanticLabel => 'Журнал установки';

  @override
  String get manualPartitioningWarningBody =>
      'Попробуйте что-нибудь еще. Вы также можете <a href=\"\">отправить отчет об ошибке</a>.';

  @override
  String get manualPartitioningBootMustBeExt4WarningTitle =>
      '/boot должна быть смонтирована на раздел ext4';

  @override
  String get manualPartitioningBootMustBeExt4WarningBody =>
      'Используйте раздел ext4 для / или создайте отдельный раздел ext4 для /boot';

  @override
  String stepIndicatorLabel(int CURRENT_STEP, int TOTAL_STEPS) {
    return 'Шаг $CURRENT_STEP из $TOTAL_STEPS';
  }
}
