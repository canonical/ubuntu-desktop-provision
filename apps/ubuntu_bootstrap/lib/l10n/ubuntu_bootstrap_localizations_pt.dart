// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'ubuntu_bootstrap_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class UbuntuBootstrapLocalizationsPt extends UbuntuBootstrapLocalizations {
  UbuntuBootstrapLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Instalador do Ubuntu Desktop';

  @override
  String windowTitle(String RELEASE) {
    return 'Instalar o $RELEASE';
  }

  @override
  String get autoinstallDirectTitle => 'Instalação automatizada';

  @override
  String get autoinstallDirectHeader =>
      'Importar ficheiro de instalação automática';

  @override
  String get autoinstallDirectUrlLabel =>
      'Pode inserir o URL de um ficheiro de instalação automática:';

  @override
  String get autoinstallDirectFileLabel => 'Ou selecionar um ficheiro local:';

  @override
  String get autoinstallDirectFileButtonLabel => 'Selecionar ficheiro...';

  @override
  String get autoinstallDirectFileClearButtonLabel => 'Limpar ficheiro';

  @override
  String get autoinstallDirectFilePickerTitle => 'Escolher ficheiro';

  @override
  String get autoinstallDirectFilePickerFilterLabel => 'Ficheiros YAML';

  @override
  String get autoinstallDirectImportButtonLabel => 'Importar';

  @override
  String get autoinstallDirectErrorNetworkTitle =>
      'Autoinstall file is not reachable';

  @override
  String get autoinstallDirectErrorNetworkBody =>
      'Check the URL is correct, test your internet connection, or try later.';

  @override
  String get autoinstallDirectErrorInvalidUrlTitle => 'URL inválido';

  @override
  String get autoinstallDirectErrorInvalidUrlBody =>
      'Check the URL is correct or select a local file.';

  @override
  String get autoinstallDirectErrorInvalidContentTitle =>
      'Invalid autoinstall file';

  @override
  String get autoinstallDirectErrorInvalidContentBody =>
      'Check the file or provide a different one.';

  @override
  String get autoinstallDirectErrorFileSystemTitle =>
      'Autoinstall file is not readable';

  @override
  String get autoinstallDirectErrorFileSystemBody =>
      'Check your permissions or provide a different file.';

  @override
  String get autoinstallDirectErrorUnkownTitle => 'Erro desconhecido';

  @override
  String get autoinstallTitle => 'Tipo de instalação';

  @override
  String autoinstallHeader(String DISTRO) {
    return 'Como gostaria de instalar o $DISTRO?';
  }

  @override
  String get autoinstallInstructions =>
      'Introduza o URL autoinstall.yaml ou a localização do ficheiro local:';

  @override
  String get autoinstallInteractiveOption => 'Instalação interativa';

  @override
  String get autoinstallInteractiveDescription =>
      'Para os utilizadores que pretendem ser guiados passo a passo durante a instalação.';

  @override
  String get autoinstallDirectOption => 'Automated with autoinstall file';

  @override
  String get autoinstallDirectDescription =>
      'For advanced users who have an autoinstall.yaml for consistent and repeatable system setups.';

  @override
  String get autoinstallLandscapeOption => 'Automated with Landscape';

  @override
  String get autoinstallLandscapeDescription =>
      'For users in organizations that provide an autoinstall file via Landscape.';

  @override
  String get autoinstallErrorMessage =>
      'A command in the autoinstall file failed to run during installation.';

  @override
  String get autoinstallGenericErrorMessage =>
      'Installation cannot continue with the provided autoinstall file.';

  @override
  String get autoinstallValidationErrorMessage =>
      'There is an issue with the provided autoinstall file.';

  @override
  String get autoinstallCloudInitSchemaValidationErrorMessage =>
      'There is an issue with the cloud-init user data provided in the autoinstall file.';

  @override
  String get autoinstallErrorInstructions =>
      'You will need to restart the installation. Check the autoinstall file, choose a different installation type, or contact your IT support.';

  @override
  String get changeButtonText => 'Alterar';

  @override
  String get quitButtonText => 'Sair da instalação';

  @override
  String loadingPageTitle(String DISTRO) {
    return 'Bem-vindo ao $DISTRO';
  }

  @override
  String loadingHeader(String DISTRO) {
    return 'A preparar o $DISTRO…';
  }

  @override
  String get warningLabel => 'Aviso:';

  @override
  String tryOrInstallTitle(String DISTRO) {
    return 'Experimentar ou instalar o $DISTRO';
  }

  @override
  String tryOrInstallHeader(String DISTRO) {
    return 'O que é que quer fazer com o $DISTRO?';
  }

  @override
  String get tryOrInstallRepairOption => 'Reparar instalação';

  @override
  String get tryOrInstallRepairDescription =>
      'A reparação reinstalará todos os softwares instalados sem alterar documentos ou definições.';

  @override
  String tryOption(String RELEASE) {
    return 'Experimentar o $RELEASE';
  }

  @override
  String tryDescription(String RELEASE) {
    return 'Pode experimentar o $RELEASE sem precisar de fazer qualquer alteração no seu computador.';
  }

  @override
  String installOption(String RELEASE) {
    return 'Instalar o $RELEASE';
  }

  @override
  String installDescription(String RELEASE) {
    return 'Instalar o $RELEASE ao lado do (ou em substituição ao) seu sistema operativo atual. Isto não deve demorar muito.';
  }

  @override
  String tryOrInstallReleaseNotesLabel(String url) {
    return 'Talvez queira ler as <a href=\"$url\">notas de lançamento</a>.';
  }

  @override
  String get rstTitle => 'RST detetado';

  @override
  String get rstHeader => 'Deve desativar RST para continuar a instalação';

  @override
  String get rstDisable =>
      'Your computer uses Intel RST (Rapid Storage Technology). You can disable RST either in:';

  @override
  String get rstDisableWindows =>
      'Windows, if you are using a dual boot setup with Windows';

  @override
  String get rstDisableBios => 'As definições da BIOS';

  @override
  String rstInstructions(String url) {
    return 'Para instruções, digitalize o código QR noutro dispositivo ou visite: <a href=\"https://$url\">$url</a>';
  }

  @override
  String get configureSecureBootTitle => 'Configurar o Arranque Seguro';

  @override
  String get configureSecureBootDescription =>
      'Optou por instalar controladores de terceiros. Isto requer desativar o Arranque Seguro.\nPara isso, é preciso escolher uma chave de segurança agora e entrar com ela quando o sistema reiniciar.';

  @override
  String get configureSecureBootOption => 'Configurar o Arranque Seguro';

  @override
  String get chooseSecurityKey => 'Escolha uma chave de segurança';

  @override
  String get confirmSecurityKey => 'Confirme a chave de segurança';

  @override
  String get dontInstallDriverSoftwareNow =>
      'Não instalar os controladores por agora';

  @override
  String get dontInstallDriverSoftwareNowDescription =>
      'Pode instalar mais tarde em \"Programas e Atualizações\".';

  @override
  String get configureSecureBootSecurityKeyRequired =>
      'O código de segurança é obrigatório';

  @override
  String get secureBootSecurityKeysDontMatch =>
      'Os códigos de segurança não coincidem';

  @override
  String get showSecurityKey => 'Mostrar';

  @override
  String get hideSecurityKey => 'Ocultar';

  @override
  String get updatesOtherSoftwarePageTitle => 'Aplicações';

  @override
  String get updatesOtherSoftwarePageDescription =>
      'Que aplicações gostaria de instalar para começar?';

  @override
  String get codecsAndDriversPageTitle => 'Optimize o seu computador';

  @override
  String get codecsAndDriversPageDescription =>
      'Instalar programa proprietário recomendado?';

  @override
  String codecsAndDriversPageBody(String DISTRO) {
    return '$DISTRO não vem com programa proprietário por predefinição. A instalação do programa adicional pode melhorar o desempenho do computador.';
  }

  @override
  String get codecsAndDriversNvidiaNote => 'Detetada placa gráfica NVIDIA';

  @override
  String get codecsAndDriversNvidiaBody =>
      'Para obter o melhor desempenho das placas gráficas NVIDIA, recomenda-se vivamente a instalação de controladores adicionais.';

  @override
  String get fullInstallationTitle => 'Seleção alargada';

  @override
  String get fullInstallationSubtitle =>
      'Uma seleção de aplicações de produtividade, utilitários e navegador de Internet de fácil utilização offline.';

  @override
  String get minimalInstallationTitle => 'Seleção predefinida';

  @override
  String get minimalInstallationSubtitle =>
      'Apenas o essencial, um navegador de Internet e utilitários básicos.';

  @override
  String get otherOptions => 'Outras opções';

  @override
  String get installThirdPartyTitle =>
      'Instalar programas de terceiros para hardware gráfico e de Wi-Fi, bem como formatos de multimédia adicionais';

  @override
  String get installThirdPartySubtitle =>
      'Este programa está sujeito aos termos da licença incluídos na sua documentação. Alguns são proprietários.';

  @override
  String get installDriversTitle =>
      'Instalar programas de terceiros para placas gráficas e Wi-Fi';

  @override
  String get installDriversSubtitle =>
      'Incluindo, mas não se limitando a controladores NVIDIA e semelhantes';

  @override
  String get installCodecsTitle =>
      'Transferir e instalar suporte para formatos de multimédia adicionais';

  @override
  String get installCodecsSubtitle =>
      'Incluindo, mas não se limitando a MP3, MP4, MOV e semelhantes';

  @override
  String get batteryWarning =>
      'O computador não está ligado a uma fonte de alimentação.';

  @override
  String get offlineWarning => 'De momento está off-line';

  @override
  String get choosePassphraseHeader => 'Crie uma frase passe';

  @override
  String get choosePassphraseBody =>
      'Terá de inserir a sua frase passe de todas as vezes que iniciar o seu computador. Esta é diferente da sua palavra-passe de utilizador.';

  @override
  String get choosePassphraseInfoHeader =>
      'Certifique-se de que guarda a sua frase passe';

  @override
  String get choosePassphraseInfoBody =>
      'Se a perder, perderá todos os seus dados.';

  @override
  String get chooseOptionalPassphraseInfoHeader =>
      'Store your passphrase and recovery key somewhere safe';

  @override
  String get chooseOptionalPassphraseInfoBody =>
      'If you lose your passphrase, you will lose all your data. The passphrase does not replace the recovery key or your user password.';

  @override
  String get passphrasePageTitle => 'Encriptação';

  @override
  String get passphrasePageHeaderPassphrase =>
      'Defina uma frase passe da encriptação';

  @override
  String get passphrasePageHeaderPin => 'Defina um CÓDIGO da encriptação';

  @override
  String get passphrasePageBodyPassphrase =>
      'You will need to enter the passphrase every time you start your computer. This passphrase is different from your user password. You can change it later in the Security Center.';

  @override
  String get passphrasePageBodyPin =>
      'You will need to enter the PIN every time you start your computer. This PIN is different from your user password. You can change it later in the Security Center.';

  @override
  String get passphrasePageChoosePassphraseHint => 'Frase passe';

  @override
  String get passphrasePageConfirmPassphraseHint => 'Confirmar frase passe';

  @override
  String get passphrasePageRequiredPassphrase => 'Frase passe obrigatória';

  @override
  String get passphrasePageMismatchPassphrase =>
      'As frases passe não coincidem';

  @override
  String get passphrasePageChoosePinHint => 'CÓDIGO';

  @override
  String get passphrasePageConfirmPinHint => 'Confirmar CÓDIGO';

  @override
  String get passphrasePageRequiredPin => 'CÓDIGO é obrigatório';

  @override
  String get passphrasePageMismatchPin => 'Os CÓDIGOS não coincidem';

  @override
  String get passphraseTypePassphraseTileTitle => 'Requer uma frase passe';

  @override
  String get passphraseTypePassphraseTileSubTitle =>
      'Most secure. You will need to enter a longer passphrase every time you turn on your computer.';

  @override
  String get passphraseTypePinTileTitle => 'Requer um CÓDIGO';

  @override
  String get passphraseTypePinTileSubTitle =>
      'More secure. You will need to enter a numeric PIN every time you turn on your computer.';

  @override
  String get passphraseTypeNoneTileTitle => 'Desbloquear disco automaticamente';

  @override
  String get passphraseTypePageHeader => 'CÓDIGO de Encriptação ou frase passe';

  @override
  String get passphraseTypePageBody =>
      'By default, the disk will unlock automatically on startup. You also have options to further protect your data.';

  @override
  String get passphraseTypePageBodyAuthRequired =>
      'Hardware-backed encryption requires additional security in this computer.';

  @override
  String get passphrasePagePassphraseEntropyBelowMin =>
      'Weak passphrase, make it longer or more complex';

  @override
  String get passphrasePagePassphraseEntropyBelowOptimal =>
      'Fair passphrase, make it longer or more complex for better security';

  @override
  String get passphrasePagePassphraseEntropyOptimal => 'Frase passe forte';

  @override
  String get passphrasePagePinEntropyBelowMin =>
      'Weak PIN, make it longer or less predictable';

  @override
  String get passphrasePagePinEntropyBelowOptimal =>
      'Fair PIN, make it longer or less predictable for better security';

  @override
  String get passphrasePagePinEntropyOptimal => 'CÓDIGO é muito longo';

  @override
  String get installationTypeTitle => 'Configuração do disco';

  @override
  String installationTypeHeader(String DISTRO) {
    return 'Como pretende instalar o $DISTRO?';
  }

  @override
  String installationTypeOSDetected(String os) {
    return 'Este computador tem o $os atualmente instalado. O que pretende fazer?';
  }

  @override
  String installationTypeDualOSDetected(String os1, String os2) {
    return 'Este computador tem o $os1 e o $os2. O que pretende fazer?';
  }

  @override
  String get installationTypeMultiOSDetected =>
      'Este computador tem vários sistemas operativos instalados. O que pretende fazer?';

  @override
  String get installationTypeNoOSDetected =>
      'Este computador não tem atualmente nenhum sistema operativo detetado. O que pretende fazer?';

  @override
  String installationTypeErase(String DISTRO) {
    return 'Apagar o disco e instalar o $DISTRO';
  }

  @override
  String get installationTypeEraseInfo =>
      'Todos os dados e partições no disco serão limpos, incluindo os sistemas operativos.';

  @override
  String get installationTypeAdvancedLabel => 'Mostrar as opções avançadas...';

  @override
  String get installationTypeAdvancedTitle =>
      'Encriptação e sistema de ficheiros';

  @override
  String get installationTypeExperimental => 'Experimental';

  @override
  String get installationTypeNone => 'Sem encriptação';

  @override
  String get installationTypeNoneInfo =>
      'Standard file system without encryption.';

  @override
  String get installationTypeNoneSelected => 'Nenhuma selecionada';

  @override
  String get installationTypeLVM => 'Utilizar LVM sem encriptação';

  @override
  String get installationTypeLVMSelected => 'LVM selecionado';

  @override
  String get installationTypeLVMEncryption => 'Encriptar com uma frase passe';

  @override
  String installationTypeLVMEncryptionInfoResolute(String advancedHint) {
    return 'You will need to enter a passphrase every time you turn on your computer. $advancedHint';
  }

  @override
  String get installationTypeLVMEncryptionInfo2 =>
      'This uses LVM with LUKS encryption.';

  @override
  String get installationTypeLVMEncryptionSelected =>
      'LVM e encriptação selecionado';

  @override
  String get installationTypeEncryptInfo =>
      'Deverá escolher uma chave de segurança no passo seguinte.';

  @override
  String get installationTypeZFS => 'Utilizar ZFS sem encriptação';

  @override
  String get installationTypeZFSEncryption =>
      'Encriptar com a frase passe utilizando ZFS';

  @override
  String get installationTypeZFSEncryptionInfo =>
      'Native encryption with ZFS. You will need to enter a passphrase every time you turn on your computer.';

  @override
  String get installationTypeZFSSelected => 'ZFS selecionado';

  @override
  String get installationTypeZFSEncryptionSelected =>
      'ZFS e encriptação selecionado';

  @override
  String get installationTypeTPM =>
      'Utilizar a encriptação com suporte por hardware';

  @override
  String get installationTypeTPMInfoResolute =>
      'The disk will unlock automatically during startup.';

  @override
  String get installationTypeTPMInfoUnavailable =>
      'Not available on this computer.';

  @override
  String get installationTypeTPMSelected => 'TPM selecionado';

  @override
  String installationTypeReinstall(String os) {
    return 'Apagar o $os e reinstalar';
  }

  @override
  String installationTypeReinstallWarning(String color, String os) {
    return '<font color=\"$color\">Aviso:</font> Isso vai apagar todos os programas do $os, documentos, fotos, músicas e quaisquer outros ficheiros.';
  }

  @override
  String installationTypeAlongside(String product, String os) {
    return 'Instalar o $product junto com o $os';
  }

  @override
  String installationTypeAlongsideDual(String product, String os1, String os2) {
    return 'Instalar o $product ao lado do $os1 e do $os2';
  }

  @override
  String installationTypeAlongsideMulti(String product) {
    return 'Instalar o $product em conjunto com os sistemas operativos existentes';
  }

  @override
  String installationTypeAlongsideUnknown(String product) {
    return 'Instalar o $product ao lado de outras partições';
  }

  @override
  String installationTypeAlongsideInfo(String product) {
    return 'Selecione uma partição para redimensionar e criar espaço para $product. Pode escolher o seu sistema operativo durante o arranque.';
  }

  @override
  String installationTypeEraseAndInstall(String os, String product) {
    return 'Erase $os and install $product';
  }

  @override
  String installationTypeEraseAndInstallInfo(String os) {
    return 'All files and data from the existing $os installation will be permanently deleted.';
  }

  @override
  String get installationTypeManual => 'Particionamento manual';

  @override
  String installationTypeManualInfo(String DISTRO) {
    return 'Para utilizadores avançados que procuram configurações de disco personalizadas.';
  }

  @override
  String selectGuidedStoragePageTitle(String DISTRO) {
    return 'Apagar o disco e instalar o $DISTRO';
  }

  @override
  String get selectGuidedStorageInfo => 'Começar do zero no disco selecionado.';

  @override
  String get selectGuidedStorageDriveDropdownLabel => 'Selecionar unidade:';

  @override
  String get selectGuidedStoragePartitionDropdownLabel =>
      'Selecionar partição:';

  @override
  String get selectGuidedStorageInfoLabel => 'O disco inteiro será utilizado:';

  @override
  String get selectGuidedStorageInstallNow => 'Instalar agora';

  @override
  String guidedStoragePageHeader(String DISTRO) {
    return 'Escolher onde instalar o $DISTRO';
  }

  @override
  String get installAlongsideSpaceDivider =>
      'Alocar espaço no disco ao arrastar o divisor abaixo:';

  @override
  String installAlongsideHiddenPartitions(int num, String url) {
    return '$num pequenas partições estão ocultas, utilize a <a href=\"$url\"> ferramenta de particionamento avançado</a> para mais controlo';
  }

  @override
  String get installAlongsideResizePartition => 'Redimensionar partição';

  @override
  String get installAlongsideAllocateSpace => 'Alocar espaço';

  @override
  String get installAlongsideFiles => 'Ficheiros';

  @override
  String get installAlongsidePartition => 'Partição:';

  @override
  String get installAlongsideSize => 'Tamanho:';

  @override
  String get installAlongsideAvailable => 'Disponível:';

  @override
  String get allocateDiskSpace => 'Particionamento manual';

  @override
  String get allocateDiskSpaceInvalidMountPointSlash =>
      'Os pontos de montagem devem começar com \"/\"';

  @override
  String get allocateDiskSpaceInvalidMountPointSpace =>
      'Os pontos de montagem não podem conter espaços';

  @override
  String allocateDiskSpaceInvalidMountPointFormat(
      String mountpoint, String format) {
    return '$format is not a supported filesystem for $mountpoint';
  }

  @override
  String get allocateDiskSpaceBootMustBeExt4 =>
      '/boot must be mounted on an ext4 partition';

  @override
  String get allocateDiskSpaceBootMustBeExt4Info =>
      'Use an ext4 partition for / or create a separate ext4 partition for /boot';

  @override
  String get diskHeadersDevice => 'Dispositivo';

  @override
  String get diskHeadersType => 'Tipo';

  @override
  String get diskHeadersMountPoint => 'Ponto de montagem';

  @override
  String get diskHeadersSize => 'Tamanho';

  @override
  String get diskHeadersUsed => 'Utilizado';

  @override
  String get diskHeadersSystem => 'Sistema';

  @override
  String get diskHeadersFormat => 'Formatar';

  @override
  String get freeDiskSpace => 'Espaço livre';

  @override
  String get newPartitionTable => 'Nova tabela de partições';

  @override
  String get newPartitionTableConfirmationTitle => 'Nova partição vazia';

  @override
  String get newPartitionTableConfirmationMessage =>
      'A criação de uma nova tabela de partições num dispositivo inteiro irá remover todas as suas atuais partições. Esta operação pode ser anulada, se necessário.';

  @override
  String get tooManyPrimaryPartitions => 'Demasiadas partições primárias';

  @override
  String get partitionLimitReached => 'Limite atingido';

  @override
  String get bootLoaderDevice =>
      'Dispositivo para instalação do carregador de arranque';

  @override
  String get partitionCreateTitle => 'Criar partição';

  @override
  String get partitionEditTitle => 'Editar partição';

  @override
  String get partitionSizeLabel => 'Tamanho:';

  @override
  String get partitionTypeLabel => 'Tipo da nova partição:';

  @override
  String get partitionTypePrimary => 'Primária';

  @override
  String get partitionTypeLogical => 'Lógica';

  @override
  String get partitionLocationLabel => 'Localização para a nova partição:';

  @override
  String get partitionLocationBeginning => 'Início deste espaço';

  @override
  String get partitionLocationEnd => 'Final deste espaço';

  @override
  String get partitionFormatLabel => 'Utilizado como:';

  @override
  String get partitionFormatNone => 'Deixar sem formatação';

  @override
  String partitionFormatKeep(String format) {
    return 'Deixar formatado como $format';
  }

  @override
  String get partitionErase => 'Formatar a partição';

  @override
  String get partitionMountPointLabel => 'Ponto de montagem:';

  @override
  String get confirmPageTitle => 'Pronto a instalar';

  @override
  String get confirmHeader => 'Reveja as suas escolhas';

  @override
  String get confirmDiskEncryptionLVM => 'LUKS (LVM)';

  @override
  String get confirmDiskEncryptionZFS => 'LUKS (ZFS)';

  @override
  String get confirmDiskEncryptionTPM => 'TPM';

  @override
  String get confirmDiskEncryptionNone => 'Nenhuma';

  @override
  String get confirmDevicesTitle => 'Dispositivos';

  @override
  String get confirmEntryApplications => 'Aplicações';

  @override
  String get confirmEntryDiskSetup => 'Tipo de instalação';

  @override
  String get confirmEntryDiskEncryption => 'Encriptação do disco';

  @override
  String get confirmEntryInstallationDisk => 'Disco de instalação';

  @override
  String get confirmEntryProprietarySoftware => 'Software proprietário';

  @override
  String get confirmSectionGeneralTitle => 'Geral';

  @override
  String get confirmSectionSecurityAndMoreTitle => 'Segurança e mais';

  @override
  String get confirmPartitionsTitle => 'Partições';

  @override
  String get confirmPartitionTables =>
      'As tabelas de partições dos seguintes dispositivos foram alteradas:';

  @override
  String confirmPartitionTable(String serial, String path) {
    return '$serial ($path)';
  }

  @override
  String get confirmProprietarySoftwareCodecs => 'Codificadores';

  @override
  String get confirmProprietarySoftwareCodecsDrivers =>
      'Codificadores e controladores';

  @override
  String get confirmProprietarySoftwareDrivers => 'Controladores';

  @override
  String get confirmInstallButton => 'Instalar';

  @override
  String get confirmTableErased => 'Erased';

  @override
  String get confirmTableUnchanged => 'Unchanged';

  @override
  String confirmTableResized(String oldsize, String newsize) {
    return 'Resized from $oldsize to $newsize';
  }

  @override
  String confirmTableCreatedFormattedMounted(String format, String mountpoint) {
    return 'Created and formatted as $format used for $mountpoint';
  }

  @override
  String confirmTableFormattedMounted(String format, String mountpoint) {
    return 'Formatted as $format used for $mountpoint';
  }

  @override
  String confirmTableMounted(String mountpoint) {
    return 'Used for $mountpoint';
  }

  @override
  String confirmTableFormatted(String format) {
    return 'Formatted as $format';
  }

  @override
  String get installationCompleteTitle => 'Instalação concluída';

  @override
  String readyToUse(String system) {
    return '$system está instalado e pronto a usar';
  }

  @override
  String rebootToConfigure(String system) {
    return 'O **$system** foi copiado para o disco';
  }

  @override
  String restartInto(String system) {
    return 'Reiniciar no $system';
  }

  @override
  String get restartWarningBody =>
      'Reinicie para concluir a instalação ou continue a experimentar.\nAs alterações efectuadas não serão guardadas.';

  @override
  String get rebootToConfigureWarning =>
      'É necessário reiniciar o computador para continuar o processo de instalação.';

  @override
  String get shutdown => 'Desligar';

  @override
  String get restartNow => 'Reiniciar agora';

  @override
  String get continueTesting => 'Continuar a testar';

  @override
  String get bitlockerInfoTitle => 'BitLocker detected';

  @override
  String get bitlockerInfoDescription =>
      'One or more partitions are encrypted with BitLocker.';

  @override
  String get bitlockerInfoDisable =>
      'To install alongside Windows, disable BitLocker in Windows.';

  @override
  String get bitlockerInfoRecovery =>
      'Windows may request recovery keys on boot after installation.';

  @override
  String bitlockerInfoInstructions(String url) {
    return 'For instructions, visit the <a href=\"$url\">BitLocker guide</a>.';
  }

  @override
  String get bitlockerWarningTitle =>
      'You may lose all your data without BitLocker recovery keys';

  @override
  String get restartComputer => 'Restart computer';

  @override
  String get restartComputerTitle => 'Restart computer?';

  @override
  String get restartInstaller => 'Restart installer';

  @override
  String get restartIntoWindows => 'Reiniciar no Windows';

  @override
  String get restartIntoWindowsTitle => 'Reiniciar no Windows?';

  @override
  String restartIntoWindowsDescription(String DISTRO) {
    return 'Quer reiniciar o computador? Precisará de reiniciar a instalação do $DISTRO mais tarde para concluir a instalação do $DISTRO.';
  }

  @override
  String installationSlidesTitle(String RELEASE) {
    return 'Bem-vindo ao $RELEASE';
  }

  @override
  String get installationSlidesAvailable => 'Disponível:';

  @override
  String get installationSlidesIncluded => 'Incluído:';

  @override
  String get installationSlidesWelcomeTitle =>
      'Rápido, livre e cheio de novas funcionalidades';

  @override
  String installationSlidesWelcomeHeader(String DISTRO) {
    return 'A última versão do $DISTRO torna a computação mais fácil do que nunca.';
  }

  @override
  String installationSlidesWelcomeBody(String RELEASE) {
    return 'Quer seja programador, criador, jogador ou administrador, encontrará novas ferramentas para melhorar a sua produtividade e melhorar a sua experiência no $RELEASE.';
  }

  @override
  String get installationSlidesSoftwareTitle =>
      'Todas as aplicações de que precisa';

  @override
  String installationSlidesSoftwareBody(String DISTRO) {
    return 'Instale, faça a gestão e atualize todas as suas aplicações no Ubuntu Software, incluindo milhares de aplicações tanto da Loja Snap como do arquivo do $DISTRO.';
  }

  @override
  String get installationSlidesDevelopmentTitle =>
      'Desenvolva com o melhor do código aberto';

  @override
  String installationSlidesDevelopmentBody(String DISTRO, Object OS) {
    return 'O $DISTRO é a estação de trabalho ideal para o desenvolvimento de aplicações ou web, ciência de dados e IA/ML, bem como devops e administração. Cada lançamento do $DISTRO inclui as mais recentes cadeias de ferramentas e suporta todas as principais IDEs.';
  }

  @override
  String get installationSlidesCreativityTitle => 'Aumente a sua criatividade';

  @override
  String installationSlidesCreativityBody(String DISTRO) {
    return 'Se é um animador, designer, criador de vídeo ou criador de jogos, é fácil trazer os seus fluxos de trabalho para o $DISTRO com suporte para software e aplicações de código aberto padrão da indústria.';
  }

  @override
  String get installationSlidesGamingTitle => 'Óptimo para jogos';

  @override
  String installationSlidesGamingBody(String DISTRO) {
    return 'O $DISTRO suporta os últimos controladores NVIDIA e Mesa para melhorar o desempenho e a compatibilidade. Milhares de títulos do Windows jogam-se muito bem no $DISTRO através de aplicações como Steam sem configuração adicional.';
  }

  @override
  String get installationSlidesSecurityTitle => 'Privado e seguro';

  @override
  String installationSlidesSecurityBody(String DISTRO) {
    return 'O $DISTRO fornece todas as ferramentas necessárias para se manter privado e seguro online. Com firewall incorporado e suporte VPN e uma série de aplicações centradas na privacidade para garantir que tem o controlo total dos seus dados.';
  }

  @override
  String installationSlidesSecurityLts(String DISTRO) {
    return 'Todos as versões do $DISTRO LTS vêm com cinco anos de correções de segurança incluídos, prolongando-se até dez anos com uma subscrição Ubuntu Pro.';
  }

  @override
  String get installationSlidesProductivityTitle =>
      'Potencie a sua produtividade';

  @override
  String installationSlidesProductivityBody(String DISTRO) {
    return 'O $DISTRO Desktop inclui o LibreOffice, um conjunto de aplicações de código aberto compatíveis com o Microsoft Office para documentos, folhas de cálculo e apresentações. Estão também disponíveis ferramentas de colaboração populares.';
  }

  @override
  String get installationSlidesAccessibilityTitle => 'Acesso para todos';

  @override
  String installationSlidesAccessibilityBody(String DISTRO) {
    return 'No centro da filosofia do $DISTRO está a crença de que a informática é para todos. Com ferramentas avançadas de acessibilidade e opções para mudar o idioma, cores e tamanho do texto, o $DISTRO torna a computação fácil, a quem quer que seja e onde quer que esteja.';
  }

  @override
  String get installationSlidesAccessibilityOrca => 'Leitor de ecrã Orca';

  @override
  String get installationSlidesAccessibilityLanguages => 'Suporte de idioma';

  @override
  String get installationSlidesSupportTitle => 'Ajuda e suporte';

  @override
  String installationSlidesSupportHeader(String DISTRO) {
    return 'A documentação oficial do $DISTRO está disponível tanto online como através do ícone da Ajuda na doca.';
  }

  @override
  String get installationSlidesSupportCommunity =>
      'O Ask Ubuntu abrange uma série de perguntas e respostas e o Ubuntu Discourse fornece guias e fóruns para utilizadores novos e experientes.';

  @override
  String get installationSlidesSupportEnterprise =>
      'Para os utilizadores empresariais, a Canonical fornece apoio comercial para facilitar a integração e gestão segura do Ubuntu no local de trabalho.';

  @override
  String get installationSlidesSupportResources => 'Recursos úteis:';

  @override
  String get installationSlidesSupportDocumentation => 'Documentação oficial';

  @override
  String get installationSlidesSupportUbuntuPro =>
      'Suporte de grau empresarial 24/7 com o Ubuntu Pro';

  @override
  String get nextSlideSemanticLabel => 'Next slide';

  @override
  String get previousSlideSemanticLabel => 'Previous slide';

  @override
  String get playSlideshowSemanticLabel => 'Play slideshow';

  @override
  String get pauseSlideshowSemanticLabel => 'Pause slideshow';

  @override
  String get toggleLogsSemanticLabel => 'Toggle install logs';

  @override
  String get copyingFiles => 'A copiar ficheiros…';

  @override
  String get installingSystem => 'A instalar o sistema…';

  @override
  String get configuringSystem => 'A configurar o sistema…';

  @override
  String get installationFailed => 'Falha ao instalar';

  @override
  String get notEnoughDiskSpaceTitle => 'Espaço insuficiente no disco';

  @override
  String notEnoughDiskSpaceUbuntu(String DISTRO) {
    return 'Não há espaço suficiente em disco para instalar o $DISTRO';
  }

  @override
  String notEnoughDiskSpaceBody(String DISTRO) {
    return 'O disco selecionado não dispõe de espaço suficiente para instalar o $DISTRO. Saia do instalador para disponibilizar espaço ou selecione outro disco.';
  }

  @override
  String get notEnoughDiskSpaceAvailable => 'Disponível:';

  @override
  String get notEnoughDiskSpaceRequired => 'Necessário:';

  @override
  String get refreshPageTitle => 'Atualização disponível';

  @override
  String get refreshHeader =>
      'Está disponível uma atualização para o instalador';

  @override
  String get refreshUpdateNow => 'Atualizar agora';

  @override
  String get refreshInfo =>
      'Atualize para a versão mais recente para obter maior fiabilidade e mais funcionalidades.';

  @override
  String get refreshReady => 'Atualização pronta';

  @override
  String refreshCurrent(String snap, String version) {
    return 'A versão atual de $snap é $version.';
  }

  @override
  String refreshInstall(String version) {
    return 'Atualizar para a versão $version';
  }

  @override
  String refreshUpToDate(String version) {
    return 'A versão atual $version está atualizada.';
  }

  @override
  String refreshUpdating(String snap) {
    return 'A atualizar $snap...';
  }

  @override
  String get refreshRestart => 'Feche o instalador e reinicie-o para continuar';

  @override
  String get refreshCloseLabel => 'Fechar o instalador';

  @override
  String refreshSnapPrerequisites(String snap) {
    return 'Garantindo os pré-requisitos de $snap...';
  }

  @override
  String refreshSnapRefresh(String snap) {
    return 'A refrescar $snap...';
  }

  @override
  String refreshSnapCheckRerefresh(String snap) {
    return 'A verificar o re-refrescamento de $snap...';
  }

  @override
  String refreshSnapPrepare(String snap) {
    return 'A preparar $snap...';
  }

  @override
  String refreshSnapDownload(String snap) {
    return 'A transferir $snap...';
  }

  @override
  String refreshSnapValidate(String snap) {
    return 'A validar $snap...';
  }

  @override
  String refreshSnapMount(String snap) {
    return 'A montar $snap...';
  }

  @override
  String refreshSnapStopServices(String snap) {
    return 'A parar serviços de $snap...';
  }

  @override
  String refreshSnapRemoveAliases(String snap) {
    return 'A remover pseudónimos de $snap...';
  }

  @override
  String refreshSnapUnlink(String snap) {
    return 'A desvincular $snap...';
  }

  @override
  String refreshSnapUpdateAssets(String snap) {
    return 'A atuallizar os recursos de $snap...';
  }

  @override
  String refreshSnapUpdateKernelCommandLine(String snap) {
    return 'A atualizar a linha de comando do kernel de $snap...';
  }

  @override
  String refreshSnapCopyData(String snap) {
    return 'A copiar os dados de $snap...';
  }

  @override
  String refreshSnapSetupProfiles(String snap) {
    return 'A configurar os perfis de segurança de $snap...';
  }

  @override
  String refreshSnapLink(String snap) {
    return 'A vincular $snap...';
  }

  @override
  String refreshSnapAutoConnect(String snap) {
    return 'A conectar os conectores e encaixes de $snap...';
  }

  @override
  String refreshSnapSetAutoAliases(String snap) {
    return 'A definir um pseudónimo automático de $snap...';
  }

  @override
  String refreshSnapSetupAliases(String snap) {
    return 'A definir pseudónimos de $snap...';
  }

  @override
  String refreshSnapStartServices(String snap) {
    return 'A iniciar serviços de $snap...';
  }

  @override
  String refreshSnapCleanup(String snap) {
    return 'A limpar $snap...';
  }

  @override
  String get recoveryKeyTitle => 'Código de recuperação';

  @override
  String get recoveryKeyTitleBadgeLabel => 'Important';

  @override
  String get recoveryKeyHeader => 'Save your recovery key';

  @override
  String get recoveryKeyInfoHeader =>
      'You may lose all your data without a recovery key';

  @override
  String get recoveryKeyTextFieldLabel => 'Recovery key';

  @override
  String get recoveryKeyStorageAdvice =>
      'You will need to provide this recovery key if decryption fails during startup. Without the key, you will lose access to all your data. Save it somewhere safe, such as a password manager.';

  @override
  String get recoveryKeyConfirmation =>
      'I saved my recovery key somewhere safe';

  @override
  String get recoveryKeyLinkLabel => 'Learn more';

  @override
  String get recoveryKeySaveToFileLabel => 'Save to file';

  @override
  String get recoveryKeyShowQrCodeLabel => 'Show QR code';

  @override
  String recoveryKeyQrDialogTitle(String DISTRO) {
    return '$DISTRO Desktop - Recovery key';
  }

  @override
  String get recoveryKeyQrDialogBody =>
      'Scan the QR code to copy the recovery key and save it somewhere safe, such as a password manager. You can also take a photo for later use.';

  @override
  String get recoveryKeyClipboardNotifiaction => 'Copied to clipboard';

  @override
  String get recoveryKeyExceptionFileSystemTitle =>
      'Ficheiro do código de recuperação não guardado';

  @override
  String get recoveryKeyExceptionDisallowedPathTitle =>
      'O ficheiro do código de recuperação não pode ser guardado numa localização temporária';

  @override
  String get recoveryKeyExceptionUnknownTitle => 'Erro desconhecido';

  @override
  String get recoveryKeyExceptionFileSystemBody =>
      'Não tem permissão para gravar nessa pasta. Tente uma localização diferente ou utilize outro método.';

  @override
  String get recoveryKeyExceptionDisallowedPathBody =>
      'Tente uma localização diferente, tal como uma unidade removível, ou utilize outro método.';

  @override
  String get recoveryKeyFilePickerTitle =>
      'Guardar ficheiro do código de recuperação';

  @override
  String get recoveryKeyFilePickerFilter => 'Ficheiros de texto';

  @override
  String landscapeMagicAttachInstructions(String url) {
    return 'Scan the QR code or enter the code below at <a href=\"https://$url\">$url</a>';
  }

  @override
  String get landscapePageTitle => 'Automated installation';

  @override
  String get landscapeHeader => 'Log in to Landscape';

  @override
  String get landscapeDomainHeader => 'Enter Landscape domain (FQDN)';

  @override
  String get landscapeDomainHintText => 'Landscape domain (FQDN)';

  @override
  String get landscapeDomainInstructions =>
      'Provide your organization\'s Landscape domain to log in and fetch an autoinstall file. You can get the FQDN from your IT support.';

  @override
  String get landscapeDomainTextField => 'Landscape domain (FQDN)';

  @override
  String get next => 'Next';

  @override
  String get landscapeDomainInvalidDomainWarning =>
      'Invalid domain, please check or contact your IT support';

  @override
  String get landscapeDomainNoInternetTitleWarning =>
      'Connect to the internet to continue';

  @override
  String get landscapeDomainNoInternetDescriptionWarning =>
      'Internet is needed to fetch the autoinstall file from Landscape';

  @override
  String get landscapeCodeExpiredWarning => 'Code expired, please try again';

  @override
  String get landscapeLoginFailedWarning => 'Login failed, please try again';

  @override
  String get landscapeErrorPageTitle =>
      'Automated install is not available for your account';

  @override
  String get landscapeErrorPageBody =>
      'Contact your IT support or try a different installation option.';

  @override
  String landscapeErrorPageCode(String code) {
    return 'Error code: $code';
  }

  @override
  String get landscapeConfirmPageSuccessInfoTitle =>
      'Ubuntu will install with the configuration provided by your organization';

  @override
  String get landscapeConfirmPageSuccessInfoContent =>
      'You can review the autoinstall file imported from Landscape below.';

  @override
  String get successIconSemanticLabel => 'Success';

  @override
  String get errorIconSemanticLabel => 'Error';

  @override
  String get closeIconSemanticLabel => 'Close';

  @override
  String get maximizeIconSemanticLabel => 'Maximize';

  @override
  String get minimizeIconSemanticLabel => 'Minimize';

  @override
  String get tpmActionPageTitle =>
      'Hardware-backed encryption could not be enabled';

  @override
  String get tpmActionPageTitleActionable =>
      'There is an issue with hardware-backed encryption';

  @override
  String get tpmActionBadgeLabel => 'Action required';

  @override
  String get tpmActionDetailsLabel => 'Technical details';

  @override
  String get tpmActionConfirmLabel => 'Confirm';

  @override
  String tpmActionSolutionLabel(int n, String text) {
    return 'Solution $n: $text';
  }

  @override
  String tpmActionSingleSolutionLabel(String text) {
    return 'Solution: $text';
  }

  @override
  String get tpmActionDocumentationLinkLabel =>
      'Learn more about hardware-backed encryption';

  @override
  String get tpmActionErrorSupportLabel =>
      'Try the solutions below, contact IT support, or choose a different encryption method.';

  @override
  String get tpmActionErrorSupportSingleLabel =>
      'Try the solution below, contact IT support, or choose a different encryption method.';

  @override
  String get tpmActionErrorSupportNoActionLabel =>
      'Contact IT support, or choose a different encryption method.';

  @override
  String get tpmActionErrorKindInternal => 'Internal error.';

  @override
  String get tpmActionErrorKindShutdownRequired => 'Power off is required.';

  @override
  String get tpmActionErrorKindRebootRequired => 'Restart is required.';

  @override
  String get tpmActionErrorKindUnexpectedAction => 'Unexpected action.';

  @override
  String get tpmActionErrorKindMissingArgument => 'Missing argument.';

  @override
  String get tpmActionErrorKindInvalidArgument => 'Invalid argument.';

  @override
  String get tpmActionErrorKindActionFailed => 'Action failed.';

  @override
  String get tpmActionErrorKindRunningInVm =>
      'The current environment is a virtual machine.';

  @override
  String get tpmActionErrorKindSystemNotEfi =>
      'This computer is using older firmware (legacy BIOS) that is not compatible with this encryption method.';

  @override
  String get tpmActionErrorKindEfiVariableAccess =>
      'There is an issue with this computer\'s firmware.';

  @override
  String get tpmActionErrorKindNoSuitableTpm2Device =>
      'This computer does not have the required security hardware (TPM 2.0) for this encryption method.';

  @override
  String get tpmActionErrorKindTpmDeviceDisabled =>
      'This computer\'s TPM is disabled.';

  @override
  String get tpmActionErrorKindTpmHierarchiesOwned =>
      'This computer\'s TPM is already in use by another system or application.';

  @override
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut =>
      'This computer\'s TPM is currently locked.';

  @override
  String get tpmActionErrorKindInsufficientTpmStorage =>
      'This computer\'s TPM does not have enough storage available.';

  @override
  String get tpmActionErrorKindUnsupportedPlatform =>
      'This computer is not compatible with hardware-backed encryption.';

  @override
  String get tpmActionErrorKindUefiDebuggingEnabled =>
      'UEFI debugging is enabled.';

  @override
  String get tpmActionErrorKindInsufficientDmaProtection =>
      'This computer is missing a required security feature (DMA protection).';

  @override
  String get tpmActionErrorKindNoKernelIommu =>
      'This computer is missing a required security feature (IOMMU).';

  @override
  String get tpmActionErrorKindHostSecurity =>
      'There is an issue with this computer\'s security configuration.';

  @override
  String get tpmActionErrorKindSysPrepApplicationsPresent =>
      'There is software running at startup that might prevent a secure connection with the computer\'s TPM.';

  @override
  String get tpmActionErrorKindAbsolutePresent =>
      'Absolute Persistence Module is enabled in this computer.';

  @override
  String get tpmActionErrorKindInvalidSecureBootMode =>
      'Secure boot is disabled in this computer or is not set in deployed mode.';

  @override
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected =>
      'Some of the certificates verifying software in this computer are outdated or use weak protection.';

  @override
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests =>
      'This computer is using a manual allowlist to verify software at startup.';

  @override
  String get tpmActionErrorKindAddonDriversPresent =>
      'Add-on drivers are present.';

  @override
  String get tpmActionErrorKindNoHardwareRootOfTrust =>
      'This computer is missing a required security feature (hardware root of trust).';

  @override
  String get tpmActionErrorKindGenericTpm =>
      'There is an issue with this computer\'s TPM.';

  @override
  String get tpmActionErrorKindGenericFirmware =>
      'There is an issue with this computer\'s firmware.';

  @override
  String get tpmActionFixActionReboot => 'Restart';

  @override
  String get tpmActionFixActionShutdown => 'Power off';

  @override
  String get tpmActionFixActionRebootToFwSettings =>
      'Restart to firmware settings';

  @override
  String get tpmActionFixActionRebootToFwSettingsInstructions =>
      'If firmware settings do not load automatically, restart and press the settings key repeatedly during startup (commonly F2, F10 or Delete).';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection =>
      'Enable DMA protection manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage =>
      'Clear TPM manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode =>
      'Enable secure boot manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu =>
      'Enable IOMMU manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank =>
      'Enable PCR banks manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled =>
      'Enable TPM manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut =>
      'Clear TPM manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned =>
      'Clear TPM manually';

  @override
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent =>
      'Disable Absolute Persistence Module manually';

  @override
  String get tpmActionFixActionContactOem => 'Contact OEM';

  @override
  String get tpmActionFixActionContactOsVendor => 'Contact OS vendor';

  @override
  String get tpmActionFixActionEnableTpmViaFirmware => 'Enable TPM on restart';

  @override
  String get tpmActionFixActionEnableAndClearTpmViaFirmware =>
      'Enable and clear TPM on restart';

  @override
  String get tpmActionFixActionClearTpmViaFirmware => 'Clear TPM on restart';

  @override
  String get tpmActionFixActionClearTpm => 'Clear TPM';

  @override
  String get tpmActionFixActionProceed => 'Ignore';

  @override
  String get tpmActionFixActionRebootDescription =>
      'Restart the computer to complete previous actions.';

  @override
  String get tpmActionFixActionRebootTpmDeviceFailureDescription =>
      'Restarting the computer may fix the issue.';

  @override
  String get tpmActionFixActionShutdownDescription =>
      'Power off the computer to complete previous actions.';

  @override
  String get tpmActionFixActionRebootToFwSettingsDescription =>
      'You can do this in your computer\'s firmware settings.';

  @override
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription =>
      'You might be able to do this in your computer\'s firmware settings. Check the documentation of the CPU vendor for guidance.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint =>
      'Check secure boot mode is set to \"deployed\".';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint =>
      'This feature might be referred to as \"Virtualization Technology\", \"VT-d\" or \"AMD-Vi\".';

  @override
  String get tpmActionFixActionProceedDescription =>
      'Ignoring this issue might result in a less secure installation.';

  @override
  String get tpmActionRestartLabel => 'Restart';

  @override
  String get tpmActionRestartAndEnableTpmLabel => 'Restart and enable TPM';

  @override
  String get tpmActionRestartAndClearTpmLabel => 'Restart and clear TPM';

  @override
  String get tpmActionIgnoreAndContinueLabel => 'Ignore and continue';

  @override
  String get tpmActionFixActionClearTpmWarningTitle =>
      'Clearing the TPM erases all encryption keys';

  @override
  String get tpmActionFixActionClearTpmWarningBody =>
      'You will lose access to all data in encrypted drives for which you do not have recovery keys. It will also break other features that depend on the TPM, such as authentication and certificates.';

  @override
  String get tpmActionFixActionClearTpmConfirmationLabel =>
      'I understand the consequences of clearing the TPM';

  @override
  String get tpmActionFixActionCaveatConfirm =>
      'You might be asked to confirm this action on restart.';

  @override
  String get tpmActionFixActionCaveatRetry =>
      'Then you will need to start the installation again.';

  @override
  String get tpmActionErrorTitle => 'This solution failed';

  @override
  String get tpmActionErrorDescription =>
      'Try a different solution or contact IT support.';

  @override
  String get installationLogSemanticLabel => 'Installation log';

  @override
  String get manualPartitioningWarningBody =>
      'Try something else. You may also <a href=\"\">send an error report</a>.';

  @override
  String get manualPartitioningBootMustBeExt4WarningTitle =>
      '/boot must be mounted on an ext4 partition';

  @override
  String get manualPartitioningBootMustBeExt4WarningBody =>
      'Use an ext4 partition for / or create a separate ext4 partition for /boot';

  @override
  String stepIndicatorLabel(int CURRENT_STEP, int TOTAL_STEPS) {
    return 'Step $CURRENT_STEP of $TOTAL_STEPS';
  }
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class UbuntuBootstrapLocalizationsPtBr extends UbuntuBootstrapLocalizationsPt {
  UbuntuBootstrapLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'Instalador do Ubuntu Desktop';

  @override
  String windowTitle(String RELEASE) {
    return 'Instalar $RELEASE';
  }

  @override
  String get autoinstallDirectTitle => 'Instalação automatizada';

  @override
  String get autoinstallDirectHeader =>
      'Importar arquivo de instalação automática';

  @override
  String get autoinstallDirectUrlLabel =>
      'Você pode inserir a URL de um arquivo de instalação automática:';

  @override
  String get autoinstallDirectFileLabel => 'Ou selecione um arquivo local:';

  @override
  String get autoinstallDirectFileButtonLabel => 'Selecione o arquivo...';

  @override
  String get autoinstallDirectFileClearButtonLabel => 'Limpar arquivo';

  @override
  String get autoinstallDirectFilePickerTitle => 'Selecione o arquivo';

  @override
  String get autoinstallDirectFilePickerFilterLabel => 'Arquivos YAML';

  @override
  String get autoinstallDirectImportButtonLabel => 'Importar';

  @override
  String get autoinstallDirectErrorNetworkTitle =>
      'O arquivo de instalação automática está inacessível';

  @override
  String get autoinstallDirectErrorNetworkBody =>
      'Verifique se o URL está correto, teste sua conexão com a internet ou tente novamente mais tarde.';

  @override
  String get autoinstallDirectErrorInvalidUrlTitle => 'URL Invalida';

  @override
  String get autoinstallDirectErrorInvalidUrlBody =>
      'Verifique se o URL está correto ou selecione um arquivo local.';

  @override
  String get autoinstallDirectErrorInvalidContentTitle =>
      'Arquivo de instalação automática inválido';

  @override
  String get autoinstallDirectErrorInvalidContentBody =>
      'Verifique o arquivo ou forneça um diferente.';

  @override
  String get autoinstallDirectErrorFileSystemTitle =>
      'O arquivo de instalação automática não pode ser lido';

  @override
  String get autoinstallDirectErrorFileSystemBody =>
      'Verifique suas permissões ou forneça um arquivo diferente.';

  @override
  String get autoinstallDirectErrorUnkownTitle => 'Erro desconhecido';

  @override
  String get autoinstallTitle => 'Tipo de instalação';

  @override
  String autoinstallHeader(String DISTRO) {
    return 'Como você gostaria de instalar a $DISTRO?';
  }

  @override
  String get autoinstallInstructions =>
      'Insira a URL para o autoinstall.yaml ou o caminho do arquivo local:';

  @override
  String get autoinstallInteractiveOption => 'Instalação interativa';

  @override
  String get autoinstallInteractiveDescription =>
      'Para usuários que desejam ser guiados passo a passo durante a instalação.';

  @override
  String get autoinstallDirectOption =>
      'Automatizado com arquivo de instalação automática';

  @override
  String get autoinstallDirectDescription =>
      'Para usuários avançados que possuem um arquivo autoinstall.yaml para configurações de sistema consistentes e repetíveis.';

  @override
  String get autoinstallLandscapeOption => 'Automatizado com Landscape';

  @override
  String get autoinstallLandscapeDescription =>
      'Para usuários em organizações que fornecem um arquivo de instalação automática via Landscape.';

  @override
  String get autoinstallErrorMessage =>
      'Um comando no arquivo de instalação automática não foi executado durante a instalação.';

  @override
  String get autoinstallGenericErrorMessage =>
      'A instalação não pode prosseguir com o arquivo de instalação automática fornecido.';

  @override
  String get autoinstallValidationErrorMessage =>
      'Há um problema com o arquivo de instalação automática fornecido.';

  @override
  String get autoinstallCloudInitSchemaValidationErrorMessage =>
      'Há um problema com os dados do usuário cloud-init fornecidos no arquivo de instalação automática.';

  @override
  String get autoinstallErrorInstructions =>
      'Você precisará reiniciar a instalação. Verifique o arquivo de instalação automática, escolha um tipo de instalação diferente ou entre em contato com o suporte de TI.';

  @override
  String get changeButtonText => 'Alterar';

  @override
  String get quitButtonText => 'Sair da instalação';

  @override
  String loadingPageTitle(String DISTRO) {
    return 'Boas-vindas ao $DISTRO';
  }

  @override
  String loadingHeader(String DISTRO) {
    return 'Preparando o $DISTRO…';
  }

  @override
  String get warningLabel => 'Aviso:';

  @override
  String tryOrInstallTitle(String DISTRO) {
    return 'Experimentar ou instalar o $DISTRO';
  }

  @override
  String tryOrInstallHeader(String DISTRO) {
    return 'O que você quer fazer com o $DISTRO?';
  }

  @override
  String get tryOrInstallRepairOption => 'Reparar instalação';

  @override
  String get tryOrInstallRepairDescription =>
      'A reparação reinstalará todos os softwares instalados sem alterar documentos ou configurações.';

  @override
  String tryOption(String RELEASE) {
    return 'Experimentar $RELEASE';
  }

  @override
  String tryDescription(String RELEASE) {
    return 'Você pode experimentar o $RELEASE sem precisar fazer qualquer alteração em seu computador.';
  }

  @override
  String installOption(String RELEASE) {
    return 'Instalar $RELEASE';
  }

  @override
  String installDescription(String RELEASE) {
    return 'Instalar o $RELEASE ao lado do (ou em substituição ao) seu sistema operacional atual. Isto não deve demorar muito.';
  }

  @override
  String tryOrInstallReleaseNotesLabel(String url) {
    return 'Talvez você queira ler as <a href=\"$url\">notas de lançamento</a>.';
  }

  @override
  String get rstTitle => 'O RST está habilitado';

  @override
  String get rstHeader => 'Desligue o RST para continuar a instalação';

  @override
  String get rstDisable =>
      'Seu computador utiliza a tecnologia Intel RST (Rapid Storage Technology). Você pode desativar o RST em:';

  @override
  String get rstDisableWindows =>
      'Windows, se você estiver usando uma configuração de inicialização dupla com o Windows';

  @override
  String get rstDisableBios => 'Configurações de Inicialização';

  @override
  String rstInstructions(String url) {
    return 'Para instruções, escaneie o código QR em outro dispositivo ou visite: <a href=\"https://$url\">$url</a>';
  }

  @override
  String get configureSecureBootTitle => 'Configurar Secure Boot';

  @override
  String get configureSecureBootDescription =>
      'Você optou por instalar drivers de terceiros. Isso requer desabilitar o Secure Boot.\nPara isso, você precisa escolher uma chave de segurança agora e entrar com ela quando o sistema reiniciar.';

  @override
  String get configureSecureBootOption => 'Configurar Secure Boot';

  @override
  String get chooseSecurityKey => 'Escolha uma chave de segurança';

  @override
  String get confirmSecurityKey => 'Confirme a chave de segurança';

  @override
  String get dontInstallDriverSoftwareNow => 'Não instalar os drivers agora';

  @override
  String get dontInstallDriverSoftwareNowDescription =>
      'Você pode instalar depois usando Programas e Atualizações.';

  @override
  String get configureSecureBootSecurityKeyRequired =>
      'Chave de segurança é obrigatória';

  @override
  String get secureBootSecurityKeysDontMatch =>
      'Chaves de segurança não correspondem';

  @override
  String get showSecurityKey => 'Mostrar chave de segurança';

  @override
  String get hideSecurityKey => 'Esconder';

  @override
  String get updatesOtherSoftwarePageTitle => 'Aplicativos e atualizações';

  @override
  String get updatesOtherSoftwarePageDescription =>
      'Quais apps você gostaria de instalar para começar?';

  @override
  String get codecsAndDriversPageTitle => 'Otimize seu computador';

  @override
  String get codecsAndDriversPageDescription =>
      'Instalar software proprietário recomendado?';

  @override
  String codecsAndDriversPageBody(String DISTRO) {
    return 'O $DISTRO não vem com software proprietário por padrão. A instalação de software adicional pode melhorar o desempenho do seu computador.';
  }

  @override
  String get codecsAndDriversNvidiaNote => 'Placa gráfica NVIDIA detectada';

  @override
  String get codecsAndDriversNvidiaBody =>
      'Para obter o melhor desempenho das placas gráficas NVIDIA, é altamente recomendável instalar drivers adicionais.';

  @override
  String get fullInstallationTitle => 'Instalação completa';

  @override
  String get fullInstallationSubtitle =>
      'Uma seleção off-line de ferramentas de escritório, utilitários, navegador da web e jogos.';

  @override
  String get minimalInstallationTitle => 'Instalação padrão';

  @override
  String get minimalInstallationSubtitle =>
      'Apenas o essencial, navegador da web e utilitários básicos.';

  @override
  String get otherOptions => 'Outras opções';

  @override
  String get installThirdPartyTitle =>
      'Instalar software de terceiros para hardware gráfico e de Wi-Fi, bem como formatos de mídia adicionais';

  @override
  String get installThirdPartySubtitle =>
      'Este software está sujeito aos termos de licença incluídos em sua documentação. Alguns são proprietários.';

  @override
  String get installDriversTitle =>
      'Instalar drivers de terceiros para Wi-Fi e placas gráficas';

  @override
  String get installDriversSubtitle =>
      'Incluindo, mas não limitado a, drivers NVIDIA e similares';

  @override
  String get installCodecsTitle =>
      'Baixar e instalar suporte para formatos de mídia adicionais';

  @override
  String get installCodecsSubtitle =>
      'Incluindo, mas não limitado a MP3, MP4, MOV e similares';

  @override
  String get batteryWarning =>
      'O computador não está conectado a uma fonte de energia.';

  @override
  String get offlineWarning => 'Você está off-line no momento';

  @override
  String get choosePassphraseHeader => 'Criar uma senha';

  @override
  String get choosePassphraseBody =>
      'Você precisará inserir sua senha sempre que ligar o computador. Essa senha é diferente da sua senha de usuário.';

  @override
  String get choosePassphraseInfoHeader => 'Certifique-se de salvar sua senha';

  @override
  String get choosePassphraseInfoBody =>
      'Se você perde-la, perderá todos os seus dados.';

  @override
  String get chooseOptionalPassphraseInfoHeader =>
      'Guarde sua senha e chave de recuperação em um local seguro';

  @override
  String get chooseOptionalPassphraseInfoBody =>
      'Se você perder sua senha, perderá todos os seus dados. A senha não substitui a chave de recuperação nem a sua senha de usuário.';

  @override
  String get passphrasePageTitle => 'Criptografar';

  @override
  String get passphrasePageHeaderPassphrase => 'Definir senha de criptografia';

  @override
  String get passphrasePageHeaderPin => 'Definir PIN de criptografia';

  @override
  String get passphrasePageBodyPassphrase =>
      'Você precisará inserir sua senha sempre que ligar o computador. Essa senha é diferente da sua senha de usuário. Você poderá alterá-la posteriormente no Centro de Segurança.';

  @override
  String get passphrasePageBodyPin =>
      'Você precisará inserir seu PIN sempre que ligar o computador. Este PIN é diferente da sua senha de usuário. Você poderá alterá-lo posteriormente no Centro de Segurança.';

  @override
  String get passphrasePageChoosePassphraseHint => 'Senha';

  @override
  String get passphrasePageConfirmPassphraseHint => 'Confirmar a senha';

  @override
  String get passphrasePageRequiredPassphrase => 'É necessária uma senha';

  @override
  String get passphrasePageMismatchPassphrase => 'As senhas não coincidem';

  @override
  String get passphrasePageChoosePinHint => 'PIN';

  @override
  String get passphrasePageConfirmPinHint => 'Confirmar o PIN';

  @override
  String get passphrasePageRequiredPin => 'Um PIN é requerido';

  @override
  String get passphrasePageMismatchPin => 'Os PINs não combinam';

  @override
  String get passphraseTypePassphraseTileTitle =>
      'Exigir uma senha na inicialização';

  @override
  String get passphraseTypePassphraseTileSubTitle =>
      'Extremamente seguro. Você precisará inserir uma senha mais longa sempre que ligar o computador.';

  @override
  String get passphraseTypePinTileTitle => 'Exigir um PIN na inicialização';

  @override
  String get passphraseTypePinTileSubTitle =>
      'Mais seguro. Você precisará inserir um PIN numérico sempre que ligar o computador.';

  @override
  String get passphraseTypeNoneTileTitle => 'Desbloquear disco automaticamente';

  @override
  String get passphraseTypePageHeader => 'Segurança adicional';

  @override
  String get passphraseTypePageBody =>
      'Por padrão, o disco será desbloqueado automaticamente durante a inicialização. Você também tem opções para proteger ainda mais seus dados.';

  @override
  String get passphraseTypePageBodyAuthRequired =>
      'A criptografia com suporte de hardware requer segurança adicional neste computador.';

  @override
  String get passphrasePagePassphraseEntropyBelowMin =>
      'Senha fraca, torne-a mais longa ou mais complexa';

  @override
  String get passphrasePagePassphraseEntropyBelowOptimal =>
      'Senha adequada: torne-a mais longa ou mais complexa para maior segurança';

  @override
  String get passphrasePagePassphraseEntropyOptimal => 'Senha forte';

  @override
  String get passphrasePagePinEntropyBelowMin =>
      'PIN fraco, torna-o mais longo ou menos previsível';

  @override
  String get passphrasePagePinEntropyBelowOptimal =>
      'PIN justo, torne-o mais longo ou menos previsível para maior segurança';

  @override
  String get passphrasePagePinEntropyOptimal => 'O PIN é longo o suficiente';

  @override
  String get installationTypeTitle => 'Tipo de instalação';

  @override
  String installationTypeHeader(String DISTRO) {
    return 'Como você deseja instalar o $DISTRO?';
  }

  @override
  String installationTypeOSDetected(String os) {
    return 'Este computador possui $os atualmente instalado. O que você deseja fazer?';
  }

  @override
  String installationTypeDualOSDetected(String os1, String os2) {
    return 'Este computador tem atualmente $os1 e $os2 instalados. O que você gostaria de fazer?';
  }

  @override
  String get installationTypeMultiOSDetected =>
      'Este computador possui atualmente múltiplos sistemas operacionais. O que você gostaria de fazer?';

  @override
  String get installationTypeNoOSDetected =>
      'Este computador não possui atualmente nenhum sistema operacional detectado. O que você deseja fazer?';

  @override
  String installationTypeErase(String DISTRO) {
    return 'Apagar o disco e instalar o $DISTRO';
  }

  @override
  String get installationTypeEraseInfo =>
      'Todos os dados e partições do disco serão apagados, incluindo os sistemas operacionais.';

  @override
  String get installationTypeAdvancedLabel => 'Opções avançadas';

  @override
  String get installationTypeAdvancedTitle =>
      'Criptografia e sistema de arquivos';

  @override
  String get installationTypeExperimental => 'Experimental';

  @override
  String get installationTypeNone => 'Sem criptografia';

  @override
  String get installationTypeNoneInfo =>
      'Sistema de arquivos padrão sem criptografia.';

  @override
  String get installationTypeNoneSelected => 'Nada selecionado';

  @override
  String get installationTypeLVM => 'Use LVM sem criptografia';

  @override
  String get installationTypeLVMSelected => 'LVM selecionado';

  @override
  String get installationTypeLVMEncryption => 'Criptografar com um senha';

  @override
  String installationTypeLVMEncryptionInfoResolute(String advancedHint) {
    return 'Você precisará digitar uma senha toda vez que ligar o computador. $advancedHint';
  }

  @override
  String get installationTypeLVMEncryptionInfo2 =>
      'Isso utiliza LVM com criptografia LUKS.';

  @override
  String get installationTypeLVMEncryptionSelected =>
      'LVM e criptografia selecionados';

  @override
  String get installationTypeEncryptInfo =>
      'Você deverá escolher uma chave de segurança no próximo passo.';

  @override
  String get installationTypeZFS => 'Use ZFS sem criptografia';

  @override
  String get installationTypeZFSEncryption =>
      'Criptografe com uma senha usando ZFS.';

  @override
  String get installationTypeZFSEncryptionInfo =>
      'Criptografia nativa com ZFS. Você precisará inserir uma senha sempre que ligar o computador.';

  @override
  String get installationTypeZFSSelected => 'ZFS selecionado';

  @override
  String get installationTypeZFSEncryptionSelected =>
      'ZFS e criptografia selecionados';

  @override
  String get installationTypeTPM => 'Use criptografia com suporte de hardware';

  @override
  String get installationTypeTPMInfoResolute =>
      'O disco será desbloqueado automaticamente durante a inicialização.';

  @override
  String get installationTypeTPMInfoUnavailable =>
      'Não disponível neste computador.';

  @override
  String get installationTypeTPMSelected => 'TPM selecionado';

  @override
  String installationTypeReinstall(String os) {
    return 'Apagar $os e reinstalar';
  }

  @override
  String installationTypeReinstallWarning(String color, String os) {
    return '<font color=\"$color\">Atenção:</font> Isso vai apagar todos os programas do $os, documentos, fotos, músicas e quaisquer outros arquivos.';
  }

  @override
  String installationTypeAlongside(String product, String os) {
    return 'Instalar $product junto com $os';
  }

  @override
  String installationTypeAlongsideDual(String product, String os1, String os2) {
    return 'Instale $product junto com $os1 e $os2';
  }

  @override
  String installationTypeAlongsideMulti(String product) {
    return 'Instale o $product juntamente com os sistemas operacionais existentes';
  }

  @override
  String installationTypeAlongsideUnknown(String product) {
    return 'Instale $product junto com outras partições';
  }

  @override
  String installationTypeAlongsideInfo(String product) {
    return 'Selecione uma partição para redimensionar e criar espaço para o $product. Você pode escolher seu sistema operacional durante a inicialização.';
  }

  @override
  String installationTypeEraseAndInstall(String os, String product) {
    return 'Apague o $os e instale o $product';
  }

  @override
  String installationTypeEraseAndInstallInfo(String os) {
    return 'Todos os arquivos e dados da instalação atual do $os serão excluídos permanentemente.';
  }

  @override
  String get installationTypeManual => 'Particionamento manual';

  @override
  String installationTypeManualInfo(String DISTRO) {
    return 'Para usuários avançados que buscam configurações de disco personalizadas.';
  }

  @override
  String selectGuidedStoragePageTitle(String DISTRO) {
    return 'Apagar o disco e instalar o $DISTRO';
  }

  @override
  String get selectGuidedStorageInfo => 'Comece do zero no disco selecionado.';

  @override
  String get selectGuidedStorageDriveDropdownLabel => 'Selecione a unidade:';

  @override
  String get selectGuidedStoragePartitionDropdownLabel =>
      'Selecione a partição:';

  @override
  String get selectGuidedStorageInfoLabel => 'O disco inteiro será utilizado:';

  @override
  String get selectGuidedStorageInstallNow => 'Instalar agora';

  @override
  String guidedStoragePageHeader(String DISTRO) {
    return 'Escolha onde instalar o $DISTRO';
  }

  @override
  String get installAlongsideSpaceDivider =>
      'Aloque espaço em disco arrastando o divisor abaixo:';

  @override
  String installAlongsideHiddenPartitions(int num, String url) {
    return '$num partições menores estão ocultas, use a <a href=\"$url\">ferramenta de particionamento avançada</a> para obter mais controle';
  }

  @override
  String get installAlongsideResizePartition => 'Redimensionar partição';

  @override
  String get installAlongsideAllocateSpace => 'Alocar espaço';

  @override
  String get installAlongsideFiles => 'Arquivos';

  @override
  String get installAlongsidePartition => 'Partição:';

  @override
  String get installAlongsideSize => 'Tamanho:';

  @override
  String get installAlongsideAvailable => 'Disponível:';

  @override
  String get allocateDiskSpace => 'Particionamento manual';

  @override
  String get allocateDiskSpaceInvalidMountPointSlash =>
      'Pontos de montagem devem começar com \"/\"';

  @override
  String get allocateDiskSpaceInvalidMountPointSpace =>
      'Pontos de montagem não podem conter espaços';

  @override
  String allocateDiskSpaceInvalidMountPointFormat(
      String mountpoint, String format) {
    return '$format não é um sistema de arquivos compatível com $mountpoint';
  }

  @override
  String get allocateDiskSpaceBootMustBeExt4 =>
      '/boot deve ser montado em uma partição ext4';

  @override
  String get allocateDiskSpaceBootMustBeExt4Info =>
      'Use uma partição ext4 para / ou crie uma partição ext4 separada para /boot';

  @override
  String get diskHeadersDevice => 'Dispositivo';

  @override
  String get diskHeadersType => 'Tipo';

  @override
  String get diskHeadersMountPoint => 'Ponto de montagem';

  @override
  String get diskHeadersSize => 'Tamanho';

  @override
  String get diskHeadersUsed => 'Utilizado';

  @override
  String get diskHeadersSystem => 'Sistema';

  @override
  String get diskHeadersFormat => 'Formato';

  @override
  String get freeDiskSpace => 'Espaço livre';

  @override
  String get newPartitionTable => 'Nova tabela de partições';

  @override
  String get newPartitionTableConfirmationTitle => 'Nova partição vazia';

  @override
  String get newPartitionTableConfirmationMessage =>
      'Criar uma nova tabela de partição em um dispositivo inteiro removerá todas as suas partições atuais. Esta operação pode ser desfeita se necessário.';

  @override
  String get tooManyPrimaryPartitions => 'Há partições primárias demais';

  @override
  String get partitionLimitReached => 'Limite atingido';

  @override
  String get bootLoaderDevice => 'Dispositivo para instalação do boot loader';

  @override
  String get partitionCreateTitle => 'Criar partição';

  @override
  String get partitionEditTitle => 'Editar partição';

  @override
  String get partitionSizeLabel => 'Tamanho:';

  @override
  String get partitionTypeLabel => 'Tipo para a nova partição:';

  @override
  String get partitionTypePrimary => 'Primária';

  @override
  String get partitionTypeLogical => 'Lógica';

  @override
  String get partitionLocationLabel => 'Localização para a nova partição:';

  @override
  String get partitionLocationBeginning => 'Início deste espaço';

  @override
  String get partitionLocationEnd => 'Final deste espaço';

  @override
  String get partitionFormatLabel => 'Utilizado como:';

  @override
  String get partitionFormatNone => 'Deixar sem formatação';

  @override
  String partitionFormatKeep(String format) {
    return 'Deixe formatado como $format';
  }

  @override
  String get partitionErase => 'Formatar a partição';

  @override
  String get partitionMountPointLabel => 'Ponto de montagem:';

  @override
  String get confirmPageTitle => 'Pronto para instalar';

  @override
  String get confirmHeader => 'Revise suas escolhas';

  @override
  String get confirmDiskEncryptionLVM => 'LUKS (LVM)';

  @override
  String get confirmDiskEncryptionZFS => 'LUKS (ZFS)';

  @override
  String get confirmDiskEncryptionTPM => 'TPM';

  @override
  String get confirmDiskEncryptionNone => 'Nenhuma';

  @override
  String get confirmDevicesTitle => 'Dispositivos';

  @override
  String get confirmEntryApplications => 'Aplicativos';

  @override
  String get confirmEntryDiskSetup => 'Tipo de instalação';

  @override
  String get confirmEntryDiskEncryption => 'Criptografia de disco';

  @override
  String get confirmEntryInstallationDisk => 'Disco de instalação';

  @override
  String get confirmEntryProprietarySoftware => 'Software proprietário';

  @override
  String get confirmSectionGeneralTitle => 'Em geral';

  @override
  String get confirmSectionSecurityAndMoreTitle => 'Segurança & mais';

  @override
  String get confirmPartitionsTitle => 'Partições';

  @override
  String get confirmPartitionTables =>
      'As tabelas de partições dos seguintes dispositivos foram alteradas:';

  @override
  String confirmPartitionTable(String serial, String path) {
    return '$serial ($path)';
  }

  @override
  String get confirmProprietarySoftwareCodecs => 'Codecs';

  @override
  String get confirmProprietarySoftwareCodecsDrivers => 'Codecs & drivers';

  @override
  String get confirmProprietarySoftwareDrivers => 'Drivers';

  @override
  String get confirmInstallButton => 'Instalar';

  @override
  String get confirmTableErased => 'Apagado';

  @override
  String get confirmTableUnchanged => 'Inalterado';

  @override
  String confirmTableResized(String oldsize, String newsize) {
    return 'Redimensionado de $oldsize para $newsize';
  }

  @override
  String confirmTableCreatedFormattedMounted(String format, String mountpoint) {
    return 'Criado e formatado como $format usado para $mountpoint';
  }

  @override
  String confirmTableFormattedMounted(String format, String mountpoint) {
    return 'Formatado como $format usado para $mountpoint';
  }

  @override
  String confirmTableMounted(String mountpoint) {
    return 'Usado para $mountpoint';
  }

  @override
  String confirmTableFormatted(String format) {
    return 'Formatado como $format';
  }

  @override
  String get installationCompleteTitle => 'Instalação concluída';

  @override
  String readyToUse(String system) {
    return '$system está instalado e pronto pra uso';
  }

  @override
  String rebootToConfigure(String system) {
    return '**$system** foi copiado para o disco';
  }

  @override
  String restartInto(String system) {
    return 'Reiniciar no $system';
  }

  @override
  String get restartWarningBody =>
      'Reinicie para concluir a instalação ou continue testando.\nQuaisquer alterações feitas não serão salvas.';

  @override
  String get rebootToConfigureWarning =>
      'Você precisa reiniciar o computador para continuar o processo de instalação.';

  @override
  String get shutdown => 'Desligar';

  @override
  String get restartNow => 'Reiniciar agora';

  @override
  String get continueTesting => 'Continuar testando';

  @override
  String get bitlockerInfoTitle => 'BitLocker detectado';

  @override
  String get bitlockerInfoDescription =>
      'Uma ou mais partições estão criptografadas com o BitLocker.';

  @override
  String get bitlockerInfoDisable =>
      'Para instalar em conjunto com o Windows, desative o BitLocker no Windows.';

  @override
  String get bitlockerInfoRecovery =>
      'O Windows pode solicitar chaves de recuperação na inicialização após a instalação.';

  @override
  String bitlockerInfoInstructions(String url) {
    return 'Para obter instruções, visite o <a href=\"$url\">Guia do BitLocker</a>.';
  }

  @override
  String get bitlockerWarningTitle =>
      'Você pode perder todos os seus dados sem as chaves de recuperação do BitLocker';

  @override
  String get restartComputer => 'Reinicie o computador';

  @override
  String get restartComputerTitle => 'Reiniciar o computador?';

  @override
  String get restartInstaller => 'Reiniciar instalador';

  @override
  String get restartIntoWindows => 'Reiniciar no Windows';

  @override
  String get restartIntoWindowsTitle => 'Reiniciar para o Windows?';

  @override
  String restartIntoWindowsDescription(String DISTRO) {
    return 'Tem certeza de que deseja reiniciar o computador? Você precisará reiniciar a instalação do $DISTRO mais tarde para concluí-la.';
  }

  @override
  String installationSlidesTitle(String RELEASE) {
    return 'Boas-vindas ao $RELEASE';
  }

  @override
  String get installationSlidesAvailable => 'Disponível:';

  @override
  String get installationSlidesIncluded => 'Incluído:';

  @override
  String get installationSlidesWelcomeTitle =>
      'Rápido, gratuito e cheio de novos recursos';

  @override
  String installationSlidesWelcomeHeader(String DISTRO) {
    return 'A mais recente versão do $DISTRO torna o uso do computador mais fácil do que nunca.';
  }

  @override
  String installationSlidesWelcomeBody(String RELEASE) {
    return 'Seja você um desenvolvedor, criador, jogador ou administrador, você encontrará novas ferramentas para ampliar sua produtividade e aprimorar sua experiência no $RELEASE.';
  }

  @override
  String get installationSlidesSoftwareTitle =>
      'Todos os aplicativos que você precisa';

  @override
  String installationSlidesSoftwareBody(String DISTRO) {
    return 'Instale, gerencie e atualize todos os seus aplicativos na Ubuntu Software, incluindo milhares de aplicativos tanto da Snap Store quanto dos repositórios do $DISTRO.';
  }

  @override
  String get installationSlidesDevelopmentTitle =>
      'Desenvolva com o melhor do código aberto';

  @override
  String installationSlidesDevelopmentBody(String DISTRO, Object OS) {
    return '$DISTRO é a estação de trabalho ideal para o desenvolvimento de aplicativos ou web, ciência de dados e IA/AM, bem como DevOps e administração. Cada versão do $DISTRO inclui as mais recentes cadeias de ferramentas e suporta todos os principais IDEs.';
  }

  @override
  String get installationSlidesCreativityTitle => 'Aprimore sua criatividade';

  @override
  String installationSlidesCreativityBody(String DISTRO) {
    return 'Se você é um animador, designer, criador de vídeos ou desenvolvedor de jogos, é fácil trazer seu fluxo de trabalho ao $DISTRO com suporte para código aberto e também aplicativos e software padrões do setor.';
  }

  @override
  String get installationSlidesGamingTitle => 'Excelente para jogos';

  @override
  String installationSlidesGamingBody(String DISTRO) {
    return 'O $DISTRO suporta os mais recentes drivers NVIDIA e Mesa para melhorar a performance e compatibilidade. Milhares de jogos Windows rodam muito bem no $DISTRO através de aplicativos como a Steam sem nenhuma configuração adicional.';
  }

  @override
  String get installationSlidesSecurityTitle => 'Privativo e seguro';

  @override
  String installationSlidesSecurityBody(String DISTRO) {
    return 'O $DISTRO fornece todas as ferramentas que você precisa para se manter seguro e anônimo online. Com um firewall integrado e suporte VPN, além de inúmeros aplicativos voltados à privacidade, você tem a garantia de controle total de seus dados.';
  }

  @override
  String installationSlidesSecurityLts(String DISTRO) {
    return 'Todos os lançamentos LTS do $DISTRO vêm com cinco anos de patches de segurança incluídos, estendendo-se a dez anos com uma assinatura do Ubuntu Pro.';
  }

  @override
  String get installationSlidesProductivityTitle =>
      'Aumente a sua produtividade';

  @override
  String installationSlidesProductivityBody(String DISTRO) {
    return 'O $DISTRO Desktop inclui o LibreOffice, um suíte de aplicativos de código aberto compatíveis com o Microsoft Office para documentos, planilhas e apresentações. Ferramentas de colaboração populares também estão disponíveis.';
  }

  @override
  String get installationSlidesAccessibilityTitle => 'Acessível para todos';

  @override
  String installationSlidesAccessibilityBody(String DISTRO) {
    return 'No coração da filosofia $DISTRO está a crença de que a computação é para todos. Com ferramentas avançadas de acessibilidade e opções para alterar o idioma, cores e o tamanho do texto, o $DISTRO facilita o uso do computador - quem e onde quer que você esteja.';
  }

  @override
  String get installationSlidesAccessibilityOrca => 'Leitor de tela Orca';

  @override
  String get installationSlidesAccessibilityLanguages => 'Suporte a idioma';

  @override
  String get installationSlidesSupportTitle => 'Ajuda e suporte';

  @override
  String installationSlidesSupportHeader(String DISTRO) {
    return 'A documentação oficial do $DISTRO está disponível on-line e por meio do ícone de Ajuda na doca de aplicativos.';
  }

  @override
  String get installationSlidesSupportCommunity =>
      'O Ask Ubuntu cobre uma variedade de perguntas e respostas e o Ubuntu Discourse fornece guias e discussões para usuários novos e experientes.';

  @override
  String get installationSlidesSupportEnterprise =>
      'Para usuários corporativos, a Canonical fornece suporte comercial para facilitar a integração e o gerenciamento seguro do Ubuntu no local de trabalho.';

  @override
  String get installationSlidesSupportResources => 'Recursos úteis:';

  @override
  String get installationSlidesSupportDocumentation => 'Documentação oficial';

  @override
  String get installationSlidesSupportUbuntuPro =>
      'Suporte 24/7 de nível empresarial com Ubuntu Pro';

  @override
  String get nextSlideSemanticLabel => 'Próximo slide';

  @override
  String get previousSlideSemanticLabel => 'Slide anterior';

  @override
  String get playSlideshowSemanticLabel => 'Reproduzir apresentação de slides';

  @override
  String get pauseSlideshowSemanticLabel => 'Pausar apresentação de slides';

  @override
  String get toggleLogsSemanticLabel => 'Alternar registros de instalação';

  @override
  String get copyingFiles => 'Copiando arquivos…';

  @override
  String get installingSystem => 'Instalando o sistema…';

  @override
  String get configuringSystem => 'Iniciando o sistema…';

  @override
  String get installationFailed => 'Instalação falhou';

  @override
  String get notEnoughDiskSpaceTitle => 'Não há espaço em disco suficiente';

  @override
  String notEnoughDiskSpaceUbuntu(String DISTRO) {
    return 'Não há espaço suficiente no disco para instalar o $DISTRO';
  }

  @override
  String notEnoughDiskSpaceBody(String DISTRO) {
    return 'O disco selecionado não tem espaço em disco suficiente para instalar o $DISTRO. Feche o instalador para disponibilizar espaço ou selecione outro disco.';
  }

  @override
  String get notEnoughDiskSpaceAvailable => 'Disponível:';

  @override
  String get notEnoughDiskSpaceRequired => 'Necessário:';

  @override
  String get refreshPageTitle => 'Atualização disponível';

  @override
  String get refreshHeader =>
      'Uma atualização está disponível para o instalador';

  @override
  String get refreshUpdateNow => 'Atualizar agora';

  @override
  String get refreshInfo =>
      'Atualize para a versão mais recente para maior confiabilidade e mais recursos.';

  @override
  String get refreshReady => 'Atualização pronta';

  @override
  String refreshCurrent(String snap, String version) {
    return 'A versão atual do $snap é $version.';
  }

  @override
  String refreshInstall(String version) {
    return 'Atualizar para a versão $version';
  }

  @override
  String refreshUpToDate(String version) {
    return 'A versão atual $version está atualizada.';
  }

  @override
  String refreshUpdating(String snap) {
    return 'Atualizando $snap...';
  }

  @override
  String get refreshRestart =>
      'Por favor, feche o instalador e reinicie para continuar';

  @override
  String get refreshCloseLabel => 'Fechar instalador';

  @override
  String refreshSnapPrerequisites(String snap) {
    return 'Garantindo os pré-requisitos do $snap...';
  }

  @override
  String refreshSnapRefresh(String snap) {
    return 'Atualizando $snap...';
  }

  @override
  String refreshSnapCheckRerefresh(String snap) {
    return 'Verificando reatualização de $snap...';
  }

  @override
  String refreshSnapPrepare(String snap) {
    return 'Preparando $snap...';
  }

  @override
  String refreshSnapDownload(String snap) {
    return 'Baixando $snap...';
  }

  @override
  String refreshSnapValidate(String snap) {
    return 'Validando $snap...';
  }

  @override
  String refreshSnapMount(String snap) {
    return 'Montando $snap...';
  }

  @override
  String refreshSnapStopServices(String snap) {
    return 'Parando os serviços de $snap...';
  }

  @override
  String refreshSnapRemoveAliases(String snap) {
    return 'Removendo aliases de $snap...';
  }

  @override
  String refreshSnapUnlink(String snap) {
    return 'Desvinculando $snap...';
  }

  @override
  String refreshSnapUpdateAssets(String snap) {
    return 'Atualizando ativos de $snap...';
  }

  @override
  String refreshSnapUpdateKernelCommandLine(String snap) {
    return 'Atualizando a linha de comando do kernel de $snap...';
  }

  @override
  String refreshSnapCopyData(String snap) {
    return 'Copiando dados de $snap...';
  }

  @override
  String refreshSnapSetupProfiles(String snap) {
    return 'Configurando perfis de segurança de $snap...';
  }

  @override
  String refreshSnapLink(String snap) {
    return 'Vinculando $snap...';
  }

  @override
  String refreshSnapAutoConnect(String snap) {
    return 'Conectando plugues e slots de $snap...';
  }

  @override
  String refreshSnapSetAutoAliases(String snap) {
    return 'Definindo aliases automáticos de $snap...';
  }

  @override
  String refreshSnapSetupAliases(String snap) {
    return 'Definindo aliases de $snap...';
  }

  @override
  String refreshSnapStartServices(String snap) {
    return 'Iniciando serviços de $snap...';
  }

  @override
  String refreshSnapCleanup(String snap) {
    return 'Limpando $snap...';
  }

  @override
  String get recoveryKeyTitle => 'Chave de recuperação';

  @override
  String get recoveryKeyTitleBadgeLabel => 'Importante';

  @override
  String get recoveryKeyHeader => 'Guarde sua chave de recuperação';

  @override
  String get recoveryKeyInfoHeader =>
      'Você pode perder todos os seus dados sem uma chave de recuperação';

  @override
  String get recoveryKeyTextFieldLabel => 'Chave de recuperação';

  @override
  String get recoveryKeyStorageAdvice =>
      'Você precisará fornecer esta chave de recuperação caso a descriptografia falhe durante a inicialização. Sem a chave, você perderá o acesso a todos os seus dados. Guarde-a em um local seguro, como um gerenciador de senhas.';

  @override
  String get recoveryKeyConfirmation =>
      'Guardei minha chave de recuperação em um lugar seguro';

  @override
  String get recoveryKeyLinkLabel => 'Saber mais';

  @override
  String get recoveryKeySaveToFileLabel => 'Salvar em arquivo';

  @override
  String get recoveryKeyShowQrCodeLabel => 'Mostrar código QR';

  @override
  String recoveryKeyQrDialogTitle(String DISTRO) {
    return '$DISTRO Desktop - Chave de recuperação';
  }

  @override
  String get recoveryKeyQrDialogBody =>
      'Escaneie o código QR para copiar a chave de recuperação e salve-a em um local seguro, como um gerenciador de senhas. Você também pode tirar uma foto para usar posteriormente.';

  @override
  String get recoveryKeyClipboardNotifiaction =>
      'Copiado para a área de transferência';

  @override
  String get recoveryKeyExceptionFileSystemTitle =>
      'O arquivo da chave de recuperação não foi salvo';

  @override
  String get recoveryKeyExceptionDisallowedPathTitle =>
      'O arquivo da chave de recuperação não pode ser salvo em um local temporário';

  @override
  String get recoveryKeyExceptionUnknownTitle => 'Erro desconhecido';

  @override
  String get recoveryKeyExceptionFileSystemBody =>
      'Você não tem permissão para escrever nessa pasta. Tente um local diferente ou use outro método.';

  @override
  String get recoveryKeyExceptionDisallowedPathBody =>
      'Tente um local diferente, como uma unidade removível, ou use outro método.';

  @override
  String get recoveryKeyFilePickerTitle =>
      'Salvar arquivo de chave de recuperação';

  @override
  String get recoveryKeyFilePickerFilter => 'Arquivos de texto';

  @override
  String landscapeMagicAttachInstructions(String url) {
    return 'Escaneie o código QR ou insira o código abaixo em <a href=\"https://$url\">$url</a>';
  }

  @override
  String get landscapePageTitle => 'Instalação automatizada';

  @override
  String get landscapeHeader => 'Faça login no Landscape';

  @override
  String get landscapeDomainHeader => 'Insira o domínio Landscape (FQDN)';

  @override
  String get landscapeDomainHintText => 'Domínio do Landscape (FQDN)';

  @override
  String get landscapeDomainInstructions =>
      'Forneça o domínio Landscape da sua organização para fazer login e obter um arquivo de instalação automática. Você pode obter o FQDN com o seu suporte de TI.';

  @override
  String get landscapeDomainTextField => 'Domínio de Landscape (FQDN)';

  @override
  String get next => 'Próximo';

  @override
  String get landscapeDomainInvalidDomainWarning =>
      'Domínio inválido. Verifique ou entre em contato com seu suporte de TI';

  @override
  String get landscapeDomainNoInternetTitleWarning =>
      'Conecte-se à internet para continuar';

  @override
  String get landscapeDomainNoInternetDescriptionWarning =>
      'É necessário ter internet para obter o arquivo de instalação automática do Landscape';

  @override
  String get landscapeCodeExpiredWarning => 'O código expirou, tente novamente';

  @override
  String get landscapeLoginFailedWarning => 'Falha no login, tente novamente';

  @override
  String get landscapeErrorPageTitle =>
      'A instalação automática não está disponível para a sua conta';

  @override
  String get landscapeErrorPageBody =>
      'Contate o suporte de TI ou tente uma opção de instalação diferente.';

  @override
  String landscapeErrorPageCode(String code) {
    return 'Código de erro: $code';
  }

  @override
  String get landscapeConfirmPageSuccessInfoTitle =>
      'O Ubuntu será instalado com a configuração fornecida pela sua organização';

  @override
  String get landscapeConfirmPageSuccessInfoContent =>
      'Você pode consultar o arquivo de instalação automática importado do Landscape abaixo.';

  @override
  String get successIconSemanticLabel => 'Sucesso';

  @override
  String get errorIconSemanticLabel => 'Erro';

  @override
  String get closeIconSemanticLabel => 'Fechar';

  @override
  String get maximizeIconSemanticLabel => 'Maximizar';

  @override
  String get minimizeIconSemanticLabel => 'Minimizar';

  @override
  String get tpmActionPageTitle =>
      'A criptografia com suporte de hardware não pôde ser ativada';

  @override
  String get tpmActionPageTitleActionable =>
      'Há um problema com a criptografia apoiada por hardware';

  @override
  String get tpmActionBadgeLabel => 'Ação necessária';

  @override
  String get tpmActionDetailsLabel => 'Detalhes técnicos';

  @override
  String get tpmActionConfirmLabel => 'Confirmar';

  @override
  String tpmActionSolutionLabel(int n, String text) {
    return 'Solução $n: $text';
  }

  @override
  String tpmActionSingleSolutionLabel(String text) {
    return 'Solução: $text';
  }

  @override
  String get tpmActionDocumentationLinkLabel =>
      'Saiba mais sobre criptografia com suporte de hardware';

  @override
  String get tpmActionErrorSupportLabel =>
      'Experimente as soluções abaixo, entre em contato com o suporte de TI ou escolha um método de criptografia diferente.';

  @override
  String get tpmActionErrorSupportSingleLabel =>
      'Experimente a solução abaixo, entre em contato com o suporte de TI ou escolha um método de criptografia diferente.';

  @override
  String get tpmActionErrorSupportNoActionLabel =>
      'Entre em contato com o suporte de TI ou escolha um método de criptografia diferente.';

  @override
  String get tpmActionErrorKindInternal => 'Erro interno.';

  @override
  String get tpmActionErrorKindShutdownRequired => 'É necessário desligar.';

  @override
  String get tpmActionErrorKindRebootRequired => 'É necessário reiniciar.';

  @override
  String get tpmActionErrorKindUnexpectedAction => 'Ação inesperada.';

  @override
  String get tpmActionErrorKindMissingArgument => 'Argumento ausente.';

  @override
  String get tpmActionErrorKindInvalidArgument => 'Argumento inválido.';

  @override
  String get tpmActionErrorKindActionFailed => 'Ação falhou.';

  @override
  String get tpmActionErrorKindRunningInVm =>
      'O ambiente atual é uma máquina virtual.';

  @override
  String get tpmActionErrorKindSystemNotEfi =>
      'Este computador está usando firmware mais antigo (BIOS legado) que não é compatível com este método de criptografia.';

  @override
  String get tpmActionErrorKindEfiVariableAccess =>
      'Há um problema com o firmware deste computador.';

  @override
  String get tpmActionErrorKindNoSuitableTpm2Device =>
      'Este computador não possui o hardware de segurança necessário (TPM 2.0) para este método de criptografia.';

  @override
  String get tpmActionErrorKindTpmDeviceDisabled =>
      'O TPM deste computador está desativado.';

  @override
  String get tpmActionErrorKindTpmHierarchiesOwned =>
      'O TPM deste computador já está em uso por outro sistema ou aplicativo.';

  @override
  String get tpmActionErrorKindTpmDeviceLockoutLockedOut =>
      'O TPM deste computador está bloqueado no momento.';

  @override
  String get tpmActionErrorKindInsufficientTpmStorage =>
      'O TPM deste computador não tem armazenamento suficiente disponível.';

  @override
  String get tpmActionErrorKindUnsupportedPlatform =>
      'Este computador não é compatível com criptografia baseada em hardware.';

  @override
  String get tpmActionErrorKindUefiDebuggingEnabled =>
      'A depuração UEFI está ativada.';

  @override
  String get tpmActionErrorKindInsufficientDmaProtection =>
      'Este computador não possui um recurso de segurança necessário (proteção DMA).';

  @override
  String get tpmActionErrorKindNoKernelIommu =>
      'Este computador não possui um recurso de segurança necessário (IOMMU).';

  @override
  String get tpmActionErrorKindHostSecurity =>
      'Há um problema com a configuração de segurança deste computador.';

  @override
  String get tpmActionErrorKindSysPrepApplicationsPresent =>
      'Há um software em execução na inicialização que pode impedir uma conexão segura com o TPM do computador.';

  @override
  String get tpmActionErrorKindAbsolutePresent =>
      'O Módulo de Persistência Absoluta está habilitado neste computador.';

  @override
  String get tpmActionErrorKindInvalidSecureBootMode =>
      'A inicialização segura está desativada neste computador ou não está definida no modo implantado.';

  @override
  String get tpmActionErrorKindWeakSecureBootAlgorithmDetected =>
      'Alguns dos certificados que verificam o software neste computador estão desatualizados ou usam proteção fraca.';

  @override
  String get tpmActionErrorKindPreOsSecureBootAuthByEnrolledDigests =>
      'Este computador está usando uma lista de permissões manual para verificar o software na inicialização.';

  @override
  String get tpmActionErrorKindAddonDriversPresent =>
      'Drivers complementares estão presentes.';

  @override
  String get tpmActionErrorKindNoHardwareRootOfTrust =>
      'Este computador não possui um recurso de segurança necessário (raiz de confiança do hardware).';

  @override
  String get tpmActionErrorKindGenericTpm =>
      'Há um problema com o TPM deste computador.';

  @override
  String get tpmActionErrorKindGenericFirmware =>
      'Há um problema com o firmware deste computador.';

  @override
  String get tpmActionFixActionReboot => 'Reiniciar';

  @override
  String get tpmActionFixActionShutdown => 'Desligar';

  @override
  String get tpmActionFixActionRebootToFwSettings =>
      'Reiniciar para as configurações do firmware';

  @override
  String get tpmActionFixActionRebootToFwSettingsInstructions =>
      'Se as configurações do firmware não carregarem automaticamente, reinicie e pressione a tecla de configurações repetidamente durante a inicialização (geralmente F2, F10 ou Delete).';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientDmaProtection =>
      'Ativar a proteção DMA manualmente';

  @override
  String get tpmActionFixActionRebootToFwSettingsInsufficientTpmStorage =>
      'Limpar TPM manualmente';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootMode =>
      'Ativar a inicialização segura manualmente';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommu =>
      'Ativar IOMMU manualmente';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoSuitablePcrBank =>
      'Ativar bancos de PCR manualmente';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceDisabled =>
      'Ativar TPM manualmente';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmDeviceLockoutLockedOut =>
      'Limpar TPM manualmente';

  @override
  String get tpmActionFixActionRebootToFwSettingsTpmHierarchiesOwned =>
      'Limpar TPM manualmente';

  @override
  String get tpmActionFixActionRebootToFwSettingsAbsolutePresent =>
      'Desativar o Módulo de Persistência Absoluta manualmente';

  @override
  String get tpmActionFixActionContactOem =>
      'Entre em contato com o fabricante original (OEM)';

  @override
  String get tpmActionFixActionContactOsVendor =>
      'Contate o fornecedor do sistema operacional';

  @override
  String get tpmActionFixActionEnableTpmViaFirmware =>
      'Ativar TPM via firmware';

  @override
  String get tpmActionFixActionEnableAndClearTpmViaFirmware =>
      'Ativar e limpar o TPM ao reiniciar';

  @override
  String get tpmActionFixActionClearTpmViaFirmware => 'Limpar TPM ao reiniciar';

  @override
  String get tpmActionFixActionClearTpm => 'Limpar TPM';

  @override
  String get tpmActionFixActionProceed => 'Ignorar';

  @override
  String get tpmActionFixActionRebootDescription =>
      'Reinicie o computador para concluir ações anteriores.';

  @override
  String get tpmActionFixActionRebootTpmDeviceFailureDescription =>
      'Reiniciar o computador pode corrigir o problema.';

  @override
  String get tpmActionFixActionShutdownDescription =>
      'Desligue o computador para concluir ações anteriores.';

  @override
  String get tpmActionFixActionRebootToFwSettingsDescription =>
      'Você pode fazer isso nas configurações de firmware do seu computador.';

  @override
  String get tpmActionFixActionRebootToFwSettingsWithDocsDescription =>
      'Talvez você consiga fazer isso nas configurações de firmware do seu computador. Verifique a documentação do fornecedor da CPU para obter orientação.';

  @override
  String get tpmActionFixActionRebootToFwSettingsInvalidSecureBootModeHint =>
      'Verifique se o modo de inicialização segura está definido como \"implantado\".';

  @override
  String get tpmActionFixActionRebootToFwSettingsNoKernelIommuHint =>
      'Esse recurso pode ser chamado de \"Tecnologia de Virtualização\", \"VT-d\" ou \"AMD-Vi\".';

  @override
  String get tpmActionFixActionProceedDescription =>
      'Ignorar esse problema pode resultar em uma instalação menos segura.';

  @override
  String get tpmActionRestartLabel => 'Reiniciar';

  @override
  String get tpmActionRestartAndEnableTpmLabel => 'Reiniciar e ativar o TPM';

  @override
  String get tpmActionRestartAndClearTpmLabel => 'Reiniciar e limpar o TPM';

  @override
  String get tpmActionIgnoreAndContinueLabel => 'Ignorar e continuar';

  @override
  String get tpmActionFixActionClearTpmWarningTitle =>
      'Limpar o TPM apaga todas as chaves de criptografia';

  @override
  String get tpmActionFixActionClearTpmWarningBody =>
      'Você perderá o acesso a todos os dados em unidades criptografadas para as quais não possui chaves de recuperação. Ele também quebrará outros recursos que dependem do TPM, como autenticação e certificados.';

  @override
  String get tpmActionFixActionClearTpmConfirmationLabel =>
      'Eu entendo as consequências de limpar o TPM';

  @override
  String get tpmActionFixActionCaveatConfirm =>
      'Você pode ser solicitado a confirmar esta ação ao reiniciar.';

  @override
  String get tpmActionFixActionCaveatRetry =>
      'Então você precisará iniciar a instalação novamente.';

  @override
  String get tpmActionErrorTitle => 'Esta solução falhou';

  @override
  String get tpmActionErrorDescription =>
      'Experimente uma solução diferente ou entre em contato com o suporte de TI.';

  @override
  String get installationLogSemanticLabel => 'Relatório de instalação';

  @override
  String get manualPartitioningWarningBody =>
      'Tente outra coisa. Você também pode <a href=\"\">enviar um relatório de erro</a>.';

  @override
  String get manualPartitioningBootMustBeExt4WarningTitle =>
      '/boot deve ser montado em uma partição ext4';

  @override
  String get manualPartitioningBootMustBeExt4WarningBody =>
      'Use uma partição ext4 para / ou crie uma partição ext4 separada para /boot';

  @override
  String stepIndicatorLabel(int CURRENT_STEP, int TOTAL_STEPS) {
    return 'Passo $CURRENT_STEP de $TOTAL_STEPS';
  }
}
