// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'MeshCore Open (Advanced mod)';

  @override
  String get nav_contacts => 'Контакты';

  @override
  String get nav_channels => 'Каналы';

  @override
  String get nav_map => 'Карта';

  @override
  String get common_cancel => 'Отмена';

  @override
  String get backupChannels_title => 'Восстановление каналов';

  @override
  String get backupChannels_intro =>
      'Выберите резервную копию MeshCore, чтобы увидеть, какие каналы будут добавлены или переименованы на подключённой ноде.';

  @override
  String get backupChannels_choose => 'Выбрать резервную копию';

  @override
  String get backupChannels_preview => 'Обновить предпросмотр';

  @override
  String get backupChannels_apply => 'Восстановить';

  @override
  String get backupChannels_password => 'Пароль резервной копии';

  @override
  String get backupChannels_badPassword =>
      'Пароль неверен или резервная копия повреждена.';

  @override
  String get backupChannels_fileTooLarge =>
      'Выберите резервную копию размером до 32 МиБ включительно.';

  @override
  String get backupChannels_invalidFile =>
      'Резервная копия повреждена или её формат не поддерживается.';

  @override
  String get backupChannels_readFailed =>
      'Не удалось открыть файл резервной копии.';

  @override
  String get backupChannels_noChannels =>
      'В резервной копии нет каналов для восстановления.';

  @override
  String get backupChannels_waitForNode =>
      'Подключитесь к ноде, дождитесь синхронизации каналов и обновите предпросмотр.';

  @override
  String backupChannels_target(String node) {
    return 'Нода: $node';
  }

  @override
  String backupChannels_add(int slot) {
    return 'Добавить в слот $slot';
  }

  @override
  String backupChannels_rename(String name, int slot) {
    return 'Переименовать «$name» в слоте $slot';
  }

  @override
  String backupChannels_existing(int slot) {
    return 'Уже в слоте $slot';
  }

  @override
  String backupChannels_duplicate(int slot) {
    return 'Ключ уже указан в другой записи копии для слота $slot';
  }

  @override
  String get backupChannels_nameConflict =>
      'Это имя занято каналом с другим ключом.';

  @override
  String get backupChannels_slotUnknown =>
      'Не удалось подтвердить содержимое слота.';

  @override
  String backupChannels_confirm(String node, int count) {
    return 'Восстановить каналы на ноде «$node»? Изменений к записи: $count.';
  }

  @override
  String backupChannels_applied(int count) {
    return 'Проверено изменений каналов: $count.';
  }

  @override
  String backupChannels_changed(int count) {
    return 'Нода или список каналов изменились. Подтверждено команд: $count. Обновите предпросмотр.';
  }

  @override
  String backupChannels_unconfirmed(int count) {
    return 'Восстановление остановлено после отказа или отсутствия ответа. Подтверждено команд: $count. Обновите предпросмотр, чтобы проверить список каналов.';
  }

  @override
  String backupChannels_syncFailed(int count) {
    return 'Не удалось проверить список каналов. Подтверждено команд: $count. Синхронизируйте каналы и обновите предпросмотр.';
  }

  @override
  String get backupChannels_applyFailed =>
      'Не удалось завершить восстановление. Обновите предпросмотр, чтобы проверить список каналов.';

  @override
  String get backupChannels_exportTitle => 'Резервная копия каналов';

  @override
  String get backupChannels_exportIntro =>
      'Сохраните имена, слоты и ключи каналов подключённой ноды в резервную копию JSON.';

  @override
  String get backupChannels_createBackup => 'Создать копию';

  @override
  String get backupChannels_exportPasswordHint =>
      'Копия содержит ключи каналов. Укажите пароль, чтобы зашифровать файл. Оставьте поле пустым для сохранения JSON без шифрования.';

  @override
  String get backupChannels_repeatPassword => 'Повторите пароль';

  @override
  String get backupChannels_exportNotReady =>
      'Подключитесь к ноде и дождитесь окончания синхронизации каналов.';

  @override
  String get backupChannels_exportEmpty =>
      'На этой ноде нет каналов для резервного копирования.';

  @override
  String get backupChannels_exportSaved => 'Резервная копия каналов сохранена.';

  @override
  String get backupChannels_exportShared =>
      'Резервная копия каналов передана в системное меню сохранения и отправки.';

  @override
  String get backupChannels_exportFailed =>
      'Не удалось сохранить резервную копию каналов.';

  @override
  String get backupExport_title => 'Копия контактов и каналов';

  @override
  String get backupExport_intro =>
      'Выберите, какие списки подключённой ноды сохранить в резервную копию JSON.';

  @override
  String get backupExport_createTitle => 'Создание резервной копии';

  @override
  String get backupExport_pickSections =>
      'Выберите данные для резервной копии JSON.';

  @override
  String get backupExport_contactsHint =>
      'Перед сохранением приложение перечитает полный список контактов с ноды.';

  @override
  String get backupExport_passwordHint =>
      'Укажите пароль, чтобы зашифровать файл. Оставьте поле пустым для сохранения JSON без шифрования.';

  @override
  String get backupExport_notReady =>
      'Не удалось проверить выбранные списки. Подключитесь к ноде, дождитесь синхронизации и повторите попытку.';

  @override
  String get backupExport_empty => 'Выбранные списки на этой ноде пусты.';

  @override
  String get backupExport_saved => 'Резервная копия сохранена.';

  @override
  String get backupExport_shared =>
      'Резервная копия передана в системное меню сохранения и отправки.';

  @override
  String get backupRestore_title => 'Резервное копирование';

  @override
  String get backupRestore_subtitle =>
      'Сохранение и восстановление данных приложения и настроек ноды';

  @override
  String get backupRestore_import => 'Импорт';

  @override
  String get backupRestore_selectImportFile => 'Импорт файла';

  @override
  String get backupRestore_password => 'Пароль (необязательный)';

  @override
  String get backupRestore_items => 'Данные для копирования и восстановления';

  @override
  String get backupRestore_locationSettings => 'Настройки местоположения';

  @override
  String get backupRestore_autoAddMaxHops =>
      'Максимум хопов для добавления контактов';

  @override
  String get backupRestore_privateKey => 'Закрытый ключ ноды';

  @override
  String get backupRestore_ipfsKey => 'Ключ API IPFS';

  @override
  String get backupRestore_stadiaMapKey => 'Ключ API Stadia Maps';

  @override
  String get backupRestore_extraKeys => 'Дополнительные закрытые ключи';

  @override
  String get backupRestore_passwordRequired =>
      'Чтобы включить выбранные ключи, задайте пароль резервной копии.';

  @override
  String get backupRestore_sectionHint =>
      'Для восстановления настроек зайдите в каждый предложенный раздел и запустите его восстановление';

  @override
  String get backupRestore_review => 'Просмотреть и восстановить';

  @override
  String get backupRestore_historySeparate =>
      'Сохранить историю сообщений отдельным файлом.';

  @override
  String get backupRestore_invalidSections =>
      'Некоторые разделы не удалось прочитать.';

  @override
  String get backupRestore_localApplied => 'Настройки восстановлены.';

  @override
  String get backupRestore_keysIntro =>
      'Добавить ключи из файла в текущий профиль. Имеющиеся ключи с тем же открытым ключом сохранятся.';

  @override
  String get backupIdentity_confirmTitle => 'Заменить идентичность ноды?';

  @override
  String backupIdentity_confirmBody(String node) {
    return 'Заменить основной закрытый ключ ноды «$node» ключом из резервной копии? Изменение сохраняется на ноде. Приложение переподключится и загрузит данные новой идентичности.';
  }

  @override
  String get backupIdentity_currentKey => 'Текущий открытый ключ';

  @override
  String get backupIdentity_backupKey => 'Открытый ключ из копии';

  @override
  String get backupIdentity_completed =>
      'Идентичность ноды проверена. Новый ключ установлен.';

  @override
  String get backupIdentity_notReady =>
      'Дождитесь синхронизации и завершения отправок, затем откройте подтверждение заново.';

  @override
  String get backupIdentity_unsupported =>
      'В этой прошивке импорт закрытого ключа отключён.';

  @override
  String get backupIdentity_rejected => 'Нода отклонила замену идентичности.';

  @override
  String get backupIdentity_unconfirmed =>
      'Результат записи ключа не подтверждён. Переподключитесь и проверьте открытый ключ ноды перед повторной попыткой.';

  @override
  String get backupIdentity_reconnect =>
      'Нода подтвердила запись ключа. Переподключитесь для проверки новой идентичности.';

  @override
  String get backupRestore_nodeKeyExportOnly =>
      'Здесь доступен экспорт ключа ноды.';

  @override
  String get backupExport_failed => 'Не удалось сохранить резервную копию.';

  @override
  String get backupContacts_title => 'Восстановление контактов';

  @override
  String get backupContacts_intro =>
      'Выберите резервную копию MeshCore, чтобы увидеть, какие контакты можно добавить на подключённую ноду.';

  @override
  String get backupContacts_noContacts =>
      'В резервной копии нет контактов для восстановления.';

  @override
  String get backupContacts_waitForNode =>
      'Подключитесь к ноде, дождитесь синхронизации контактов и обновите предпросмотр.';

  @override
  String backupContacts_summary(int add, int existing, int noRoom) {
    return 'К добавлению: $add. Уже на ноде: $existing. Нет места: $noRoom.';
  }

  @override
  String backupContacts_skipped(int count) {
    return 'Пропущено записей с ключом этой ноды или неподдерживаемым типом контакта: $count.';
  }

  @override
  String get backupContacts_floodFallback =>
      'Для маршрутов с другой ноды или с неподдерживаемой шириной хэша будет выбран Flood.';

  @override
  String backupContacts_confirm(String node, int count) {
    return 'Добавить контакты на ноду «$node»? К записи: $count.';
  }

  @override
  String backupContacts_applied(int count) {
    return 'Добавлено и проверено контактов: $count.';
  }

  @override
  String backupContacts_changed(int count) {
    return 'Нода или список контактов изменились. Подтверждено записей: $count. Обновите предпросмотр.';
  }

  @override
  String backupContacts_overwriteUnsafe(int count) {
    return 'Нода должна подтвердить, что перезапись старых контактов выключена. Подтверждено записей: $count.';
  }

  @override
  String backupContacts_unconfirmed(int count) {
    return 'Восстановление остановлено после отказа или отсутствия ответа. Подтверждено записей: $count. Обновите предпросмотр.';
  }

  @override
  String backupContacts_syncFailed(int count) {
    return 'Не удалось проверить список контактов. Подтверждено записей: $count. Синхронизируйте контакты и обновите предпросмотр.';
  }

  @override
  String get backupContacts_applyFailed =>
      'Не удалось завершить восстановление контактов. Обновите предпросмотр, чтобы проверить текущий список.';

  @override
  String get backupDiscoveredContacts_label => 'Найденные узлы';

  @override
  String get backupDiscoveredContacts_title => 'Восстановление найденных узлов';

  @override
  String get backupDiscoveredContacts_intro =>
      'Выберите резервную копию MeshCore Open с найденными узлами. Они будут добавлены в список обнаружения текущего профиля.';

  @override
  String backupDiscoveredContacts_confirm(int count) {
    return 'Добавить найденные узлы в текущий профиль? К добавлению: $count.';
  }

  @override
  String backupDiscoveredContacts_summary(
    int count,
    int skipped,
    int invalid,
    int noRoom,
  ) {
    return 'К добавлению: $count. Уже известны: $skipped. Нечитаемые записи: $invalid. Нет места: $noRoom.';
  }

  @override
  String get backupDiscoveredContacts_changed =>
      'Список контактов или найденных узлов изменился. Обновите предпросмотр.';

  @override
  String get backupDiscoveredContacts_failed =>
      'Не удалось восстановить найденные узлы.';

  @override
  String get backupContactGroups_label => 'Группы контактов';

  @override
  String get backupContactGroups_title => 'Восстановление групп контактов';

  @override
  String get backupContactGroups_intro =>
      'Выберите копию MeshCore Open с группами контактов. Новые группы будут добавлены в список групп подключённой ноды.';

  @override
  String get backupContactGroups_empty => 'В копии нет групп контактов.';

  @override
  String get backupContactGroups_waitForNode =>
      'Подключитесь к нужной ноде и обновите предпросмотр.';

  @override
  String backupContactGroups_summary(int count, int skipped) {
    return 'К добавлению: $count. Пропущено групп с совпадающим именем: $skipped.';
  }

  @override
  String backupContactGroups_confirm(String node, int count) {
    return 'Добавить группы в профиль ноды «$node»? К добавлению: $count.';
  }

  @override
  String backupContactGroups_applied(int count) {
    return 'Добавлено групп: $count.';
  }

  @override
  String get backupContactGroups_changed =>
      'Нода или список групп изменились. Обновите предпросмотр.';

  @override
  String get backupContactGroups_failed =>
      'Не удалось восстановить группы контактов.';

  @override
  String get backupContactSettings_label => 'Настройки отдельных контактов';

  @override
  String get backupContactSettings_title =>
      'Восстановление настроек отдельных контактов';

  @override
  String get backupContactSettings_intro =>
      'Выберите копию MeshCore Open. Настройки сопоставляются с контактами по публичному ключу. Предпросмотр покажет, сколько отсутствующих настроек можно добавить.';

  @override
  String get backupContactSettings_empty =>
      'В копии нет поддерживаемых настроек контактов.';

  @override
  String backupContactSettings_summary(int count, int skipped) {
    return 'Настроек к добавлению: $count. Пропущено: $skipped.';
  }

  @override
  String backupContactSettings_confirm(String node, int count) {
    return 'Добавить недостающие настройки в профиль ноды «$node»? К добавлению: $count.';
  }

  @override
  String backupContactSettings_applied(int count) {
    return 'Добавлено настроек контактов: $count.';
  }

  @override
  String get backupContactSettings_changed =>
      'Нода или настройки контактов изменились. Обновите предпросмотр.';

  @override
  String get backupContactSettings_failed =>
      'Не удалось восстановить настройки контактов.';

  @override
  String get backupChannelSettings_label => 'Настройки и порядок каналов';

  @override
  String get backupChannelSettings_title =>
      'Восстановление настроек и порядка каналов';

  @override
  String get backupChannelSettings_intro =>
      'Выберите копию MeshCore Open. Настройки и порядок сопоставляются по ключам каналов. Текущие настройки и сохранённый порядок имеют приоритет.';

  @override
  String get backupChannelSettings_empty =>
      'В копии нет поддерживаемых настроек или порядка каналов.';

  @override
  String backupChannelSettings_summary(int count, int skipped) {
    return 'Изменений к применению: $count. Пропущено: $skipped.';
  }

  @override
  String get backupChannelSettings_includesOrder => 'Включает порядок каналов.';

  @override
  String backupChannelSettings_confirm(String node, int count) {
    return 'Применить показанные изменения в профиле ноды «$node»? Изменений: $count.';
  }

  @override
  String backupChannelSettings_applied(int count) {
    return 'Применено изменений для каналов: $count.';
  }

  @override
  String backupChannelSettings_partial(int count) {
    return 'Применено изменений для каналов: $count. Восстановление прервано. Обновите предпросмотр.';
  }

  @override
  String get backupChannelSettings_changed =>
      'Нода, её каналы или их настройки изменились. Обновите предпросмотр.';

  @override
  String get backupChannelSettings_failed =>
      'Не удалось восстановить настройки каналов.';

  @override
  String get backupCommunities_label => 'Сообщества';

  @override
  String get backupCommunities_title => 'Восстановление сообществ';

  @override
  String get backupCommunities_intro =>
      'Выберите копию MeshCore Open с сообществами. Они будут добавлены в профиль подключённой ноды. Каналы этих сообществ восстанавливаются отдельно.';

  @override
  String get backupCommunities_empty => 'В копии нет сообществ.';

  @override
  String get backupCommunities_passwordHint =>
      'Копия содержит общие ключи сообществ. Укажите пароль для шифрования файла или оставьте поле пустым, чтобы сохранить JSON без шифрования.';

  @override
  String backupCommunities_summary(int count, int skipped) {
    return 'К добавлению: $count. Пропущено сообществ с совпадающим ключом: $skipped.';
  }

  @override
  String backupCommunities_confirm(String node, int count) {
    return 'Добавить эти сообщества в профиль ноды «$node»? К добавлению: $count.';
  }

  @override
  String backupCommunities_applied(int count) {
    return 'Добавлено сообществ: $count.';
  }

  @override
  String get backupCommunities_changed =>
      'Нода или список сообществ изменились. Обновите предпросмотр.';

  @override
  String get backupCommunities_failed => 'Не удалось восстановить сообщества.';

  @override
  String get backupAppSettings_title => 'Восстановление настроек приложения';

  @override
  String get backupAppSettings_menu => 'Резервная копия настроек приложения';

  @override
  String get backupAppSettings_scope =>
      'Язык, тема, масштаб и параметры отображения.';

  @override
  String get backupAppSettings_noSupported =>
      'В копии нет поддерживаемых настроек приложения.';

  @override
  String get backupAppSettings_noChanges =>
      'Эти настройки уже совпадают с резервной копией.';

  @override
  String backupAppSettings_confirm(int count) {
    return 'Восстановить показанные настройки в текущем профиле приложения? Настроек к изменению: $count.';
  }

  @override
  String backupAppSettings_applied(int count) {
    return 'Восстановлено настроек: $count.';
  }

  @override
  String get backupAppSettings_changed =>
      'Настройки изменились. Обновите предпросмотр.';

  @override
  String get backupAppSettings_failed =>
      'Не удалось восстановить настройки приложения.';

  @override
  String backupAppSettings_missingModel(String name) {
    return 'Модель не установлена: $name';
  }

  @override
  String backupAppSettings_downloadModelConfirm(String name) {
    return 'Скачать $name и выбрать эту модель для текущего профиля? Потребуется подключение к интернету.';
  }

  @override
  String get backupAppSettings_modelDownloadFailed =>
      'Не удалось скачать модель.';

  @override
  String get backupMessageFilter_menu => 'Резервная копия спам-фильтра';

  @override
  String get backupMessageFilter_exportTitle => 'Создать копию спам-фильтра';

  @override
  String get backupMessageFilter_title => 'Восстановление спам-фильтра';

  @override
  String get backupMessageFilter_scope =>
      'Правила, проверка повторов и повторяющихся символов, режим отображения и исключённые каналы.';

  @override
  String get backupMessageFilter_empty =>
      'В файле нет поддерживаемых настроек или правил спам-фильтра.';

  @override
  String get backupMessageFilter_noChanges =>
      'В копии нет новых правил или изменений настроек.';

  @override
  String backupMessageFilter_summary(int rules, int settings) {
    return 'Правил к добавлению: $rules. Настроек к изменению: $settings.';
  }

  @override
  String get backupMessageFilter_confirm =>
      'Применить показанные изменения в текущем профиле приложения? Переключатели фильтра и обучения сохранят текущие значения.';

  @override
  String get backupMessageFilter_applied =>
      'Настройки и правила спам-фильтра восстановлены.';

  @override
  String get backupMessageFilter_changed =>
      'Спам-фильтр изменился. Обновите предпросмотр.';

  @override
  String get backupMessageFilter_failed =>
      'Не удалось завершить восстановление спам-фильтра. Обновите предпросмотр.';

  @override
  String get backupFilterTraining_exportTitle =>
      'Создать копию учебных примеров';

  @override
  String get backupFilterTraining_title => 'Восстановление учебных примеров';

  @override
  String get backupFilterTraining_scope =>
      'Примеры с отметками «Спам» и «Не спам» и обычные сообщения из текущего профиля приложения.';

  @override
  String get backupFilterTraining_empty =>
      'Нет подходящих учебных примеров для переноса.';

  @override
  String get backupFilterTraining_passwordHint =>
      'Копия содержит фрагменты сообщений и имена отправителей. Укажите пароль для шифрования файла или оставьте поле пустым, чтобы сохранить JSON без шифрования.';

  @override
  String backupFilterTraining_summary(int spam, int notSpam, int ordinary) {
    return 'В файле: спам — $spam, не спам — $notSpam, обычные сообщения — $ordinary.';
  }

  @override
  String get backupFilterTraining_confirm =>
      'Добавить примеры в учебный корпус текущего профиля? Местные ручные отметки имеют приоритет. Будут добавлены примеры, для которых есть место.';

  @override
  String backupFilterTraining_applied(int count) {
    return 'Добавлено учебных примеров: $count.';
  }

  @override
  String get backupFilterTraining_failed =>
      'Не удалось восстановить учебные примеры.';

  @override
  String get backupNodeProfile_exportTitle => 'Создать копию профиля ноды';

  @override
  String get backupNodeProfile_exportIntro =>
      'Выберите, какие настройки подключённой ноды сохранить. Если выбрать местоположение, в файл попадут координаты ноды.';

  @override
  String get backupNodeProfile_title => 'Восстановление профиля ноды';

  @override
  String get backupNodeProfile_intro =>
      'Выберите резервную копию и отметьте изменения, которые хотите применить на подключённой ноде.';

  @override
  String get backupNodeProfile_empty =>
      'В файле нет поддерживаемых настроек профиля ноды.';

  @override
  String get backupNodeProfile_noChanges =>
      'Поддерживаемые настройки уже совпадают с настройками ноды.';

  @override
  String backupNodeProfile_radioUnavailable(String settings) {
    return 'Для подключённой ноды недоступны: $settings';
  }

  @override
  String get backupNodeProfile_floodScopeKeyChange => 'Ключ региона изменится';

  @override
  String backupNodeProfile_confirm(String node, int count) {
    return 'Записать выбранные настройки на ноду «$node»? Изменений к записи: $count.';
  }

  @override
  String backupNodeProfile_applied(int count) {
    return 'Подтверждено изменений профиля ноды: $count.';
  }

  @override
  String backupNodeProfile_changed(int count) {
    return 'Нода или её настройки изменились. Подтверждено изменений: $count. Обновите предпросмотр.';
  }

  @override
  String backupNodeProfile_unconfirmed(int count) {
    return 'Нода не подтвердила запись. Подтверждено изменений: $count. Обновите предпросмотр.';
  }

  @override
  String get backupNodeProfile_failed =>
      'Не удалось восстановить профиль ноды.';

  @override
  String get backupAppSettings_enabled => 'Включено';

  @override
  String get backupAppSettings_disabled => 'Выключено';

  @override
  String get backupMessageHistory_title => 'Восстановление истории сообщений';

  @override
  String get backupMessageHistory_intro =>
      'Выберите резервную копию MeshCore Open с историей сообщений этой ноды. Сообщения сохраняются в текущем профиле приложения.';

  @override
  String get backupMessageHistory_empty =>
      'В файле нет поддерживаемой истории сообщений.';

  @override
  String get backupMessageHistory_waitForNode =>
      'Подключитесь к ноде, из которой сделана копия, дождитесь синхронизации и обновите предпросмотр.';

  @override
  String backupMessageHistory_summary(int count, int skipped) {
    return 'К проверке: $count. Пропущено сообщений из каналов без однозначного совпадения: $skipped.';
  }

  @override
  String backupMessageHistory_confirm(String node, int count) {
    return 'Импортировать историю ноды «$node»? Сообщений к проверке: $count. Совпадающие сообщения останутся без изменений.';
  }

  @override
  String backupMessageHistory_applied(int count) {
    return 'Добавлено сообщений: $count.';
  }

  @override
  String get backupMessageHistory_failed =>
      'Не удалось импортировать историю сообщений. Обновите предпросмотр.';

  @override
  String get backupMessageHistory_exportTitle => 'Копия истории сообщений';

  @override
  String get backupMessageHistory_exportIntro =>
      'Выберите, какую историю этой ноды сохранить в отдельный файл JSON. История каналов включается, если её можно однозначно связать с ключом канала.';

  @override
  String get backupMessageHistory_direct => 'Личные сообщения';

  @override
  String get backupMessageHistory_channels => 'Сообщения каналов';

  @override
  String get backupMessageHistory_exportNotReady =>
      'Подключитесь к ноде и дождитесь синхронизации выбранных данных.';

  @override
  String get backupMessageHistory_exportEmpty =>
      'Для выбранных разделов нет истории, которую можно сохранить.';

  @override
  String get backupMessageHistory_exportTooLarge =>
      'Копия превышает лимит восстановления в 32 МиБ. Попробуйте сохранить личную и канальную историю раздельно.';

  @override
  String get common_ok => 'OK';

  @override
  String get common_connect => 'Подключиться';

  @override
  String get common_unknownDevice => 'Неизвестное устройство';

  @override
  String get common_save => 'Сохранить';

  @override
  String get common_delete => 'Удалить';

  @override
  String get common_deleteAll => 'Удалить все';

  @override
  String get common_close => 'Закрыть';

  @override
  String get common_done => 'Готово';

  @override
  String get common_edit => 'Изменить';

  @override
  String get common_add => 'Добавить';

  @override
  String get common_settings => 'Настройки';

  @override
  String get common_disconnect => 'Отключить';

  @override
  String get common_connected => 'Подключено';

  @override
  String get common_disconnected => 'Отключено';

  @override
  String get common_create => 'Создать';

  @override
  String get common_continue => 'Продолжить';

  @override
  String get common_share => 'Поделиться';

  @override
  String get common_copy => 'Копировать';

  @override
  String get common_retry => 'Повторить';

  @override
  String get common_hide => 'Скрыть';

  @override
  String get common_remove => 'Убрать';

  @override
  String get common_enable => 'Включить';

  @override
  String get common_disable => 'Выключить';

  @override
  String get common_undo => 'Отменить';

  @override
  String get messageStatus_sent => 'Отправлено';

  @override
  String get messageStatus_delivered => 'Доставлено';

  @override
  String get messageStatus_pending => 'Отправка';

  @override
  String get messageStatus_failed => 'Не удалось отправить';

  @override
  String get messageStatus_repeated => 'Услышано повторение';

  @override
  String get messageStatus_failedChannel =>
      'Ваше радио не смогло отправить это сообщение.';

  @override
  String messageStatus_resending(Object maxResends, Object resends) {
    return 'Пока не услышано через достаточное число ретрансляторов. Повторно отправлено $resends из $maxResends раз.';
  }

  @override
  String messageStatus_hopsNotReached(Object hops, Object required) {
    return 'Отправлено, но в ответ услышано только через $hops из $required ретрансляторов. Возможно, сообщение дошло дальше, чем может услышать ваше радио.';
  }

  @override
  String get messageStatus_sentChannel =>
      'Отправлено. Каналы не подтверждают доставку, поэтому это означает лишь то, что сообщение отправлено вашим радио.';

  @override
  String get messageStatus_sentDirect =>
      'Отправлено. Ожидание подтверждения от контакта.';

  @override
  String messageStatus_heardRepeatedCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count',
      one: '1',
    );
    return 'Услышано повторений: $_temp0. Ближние ретрансляторы передали сообщение дальше.';
  }

  @override
  String get common_reboot => 'Перезагрузить';

  @override
  String get common_loading => 'Загрузка...';

  @override
  String get common_notAvailable => '—';

  @override
  String common_voltageValue(String volts) {
    return '$volts В';
  }

  @override
  String common_percentValue(int percent) {
    return '$percent%';
  }

  @override
  String get common_autoRefresh => 'Автообновление';

  @override
  String get common_interval => 'Интервал';

  @override
  String get common_default => 'По умолчанию';

  @override
  String get common_clear => 'Очистить';

  @override
  String get common_send => 'Отправить';

  @override
  String get common_apply => 'Применить';

  @override
  String get scanner_title => 'MeshCore Open (Advanced mod)';

  @override
  String get connectionChoiceUsbLabel => 'USB';

  @override
  String get connectionChoiceBluetoothLabel => 'Bluetooth';

  @override
  String get connectionChoiceTcpLabel => 'TCP';

  @override
  String get tcpScreenTitle => 'Подключение по TCP';

  @override
  String get tcpHostLabel => 'IP-адрес';

  @override
  String get tcpHostHint => '192.168.40.10 / example.com';

  @override
  String get tcpPortLabel => 'Порт';

  @override
  String get tcpPortHint => '5000';

  @override
  String get tcpStatus_notConnected => 'Введите адрес и подключитесь';

  @override
  String tcpStatus_connectingTo(String endpoint) {
    return 'Подключение к $endpoint...';
  }

  @override
  String get tcpErrorHostRequired => 'Необходимо указать IP-адрес.';

  @override
  String get tcpErrorPortInvalid =>
      'Порт должен находиться в диапазоне от 1 до 65535.';

  @override
  String get tcpErrorUnsupported =>
      'Протокол TCP не поддерживается на этой платформе.';

  @override
  String get tcpErrorTimedOut => 'Истекло время ожидания TCP-соединения.';

  @override
  String tcpConnectionFailed(String error) {
    return 'Не удалось установить соединение TCP: $error';
  }

  @override
  String get tcpBookmarksLabel => 'Последние подключения';

  @override
  String get tcpBookmarksSetName => 'Назначить имя закладке';

  @override
  String get tcpBookmarksFavouritesSubtitle =>
      'Когда отмечена, как избранное, не удаляется из истории подключений';

  @override
  String get usbScreenTitle => 'Подключение через USB';

  @override
  String get usbScreenSubtitle =>
      'Выберите обнаруженное устройство с последовательным интерфейсом и подключите его напрямую к вашему узлу MeshCore.';

  @override
  String get usbScreenStatus => 'Выберите USB-устройство';

  @override
  String get usbScreenNote =>
      'USB-серийный порт активен на поддерживаемых устройствах Android и настольных платформах.';

  @override
  String get usbScreenEmptyState =>
      'Не обнаружено устройств USB. Подключите одно из них и обновите список.';

  @override
  String get usbErrorPermissionDenied =>
      'Запрос на доступ через USB был отклонен.';

  @override
  String get usbErrorDeviceMissing =>
      'Выбранное USB-устройство больше недоступно.';

  @override
  String get usbErrorInvalidPort => 'Выберите действительное USB-устройство.';

  @override
  String get usbErrorBusy =>
      'Другой запрос на USB-подключение уже выполняется.';

  @override
  String get usbErrorNotConnected => 'Ни одно USB-устройство не подключено.';

  @override
  String get usbErrorOpenFailed =>
      'Не удалось открыть выбранное USB-устройство.';

  @override
  String get usbErrorConnectFailed =>
      'Не удалось установить соединение с выбранным USB-устройством.';

  @override
  String get usbErrorUnsupported =>
      'Поддержка последовательного USB отсутствует на данной платформе.';

  @override
  String get usbErrorAlreadyActive => 'USB-соединение уже установлено.';

  @override
  String get usbErrorNoDeviceSelected =>
      'Не было выбрано ни одно устройство USB.';

  @override
  String get usbErrorPortClosed => 'USB-соединение не установлено.';

  @override
  String get usbErrorConnectTimedOut =>
      'Истекло время ожидания подключения. Убедитесь, что на устройстве установлена прошивка USB Companion.';

  @override
  String get usbFallbackDeviceName => 'Устройство Web Serial';

  @override
  String get usbStatus_notConnected => 'Выберите USB-устройство';

  @override
  String get usbStatus_connecting => 'Подключение к USB-устройству...';

  @override
  String get usbStatus_searching => 'Поиск USB-устройств...';

  @override
  String usbConnectionFailed(String error) {
    return 'Не удалось установить соединение через USB: $error';
  }

  @override
  String get scanner_scanning => 'Поиск устройств...';

  @override
  String get scanner_connecting => 'Подключение...';

  @override
  String get scanner_disconnecting => 'Отключение...';

  @override
  String get scanner_notConnected => 'Не подключено';

  @override
  String scanner_connectedTo(String deviceName) {
    return 'Подключено к $deviceName';
  }

  @override
  String get scanner_searchingDevices => 'Поиск устройств MeshCore...';

  @override
  String get scanner_tapToScan =>
      'Нажмите «Сканирование», чтобы найти устройства MeshCore';

  @override
  String scanner_connectionFailed(String error) {
    return 'Подключение не удалось: $error';
  }

  @override
  String get scanner_stop => 'Стоп';

  @override
  String get scanner_scan => 'Сканировать';

  @override
  String get scanner_bluetoothOff => 'Bluetooth выключен';

  @override
  String get scanner_bluetoothOffMessage =>
      'Пожалуйста, включите Bluetooth, чтобы найти устройства.';

  @override
  String get scanner_chromeRequired => 'Требуется браузер Chrome';

  @override
  String get scanner_chromeRequiredMessage =>
      'Для поддержки Bluetooth в этом веб-приложении требуется Google Chrome или браузер на базе Chromium.';

  @override
  String get scanner_enableBluetooth => 'Включите Bluetooth';

  @override
  String get scanner_bluetoothWebUnsupported =>
      'Bluetooth недоступен в браузере. Подключитесь через USB.';

  @override
  String get device_quickSwitch => 'Быстрое переключение';

  @override
  String get device_meshcore => 'MeshCore';

  @override
  String get settings_title => 'Настройки';

  @override
  String get settings_deviceInfo => 'Информация об устройстве';

  @override
  String get settings_appSettings => 'Настройки приложения';

  @override
  String get settings_appSettingsSubtitle =>
      'Уведомления, сообщения и настройки карты';

  @override
  String get settings_nodeSettings => 'Настройки ноды';

  @override
  String get settings_nodeName => 'Имя ноды';

  @override
  String get settings_nodeNameNotSet => 'Не установлено';

  @override
  String get settings_nodeNameHint => 'Введите имя ноды';

  @override
  String get settings_nodeNameUpdated => 'Имя обновлено';

  @override
  String get settings_radioSettings => 'Настройки радио';

  @override
  String get settings_radioSettingsSubtitle =>
      'Частота, мощность и коэффициент распространения';

  @override
  String get settings_radioSettingsUpdated => 'Настройки радио обновлены';

  @override
  String get settings_regionSettings => 'Регионы';

  @override
  String get settings_regionSettingsSubtitle =>
      'Управление хранилищем регионов';

  @override
  String get settings_regionEmptyExplanation =>
      'Регионы ограничивают Flood-сообщения только ретрансляторами в заданной области. Получите их с ближних ретрансляторов или добавьте по названию.';

  @override
  String get settings_regionFetchFromRepeaters => 'Получить с ретрансляторов';

  @override
  String get settings_regionDefault => 'Регион по умолчанию';

  @override
  String get settings_regionDefaultSubtitle =>
      'Используется каналами без собственного региона';

  @override
  String get settings_regionDefaultNone => 'Нет';

  @override
  String settings_regionUseRadioDefault(String region) {
    return 'По умолчанию на радио ($region)';
  }

  @override
  String get settings_regionNoRegion => 'Без региона (без ограничения)';

  @override
  String get settings_regionRadioDefault => 'Регион радио по умолчанию';

  @override
  String get settings_regionRadioDefaultSubtitle =>
      'Сохраняется на радио. Его используют Flood-пакеты без региона — из этого и любого другого приложения, подключённого к радио.';

  @override
  String get settings_regionRadioDefaultUpdated =>
      'Регион радио по умолчанию обновлён';

  @override
  String get settings_regionRadioDefaultFailed =>
      'Не удалось обновить регион радио по умолчанию';

  @override
  String get settings_regionManagement_screenTitle => 'Управление регионами';

  @override
  String get settings_regionNameHint => 'Введите имя региона';

  @override
  String get settings_regionAddRegion => 'Добавить регион';

  @override
  String get settings_regionFetchRegions => 'Запросить регионы у репитеров';

  @override
  String get settings_regionFetchRegionsFail => 'Регионы не обнаружены';

  @override
  String get settings_regionFetchRegionsAlreadyExists =>
      'Этот регион уже добавлен';

  @override
  String settings_regionFetchWaitingDiscovery(int count, int seconds) {
    return 'Запрос обнаружения принят нодой. Найдено репитеров: $count. Ожидаем ответы (окно $seconds с).';
  }

  @override
  String settings_regionFetchWaitingRegions(int current, int total) {
    return 'Ожидаем регионы от репитера $current из $total…';
  }

  @override
  String get settings_regionFetchResponseReceived =>
      'Получен ответ на запрос регионов. Обрабатываем результаты…';

  @override
  String get settings_regionFetchRequestTimeout =>
      'Истекло время ожидания ответа на текущий запрос.';

  @override
  String get settings_regionFetchRequestFailed =>
      'Текущий запрос завершился с ошибкой.';

  @override
  String get settings_regionFetchCompleted => 'Опрос репитеров завершён.';

  @override
  String settings_regionFetchCompletedTimeouts(int count) {
    return 'Опрос завершён. Таймаутов запросов: $count. Полученные результаты показаны ниже.';
  }

  @override
  String settings_regionFetchCompletedErrors(int count) {
    return 'Опрос завершён с ошибками. Неуспешных запросов: $count.';
  }

  @override
  String settings_regionFetchDiscoveryEmpty(int seconds) {
    return 'Окно обнаружения ($seconds с) завершено. Нет доступных репитеров для запроса регионов.';
  }

  @override
  String get settings_regionFetchInterrupted =>
      'Соединение потеряно. Полученные результаты показаны ниже.';

  @override
  String settings_regionFetchSummary(
    int responses,
    int total,
    int regions,
    int timeouts,
  ) {
    return 'Ответов на запросы регионов: $responses/$total. Уникальных регионов: $regions. Таймаутов запросов: $timeouts.';
  }

  @override
  String get settings_regionName => 'Имя региона';

  @override
  String get settings_regionDeleted => 'Регион удалён';

  @override
  String get settings_deleteRegion => 'Удалить регион';

  @override
  String settings_deleteRegionConfirm(String region) {
    return 'Удалить \"$region\" из списка регионов?';
  }

  @override
  String get settings_location => 'Позиция';

  @override
  String get settings_locationSubtitle => 'Координаты GPS';

  @override
  String get settings_locationUpdated => 'Позиция и настройки GPS обновлены';

  @override
  String get settings_locationBothRequired => 'Введите широту и долготу.';

  @override
  String get settings_locationInvalid => 'Неверная широта или долгота.';

  @override
  String get settings_locationGPSEnable => 'Включить GPS';

  @override
  String get settings_locationGPSEnableSubtitle =>
      'Включение GPS для автоматического обновления позиции.';

  @override
  String get settings_locationIntervalSec =>
      'Интервал для позиционирования GPS (секунды)';

  @override
  String get settings_locationIntervalInvalid =>
      'Интервал должен составлять не менее 60 секунд и не более 86400 секунд.';

  @override
  String get settings_latitude => 'Широта';

  @override
  String get settings_longitude => 'Долгота';

  @override
  String get settings_contactSettings => 'Настройки контактов';

  @override
  String get settings_contactSettingsSubtitle =>
      'Настройки добавления контактов';

  @override
  String get settings_privacyMode => 'Режим конфиденциальности';

  @override
  String get settings_privacyModeSubtitle =>
      'Скрыть имя/местоположение в анонсах';

  @override
  String get settings_privacyModeToggle =>
      'Включить режим конфиденциальности, чтобы скрыть ваше имя и местоположение в анонсах.';

  @override
  String get settings_privacyModeEnabled => 'Режим конфиденциальности включен';

  @override
  String get settings_privacyModeDisabled =>
      'Режим конфиденциальности выключен';

  @override
  String get settings_privacy => 'Настройки конфиденциальности';

  @override
  String get settings_privacySubtitle =>
      'Контролируйте, какую информацию делиться.';

  @override
  String get settings_privacySettingsDescription =>
      'Выберите, какую информацию ваше устройство будет делиться с другими.';

  @override
  String get settings_denyAll => 'Отклонить все';

  @override
  String get settings_allowByContact => 'Только разрешённые мной контакты';

  @override
  String get settings_allowAll => 'Разрешить все';

  @override
  String get settings_telemetryBaseMode => 'Базовый режим телеметрии';

  @override
  String get settings_telemetryLocationMode =>
      'Режим местоположения телеметрии';

  @override
  String get settings_telemetryEnvironmentMode => 'Режим среды телеметрии';

  @override
  String get settings_telemetryPerContactHint =>
      'Чтобы разрешить контакт, откройте его чат и выберите «Настройки контактов» в меню.';

  @override
  String get settings_advertLocation => 'Местоположение в анонсе';

  @override
  String get settings_advertLocationSubtitle =>
      'Добавлять местоположение в анонс.';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdate =>
      'Автоматический анонс без хопов при обновлении GPS';

  @override
  String get settings_autoZeroHopAdvertOnGpsUpdateSubtitle =>
      'При изменении GPS-координат автоматически отправлять анонс нового местоположения только ближайшим нодам (требуется включить передачу местоположения в анонсе).';

  @override
  String get settings_multiAck => 'Несколько подтверждений';

  @override
  String get settings_multiAckSubtitle =>
      'Отправлять дополнительные ACK для лучшей доставки; расходует больше времени в эфире';

  @override
  String get settings_telemetryModeUpdated => 'Режим телеметрии обновлен';

  @override
  String get settings_actions => 'Действия';

  @override
  String get settings_export => 'Экспорт';

  @override
  String get settings_exportSubtitle => 'Экспорт контактов и репитеров в GPX';

  @override
  String get settings_deleteAllPaths => 'Удалить все маршруты';

  @override
  String get settings_deleteAllPathsSubtitle =>
      'Очистить все локальные данные о маршрутах в контактах. Маршруты на ноде затронуты не будут.';

  @override
  String get settings_sendAdvertisement => 'Отправить анонс';

  @override
  String get settings_sendAdvertisementSubtitle =>
      'Анонсировать присутствие сейчас';

  @override
  String get settings_advertisementSent => 'Анонс отправлен';

  @override
  String get settings_syncTime => 'Синхронизация времени';

  @override
  String get settings_syncTimeSubtitle => 'Синхронизировать время с телефоном';

  @override
  String get settings_timeSynchronized => 'Время синхронизировано';

  @override
  String get settings_refreshContacts => 'Обновить контакты';

  @override
  String get settings_refreshContactsSubtitle =>
      'Перезагрузить список контактов с устройства';

  @override
  String get settings_rebootDevice => 'Перезагрузить устройство';

  @override
  String get settings_rebootDeviceSubtitle =>
      'Перезапустить устройство MeshCore';

  @override
  String get settings_rebootDeviceConfirm =>
      'Вы уверены, что хотите перезагрузить устройство? Вы будете отключены.';

  @override
  String get settings_debug => 'Отладка';

  @override
  String get settings_companionDebugLog => 'Журнал отладки компаньона';

  @override
  String get settings_companionDebugLogSubtitle =>
      'Команды, ответы и необработанные данные, используемые для протоколов BLE, TCP и USB.';

  @override
  String get settings_appDebugLog => 'Журнал отладки приложения';

  @override
  String get settings_appDebugLogSubtitle => 'Сообщения отладки приложения';

  @override
  String get settings_about => 'О программе';

  @override
  String settings_aboutVersion(String version) {
    return 'MeshCore Open (Advanced mod) v$version';
  }

  @override
  String get settings_aboutLegalese => '2026 MeshCore Open Source Project';

  @override
  String get settings_aboutDescription =>
      'Открытое клиентское приложение на Flutter для устройств MeshCore в LoRa-сетях.';

  @override
  String get settings_aboutModDescription =>
      'Модификация «Advanced» базируется на оригинальном meshcore_open и предоставляет изменения, предложенные в репозиторий оригинального приложения или специфичные для территории использования, и поэтому не оформленные в виде PR.';

  @override
  String get settings_aboutModLink =>
      'Релизы на Github: \nhttps://github.com/HDDen/meshcore-open/releases \nГруппа модификации в TG: \nhttps://t.me/mcoadvanced \nСайт модификации: \nhttps://mcoadvanced.ru';

  @override
  String get settings_aboutOpenMeteoAttribution =>
      'Данные о высоте LOS: Open-Meteo (CC BY 4.0)';

  @override
  String get settings_infoName => 'Имя';

  @override
  String get settings_infoId => 'ID';

  @override
  String get settings_infoDeviceName => 'Наименование платы';

  @override
  String get settings_infoStatus => 'Статус';

  @override
  String get settings_infoBattery => 'Батарея';

  @override
  String get settings_infoPublicKey => 'Публичный ключ';

  @override
  String get settings_infoContactsCount => 'Количество контактов';

  @override
  String get settings_infoChannelCount => 'Количество каналов';

  @override
  String get settings_infoFirmware => 'Версия прошивки';

  @override
  String get settings_presets => 'Пресеты';

  @override
  String get settings_presetCustom => 'Пользовательский';

  @override
  String get settings_radioMatchWarning =>
      'Все узлы, с которыми вы общаетесь, должны использовать одинаковые частоту, полосу пропускания и SF. Скорость кодирования (CR) может отличаться.';

  @override
  String get settings_frequency => 'Частота (МГц)';

  @override
  String get settings_frequencyHelper => '150.0 – 2500.0';

  @override
  String get settings_frequencyInvalid => 'Недопустимая частота (150–2500 МГц)';

  @override
  String get settings_bandwidth => 'Полоса пропускания';

  @override
  String get settings_spreadingFactor => 'Коэффициент расширения';

  @override
  String get settings_codingRate => 'Коэффициент кодирования';

  @override
  String get settings_txPower => 'Мощность передачи (дБм)';

  @override
  String settings_txPowerRangeHelper(int min, int max) {
    return 'от $min до $max dBm';
  }

  @override
  String get settings_txPowerInvalid =>
      'Недопустимая мощность передачи (0–22 дБм)';

  @override
  String get settings_clientRepeat => 'Повторение \"вне сети\"';

  @override
  String settings_clientRepeatFrequencyNote(String freq) {
    return 'Частота $freq МГц для повторения вне сети';
  }

  @override
  String get settings_clientRepeatSubtitle =>
      'Позвольте этому устройству повторять пакеты данных для других устройств.';

  @override
  String get settings_clientRepeatFreqWarning =>
      'Для работы в режиме \"без подключения к сети\" требуется частота 433, 869.495 или 918 МГц.';

  @override
  String settings_error(String message) {
    return 'Ошибка: $message';
  }

  @override
  String get settings_channelResendTimeoutTitle =>
      'Задержка для ручной переотправки';

  @override
  String get settings_channelResendTimeoutSubtitle =>
      'Также влияет на внутренний механизм устранения отрисовки дублей исходящих сообщений';

  @override
  String get settings_channelMaxbytesOutgoingTitle =>
      'Ограничить payload исходящих канальных сообщений, байт';

  @override
  String get settings_channelMaxbytesOutgoingSubtitle =>
      'Лимит учитывает текст сообщения + имя отправителя. Замечено, что при превышении некоторого количества байт в сообщении перестают проходить отметки о репитах пакета. Особенно сильно это выражается при подключениях по BLE. Примерная граница, где подтверждения работают - 139 байт. Для TCP/USB этот лимит ~150 байт.';

  @override
  String get settings_quickAnswersTitle => 'Быстрые ответы';

  @override
  String get settings_quickAnswersSubtitle =>
      'Список строк, доступных для выбора в качестве быстрого ответа. Назначаются для контактов/каналов в их настройках.';

  @override
  String get settings_quickAnswersAddText => 'Введите текст ответа';

  @override
  String get settings_quickAnswersEditText => 'Редактирование ответа';

  @override
  String get settings_quickAnswersSelect => 'Включить эти ответы';

  @override
  String get settings_quickAnswersExists => 'Уже существует';

  @override
  String get settings_quickAnswersNotAdded =>
      'Вы еще не добавили быстрые ответы для этого чата!';

  @override
  String get settings_quickAnswersSendAtSelect => 'Отправлять при выборе';

  @override
  String get appSettings_title => 'Настройки приложения';

  @override
  String get appSettings_appearance => 'Внешний вид';

  @override
  String get appSettings_theme => 'Тема';

  @override
  String get appSettings_themeSystem => 'Как в системе';

  @override
  String get appSettings_themeLight => 'Светлая';

  @override
  String get appSettings_themeDark => 'Тёмная';

  @override
  String get appSettings_language => 'Язык';

  @override
  String get appSettings_languageSystem => 'Как в системе';

  @override
  String get appSettings_languageEn => 'Английский';

  @override
  String get appSettings_languageFr => 'Французский';

  @override
  String get appSettings_languageEs => 'Испанский';

  @override
  String get appSettings_languageDe => 'Немецкий';

  @override
  String get appSettings_languagePl => 'Польский';

  @override
  String get appSettings_languageSl => 'Словенский';

  @override
  String get appSettings_languagePt => 'Португальский (Бразилия)';

  @override
  String get appSettings_languageIt => 'Итальянский';

  @override
  String get appSettings_languageZh => 'Китайский';

  @override
  String get appSettings_languageSv => 'Шведский';

  @override
  String get appSettings_languageNl => 'Нидерландский';

  @override
  String get appSettings_languageSk => 'Словацкий';

  @override
  String get appSettings_languageBg => 'Болгарский';

  @override
  String get appSettings_languageRu => 'Русский';

  @override
  String get appSettings_languageUk => 'Українська';

  @override
  String get repeater_pathHashModeOption0 => '1 байт';

  @override
  String get repeater_pathHashModeOption1 => '2 байта';

  @override
  String get repeater_pathHashModeOption2 => '3 байта';

  @override
  String get repeater_pathHashModeOption3 => '4 байта';

  @override
  String get appSettings_enableMessageTracing =>
      'Включить трассировку сообщений';

  @override
  String get appSettings_enableMessageTracingSubtitle =>
      'Показывать подробные метаданные о маршрутизации и времени для сообщений';

  @override
  String get appSettings_enableTimeSeconds =>
      'Отображать секунды в информации о сообщении';

  @override
  String get appSettings_showKeyboardHidingButton =>
      'Показывать кнопку скрытия клавиатуры';

  @override
  String get settings_pathHashModeHelper =>
      'Размер каждого идентификатора узла, записываемого в маршрут flood-пакетов, отправляемых этим радио: 1 байт (256 идентификаторов, до 64 хопов), 2 байта (65 тыс. идентификаторов, до 32 хопов), 3 байта (16 млн идентификаторов, до 21 хопа). Более длинные идентификаторы уменьшают число коллизий, но ретрансляторы с прошивкой версии ниже v1.14 отбрасывают пакеты с 2- или 3-байтовыми идентификаторами.';

  @override
  String settings_requiresFirmware(Object version) {
    return 'Требуется прошивка $version или новее';
  }

  @override
  String get appSettings_channelMinHops =>
      'Повторно отправлять сообщения канала, пока они не пройдут достаточно далеко';

  @override
  String get appSettings_channelMinHopsSubtitle =>
      'Если ваше сообщение не услышано в ответ через достаточное число ретрансляторов, отправьте его снова. Расходует больше времени в эфире.';

  @override
  String appSettings_channelMinHopsCount(Object count) {
    return 'Требуется хопов: $count';
  }

  @override
  String appSettings_channelMinHopsRetries(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раз',
      one: '1 раза',
    );
    return 'Повторять до $_temp0';
  }

  @override
  String get appSettings_automaticDirectFloodRetries =>
      'Повторять для личных flood-сообщений';

  @override
  String get appSettings_channelMinHopsCountRepeaters =>
      'Также учитывать другие ближайшие репитеры';

  @override
  String appSettings_channelMinHopsRepeaterCount(Object count) {
    return 'Требуется ближайших репитеров: $count';
  }

  @override
  String appSettings_channelMinHopsCountRepeatersSubtitle(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count разных ближайших репитера',
      many: '$count разных ближайших репитеров',
      few: '$count разных ближайших репитера',
      one: '$count ближайший репитер',
    );
    return 'Считать сообщение отправленным, когда его повторят $_temp0, даже если вы не слышите, как оно идёт дальше.';
  }

  @override
  String get appSettings_regionOnHopsLine => 'Регион рядом с числом хопов';

  @override
  String get appSettings_regionOnHopsLineSubtitle =>
      'Показывать регион сообщения канала в одной строке с числом хопов, а не под ней.';

  @override
  String get appSettings_notifications => 'Уведомления';

  @override
  String get appSettings_enableNotifications => 'Включить уведомления';

  @override
  String get appSettings_enableNotificationsSubtitle =>
      'Получать уведомления о сообщениях и анонсах';

  @override
  String get appSettings_notificationPermissionDenied =>
      'Разрешение на уведомления отклонено';

  @override
  String get appSettings_notificationsEnabled => 'Уведомления включены';

  @override
  String get appSettings_notificationsDisabled => 'Уведомления отключены';

  @override
  String get appSettings_messageNotifications => 'Уведомления о сообщениях';

  @override
  String get appSettings_messageNotificationsSubtitle =>
      'Показывать уведомление при получении новых сообщений';

  @override
  String get appSettings_batteryOptimization => 'Работа в фоне';

  @override
  String get appSettings_batteryOptimizationSubtitle =>
      'Задайте для MeshCore Open значение «Не оптимизировать» в настройках батареи, чтобы сообщения продолжали приходить в фоне';

  @override
  String get appSettings_channelMessageNotifications =>
      'Уведомления о сообщениях в каналах';

  @override
  String get appSettings_channelMessageNotificationsSubtitle =>
      'Показывать уведомление при получении сообщений в каналах';

  @override
  String get appSettings_advertisementNotifications => 'Уведомления об анонсах';

  @override
  String get appSettings_advertisementNotificationsSubtitle =>
      'Показывать уведомление при обнаружении новых нод';

  @override
  String get appSettings_messaging => 'Обмен сообщениями';

  @override
  String get appSettings_clearPathOnMaxRetry =>
      'Сбросить маршрут после максимального числа попыток';

  @override
  String get appSettings_clearPathOnMaxRetrySubtitle =>
      'Сбросить маршрут контакта после 5 неудачных попыток отправки';

  @override
  String get appSettings_pathsWillBeCleared =>
      'Маршруты будут сброшены после 5 неудачных попыток';

  @override
  String get appSettings_pathsWillNotBeCleared =>
      'Маршруты не будут автоматически сбрасываться';

  @override
  String get appSettings_autoRouteRotation =>
      'Автоматическое переключение маршрутов';

  @override
  String get appSettings_autoRouteRotationSubtitle =>
      'Циклически переключаться между лучшими маршрутами и режимом flood';

  @override
  String get appSettings_experimentalRouteRanking =>
      'Экспериментальный выбор маршрута';

  @override
  String get appSettings_experimentalRouteRankingHelp =>
      'При повторах выбирает маршрут с учётом недавних доставок и слышимости.';

  @override
  String get appSettings_autoRouteRotationEnabled =>
      'Автоматическое переключение маршрутов включено';

  @override
  String get appSettings_autoRouteRotationDisabled =>
      'Автоматическое переключение маршрутов отключено';

  @override
  String get appSettings_maxRouteWeight =>
      'Максимальный допустимый вес маршрута';

  @override
  String get appSettings_maxRouteWeightSubtitle =>
      'Максимальный вес, который маршрут может накопить благодаря успешным доставкам.';

  @override
  String get appSettings_initialRouteWeight => 'Начальный вес маршрута';

  @override
  String get appSettings_initialRouteWeightSubtitle =>
      'Начальный вес для новых, только что открытых маршрутов';

  @override
  String get appSettings_routeWeightSuccessIncrement =>
      'Увеличение веса успеха';

  @override
  String get appSettings_routeWeightSuccessIncrementSubtitle =>
      'Вес, добавленный к маршруту после успешной доставки.';

  @override
  String get appSettings_routeWeightFailureDecrement =>
      'Уменьшение веса неудачи';

  @override
  String get appSettings_routeWeightFailureDecrementSubtitle =>
      'Вес, который был удален с пути после неудачной доставки.';

  @override
  String get appSettings_maxMessageRetries =>
      'Максимальное количество повторных попыток отправки сообщения';

  @override
  String get appSettings_maxMessageRetriesSubtitle =>
      'Количество попыток повторной отправки сообщения перед тем, как пометить его как неудачное.';

  @override
  String get appSettings_battery => 'Батарея';

  @override
  String get appSettings_batteryChemistry => 'Химия батареи';

  @override
  String appSettings_batteryChemistryPerDevice(String deviceName) {
    return 'Установить для устройства ($deviceName)';
  }

  @override
  String get appSettings_batteryChemistryConnectFirst =>
      'Подключитесь к устройству, чтобы выбрать';

  @override
  String get appSettings_batteryNmc => '18650 NMC (3.0–4.2 В)';

  @override
  String get appSettings_batteryLifepo4 => 'LiFePO4 (2.6–3.65 В)';

  @override
  String get appSettings_batteryLipo => 'LiPo (3.0–4.2 В)';

  @override
  String get appSettings_mapDisplay => 'Отображение карты';

  @override
  String get appSettings_showRepeaters => 'Показывать репитеры';

  @override
  String get appSettings_showRepeatersSubtitle =>
      'Отображать репитеры на карте';

  @override
  String get appSettings_showChatNodes => 'Показывать чат-ноды';

  @override
  String get appSettings_showChatNodesSubtitle =>
      'Отображать чат-ноды на карте';

  @override
  String get appSettings_showOtherNodes => 'Показывать другие ноды';

  @override
  String get appSettings_showOtherNodesSubtitle =>
      'Отображать другие типы нод на карте';

  @override
  String get appSettings_showOnlineLinks => 'Линии связей на онлайн-карте';

  @override
  String get appSettings_showOnlineLinksSubtitle =>
      'Показывать линии связей между нодами онлайн-карты';

  @override
  String get appSettings_timeFilter => 'Фильтр по времени';

  @override
  String get appSettings_timeFilterShowAll => 'Показывать все ноды';

  @override
  String appSettings_timeFilterShowLast(int hours) {
    return 'Показывать ноды за последние $hours ч';
  }

  @override
  String get appSettings_mapTimeFilter => 'Временной фильтр карты';

  @override
  String get appSettings_showNodesDiscoveredWithin =>
      'Показывать ноды, обнаруженные за:';

  @override
  String get appSettings_allTime => 'Всё время';

  @override
  String get appSettings_lastHour => 'Последний час';

  @override
  String get appSettings_last6Hours => 'Последние 6 часов';

  @override
  String get appSettings_last24Hours => 'Последние 24 часа';

  @override
  String get appSettings_lastWeek => 'Последнюю неделю';

  @override
  String get appSettings_rasterTileSource => 'Источник растровых тайлов';

  @override
  String get appSettings_stadiaEndpoint => 'Конечная точка Stadia';

  @override
  String get appSettings_stadiaApiKey => 'Ключ API Stadia';

  @override
  String get appSettings_stadiaApiKeyRequired =>
      'Требуется для использования Stadia Maps';

  @override
  String appSettings_stadiaApiKeyConfigured(String maskedKey) {
    return 'Настроено: $maskedKey';
  }

  @override
  String get appSettings_stadiaApiKeyDialogDescription =>
      'Введите свой ключ API Stadia Maps. Приложение использует его для запросов растровых тайлов.';

  @override
  String get appSettings_offlineMapCache => 'Кэш офлайн-карты';

  @override
  String get appSettings_unitsTitle => 'Единицы';

  @override
  String get appSettings_unitsMetric => 'Метрическая (м/км)';

  @override
  String get appSettings_unitsImperial => 'Имперская (ft / mi)';

  @override
  String get appSettings_noAreaSelected => 'Область не выбрана';

  @override
  String appSettings_areaSelectedZoom(int minZoom, int maxZoom) {
    return 'Область выбрана (масштаб $minZoom–$maxZoom)';
  }

  @override
  String get appSettings_debugCard => 'Отладка';

  @override
  String get appSettings_appDebugLogging => 'Журнал отладки приложения';

  @override
  String get appSettings_appDebugLoggingSubtitle =>
      'Записывать отладочные сообщения приложения для диагностики';

  @override
  String get appSettings_appDebugLoggingEnabled =>
      'Журнал отладки приложения включён';

  @override
  String get appSettings_appDebugLoggingDisabled =>
      'Журнал отладки приложения отключён';

  @override
  String get contacts_title => 'Контакты';

  @override
  String get contacts_noContacts => 'Контактов пока нет';

  @override
  String get contacts_contactsWillAppear =>
      'Контакты появятся, когда устройства начнут анонсировать себя';

  @override
  String get contacts_unread => 'Непрочитанное';

  @override
  String get contacts_searchContactsNoNumber => 'Поиск контактов...';

  @override
  String contacts_searchContacts(int number, String str) {
    return 'Поиск $number$str контактов...';
  }

  @override
  String contacts_searchFavorites(int number, String str) {
    return 'Поиск $number$str избранного...';
  }

  @override
  String contacts_searchUsers(int number, String str) {
    return 'Поиск $number$str пользователей...';
  }

  @override
  String contacts_searchRepeaters(int number, String str) {
    return 'Поиск $number$str репитеров...';
  }

  @override
  String contacts_searchRoomServers(int number, String str) {
    return 'Поиск $number$str серверов комнат...';
  }

  @override
  String get contacts_noUnreadContacts => 'Нет непрочитанных контактов';

  @override
  String get contacts_noContactsFound => 'Контакты или группы не найдены';

  @override
  String get contacts_storageFull =>
      'Хранилище контактов на узле заполнено. Новые узлы нельзя добавить, пока контакты не удалены.';

  @override
  String get contacts_deleteContact => 'Удалить контакт';

  @override
  String contacts_removeConfirm(String contactName) {
    return 'Удалить $contactName из контактов?';
  }

  @override
  String get contacts_removeFromContacts => 'Убрать из контактов';

  @override
  String contacts_removeFromContactsConfirm(String contactName) {
    return '$contactName будет перемещён в «Обнаруженные контакты». История чата будет удалена.';
  }

  @override
  String get contacts_keepChatHistory => 'Сохранить историю чата';

  @override
  String get contacts_remove => 'Убрать';

  @override
  String contacts_discoveredNearby(int count) {
    return 'Обнаружены поблизости ($count)';
  }

  @override
  String get contacts_noContactsDiscoveredHint =>
      'Узлы, которые слышит ваше радио, но которые ещё не добавлены, перечислены в разделе «Обнаруженные контакты»';

  @override
  String get contacts_manageRepeater => 'Управление репитером';

  @override
  String get contacts_requestRegions => 'Запросить регионы';

  @override
  String get contacts_manageRoom => 'Управление сервером комнат';

  @override
  String get contacts_roomLogin => 'Вход на сервер комнат';

  @override
  String get contacts_openChat => 'Открыть чат';

  @override
  String get contacts_editGroup => 'Изменить группу';

  @override
  String get contacts_deleteGroup => 'Удалить группу';

  @override
  String contacts_deleteGroupConfirm(String groupName) {
    return 'Удалить \"$groupName\"?';
  }

  @override
  String get contacts_newGroup => 'Новая группа';

  @override
  String get contacts_newGroupDescription =>
      'Объединяет каналы/контакты в папку';

  @override
  String get contacts_moreOptions => 'Больше вариантов';

  @override
  String get contacts_searchOpen => 'Найти контакты';

  @override
  String get contacts_searchClose => 'Закрыть поиск';

  @override
  String get contacts_groupName => 'Имя группы';

  @override
  String get contacts_groupNameRequired => 'Имя группы обязательно';

  @override
  String get contacts_groupNameReserved => 'Это имя группы зарезервировано';

  @override
  String contacts_groupAlreadyExists(String name) {
    return 'Группа \"$name\" уже существует';
  }

  @override
  String get contacts_filterContacts => 'Фильтр контактов...';

  @override
  String get contacts_noContactsMatchFilter =>
      'Нет контактов, соответствующих фильтру';

  @override
  String get contacts_noMembers => 'Нет участников';

  @override
  String get contacts_lastSeenNow => 'Только что';

  @override
  String contacts_lastSeenMinsAgo(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String get contacts_lastSeenHourAgo => '1 час назад';

  @override
  String contacts_lastSeenHoursAgo(int hours) {
    return '$hours ч назад';
  }

  @override
  String get contacts_lastSeenDayAgo => '1 день назад';

  @override
  String contacts_lastSeenDaysAgo(int days) {
    return '$days дн. назад';
  }

  @override
  String get contact_info => 'Контактная информация';

  @override
  String get contact_settings => 'Настройки контактов';

  @override
  String get contact_telemetry => 'Телеметрия';

  @override
  String get contact_lastSeen => 'Последний раз видели';

  @override
  String get contact_clearChat => 'Очистить чат';

  @override
  String get contact_clearChatConfirm => 'Удалить сообщения из чата?';

  @override
  String get contact_teleBase => 'База телеметрии';

  @override
  String get contact_teleBaseSubtitle =>
      'Разрешить обмен уровнем заряда батареи и базовой телеметрией';

  @override
  String get contact_teleLoc => 'Местоположение телеметрии';

  @override
  String get contact_teleLocSubtitle =>
      'Разрешить обмен данными о местоположении';

  @override
  String get contact_teleEnv => 'Среда телеметрии';

  @override
  String get contact_teleEnvSubtitle =>
      'Разрешить обмен данными датчиков окружающей среды';

  @override
  String get channels_title => 'Каналы';

  @override
  String get channels_noChannelsConfigured => 'Каналы не настроены';

  @override
  String get channels_addPublicChannel => 'Добавить публичный канал';

  @override
  String get channels_searchChannels => 'Поиск каналов...';

  @override
  String get channels_noChannelsFound => 'Каналы не найдены';

  @override
  String channels_channelIndex(int index) {
    return 'Канал $index';
  }

  @override
  String get channels_public => 'Публичный';

  @override
  String channels_via(String path) {
    return 'через $path';
  }

  @override
  String get channels_private => 'Приватный';

  @override
  String get channels_hashtag => 'Хэштег';

  @override
  String get channels_addSectionJoin => 'Присоединиться';

  @override
  String get channels_addSectionCreate => 'Создать новый';

  @override
  String get channels_dragToReorder => 'Перетащите, чтобы изменить порядок';

  @override
  String get channels_editChannel => 'Изменить канал';

  @override
  String get channels_muteChannel => 'Заглушить, кроме упоминаний';

  @override
  String get channels_unmuteChannel => 'Включить уведомления канала';

  @override
  String get channels_deleteChannel => 'Удалить канал';

  @override
  String channels_deleteChannelConfirm(String name) {
    return 'Удалить \"$name\"? Это действие нельзя отменить.';
  }

  @override
  String channels_channelDeleteFailed(String name) {
    return 'Не удалось удалить канал $name.';
  }

  @override
  String channels_channelDeleted(String name) {
    return 'Канал \"$name\" удалён';
  }

  @override
  String get channels_addChannel => 'Добавить канал';

  @override
  String get channels_channelIndexLabel => 'Индекс канала';

  @override
  String get channels_channelName => 'Имя канала';

  @override
  String get channels_usePublicChannel => 'Использовать публичный канал';

  @override
  String get channels_standardPublicPsk => 'Стандартный публичный PSK';

  @override
  String get channels_pskHex => 'PSK (Hex)';

  @override
  String get channels_generateRandomPsk => 'Сгенерировать случайный PSK';

  @override
  String get channels_enterChannelName => 'Введите имя канала';

  @override
  String get channels_pskMustBe32Hex =>
      'PSK должен содержать 32 шестнадцатеричных символа';

  @override
  String channels_channelAdded(String name) {
    return 'Канал \"$name\" добавлен';
  }

  @override
  String channels_editChannelTitle(int index) {
    return 'Изменить канал $index';
  }

  @override
  String get channels_smazCompression => 'Сжатие SMAZ';

  @override
  String get channels_cyr2latCompression => 'Сжатие Cyr2Lat';

  @override
  String get channels_cyr2latCompressionDscr =>
      'Заменяет некоторые кириллические символы на латиницу при отправке.';

  @override
  String get channels_mcotxtCompression => 'Сжатие MCOtxt';

  @override
  String get channels_cyr2latSettingsHeading => 'Настройка Cyr2Lat';

  @override
  String get channels_cyr2latSettingsSubheading => 'Список замен';

  @override
  String get channels_cyr2latSettingsDscr =>
      'Редактировать JSON-конфигурацию замены символов';

  @override
  String get channels_cyr2latSettingsDialogHint => 'JSON-карта замен';

  @override
  String channels_cyr2latSettingsDialogWrongJSON(Object error) {
    return 'Некорректный JSON: $error';
  }

  @override
  String channels_channelUpdated(String name) {
    return 'Канал \"$name\" обновлён';
  }

  @override
  String get channels_changeWidgetColor => 'Цвет виджета';

  @override
  String get channels_changeWidgetTextColor => 'Цвет текста виджета';

  @override
  String get channels_changeGroupEmpty => 'Здесь пока пусто';

  @override
  String get channels_allowOrderingInGroup =>
      'Сортировка каналов внутри группы';

  @override
  String get settings_cyr2latProfileAdd => 'Добавить профиль Cyr2Lat';

  @override
  String get settings_cyr2latProfileName => 'Название профиля';

  @override
  String get settings_cyr2latProfileNameEmpty =>
      'Название профиля не может быть пустым';

  @override
  String get settings_cyr2latProfileAdded => 'Профиль добавлен';

  @override
  String get settings_cyr2latProfileUpdated => 'Профиль успешно обновлен';

  @override
  String get settings_cyr2latProfileEdit => 'Редактировать профиль Cyr2Lat';

  @override
  String get settings_cyr2latProfileDelete => 'Удалить профиль Cyr2Lat';

  @override
  String get settings_cyr2latProfileDeleted => 'Профиль успешно удален';

  @override
  String settings_cyr2latProfileDeleteDscr(String name) {
    return 'Вы действительно хотите удалить профиль \"$name\"?';
  }

  @override
  String get settings_mcmpTextLimit => 'MCMP: лимит символов для вставки';

  @override
  String get settings_sendingDelayForCancellation =>
      'Задержка отправки для её отмены';

  @override
  String get settings_useSendingDelay => 'Отправлять с задержкой';

  @override
  String get chat_cancelSend => 'отменить отправку';

  @override
  String get settings_doNotFilterMessagesOnChannels =>
      'Считать сообщения в этих каналах безусловно доставленными';

  @override
  String get settings_doNotFilterMessagesOnChannelsSubtitle =>
      'Сообщения в перечисленные каналы отправляются без ожидания подтверждения от ноды и без повторов.';

  @override
  String get channels_publicChannelAdded => 'Публичный канал добавлен';

  @override
  String get channels_sortBy => 'Сортировка';

  @override
  String get channels_sortManual => 'Вручную';

  @override
  String get channels_sortAZ => 'По алфавиту';

  @override
  String get channels_sortLatestMessages => 'По последним сообщениям';

  @override
  String get channels_sortUnread => 'По непрочитанным';

  @override
  String get channels_createPrivateChannel => 'Создать приватный канал';

  @override
  String get channels_createPrivateChannelDesc => 'Защищён секретным ключом.';

  @override
  String get channels_joinPrivateChannel =>
      'Присоединиться к приватному каналу';

  @override
  String get channels_joinPrivateChannelDesc =>
      'Введите секретный ключ вручную.';

  @override
  String get channels_joinPublicChannel => 'Присоединиться к публичному каналу';

  @override
  String get channels_joinPublicChannelDesc =>
      'К этому каналу может присоединиться любой.';

  @override
  String get channels_joinHashtagChannel => 'Присоединиться к хэштег-каналу';

  @override
  String get channels_joinHashtagChannelDesc =>
      'К хэштег-каналам может присоединиться любой.';

  @override
  String get channels_scanQrCode => 'Сканировать QR-код';

  @override
  String get channels_scanQrCodeComingSoon => 'Скоро будет';

  @override
  String get channels_enterHashtag => 'Введите хэштег';

  @override
  String get channels_hashtagHint => 'например, #команда';

  @override
  String get channels_hashtagMcoaHint =>
      'Заглавные буквы и «_» поддерживаются только в MCOa';

  @override
  String channels_regionSetTo(String region) {
    return 'Регион: $region';
  }

  @override
  String get channels_regionNotSet => 'Регион: отсутствует';

  @override
  String get channels_regionSelect_Title => 'Назначить регион';

  @override
  String get channels_clearRegion => 'Очистить региональность';

  @override
  String get channels_regionDefaultSuffix => '(по умолчанию)';

  @override
  String get channels_regionRadioDefaultSuffix => '(по умолчанию на радио)';

  @override
  String channels_regionRadioDefaultApplies(String region) {
    return 'Это радио отправляет Flood без региона в свой регион по умолчанию: $region.';
  }

  @override
  String get channels_regionSelectExplanation =>
      'Flood-сообщения в этом канале будут пересылаться только ретрансляторами в выбранном регионе.';

  @override
  String get channels_regionEmpty => 'Регионов пока нет.';

  @override
  String get channels_manageRegions => 'Управление регионами';

  @override
  String get chat_noMessages => 'Сообщений пока нет';

  @override
  String get chat_sendMessage => 'Отправить сообщение';

  @override
  String chat_sendMessageTo(String contactName) {
    return 'Отправить сообщение $contactName';
  }

  @override
  String get chat_sendMessageToStart => 'Отправьте сообщение, чтобы начать';

  @override
  String get chat_originalMessageNotFound => 'Исходное сообщение не найдено';

  @override
  String chat_replyingTo(String name) {
    return 'Ответ для $name';
  }

  @override
  String chat_replyTo(String name) {
    return 'Ответить $name';
  }

  @override
  String get chat_location => 'Местоположение';

  @override
  String get chat_typeMessage => 'Напишите сообщение...';

  @override
  String get chat_futureTimestampWarning =>
      'Время этого сообщения в будущем, поэтому часы отправителя могут быть неверны. Сообщение показано в порядке получения.';

  @override
  String chat_messageTooLong(int maxBytes) {
    return 'Сообщение слишком длинное (макс. $maxBytes байт).';
  }

  @override
  String get chat_messageCopied => 'Сообщение скопировано';

  @override
  String get chat_messageDeleted => 'Сообщение удалено';

  @override
  String get chat_selectMessages => 'Выбрать сообщения';

  @override
  String get chat_clearSelection => 'Снять выделение';

  @override
  String get chat_deleteSelectedFailed =>
      'Не удалось удалить все выбранные сообщения.';

  @override
  String get chat_selectAll => 'Выбрать все загруженные сообщения';

  @override
  String chat_selectedCount(int count) {
    return 'Выбрано: $count';
  }

  @override
  String chat_confirmDeleteSelected(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалить выбранные сообщения ($count)?',
      one: 'Удалить выбранное сообщение ($count)?',
    );
    return '$_temp0';
  }

  @override
  String get chat_retryingMessage => 'Повтор отправки сообщения';

  @override
  String chat_retryingMessageWait(Object seconds) {
    return 'Пожалуйста, подождите ещё $seconds сек. перед переотправкой';
  }

  @override
  String chat_retryCount(int current, int max) {
    return 'Попытка $current/$max';
  }

  @override
  String get chat_sendGif => 'Отправить GIF';

  @override
  String get chat_shareMyLocation => 'Поделиться моим местоположением';

  @override
  String get chat_noRadioLocation => 'В вашем радио не задано местоположение';

  @override
  String get chat_removeGif => 'Удалить GIF';

  @override
  String get chat_cancelReply => 'Отменить ответ';

  @override
  String get chat_receivedGif => 'Получен GIF';

  @override
  String get chat_reply => 'Ответить';

  @override
  String get chat_addReaction => 'Добавить реакцию';

  @override
  String get chat_me => 'Я';

  @override
  String get emojiCategorySmileys => 'Смайлы';

  @override
  String get emojiCategoryGestures => 'Жесты';

  @override
  String get emojiCategoryHearts => 'Сердечки';

  @override
  String get emojiCategoryObjects => 'Предметы';

  @override
  String get gifPicker_title => 'Выберите GIF';

  @override
  String get gifPicker_searchHint => 'Поиск GIF...';

  @override
  String get gifPicker_poweredBy => 'Работает на GIPHY';

  @override
  String get gifPicker_noGifsFound => 'GIF не найдены';

  @override
  String get gifPicker_failedLoad => 'Не удалось загрузить GIF';

  @override
  String get gifPicker_failedSearch => 'Не удалось выполнить поиск GIF';

  @override
  String get gifPicker_noInternet => 'Нет подключения к интернету';

  @override
  String get debugLog_appTitle => 'Журнал отладки приложения';

  @override
  String get debugLog_bleTitle => 'Журнал отладки BLE';

  @override
  String get debugLog_copyLog => 'Копировать журнал';

  @override
  String get debugLog_clearLog => 'Очистить журнал';

  @override
  String get debugLog_copied => 'Журнал отладки скопирован';

  @override
  String get debugLog_bleCopied => 'Журнал BLE скопирован';

  @override
  String get debugLog_noEntries => 'Журнал отладки пока пуст';

  @override
  String get debugLog_enableInSettings =>
      'Включите запись журнала отладки в настройках';

  @override
  String get debugLog_frames => 'Фреймы';

  @override
  String get debugLog_rawLogRx => 'Сырой журнал приёма';

  @override
  String get debugLog_noBleActivity => 'Активность BLE пока отсутствует';

  @override
  String debugFrame_length(int count) {
    return 'Длина фрейма: $count байт';
  }

  @override
  String debugFrame_command(String value) {
    return 'Команда: 0x$value';
  }

  @override
  String get debugFrame_textMessageHeader => 'Фрейм текстового сообщения:';

  @override
  String debugFrame_destinationPubKey(String pubKey) {
    return '- Публичный ключ получателя: $pubKey';
  }

  @override
  String debugFrame_timestamp(int timestamp) {
    return '- Временная метка: $timestamp';
  }

  @override
  String debugFrame_flags(String value) {
    return '- Флаги: 0x$value';
  }

  @override
  String debugFrame_textType(int type, String label) {
    return '- Тип текста: $type ($label)';
  }

  @override
  String get debugFrame_textTypeCli => 'CLI';

  @override
  String get debugFrame_textTypePlain => 'Обычный';

  @override
  String debugFrame_text(String text) {
    return '- Текст: \"$text\"';
  }

  @override
  String get debugFrame_hexDump => 'Шестнадцатеричный дамп:';

  @override
  String chat_hopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'хопов',
      many: 'хопов',
      few: 'хопа',
      one: 'хоп',
    );
    return '$count $_temp0';
  }

  @override
  String get chat_removePath => 'Удалить маршрут';

  @override
  String get chat_noPathHistoryYet =>
      'История маршрутов пока пуста.\nОтправьте сообщение, чтобы обнаружить маршруты.';

  @override
  String get chat_pathCleared =>
      'Маршрут очищен. Следующее сообщение обновит маршрут.';

  @override
  String get chat_fullPath => 'Полный маршрут';

  @override
  String get routing_title => 'Маршрутизация';

  @override
  String get routing_modeAuto => 'Авто';

  @override
  String get routing_modeFlood => 'Flood';

  @override
  String get routing_modeDirect => 'Прямой';

  @override
  String get routing_modeManual => 'Вручную';

  @override
  String get routing_modeAutoHint =>
      'Автоматически выбирает лучший известный маршрут; если маршрут неизвестен, использует flood.';

  @override
  String get routing_modeFloodHint =>
      'Передача через все репитеры. Самый надёжный способ, но занимает больше эфирного времени.';

  @override
  String get routing_modeManualHint =>
      'Всегда следует точно по указанному вами маршруту.';

  @override
  String get routing_modeDirectHint =>
      'Отправляет напрямую, без репитеров. Используйте, если контакт в зоне прямой радиосвязи.';

  @override
  String get routing_currentRoute => 'Текущий маршрут';

  @override
  String get routing_directNoHops => 'Прямое соединение – без ретрансляторов';

  @override
  String get routing_noPathYet =>
      'Пока нет маршрута. Следующее сообщение будет отправлено через flood, пока маршрут не будет обнаружен.';

  @override
  String get routing_floodBroadcast => 'Транслируется через все репитеры';

  @override
  String get routing_editPath => 'Изменить путь';

  @override
  String get routing_forgetPath => 'Забыть маршрут';

  @override
  String get routing_knownPaths => 'Известные маршруты';

  @override
  String get routing_knownPathsHint =>
      'Нажмите на маршрут для переключения на него.';

  @override
  String get routing_inUse => 'В эксплуатации';

  @override
  String get routing_qualityStrong => 'Сильный первый хоп';

  @override
  String get routing_qualityGood => 'Хороший первый хоп';

  @override
  String get routing_qualityFair => 'Средний первый хоп';

  @override
  String get routing_qualityWorked => 'Осуществлено';

  @override
  String get routing_qualityFlood => 'Услышан через flood';

  @override
  String get routing_qualityUntested => 'Непроверенный';

  @override
  String routing_lastWorked(String when) {
    return 'сработало $when';
  }

  @override
  String get routing_neverWorked => 'неподтверждённый';

  @override
  String routing_deliveryCounts(int successes, int failures) {
    return 'доставлено: $successes, не доставлено: $failures';
  }

  @override
  String get routing_floodDelivery => 'Доставка флудом';

  @override
  String get pathEditor_pickOnMap => 'Выбрать на карте';

  @override
  String get pathEditor_title => 'Создать маршрут';

  @override
  String pathEditor_hopCounter(int count) {
    return '$count из 64 хопов';
  }

  @override
  String get pathEditor_noHops =>
      'Хопы пока не добавлены. Нажмите на репитеры ниже, чтобы добавить их по порядку, или сохраните без хопов для прямой отправки.';

  @override
  String get pathEditor_addHops => 'Добавьте хопы по порядку';

  @override
  String get pathEditor_searchRepeaters => 'Поиск репитеров';

  @override
  String get pathEditor_advancedHex =>
      'Продвинутый уровень: прямой путь в шестнадцатеричном формате';

  @override
  String get pathEditor_hexLabel => 'Префиксы шестнадцатеричной системы';

  @override
  String get pathEditor_hexHelper =>
      'Два шестнадцатеричных символа на хоп, разделённые запятыми';

  @override
  String pathEditor_invalidTokens(String tokens) {
    return 'Неверно: $tokens';
  }

  @override
  String get pathEditor_tooManyHops => 'Максимум 64 хопа';

  @override
  String get pathEditor_usePath => 'Используйте этот путь';

  @override
  String get pathEditor_removeHop => 'Удалить хоп';

  @override
  String get pathEditor_unknownHop => 'Неизвестный репитер';

  @override
  String get chat_pathSavedLocally =>
      'Сохранено локально. Подключитесь для синхронизации.';

  @override
  String get chat_pathDeviceConfirmed => 'Подтверждено устройством.';

  @override
  String get chat_pathDeviceNotConfirmed => 'Ещё не подтверждено устройством.';

  @override
  String get chat_type => 'Тип';

  @override
  String get chat_path => 'Маршрут';

  @override
  String get chat_viewPathOnMap => 'Показать маршрут на карте';

  @override
  String get chat_publicKey => 'Публичный ключ';

  @override
  String get chat_compressOutgoingMessages => 'Сжимать исходящие сообщения';

  @override
  String get chat_floodForced => 'Flood (принудительно)';

  @override
  String get chat_directForced => 'Прямой (принудительно)';

  @override
  String chat_hopsForced(int count) {
    return '$count хоп(ов) (принудительно)';
  }

  @override
  String get chat_floodAuto => 'Flood (авто)';

  @override
  String get chat_direct => 'Прямой';

  @override
  String get chat_poiShared => 'Точка интереса отправлена';

  @override
  String chat_unread(int count) {
    return 'Непрочитанных: $count';
  }

  @override
  String get chat_markAsUnread => 'Пометить как непрочитанные';

  @override
  String get chat_newMessages => 'Новые сообщения';

  @override
  String get chat_today => 'Сегодня';

  @override
  String get chat_yesterday => 'Вчера';

  @override
  String get chat_openLink => 'Открыть ссылку?';

  @override
  String get chat_openLinkConfirmation =>
      'Хотите открыть эту ссылку в вашем браузере?';

  @override
  String get chat_open => 'Открыть';

  @override
  String chat_couldNotOpenLink(String url) {
    return 'Не удалось открыть ссылку: $url';
  }

  @override
  String get chat_invalidLink => 'Неправильный формат ссылки';

  @override
  String get map_title => 'Карта нод';

  @override
  String get map_searchHint => 'Поиск по имени или ID узла';

  @override
  String get map_activity => 'Активность';

  @override
  String get map_online => 'Онлайн';

  @override
  String get map_recent => 'Недавно';

  @override
  String get map_stale => 'Устаревший';

  @override
  String get map_visible => 'Видимый';

  @override
  String get map_hidden => 'Скрытый';

  @override
  String get map_centerOnNode => 'Центрировать на узле';

  @override
  String get map_centerOnMe => 'Центрировать на моём местоположении';

  @override
  String get map_details => 'Детали';

  @override
  String get map_noGps => 'Без GPS';

  @override
  String get map_noResults => 'Не найдено соответствующих узлов';

  @override
  String get map_lineOfSight => 'Линия видимости';

  @override
  String get map_losScreenTitle => 'Линия видимости';

  @override
  String get map_noNodesWithLocation => 'Нет нод с данными о местоположении';

  @override
  String get map_noNodesLocationHint =>
      'Нет узлов с недавним местоположением. Расширьте фильтр по времени или задайте своё местоположение в настройках.';

  @override
  String get map_nodesNeedGps =>
      'Ноды должны передавать свои GPS-координаты, чтобы отображаться на карте';

  @override
  String map_nodesCount(int count) {
    return 'Нод: $count';
  }

  @override
  String map_pinsCount(int count) {
    return 'Меток: $count';
  }

  @override
  String get map_chat => 'Чат';

  @override
  String get map_repeater => 'Репитер';

  @override
  String get map_room => 'Комната';

  @override
  String get map_sensor => 'Сенсор';

  @override
  String get map_pinDm => 'Метка (ЛС)';

  @override
  String get map_pinPrivate => 'Метка (Приватная)';

  @override
  String get map_pinPublic => 'Метка (Публичная)';

  @override
  String get map_lastSeen => 'Последнее появление';

  @override
  String get map_disconnectConfirm =>
      'Вы уверены, что хотите отключиться от этого устройства?';

  @override
  String get map_from => 'От';

  @override
  String get map_source => 'Источник';

  @override
  String get map_flags => 'Флаги';

  @override
  String get map_type => 'Тип';

  @override
  String get map_path => 'Путь';

  @override
  String get map_location => 'Местоположение';

  @override
  String get map_estLocation => 'Прибл. местоположение';

  @override
  String get map_publicKey => 'Публичный ключ';

  @override
  String get map_publicKeyPrefixHint => 'напр. ab12';

  @override
  String get map_shareMarkerHere => 'Поделиться меткой здесь';

  @override
  String get map_setAsMyLocation => 'Установить мое местоположение';

  @override
  String get map_pinLabel => 'Метка';

  @override
  String get map_label => 'Подпись';

  @override
  String get map_labelUpdateHint =>
      'Если использовать ту же подпись, что и раньше, метка обновится у получателей MeshCore Open.';

  @override
  String get map_pointOfInterest => 'Точка интереса';

  @override
  String get map_sendToContact => 'Отправить контакту';

  @override
  String get map_sendToChannel => 'Отправить в канал';

  @override
  String get map_noChannelsAvailable => 'Нет доступных каналов';

  @override
  String get map_publicLocationShare => 'Публичная передача местоположения';

  @override
  String map_publicLocationShareConfirm(String channelLabel) {
    return 'Вы собираетесь поделиться местоположением в $channelLabel. Этот канал публичный, и любой, у кого есть PSK, сможет его увидеть.';
  }

  @override
  String get map_connectToShareMarkers =>
      'Подключитесь к устройству, чтобы делиться метками';

  @override
  String get map_filterNodes => 'Фильтр нод';

  @override
  String get map_nodeTypes => 'Типы нод';

  @override
  String get map_chatNodes => 'Чат-ноды';

  @override
  String get map_repeaters => 'Репитеры';

  @override
  String get map_otherNodes => 'Другие ноды';

  @override
  String get map_showOnlineLinks => 'Линии связей на онлайн-карте';

  @override
  String get map_showOverlaps => 'Перекрытия ключей репитеров';

  @override
  String get map_keyPrefix => 'Префикс ключа';

  @override
  String get map_filterByKeyPrefix => 'Фильтр по префиксу ключа';

  @override
  String get map_publicKeyPrefix => 'Префикс публичного ключа';

  @override
  String get map_markers => 'Метки';

  @override
  String get map_showSharedMarkers => 'Показывать общие метки';

  @override
  String get map_showGuessedLocations =>
      'Отобразить предполагаемые места расположения узлов';

  @override
  String get map_clusterNodes => 'Объединять близкие узлы';

  @override
  String get map_groupChip => 'Группа';

  @override
  String get map_clusterNodesSubtitle =>
      'При уменьшении показывать близкие узлы одним кругом с номером';

  @override
  String get map_showDiscoveryContacts => 'Показывать Discovery-контакты';

  @override
  String get map_guessedLocation => 'Угаданное место';

  @override
  String get map_lastSeenTime => 'Время последнего появления';

  @override
  String get map_sharedPin => 'Общая метка';

  @override
  String get map_sharedAt => 'Отправлено';

  @override
  String get map_joinRoom => 'Присоединиться к комнате';

  @override
  String get map_manageRepeater => 'Управление репитером';

  @override
  String get map_manageServer => 'Управление сервером';

  @override
  String get map_tapToAdd =>
      'Нажимайте на узлы либо пропишите хэш сюда, чтобы добавить их в путь.';

  @override
  String get map_runTrace => 'Трассировка';

  @override
  String get map_runTraceWithReturnPath => 'Вернуться обратно по тому же пути';

  @override
  String get map_removeLast => 'Удалить последний';

  @override
  String get map_pathTraceCancelled => 'Отмена трассировки пути';

  @override
  String get map_regionRequestPathMustEndWithTarget =>
      'Маршрут должен оканчиваться целевым репитером';

  @override
  String get map_wardrive => 'Wardrive';

  @override
  String get map_wardriveStart => 'Старт';

  @override
  String get map_wardriveStop => 'Стоп';

  @override
  String get map_wardriveZeroHopDiscovery => 'Обнаружение без хопов';

  @override
  String get map_wardriveDiscoverySent =>
      'Запрос wardrive discovery отправлен.';

  @override
  String get map_wardriveUploadCancelled => 'Выгрузка wardrive отменена.';

  @override
  String map_wardriveDiscoveryFailed(String error) {
    return 'Wardrive discovery не удалось: $error';
  }

  @override
  String map_wardriveRequests(int requests, int responses) {
    return 'Запросы: $requests  Ответы: $responses';
  }

  @override
  String map_wardriveLastRequest(String time) {
    return 'Последний запрос: $time';
  }

  @override
  String get map_wardrivePhoneGpsNotUpdated =>
      'GPS телефона: ещё не обновлялся';

  @override
  String map_wardrivePhoneGpsError(String error) {
    return 'GPS телефона: $error';
  }

  @override
  String map_wardrivePhoneGps(String latitude, String longitude) {
    return 'GPS телефона: $latitude, $longitude';
  }

  @override
  String get map_wardriveNoResponses => 'Ответов discovery пока нет.';

  @override
  String get map_wardriveDataTooltip => 'Данные wardrive';

  @override
  String get map_wardriveUploadData => 'Выгрузить данные';

  @override
  String get map_wardriveManageUploadSites => 'Управление сайтами выгрузки';

  @override
  String get map_wardriveAutoUpload => 'Автовыгрузка';

  @override
  String get map_wardriveReUpload => 'Перевыгрузить';

  @override
  String get map_wardriveScreenWakelock => 'Не гасить экран';

  @override
  String get map_wardriveExport => 'Экспорт';

  @override
  String get map_wardriveImport => 'Импорт';

  @override
  String get map_wardriveAutoDiscovery => 'Авто discovery';

  @override
  String get map_wardriveSecondsSuffix => 'с';

  @override
  String get map_wardriveSamplesNoNew => 'Нет новых сэмплов для выгрузки';

  @override
  String map_wardriveSamplesSaved(int count) {
    return 'Сэмплов сохранено: $count';
  }

  @override
  String map_wardriveAutoDiscoveryError(String error) {
    return 'Авто discovery: $error';
  }

  @override
  String map_wardriveSampleSaveError(String error) {
    return 'Сохранение сэмпла: $error';
  }

  @override
  String map_wardriveCoverageCells(int count) {
    return 'Ячеек покрытия: $count';
  }

  @override
  String get map_wardriveCoverageResolution => 'Детализация покрытия';

  @override
  String get map_wardriveCoverageResolutionPrompt =>
      'Выберите размер блоков покрытия (размер = сторона блока):';

  @override
  String get map_wardriveCoverageRegional => 'Региональный';

  @override
  String get map_wardriveCoverageRegionalSubtitle => '~20 км (точность 4)';

  @override
  String get map_wardriveCoverageCity => 'На уровне города';

  @override
  String get map_wardriveCoverageCitySubtitle => '~5 км (точность 5)';

  @override
  String get map_wardriveCoverageNeighborhood => 'Район';

  @override
  String get map_wardriveCoverageNeighborhoodSubtitle => '~1,2 км (точность 6)';

  @override
  String get map_wardriveCoverageStreet => 'Уровень улицы';

  @override
  String get map_wardriveCoverageStreetSubtitle => '~153 м (точность 7)';

  @override
  String get map_wardriveCoverageBuilding => 'Уровень здания';

  @override
  String get map_wardriveCoverageBuildingSubtitle => '~38 м (точность 8)';

  @override
  String get map_wardriveAutoUploadEnabled => 'Автовыгрузка включена.';

  @override
  String get map_wardriveAutoUploadDisabled => 'Автовыгрузка выключена.';

  @override
  String get map_wardriveNoSamplesToUpload =>
      'Нет wardrive-сэмплов для выгрузки.';

  @override
  String get map_wardriveUploadingSamples => 'Выгрузка сэмплов...';

  @override
  String map_wardriveUploadingTo(String site) {
    return 'Выгрузка на $site...';
  }

  @override
  String map_wardriveUploadBatch(int current, int total) {
    return 'Пакет $current из $total';
  }

  @override
  String map_wardriveUploadSamplesProgress(int sent, int total) {
    return 'Отправка $sent из $total';
  }

  @override
  String map_wardriveUploadTarget(String site) {
    return 'Цель: $site';
  }

  @override
  String get map_wardriveUploadWaitingConnection => 'Ожидание соединения';

  @override
  String get map_wardriveUploadConnectionEstablished =>
      'Соединение установлено, выгрузка';

  @override
  String get map_wardriveUploadProcessingServer =>
      'Данные выгружены, сервер обрабатывает';

  @override
  String map_wardriveUploadServerResponse(int statusCode) {
    return 'Сервер обработал данные, ответ $statusCode';
  }

  @override
  String get map_wardriveUploadTimeoutTreatedAsSuccess =>
      'Выгрузка превысила таймаут; отмечено как отправленное для этого сайта';

  @override
  String map_wardriveUploadServerError(int statusCode) {
    return 'Ошибка сервера $statusCode';
  }

  @override
  String map_wardriveUploadRequestError(String error) {
    return 'Ошибка выгрузки: $error';
  }

  @override
  String map_wardriveUploadFailed(String error) {
    return 'Выгрузка wardrive не удалась: $error';
  }

  @override
  String get map_wardriveUploadComplete => 'Выгрузка завершена';

  @override
  String get map_wardriveUploadResults => 'Результаты выгрузки';

  @override
  String map_wardriveSamplesUploaded(int count) {
    return 'Выгружено сэмплов: $count';
  }

  @override
  String get map_wardriveSelectUploadSites => 'Выберите сайты для выгрузки:';

  @override
  String get map_wardriveNoUploadSitesConfigured =>
      'Сайты выгрузки не настроены';

  @override
  String get map_wardriveAddSite => 'Добавить сайт';

  @override
  String get map_wardriveUploadSitesUpdated => 'Сайты выгрузки обновлены.';

  @override
  String get map_wardriveAddUploadSite => 'Добавить сайт выгрузки';

  @override
  String get map_wardriveEditUploadSite => 'Изменить сайт выгрузки';

  @override
  String get map_wardriveNameLabel => 'Название';

  @override
  String get map_wardriveUrlLabel => 'URL';

  @override
  String get map_wardriveUploadBatchSize => 'Размер пакета выгрузки';

  @override
  String map_wardriveUploadBatchSizeInvalid(int min, int max) {
    return 'Используйте значение от $min до $max';
  }

  @override
  String get map_wardriveTreatTimeoutAsSuccess => 'Считать таймаут успехом';

  @override
  String get map_wardriveNameRequired => 'Название обязательно';

  @override
  String get map_wardriveNameExists => 'Название уже существует';

  @override
  String get map_wardriveValidUrlRequired => 'Требуется корректный URL';

  @override
  String get map_wardriveDeleteSite => 'Удалить сайт';

  @override
  String map_wardriveDeleteSiteConfirm(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get map_wardriveNoSamplesToExport =>
      'Нет wardrive-сэмплов для экспорта.';

  @override
  String get map_wardriveExportShareText => 'wardrive-сэмплы meshcore-open';

  @override
  String get map_wardriveSamplesExported =>
      'Wardrive-сэмплы экспортированы в JSON-файл.';

  @override
  String map_wardriveExportFailed(String error) {
    return 'Экспорт wardrive не удался: $error';
  }

  @override
  String get map_wardriveImportSamples => 'Импорт wardrive-сэмплов';

  @override
  String get map_wardriveImportHint =>
      'Вставьте экспортированный wardrive JSON сюда';

  @override
  String get map_wardriveNoNewSamplesImported =>
      'Новых wardrive-сэмплов не импортировано.';

  @override
  String map_wardriveSamplesImported(int count) {
    return 'Импортировано wardrive-сэмплов: $count.';
  }

  @override
  String map_wardriveImportFailed(String error) {
    return 'Импорт wardrive не удался: $error';
  }

  @override
  String get map_wardriveNoSamplesToClear =>
      'Нет wardrive-сэмплов для очистки.';

  @override
  String get map_wardriveClearSamplesTitle => 'Очистить wardrive-сэмплы?';

  @override
  String map_wardriveClearSamplesConfirm(int count) {
    return 'Это удалит $count сохранённых сэмплов с этого устройства.';
  }

  @override
  String get map_wardriveSamplesCleared => 'Wardrive-сэмплы очищены.';

  @override
  String get map_wardriveRepNoLocation =>
      'Местоположение репитера не предоставлено';

  @override
  String map_wardriveDiscoveryWait(Object seconds) {
    return 'Подождите $seconds секунд перед повтором';
  }

  @override
  String get map_wardriveFollowMe => 'Следовать за мной';

  @override
  String get map_wardriveDeleteBlock => 'Удалить блок';

  @override
  String get map_wardriveInBackground => 'Работать в фоне';

  @override
  String get map_wardriveContinuousGPS => 'Непрерывный GPS-location';

  @override
  String get map_wardriveShowRepeaterCoverage => 'Отобразить блоки покрытия';

  @override
  String get map_wardriveHideRepeaterCoverage => 'Скрыть блоки покрытия';

  @override
  String get mapCache_title => 'Кэш офлайн-карты';

  @override
  String get mapCache_selectAreaFirst =>
      'Сначала выберите область для кэширования';

  @override
  String get mapCache_noTilesToDownload =>
      'Нет плиток для загрузки в этой области';

  @override
  String get mapCache_downloadTilesTitle => 'Загрузить плитки';

  @override
  String mapCache_downloadTilesPrompt(int count) {
    return 'Загрузить $count плиток для офлайн-использования?';
  }

  @override
  String get mapCache_downloadAction => 'Загрузить';

  @override
  String mapCache_cachedTiles(int count) {
    return 'Закэшировано $count плиток';
  }

  @override
  String mapCache_cachedTilesWithFailed(int downloaded, int failed) {
    return 'Закэшировано $downloaded плиток ($failed не загружено)';
  }

  @override
  String get mapCache_clearOfflineCacheTitle => 'Очистить офлайн-кэш';

  @override
  String get mapCache_clearOfflineCachePrompt =>
      'Удалить все закэшированные плитки карты?';

  @override
  String get mapCache_offlineCacheCleared => 'Офлайн-кэш очищен';

  @override
  String get mapCache_noAreaSelected => 'Область не выбрана';

  @override
  String get mapCache_cacheArea => 'Область кэширования';

  @override
  String get mapCache_useCurrentView => 'Использовать текущий вид';

  @override
  String get mapCache_zoomRange => 'Диапазон масштаба';

  @override
  String mapCache_estimatedTiles(int count) {
    return 'Оценочное количество плиток: $count';
  }

  @override
  String mapCache_downloadedTiles(int completed, int total) {
    return 'Загружено $completed из $total';
  }

  @override
  String get mapCache_downloadTilesButton => 'Загрузить плитки';

  @override
  String get mapCache_clearCacheButton => 'Очистить кэш';

  @override
  String mapCache_failedDownloads(int count) {
    return 'Неудачных загрузок: $count';
  }

  @override
  String get mapCache_cachedTilesLabel => 'Закэшированные плитки';

  @override
  String get mapCache_cachedTileSummaryLabel => 'Сводка по кэшу плиток';

  @override
  String mapCache_bulkDownloadDisabledForSource(String source) {
    return 'Массовая офлайн-загрузка отключена для $source.';
  }

  @override
  String mapCache_bulkDownloadDisabledInConfig(String source) {
    return 'Массовая офлайн-загрузка для $source отключена в конфигурации приложения.';
  }

  @override
  String mapCache_summarySource(String source) {
    return 'Источник: $source';
  }

  @override
  String mapCache_summaryCachedTilesForSource(int count) {
    return 'Закэшировано плиток для источника: $count';
  }

  @override
  String mapCache_summaryCachedInSelection(int count) {
    return 'Закэшировано в выбранной области/масштабе: $count';
  }

  @override
  String mapCache_summaryApproxCacheSize(String size) {
    return 'Примерный размер кэша: $size';
  }

  @override
  String mapCache_boundsLabel(
    String north,
    String south,
    String east,
    String west,
  ) {
    return 'С $north, Ю $south, В $east, З $west';
  }

  @override
  String get time_justNow => 'Только что';

  @override
  String time_minutesAgo(int minutes) {
    return '$minutes мин назад';
  }

  @override
  String time_hoursAgo(int hours) {
    return '$hours ч назад';
  }

  @override
  String time_daysAgo(int days) {
    return '$days дн. назад';
  }

  @override
  String get time_hour => 'час';

  @override
  String get time_hours => 'часов';

  @override
  String get time_day => 'день';

  @override
  String get time_days => 'дней';

  @override
  String get time_week => 'неделя';

  @override
  String get time_weeks => 'недель';

  @override
  String get time_month => 'месяц';

  @override
  String get time_months => 'месяцев';

  @override
  String get time_minutes => 'минут';

  @override
  String get time_allTime => 'Всё время';

  @override
  String get dialog_disconnect => 'Отключиться';

  @override
  String get dialog_disconnectConfirm =>
      'Вы уверены, что хотите отключиться от этого устройства?';

  @override
  String get login_repeaterLogin => 'Вход в репитер';

  @override
  String get login_roomLogin => 'Вход на сервер комнат';

  @override
  String get login_password => 'Пароль';

  @override
  String get login_enterPassword => 'Введите пароль';

  @override
  String get login_showPassword => 'Показать пароль';

  @override
  String get login_hidePassword => 'Скрыть пароль';

  @override
  String get login_savePassword => 'Сохранить пароль';

  @override
  String get login_savePasswordSubtitle =>
      'Пароль будет надёжно сохранён на этом устройстве';

  @override
  String get login_repeaterDescription =>
      'Пароль администратора открывает настройки и CLI. Гостевой пароль (или пустой ввод) позволяет только просматривать статус.';

  @override
  String get login_roomDescription =>
      'Введите пароль комнаты для гостевого или администраторского доступа.';

  @override
  String get login_advanced => 'Продвинутый';

  @override
  String get login_routing => 'Маршрутизация';

  @override
  String get login_routingMode => 'Режим маршрутизации';

  @override
  String get login_autoUseSavedPath =>
      'Авто (использовать сохранённый маршрут)';

  @override
  String get login_forceFloodMode => 'Принудительный режим flood';

  @override
  String get login_managePaths => 'Управление маршрутами';

  @override
  String get login_login => 'Войти';

  @override
  String login_attempt(int current, int max) {
    return 'Попытка $current/$max';
  }

  @override
  String login_failed(String error) {
    return 'Ошибка входа: $error';
  }

  @override
  String get login_failedMessage =>
      'Не удалось войти. Либо пароль неверен, либо репитер недоступен.';

  @override
  String get common_reload => 'Обновить';

  @override
  String get common_clearSearch => 'Очистить поиск';

  @override
  String get path_currentPathLabel => 'Текущий маршрут';

  @override
  String get path_noRepeatersFound => 'Репитеры или серверы комнат не найдены.';

  @override
  String get repeater_management => 'Управление репитером';

  @override
  String get room_management => 'Управление сервером комнат';

  @override
  String get repeater_guest => 'Информация о репитере';

  @override
  String get room_guest => 'Информация о сервере';

  @override
  String get repeater_managementTools => 'Инструменты управления';

  @override
  String get repeater_guestTools => 'Инструменты для гостей';

  @override
  String get repeater_roleAdmin => 'Админ';

  @override
  String get repeater_roleGuest => 'Гость';

  @override
  String get repeater_status => 'Статус';

  @override
  String get repeater_statusSubtitle =>
      'Просмотр статуса, статистики и соседей репитера';

  @override
  String get repeater_telemetry => 'Телеметрия';

  @override
  String get repeater_telemetrySubtitle =>
      'Просмотр телеметрии датчиков и системной статистики';

  @override
  String get repeater_cli => 'CLI';

  @override
  String get repeater_cliSubtitle => 'Отправка команд репитеру';

  @override
  String get repeater_neighbors => 'Соседи';

  @override
  String get repeater_neighborsSubtitle => 'Просмотр соседей Zero Hop.';

  @override
  String get repeater_settings => 'Настройки';

  @override
  String get repeater_settingsSubtitle => 'Настройка параметров репитера';

  @override
  String get repeater_clockSyncAfterLogin =>
      'Синхронизация часов после входа в систему';

  @override
  String get repeater_clockSyncAfterLoginSubtitle =>
      'Автоматически отправлять команду \"clock sync\" после успешного входа.';

  @override
  String get repeater_statusTitle => 'Статус репитера';

  @override
  String get repeater_routingMode => 'Режим маршрутизации';

  @override
  String get repeater_refresh => 'Обновить';

  @override
  String get repeater_statusRequestTimeout => 'Время ожидания статуса истекло.';

  @override
  String repeater_errorLoadingStatus(String error) {
    return 'Ошибка загрузки статуса: $error';
  }

  @override
  String get repeater_systemInformation => 'Системная информация';

  @override
  String get repeater_battery => 'Батарея';

  @override
  String get repeater_clockAtLogin => 'Время (при входе)';

  @override
  String get repeater_uptime => 'Время работы';

  @override
  String get repeater_queueLength => 'Длина очереди';

  @override
  String get repeater_debugFlags => 'Флаги отладки';

  @override
  String get repeater_radioStatistics => 'Радиостатистика';

  @override
  String get repeater_lastRssi => 'Последний RSSI';

  @override
  String get repeater_lastSnr => 'Последний SNR';

  @override
  String get repeater_noiseFloor => 'Уровень шума';

  @override
  String get repeater_txAirtime => 'Время эфира (передача)';

  @override
  String get repeater_rxAirtime => 'Время эфира (приём)';

  @override
  String get repeater_chanUtil => 'Использование канала';

  @override
  String get repeater_packetStatistics => 'Статистика пакетов';

  @override
  String get repeater_sent => 'Отправлено';

  @override
  String get repeater_received => 'Получено';

  @override
  String get repeater_duplicates => 'Дубликаты';

  @override
  String get repeater_packetErrors => 'Ошибки пакетов';

  @override
  String repeater_daysHoursMinsSecs(
    int days,
    int hours,
    int minutes,
    int seconds,
  ) {
    return '$days дн. $hoursч $minutesм $secondsс';
  }

  @override
  String repeater_hoursMinsSecs(int hours, int minutes, int seconds) {
    return '$hoursч $minutesм $secondsс';
  }

  @override
  String repeater_packetTxTotal(int total, String flood, String direct) {
    return 'Всего: $total, flood: $flood, прямые: $direct';
  }

  @override
  String repeater_packetRxTotal(int total, String flood, String direct) {
    return 'Всего: $total, flood: $flood, прямые: $direct';
  }

  @override
  String repeater_duplicatesFloodDirect(String flood, String direct) {
    return 'Flood: $flood, прямые: $direct';
  }

  @override
  String repeater_duplicatesTotal(int total) {
    return 'Всего: $total';
  }

  @override
  String get repeater_settingsTitle => 'Настройки репитера';

  @override
  String get repeater_basicSettings => 'Основные настройки';

  @override
  String get repeater_repeaterName => 'Имя репитера';

  @override
  String get repeater_repeaterNameHelper => 'Отображаемое имя этого репитера';

  @override
  String get repeater_adminPassword => 'Пароль администратора';

  @override
  String get repeater_adminPasswordHelper => 'Пароль с полным доступом';

  @override
  String get repeater_guestPassword => 'Гостевой пароль';

  @override
  String get repeater_guestPasswordHelper =>
      'Пароль для доступа только для чтения';

  @override
  String get repeater_radioSettings => 'Настройки радио';

  @override
  String get repeater_frequencyMhz => 'Частота (МГц)';

  @override
  String get repeater_frequencyHelper => '300–2500 МГц';

  @override
  String get repeater_txPower => 'Мощность передачи';

  @override
  String get repeater_txPowerHelper => '1–30 дБм';

  @override
  String get repeater_bandwidth => 'Полоса пропускания';

  @override
  String get repeater_spreadingFactor => 'Коэффициент расширения';

  @override
  String get repeater_codingRate => 'Коэффициент кодирования';

  @override
  String get repeater_locationSettings => 'Настройки местоположения';

  @override
  String get repeater_latitude => 'Широта';

  @override
  String get repeater_latitudeHelper =>
      'В десятичных градусах (напр., 37.7749)';

  @override
  String get repeater_longitude => 'Долгота';

  @override
  String get repeater_longitudeHelper =>
      'В десятичных градусах (напр., -122.4194)';

  @override
  String get repeater_features => 'Функции';

  @override
  String get repeater_packetForwarding => 'Пересылка пакетов';

  @override
  String get repeater_packetForwardingSubtitle =>
      'Разрешить репитеру пересылать пакеты';

  @override
  String get repeater_guestAccess => 'Гостевой доступ';

  @override
  String get repeater_guestAccessSubtitle =>
      'Разрешить гостевой доступ только для чтения';

  @override
  String get repeater_privacyMode => 'Режим конфиденциальности';

  @override
  String get repeater_privacyModeSubtitle =>
      'Скрывать имя/местоположение в анонсах';

  @override
  String get repeater_advertisementSettings => 'Настройки анонсов';

  @override
  String get repeater_localAdvertInterval => 'Интервал локальных анонсов';

  @override
  String repeater_localAdvertIntervalMinutes(int minutes) {
    return '$minutes минут';
  }

  @override
  String get repeater_floodAdvertInterval => 'Интервал flood-анонсов';

  @override
  String repeater_floodAdvertIntervalHours(int hours) {
    return '$hours часов';
  }

  @override
  String get repeater_encryptedAdvertInterval =>
      'Интервал зашифрованных анонсов';

  @override
  String get repeater_dangerZone => 'Опасная зона';

  @override
  String get repeater_rebootRepeater => 'Перезагрузить репитер';

  @override
  String get repeater_rebootRepeaterSubtitle =>
      'Перезапустить устройство репитера';

  @override
  String get repeater_rebootRepeaterConfirm =>
      'Вы уверены, что хотите перезагрузить этот репитер?';

  @override
  String get repeater_regenerateIdentityKey => 'Пересоздать ключ идентификации';

  @override
  String get repeater_regenerateIdentityKeySubtitle =>
      'Сгенерировать новую пару публичного/приватного ключей';

  @override
  String get repeater_regenerateIdentityKeyConfirm =>
      'Это создаст новую идентичность для репитера. Продолжить?';

  @override
  String get repeater_eraseFileSystem => 'Стереть файловую систему';

  @override
  String get repeater_eraseFileSystemSubtitle =>
      'Отформатировать файловую систему репитера';

  @override
  String get repeater_eraseFileSystemConfirm =>
      'ВНИМАНИЕ: это удалит все данные на репитере. Действие нельзя отменить!';

  @override
  String get repeater_eraseSerialOnly =>
      'Очистка доступна только через последовательную консоль.';

  @override
  String repeater_commandSent(String command) {
    return 'Команда отправлена: $command';
  }

  @override
  String repeater_errorSendingCommand(String error) {
    return 'Ошибка отправки команды: $error';
  }

  @override
  String get repeater_confirm => 'Подтвердить';

  @override
  String get repeater_settingsSaved => 'Настройки успешно сохранены';

  @override
  String get repeater_rxGain => 'Увеличенная эффективность RX';

  @override
  String get repeater_rxGainHelper =>
      'Более высокая чувствительность, больший ток потребления (только для SX1262/SX1268)';

  @override
  String get repeater_refreshRxGain => 'Обновите усиление RX';

  @override
  String get repeater_multiAcks => 'Несколько подтверждений';

  @override
  String get repeater_multiAcksSubtitle =>
      'Обеспечьте доставку сообщений по нескольким каналам для повышения эффективности.';

  @override
  String get repeater_refreshMultiAcks => 'Обновление нескольких подтверждений';

  @override
  String get repeater_networkHealth => 'Состояние сети';

  @override
  String get repeater_loopDetect => 'Обнаружение циклов';

  @override
  String get repeater_loopDetectHelper =>
      'Отбрасывать flood-пакеты, похожие на петли маршрутизации';

  @override
  String get repeater_loopDetectOff => 'Отключено';

  @override
  String get repeater_loopDetectMinimal => 'Минимальный';

  @override
  String get repeater_loopDetectModerate => 'Умеренный';

  @override
  String get repeater_loopDetectStrict => 'Строгий';

  @override
  String get repeater_dutyCycle => 'Цикл работы';

  @override
  String get repeater_dutyCycleHelper =>
      'Максимальный процент времени, выделенного на трансляцию.';

  @override
  String repeater_dutyCyclePercent(int percent) {
    return '$percent%';
  }

  @override
  String get repeater_ownerInfo => 'Информация о операторе';

  @override
  String get repeater_ownerInfoHelper => 'Публичные метаданные этого репитера';

  @override
  String get repeater_refreshOwnerInfo => 'Обновить информацию о операторе';

  @override
  String get repeater_floodMax => 'Максимум хопов flood';

  @override
  String get repeater_floodMaxHelper =>
      'Максимальное число хопов, которое может пройти flood-пакет (0–64)';

  @override
  String get repeater_advancedSettings => 'Продвинутый';

  @override
  String get repeater_advancedSettingsSubtitle =>
      'Регуляторы для опытных операторов';

  @override
  String get repeater_pathHashMode => 'Режим хеширования пути';

  @override
  String get repeater_pathHashModeHelper =>
      'Размер идентификатора этого репитера в маршрутах отправляемых им анонсов: 1 байт (256 идентификаторов, до 64 хопов), 2 байта (65 тыс. идентификаторов, до 32 хопов), 3 байта (16 млн идентификаторов, до 21 хопа). На пересылку не влияет: репитеры с прошивкой v1.14 и новее пересылают пакеты с любым из этих размеров, а более старые прошивки отбрасывают пакеты с 2- или 3-байтовыми идентификаторами.';

  @override
  String get repeater_keySettings => 'Смена ключей узла';

  @override
  String get repeater_keySettingsSubtitle =>
      'Изменить пару публичного и приватного ключей';

  @override
  String get repeater_prvKey => 'Приватный ключ';

  @override
  String get repeater_prvKeyHelper =>
      'Новый приватный ключ — hex-строка из 128 символов.';

  @override
  String get repeater_generatePrvKey => 'Сгенерировать случайную пару ключей';

  @override
  String get repeater_stopGeneratingPrvKey => 'Прервать поиск пары ключей';

  @override
  String get repeater_pubKey => 'Публичный ключ';

  @override
  String get repeater_pubKeyHelper =>
      'Это публичный ключ, соответствующий сгенерированному приватному. Задать его напрямую нельзя.';

  @override
  String get repeater_pubKeyPrefix => 'Желаемый префикс';

  @override
  String repeater_pubKeyPrefixHelper(int tries) {
    return 'Поиск публичного ключа, начинающегося с этих hex-символов. Ожидаемое число попыток: $tries.';
  }

  @override
  String get repeater_txDelay => 'Задержка передачи flood';

  @override
  String get repeater_txDelayHelper =>
      'Интервал ретрансляции для flood-трафика как множитель времени пакета в эфире (0–2, по умолчанию 0,5). Чем выше значение, тем меньше коллизий, но тем медленнее доставка.';

  @override
  String get repeater_directTxDelay => 'Задержка прямой передачи';

  @override
  String get repeater_directTxDelayHelper =>
      'Интервал ретрансляции для прямого (не flood) трафика как множитель времени пакета в эфире (0–2, по умолчанию 0,3).';

  @override
  String get repeater_intThresh => 'Пороговое значение помех';

  @override
  String get repeater_intThreshHelper =>
      'Порог устанавливается для калибровки уровня шума радио, чтобы оно отсеивало помехи, превышающие этот уровень. Значение \"0\" означает отключение – используйте только в случае, если вы наблюдаете ошибки при приеме сигнала в шумном диапазоне.';

  @override
  String get repeater_agcResetInterval => 'Интервал сброса AGC';

  @override
  String get repeater_agcResetIntervalHelper =>
      'Как часто следует сбрасывать автоматическую регулировку усиления радио, чтобы вернуться к нормальному состоянию после заклинивания? Интервал сброса составляет несколько секунд, кратный 4. Отключение периодического сброса осуществляется с помощью параметра 0.';

  @override
  String get repeater_actionsTitle => 'Действия';

  @override
  String get repeater_sendAdvert => 'Отправить flood-анонс';

  @override
  String get repeater_sendAdvertSubtitle => 'Передать flood-анонс через сеть';

  @override
  String get repeater_sendAdvertZeroHop => 'Отправить анонс нулевого хопа';

  @override
  String get repeater_sendAdvertZeroHopSubtitle =>
      'Передать анонс в один хоп (без репитеров)';

  @override
  String get repeater_clockSync => 'Синхронизировать время сейчас';

  @override
  String get repeater_clockSyncSubtitle =>
      'Отправить время телефона на репитер';

  @override
  String repeater_actionSucceeded(String action) {
    return '$action: выполнено';
  }

  @override
  String repeater_actionFailed(String action, String error) {
    return '$action: ошибка: $error';
  }

  @override
  String get repeater_settingsSavedRebootNeeded =>
      'Настройки сохранены — перезагрузите ретранслятор, чтобы применить их.';

  @override
  String repeater_settingsPartialFailure(String failures) {
    return 'Некоторые настройки не удалось применить: $failures';
  }

  @override
  String repeater_errorSavingSettings(String error) {
    return 'Ошибка сохранения настроек: $error';
  }

  @override
  String get repeater_refreshBasicSettings => 'Обновить основные настройки';

  @override
  String get repeater_refreshRadioSettings => 'Обновить настройки радио';

  @override
  String get repeater_refreshTxPower => 'Обновить мощность передачи';

  @override
  String get repeater_refreshPacketForwarding => 'Обновить пересылку пакетов';

  @override
  String get repeater_refreshGuestAccess => 'Обновить гостевой доступ';

  @override
  String get repeater_refreshPrivacyMode => 'Обновить режим конфиденциальности';

  @override
  String get repeater_refreshAll => 'Обновить все';

  @override
  String get repeater_settingsNotLoaded =>
      'Настройки ещё не загружены с этого ретранслятора.';

  @override
  String get repeater_settingsLoadIncomplete =>
      'Некоторые настройки не удалось загрузить. Используйте кнопки обновления, чтобы повторить попытку.';

  @override
  String repeater_refreshed(String label) {
    return '$label обновлён';
  }

  @override
  String repeater_errorRefreshing(String label) {
    return 'Ошибка обновления $label';
  }

  @override
  String get repeater_cliTitle => 'CLI репитера';

  @override
  String get repeater_debugNextCommand => 'Отладка следующей команды';

  @override
  String get repeater_commandHelp => 'Справка по командам';

  @override
  String get repeater_clearHistory => 'Очистить историю';

  @override
  String get repeater_noCommandsSent => 'Команды ещё не отправлялись';

  @override
  String get repeater_typeCommandOrUseQuick =>
      'Введите команду ниже или используйте быстрые команды';

  @override
  String get repeater_enterCommandHint => 'Введите команду...';

  @override
  String get repeater_previousCommand => 'Предыдущая команда';

  @override
  String get repeater_nextCommand => 'Следующая команда';

  @override
  String get repeater_enterCommandFirst => 'Сначала введите команду';

  @override
  String get repeater_cliCommandFrameTitle => 'Фрейм CLI-команды';

  @override
  String repeater_cliCommandError(String error) {
    return 'Ошибка: $error';
  }

  @override
  String get repeater_cliQuickGetName => 'Получить имя';

  @override
  String get repeater_cliQuickGetRadio => 'Получить радио';

  @override
  String get repeater_cliQuickGetTx => 'Получить TX';

  @override
  String get repeater_cliQuickNeighbors => 'Соседи';

  @override
  String get repeater_cliQuickVersion => 'Версия';

  @override
  String get repeater_cliQuickAdvertise => 'Анонсировать';

  @override
  String get repeater_cliQuickClock => 'Время';

  @override
  String get repeater_cliQuickClockSync => 'Синхронизация часов';

  @override
  String get repeater_cliQuickDiscovery => 'Обнаружить Соседей';

  @override
  String get repeater_cliHelpAdvert => 'Отправляет пакет анонса';

  @override
  String get repeater_cliHelpReboot =>
      'Перезагружает устройство. (обычно вы получите «Тайм-аут» — это нормально)';

  @override
  String get repeater_cliHelpClock =>
      'Показывает текущее время по часам устройства.';

  @override
  String get repeater_cliHelpPassword =>
      'Устанавливает новый пароль администратора для устройства.';

  @override
  String get repeater_cliHelpVersion =>
      'Показывает версию устройства и дату сборки прошивки.';

  @override
  String get repeater_cliHelpClearStats =>
      'Сбрасывает различные счётчики статистики в ноль.';

  @override
  String get repeater_cliHelpSetAf =>
      'Устанавливает коэффициент времени в эфире.';

  @override
  String get repeater_cliHelpSetTx =>
      'Устанавливает мощность передачи LoRa в дБм. (требуется перезагрузка)';

  @override
  String get repeater_cliHelpSetRepeat =>
      'Включает или отключает роль репитера для этой ноды.';

  @override
  String get repeater_cliHelpSetAllowReadOnly =>
      '(Сервер комнат) Если «on», то вход без пароля разрешён, но публиковать в комнату нельзя (только чтение)';

  @override
  String get repeater_cliHelpSetFloodMax =>
      'Устанавливает максимальное число хопов для входящего flood-пакета (если >= максимум, пакет не пересылается).';

  @override
  String get repeater_cliHelpSetIntThresh =>
      'Устанавливает порог интерференции (в дБ). По умолчанию 14. Установите 0, чтобы отключить обнаружение помех.';

  @override
  String get repeater_cliHelpSetAgcResetInterval =>
      'Устанавливает интервал сброса автоматической регулировки усиления. Установите 0, чтобы отключить.';

  @override
  String get repeater_cliHelpSetMultiAcks =>
      'Включает или отключает функцию «двойных ACK».';

  @override
  String get repeater_cliHelpSetAdvertInterval =>
      'Устанавливает интервал (в минутах) отправки локального анонса (нулевой хоп). Установите 0, чтобы отключить.';

  @override
  String get repeater_cliHelpSetFloodAdvertInterval =>
      'Устанавливает интервал (в часах) отправки flood-анонса. Установите 0, чтобы отключить.';

  @override
  String get repeater_cliHelpSetGuestPassword =>
      'Устанавливает/обновляет гостевой пароль. (для репитеров гости могут отправлять запрос «Get Stats»)';

  @override
  String get repeater_cliHelpSetName => 'Устанавливает имя в оповещениях.';

  @override
  String get repeater_cliHelpSetLat =>
      'Устанавливает широту для карты в анонсе (десятичные градусы).';

  @override
  String get repeater_cliHelpSetLon =>
      'Устанавливает долготу для карты в анонсе (десятичные градусы).';

  @override
  String get repeater_cliHelpSetRadio =>
      'Устанавливает полностью новые параметры радио и сохраняет их в настройки. Требуется команда «reboot» для применения.';

  @override
  String get repeater_cliHelpSetRxDelay =>
      'Устанавливает (экспериментально) базовую задержку (>1 для эффекта) для принятых пакетов на основе качества сигнала. Установите 0, чтобы отключить.';

  @override
  String get repeater_cliHelpSetTxDelay =>
      'Устанавливает множитель времени в эфире для пакета в режиме flood и применяет случайную задержку перед пересылкой (чтобы уменьшить коллизии).';

  @override
  String get repeater_cliHelpSetDirectTxDelay =>
      'То же, что txdelay, но для случайной задержки пересылки пакетов в прямом режиме.';

  @override
  String get repeater_cliHelpSetBridgeEnabled => 'Включить/выключить мост.';

  @override
  String get repeater_cliHelpSetBridgeDelay =>
      'Установить задержку перед ретрансляцией пакетов.';

  @override
  String get repeater_cliHelpSetBridgeSource =>
      'Выбрать, будет ли мост ретранслировать полученные или отправленные пакеты.';

  @override
  String get repeater_cliHelpSetBridgeBaud =>
      'Установить скорость последовательного соединения для мостов RS232.';

  @override
  String get repeater_cliHelpSetBridgeSecret =>
      'Установить секрет моста для мостов ESP-NOW.';

  @override
  String get repeater_cliHelpSetAdcMultiplier =>
      'Устанавливает пользовательский коэффициент коррекции напряжения батареи (поддерживается только на некоторых платах).';

  @override
  String get repeater_cliHelpTempRadio =>
      'Устанавливает временные параметры радио на заданное число минут, затем возвращает исходные. (НЕ сохраняется в настройки).';

  @override
  String get repeater_cliHelpSetPerm =>
      'Изменяет ACL. Удаляет запись (по префиксу публичного ключа), если «permissions» равен нулю. Добавляет новую запись, если указан полный ключ и он отсутствует в ACL. Обновляет запись по совпадению префикса. Биты прав зависят от роли прошивки, но младшие 2 бита: 0 (Гость), 1 (Только чтение), 2 (Чтение/запись), 3 (Админ)';

  @override
  String get repeater_cliHelpGetBridgeType =>
      'Получает тип моста: none, rs232, espnow';

  @override
  String get repeater_cliHelpLogStart =>
      'Начинает запись пакетов в файловую систему.';

  @override
  String get repeater_cliHelpLogStop =>
      'Останавливает запись пакетов в файловую систему.';

  @override
  String get repeater_cliHelpLogErase =>
      'Удаляет журналы пакетов из файловой системы.';

  @override
  String get repeater_cliHelpNeighbors =>
      'Показывает список других репитеров, услышанных через анонсы нулевого хопа. Каждая строка: id-префикс-hex:временная-метка:snr×4';

  @override
  String get repeater_cliHelpNeighborRemove =>
      'Удаляет первую подходящую запись (по префиксу публичного ключа в hex) из списка соседей.';

  @override
  String get repeater_cliHelpRegion =>
      '(только через последовательный порт) Показывает все заданные регионы и текущие разрешения flood.';

  @override
  String get repeater_cliHelpRegionLoad =>
      'ПРИМЕЧАНИЕ: это специальная многострочная команда. Каждая следующая строка — имя региона (с отступом пробелами для указания иерархии, минимум один пробел). Завершается пустой строкой.';

  @override
  String get repeater_cliHelpRegionGet =>
      'Ищет регион по префиксу имени (или «*» для глобальной области). Отвечает: «-> имя-региона (родитель) \'F\'»';

  @override
  String get repeater_cliHelpRegionPut =>
      'Добавляет или обновляет определение региона с заданным именем.';

  @override
  String get repeater_cliHelpRegionRemove =>
      'Удаляет определение региона с заданным именем. (должно точно совпадать и не иметь дочерних регионов)';

  @override
  String get repeater_cliHelpRegionAllowf =>
      'Разрешает «F»lood для заданного региона. («*» для глобальной/устаревшей области)';

  @override
  String get repeater_cliHelpRegionDenyf =>
      'Запрещает рассылку («F»lood) для заданного региона. (НЕ рекомендуется для глобальной/устаревшей области!)';

  @override
  String get repeater_cliHelpRegionHome =>
      'Показывает текущий «домашний» регион. (Пока не используется, зарезервировано на будущее)';

  @override
  String get repeater_cliHelpRegionHomeSet =>
      'Устанавливает «домашний» регион.';

  @override
  String get repeater_cliHelpRegionSave =>
      'Сохраняет список/карту регионов в память.';

  @override
  String get repeater_cliHelpGps =>
      'Показывает статус GPS. Если GPS выключен, отвечает только «off»; если включён — возвращает on, status, fix и количество спутников.';

  @override
  String get repeater_cliHelpGpsOnOff => 'Переключает состояние питания GPS.';

  @override
  String get repeater_cliHelpGpsSync =>
      'Синхронизирует время ноды с часами GPS.';

  @override
  String get repeater_cliHelpGpsSetLoc =>
      'Устанавливает позицию ноды по координатам GPS и сохраняет в настройки.';

  @override
  String get repeater_cliHelpGpsAdvert =>
      'Показывает конфигурацию передачи местоположения в анонсах этой ноды:\n- none: не включать местоположение в анонсы\n- share: передавать GPS-координаты (из SensorManager)\n- prefs: передавать координаты из настроек';

  @override
  String get repeater_cliHelpGpsAdvertSet =>
      'Устанавливает конфигурацию местоположения в анонсах.';

  @override
  String get repeater_commandsListTitle => 'Список команд';

  @override
  String get repeater_commandsListNote =>
      'ПРИМЕЧАНИЕ: для большинства команд «set ...» существуют соответствующие команды «get ...».';

  @override
  String get repeater_general => 'Общие';

  @override
  String get repeater_settingsCategory => 'Настройки';

  @override
  String get repeater_bridge => 'Мост';

  @override
  String get repeater_logging => 'Журналирование';

  @override
  String get repeater_neighborsRepeaterOnly => 'Соседи (только для репитеров)';

  @override
  String get repeater_regionManagementRepeaterOnly =>
      'Управление регионами (только для репитеров)';

  @override
  String get repeater_regionNote =>
      'Команды регионов введены для управления определениями регионов и правами доступа.';

  @override
  String get repeater_gpsManagement => 'Управление GPS';

  @override
  String get repeater_gpsNote =>
      'Команда gps введена для управления параметрами, связанными с местоположением.';

  @override
  String get repeater_getCategory => 'Получить значения';

  @override
  String get repeater_powerMgmt => 'Управление энергопотреблением';

  @override
  String get repeater_sensors => 'Датчики';

  @override
  String get repeater_cliHelpPowerOff =>
      'Отключает устройство. (ожидается отсутствие ответа).';

  @override
  String get repeater_cliHelpClkReboot =>
      'Сбрасывает часы до известной эпохи и перезапускает устройство.';

  @override
  String get repeater_cliHelpAdvertZeroHop =>
      'Отправляет zero-hop анонс (только ближайшим соседям).';

  @override
  String get repeater_cliHelpStartOta =>
      'Запускает обновление прошивки по воздуху на поддерживаемых устройствах.';

  @override
  String get repeater_cliHelpTime =>
      'Устанавливает время устройства в соответствии с заданными секундами от начала эпохи Unix. Время не может сброситься назад.';

  @override
  String get repeater_cliHelpBoard =>
      'Отображает информацию о производителе платы / идентификатор аппаратного обеспечения.';

  @override
  String get repeater_cliHelpDiscoverNeighbors =>
      'Отправляет запрос на обнаружение соседних узлов. (Только для ретранслятора)';

  @override
  String get repeater_cliHelpPowersaving =>
      'Показывает, включен ли режим экономии энергии.';

  @override
  String get repeater_cliHelpPowersavingOnOff =>
      'Включает или выключает режим экономии энергии (если он поддерживается).';

  @override
  String get repeater_cliHelpErase =>
      '(Только через последовательный порт) Форматирует файловую систему устройства. Удаляет все настройки и контакты.';

  @override
  String get repeater_cliHelpSetDutyCycle =>
      'Устанавливает максимальный допустимый цикл передачи данных в процентах (от 1 до 100). Внутренне корректирует коэффициент времени передачи.';

  @override
  String get repeater_cliHelpSetPrvKey =>
      'Заменяет приватный ключ, идентифицирующий устройство. Требуется перезагрузка для применения. Генерирует новый публичный ключ.';

  @override
  String get repeater_cliHelpSetRadioRxGain =>
      '(Только для SX126x) Переключает усиление RX для повышения чувствительности при больших токах потребления.';

  @override
  String get repeater_cliHelpSetOwnerInfo =>
      'Устанавливает строку с контактной информацией владельца, включаемую в анонсы. Используйте \'|\' для переносов строк.';

  @override
  String get repeater_cliHelpSetPathHashMode =>
      'Устанавливает режим хеширования пути: сколько байт хеша каждого хопа попадает в путь flood-пакетов, которые отправляет эта нода. 0 = 1 байт, 1 = 2 байта, 2 = 3 байта.';

  @override
  String get repeater_cliHelpSetLoopDetect =>
      'Устанавливает чувствительность обнаружения петель маршрутизации: off, minimal, moderate или strict.';

  @override
  String get repeater_cliHelpSetFreq =>
      '(Только через последовательную консоль) Быстро устанавливает только частоту. Требуется перезагрузка. Для полного набора радиопараметров рекомендуется использовать команду \"set radio\".';

  @override
  String get repeater_cliHelpSetBridgeChannel =>
      '(Только для моста ESPNow) Устанавливает канал Wi-Fi (от 1 до 14), используемый мостом.';

  @override
  String get repeater_cliHelpGetName => 'Отображает имя настроенного узла.';

  @override
  String get repeater_cliHelpGetRole =>
      'Отображает роль прошивки (ретранслятор, сервер комнаты и т.д.).';

  @override
  String get repeater_cliHelpGetPublicKey =>
      'Отображает открытый ключ устройства.';

  @override
  String get repeater_cliHelpGetPrvKey =>
      '(Только через последовательный порт) Показывает приватный ключ устройства. Считайте его секретной информацией.';

  @override
  String get repeater_cliHelpGetRepeat =>
      'Показывает, включена ли пересылка пакетов (роль репитера).';

  @override
  String get repeater_cliHelpGetTx =>
      'Отображает текущую мощность передатчика в дБм.';

  @override
  String get repeater_cliHelpGetFreq =>
      'Отображает настроенную частоту радиосигнала в мегагерцах.';

  @override
  String get repeater_cliHelpGetRadio =>
      'Отображает все параметры радиосигнала: частоту, полосу пропускания, коэффициент модуляции, скорость кодирования.';

  @override
  String get repeater_cliHelpGetRadioRxGain =>
      '(Только для SX126x) Отображает состояние усиления сигнала на входе RX.';

  @override
  String get repeater_cliHelpGetAf =>
      'Отображает текущий коэффициент времени эфира.';

  @override
  String get repeater_cliHelpGetDutyCycle =>
      'Отображает текущий допустимый цикл работы в процентах.';

  @override
  String get repeater_cliHelpGetIntThresh =>
      'Отображает порог помех в децибелах.';

  @override
  String get repeater_cliHelpGetAgcResetInterval =>
      'Отображает интервал сброса автоматической регулировки усиления в секундах.';

  @override
  String get repeater_cliHelpGetMultiAcks =>
      'Показывает, включен ли режим двойной подтверждения (1) или выключен (0).';

  @override
  String get repeater_cliHelpGetAllowReadOnly =>
      'Отображает, разрешен ли доступ для чтения только для гостей.';

  @override
  String get repeater_cliHelpGetAdvertInterval =>
      'Показывает интервал локальных анонсов в минутах.';

  @override
  String get repeater_cliHelpGetFloodAdvertInterval =>
      'Показывает интервал flood-анонсов в часах.';

  @override
  String get repeater_cliHelpGetGuestPassword =>
      'Отображает установленный пароль для гостя.';

  @override
  String get repeater_cliHelpGetLat => 'Отображает заданную широту.';

  @override
  String get repeater_cliHelpGetLon => 'Отображает заданную долготу.';

  @override
  String get repeater_cliHelpGetRxDelay =>
      'Отображает базовое значение задержки.';

  @override
  String get repeater_cliHelpGetTxDelay =>
      'Показывает коэффициент txdelay в режиме flood.';

  @override
  String get repeater_cliHelpGetDirectTxDelay =>
      'Показывает коэффициент txdelay в режиме прямой маршрутизации.';

  @override
  String get repeater_cliHelpGetFloodMax =>
      'Показывает максимальное количество хопов в режиме flood.';

  @override
  String get repeater_cliHelpGetOwnerInfo =>
      'Отображает строку с контактной информацией владельца.';

  @override
  String get repeater_cliHelpGetPathHashMode =>
      'Отображает режим работы с хэшем пути (0/1/2).';

  @override
  String get repeater_cliHelpGetLoopDetect =>
      'Отображает чувствительность к обнаружению циклов.';

  @override
  String get repeater_cliHelpGetAcl =>
      '(Только через последовательный порт) Перечисляет записи управления доступом на репитере.';

  @override
  String get repeater_cliHelpGetBridgeEnabled =>
      'Показывает, включена ли функция моста.';

  @override
  String get repeater_cliHelpGetBridgeDelay =>
      'Отображает задержку в миллисекундах.';

  @override
  String get repeater_cliHelpGetBridgeSource =>
      'Отображает, какие пакеты RX или TX передаются через мост.';

  @override
  String get repeater_cliHelpGetBridgeBaud =>
      '(Только для интерфейса RS232) Отображает скорость передачи данных на интерфейсе RS232.';

  @override
  String get repeater_cliHelpGetBridgeChannel =>
      '(Только для моста ESPNow) Отображает канал WiFi, используемый мостом.';

  @override
  String get repeater_cliHelpGetBridgeSecret =>
      '(Только для моста ESPNow) Отображает общий секрет, используемый мостом.';

  @override
  String get repeater_cliHelpGetBootloaderVer =>
      '(Только для NRF52) Отображает версию загрузчика.';

  @override
  String get repeater_cliHelpGetAdcMultiplier =>
      'Отображает коэффициент умножения аналого-цифрового преобразователя (масштабирование напряжения от батареи).';

  @override
  String get repeater_cliHelpGetPwrMgtSupport =>
      'Сообщает, поддерживает ли плата управление питанием.';

  @override
  String get repeater_cliHelpGetPwrMgtSource =>
      'Отображает текущий источник питания: внешний или аккумулятор.';

  @override
  String get repeater_cliHelpGetPwrMgtBootReason =>
      'Отображает последние причины сброса и выключения.';

  @override
  String get repeater_cliHelpGetPwrMgtBootMv =>
      'Отображает напряжение батареи при запуске системы в милливольтах (мВ).';

  @override
  String get repeater_cliHelpSensorGet =>
      'Считывает пользовательское значение для датчика по указанному ключу.';

  @override
  String get repeater_cliHelpSensorSet =>
      'Создает пользовательские настройки для датчика.';

  @override
  String get repeater_cliHelpSensorList =>
      'Перечисляет все пользовательские настройки датчиков, разбитые на страницы с возможностью указания начального индекса.';

  @override
  String get repeater_cliHelpRegionDefault =>
      'Показывает текущую область региона по умолчанию.';

  @override
  String get repeater_cliHelpRegionDefaultSet =>
      'Устанавливает значение региона по умолчанию. Используйте \"<null>\", чтобы сбросить значение.';

  @override
  String get repeater_cliHelpRegionListAllowed =>
      'Перечисляет регионы, где разрешён flood-трафик.';

  @override
  String get repeater_cliHelpRegionListDenied =>
      'Перечисляет регионы, где запрещён flood-трафик.';

  @override
  String get repeater_cliHelpStatsPackets =>
      '(Только через последовательный порт) Показывает статистику на уровне пакетов.';

  @override
  String get repeater_cliHelpStatsRadio =>
      '(Только через последовательный порт) Показывает радиостатистику.';

  @override
  String get repeater_cliHelpStatsCore =>
      '(Только через последовательный порт) Показывает статистику ядра прошивки.';

  @override
  String get telemetry_receivedData => 'Полученные телеметрические данные';

  @override
  String get telemetry_requestTimeout => 'Время ожидания телеметрии истекло.';

  @override
  String telemetry_errorLoading(String error) {
    return 'Ошибка загрузки телеметрии: $error';
  }

  @override
  String get telemetry_noData => 'Данные телеметрии недоступны.';

  @override
  String telemetry_channelTitle(int channel) {
    return 'Канал $channel';
  }

  @override
  String get telemetry_batteryLabel => 'Батарея';

  @override
  String get telemetry_voltageLabel => 'Напряжение';

  @override
  String get telemetry_mcuTemperatureLabel => 'Температура МК';

  @override
  String get telemetry_temperatureLabel => 'Температура';

  @override
  String get telemetry_currentLabel => 'Ток';

  @override
  String telemetry_batteryValue(int percent, String volts) {
    return '$percent% / $voltsВ';
  }

  @override
  String telemetry_voltageValue(String volts) {
    return '$voltsВ';
  }

  @override
  String telemetry_currentValue(String amps) {
    return '$ampsА';
  }

  @override
  String telemetry_temperatureValue(String celsius, String fahrenheit) {
    return '$celsius°C / $fahrenheit°F';
  }

  @override
  String get telemetry_digitalInputLabel => 'Цифровой вход';

  @override
  String get telemetry_digitalOutputLabel => 'Цифровой выход';

  @override
  String get telemetry_analogInputLabel => 'Аналоговый вход';

  @override
  String get telemetry_analogOutputLabel => 'Аналоговый выход';

  @override
  String get telemetry_genericLabel => 'Общий датчик';

  @override
  String get telemetry_luminosityLabel => 'Освещённость';

  @override
  String get telemetry_presenceLabel => 'Присутствие';

  @override
  String get telemetry_humidityLabel => 'Влажность';

  @override
  String get telemetry_accelerometerLabel => 'Акселерометр';

  @override
  String get telemetry_pressureLabel => 'Давление';

  @override
  String get telemetry_altitudeLabel => 'Высота';

  @override
  String get telemetry_frequencyLabel => 'Частота';

  @override
  String get telemetry_percentageLabel => 'Процент';

  @override
  String get telemetry_concentrationLabel => 'Концентрация';

  @override
  String get telemetry_powerLabel => 'Мощность';

  @override
  String get telemetry_calculatedPowerLabel => 'Расчётная мощность (U × I)';

  @override
  String get telemetry_distanceLabel => 'Расстояние';

  @override
  String get telemetry_energyLabel => 'Энергия';

  @override
  String get telemetry_directionLabel => 'Направление';

  @override
  String get telemetry_timeLabel => 'Время';

  @override
  String get telemetry_gyrometerLabel => 'Гирометр';

  @override
  String get telemetry_colourLabel => 'Цвет';

  @override
  String get telemetry_gpsLabel => 'GPS';

  @override
  String get telemetry_switchLabel => 'Переключатель';

  @override
  String get telemetry_polylineLabel => 'Полилиния';

  @override
  String telemetry_altitudeValue(String meters) {
    return '$meters м';
  }

  @override
  String telemetry_frequencyValue(String hertz) {
    return '$hertz Гц';
  }

  @override
  String get settings_modSettingsPressureUnits => 'Единицы измерения давления';

  @override
  String get telemetry_pressureUnitHpa => 'гПа';

  @override
  String get telemetry_pressureUnitMmHg => 'мм рт ст';

  @override
  String get telemetry_pressureUnitCombined => 'Совмещенные';

  @override
  String telemetry_pressureMmHgValue(String mmHg) {
    return '$mmHg мм рт ст';
  }

  @override
  String telemetry_pressureCombinedValue(String mmHg, String hpa) {
    return '$mmHg мм рт ст ($hpa гПа)';
  }

  @override
  String telemetry_pressureValue(String hpa) {
    return '$hpa гПа';
  }

  @override
  String telemetry_luminosityValue(String lux) {
    return '$lux лк';
  }

  @override
  String telemetry_powerValue(String watts) {
    return '$watts Вт';
  }

  @override
  String telemetry_distanceValue(String meters) {
    return '$meters м';
  }

  @override
  String telemetry_energyValue(String kilowattHours) {
    return '$kilowattHours кВт⋅ч';
  }

  @override
  String telemetry_directionValue(String degrees) {
    return '$degrees°';
  }

  @override
  String telemetry_concentrationValue(String ppm) {
    return '$ppm ppm';
  }

  @override
  String telemetry_percentageValue(String percent) {
    return '$percent%';
  }

  @override
  String telemetry_analogValue(String value) {
    return '$value';
  }

  @override
  String get telemetry_autoFetchQuantity => 'Количество запросов';

  @override
  String get telemetry_error => 'Не удалось получить данные';

  @override
  String get neighbors_receivedData => 'Полученные данные о соседях';

  @override
  String get neighbors_requestTimedOut =>
      'Время ожидания данных о соседях истекло.';

  @override
  String neighbors_errorLoading(String error) {
    return 'Ошибка загрузки соседей: $error';
  }

  @override
  String get neighbors_repeatersNeighbors => 'Соседи репитера';

  @override
  String get neighbors_noData => 'Данные о соседях недоступны.';

  @override
  String neighbors_unknownContact(String pubkey) {
    return 'Неизвестный $pubkey';
  }

  @override
  String neighbors_heardAgo(String time) {
    return 'Слушал(а): $time назад';
  }

  @override
  String get channelPath_title => 'Путь пакета';

  @override
  String get channelPath_viewMap => 'Посмотреть на карте';

  @override
  String get channelPath_otherObservedPaths => 'Другие наблюдаемые пути';

  @override
  String get channelPath_repeaterHops => 'Хопы через репитеры';

  @override
  String get channelPath_repeaterHopsHighTimeout =>
      'Увеличенный таймаут трассировки пути (10 сек*хопы)';

  @override
  String get channelPath_noHopDetails =>
      'Детали хопов для этого пакета не предоставлены.';

  @override
  String get channelPath_messageDetails => 'Детали сообщения';

  @override
  String get channelPath_senderLabel => 'Отправитель';

  @override
  String get channelPath_timeLabel => 'Время получения/создания';

  @override
  String get channelPath_repeatsLabel => 'Повторы';

  @override
  String channelPath_pathLabel(int index) {
    return 'Путь $index';
  }

  @override
  String get channelPath_observedLabel => 'Наблюдаемый';

  @override
  String channelPath_observedPathTitle(int index, String hops) {
    return 'Наблюдаемый путь $index • $hops';
  }

  @override
  String get channelPath_noLocationData => 'Нет данных о местоположении';

  @override
  String channelPath_timeWithDate(int day, int month, String time) {
    return '$day/$month $time';
  }

  @override
  String channelPath_timeOnly(String time) {
    return '$time';
  }

  @override
  String get channelPath_unknownPath => 'Неизвестный';

  @override
  String get channelPath_floodPath => 'Flood';

  @override
  String get channelPath_directPath => 'Прямой';

  @override
  String channelPath_observedZeroOf(int total) {
    return '0 из $total хопов';
  }

  @override
  String channelPath_observedSomeOf(int observed, int total) {
    return '$observed из $total хопов';
  }

  @override
  String get channelPath_mapTitle => 'Карта пути';

  @override
  String get channelPath_noRepeaterLocations =>
      'Нет данных о местоположении репитеров для этого пути.';

  @override
  String channelPath_primaryPath(int index) {
    return 'Путь $index (Основной)';
  }

  @override
  String get channelPath_pathLabelTitle => 'Путь';

  @override
  String get channelPath_observedPathHeader => 'Наблюдаемый путь';

  @override
  String channelPath_selectedPathLabel(String label, String prefixes) {
    return '$label • $prefixes';
  }

  @override
  String get channelPath_noHopDetailsAvailable =>
      'Детали хопов для этого пакета недоступны.';

  @override
  String get channelPath_unknownRepeater => 'Неизвестный репитер';

  @override
  String get channelPath_outgoingSentByRadioAt =>
      'Ожидало отправки через радио, сек';

  @override
  String get community_title => 'Сообщество';

  @override
  String get community_create => 'Создать сообщество';

  @override
  String get community_createDesc =>
      'Создать новое сообщество и поделиться через QR-код.';

  @override
  String get community_join => 'Присоединиться';

  @override
  String get community_joinTitle => 'Присоединиться к сообществу';

  @override
  String community_joinConfirmation(String name) {
    return 'Вы хотите присоединиться к сообществу  \"$name\"?';
  }

  @override
  String get community_scanQr => 'Сканировать QR-код сообщества';

  @override
  String get community_scanInstructions =>
      'Наведите камеру на QR-код сообщества';

  @override
  String get community_showQr => 'Показать QR-код';

  @override
  String get community_publicChannel => 'Публичный канал сообщества';

  @override
  String get community_hashtagChannel => 'Хэштег-канал сообщества';

  @override
  String get community_name => 'Имя сообщества';

  @override
  String get community_enterName => 'Введите имя сообщества';

  @override
  String community_created(String name) {
    return 'Сообщество \"$name\" создано';
  }

  @override
  String community_joined(String name) {
    return 'Присоединились к сообществу \"$name\"';
  }

  @override
  String get community_qrTitle => 'Поделиться сообществом';

  @override
  String community_qrInstructions(String name) {
    return 'Отсканируйте этот QR-код, чтобы присоединиться к \"$name\"';
  }

  @override
  String get community_hashtagPrivacyHint =>
      'Хэштег-каналы сообщества доступны только его участникам';

  @override
  String get community_invalidQrCode => 'Недопустимый QR-код сообщества';

  @override
  String get community_alreadyMember => 'Уже участник';

  @override
  String community_alreadyMemberMessage(String name) {
    return 'Вы уже участник сообщества \"$name\".';
  }

  @override
  String get community_addPublicChannel =>
      'Добавить публичный канал сообщества';

  @override
  String get community_addPublicChannelHint =>
      'Автоматически добавить публичный канал для этого сообщества';

  @override
  String get community_noCommunities =>
      'Вы ещё не присоединились ни к одному сообществу';

  @override
  String get community_scanOrCreate =>
      'Отсканируйте QR-код или создайте сообщество, чтобы начать';

  @override
  String get community_manageCommunities => 'Управление сообществами';

  @override
  String get community_delete => 'Покинуть сообщество';

  @override
  String community_deleteConfirm(String name) {
    return 'Покинуть \"$name\"?';
  }

  @override
  String community_deleteChannelsWarning(int count) {
    return 'Это также удалит $count канал(ов) и их сообщения.';
  }

  @override
  String community_deleted(String name) {
    return 'Покинули сообщество \"$name\"';
  }

  @override
  String get community_regenerateSecret => 'Пересоздать секрет';

  @override
  String community_regenerateSecretConfirm(String name) {
    return 'Пересоздать секретный ключ для \"$name\"? Все участники должны будут отсканировать новый QR-код для продолжения общения.';
  }

  @override
  String get community_regenerate => 'Пересоздать';

  @override
  String community_secretRegenerated(String name) {
    return 'Секрет пересоздан для \"$name\"';
  }

  @override
  String get community_updateSecret => 'Обновить секрет';

  @override
  String community_secretUpdated(String name) {
    return 'Секрет обновлён для \"$name\"';
  }

  @override
  String community_scanToUpdateSecret(String name) {
    return 'Отсканируйте новый QR-код, чтобы обновить секрет для \"$name\"';
  }

  @override
  String get community_addHashtagChannel => 'Добавить хэштег-канал сообщества';

  @override
  String get community_addHashtagChannelDesc =>
      'Добавить хэштег-канал для этого сообщества';

  @override
  String get community_selectCommunity => 'Выбрать сообщество';

  @override
  String get community_regularHashtag => 'Обычный хэштег';

  @override
  String get community_regularHashtagDesc =>
      'Публичный хэштег (любой может присоединиться)';

  @override
  String get community_communityHashtag => 'Хэштег сообщества';

  @override
  String get community_communityHashtagDesc =>
      'Доступен только участникам сообщества';

  @override
  String community_forCommunity(String name) {
    return 'Для $name';
  }

  @override
  String get listFilter_tooltip => 'Фильтр и сортировка';

  @override
  String get listFilter_sortBy => 'Сортировка по';

  @override
  String get listFilter_latestMessages => 'Последние сообщения';

  @override
  String get listFilter_heardRecently => 'Слышали недавно';

  @override
  String get listFilter_az => 'По алфавиту';

  @override
  String get listFilter_filters => 'Фильтры';

  @override
  String get listFilter_all => 'Все';

  @override
  String get listFilter_favorites => 'Избранное';

  @override
  String get listFilter_addToFavorites => 'Добавить в избранное';

  @override
  String get listFilter_removeFromFavorites => 'Удалить из избранного';

  @override
  String get listFilter_removeFromWardrive => 'Игнорировать в Wardrive';

  @override
  String get listFilter_returnToWardrive => 'Учитывать в Wardrive';

  @override
  String get listFilter_users => 'Пользователи';

  @override
  String get listFilter_repeaters => 'Репитеры';

  @override
  String get listFilter_roomServers => 'Серверы комнат';

  @override
  String get listFilter_unreadOnly => 'Только непрочитанные';

  @override
  String get listFilter_nodeContactsOnly => 'Только контакты ноды';

  @override
  String get listFilter_newGroup => 'Новая группа';

  @override
  String get pathTrace_you => 'Вы';

  @override
  String get pathTrace_failed => 'Путь трассировки не выполнен.';

  @override
  String get pathTrace_notAvailable => 'Трассировка пути недоступна.';

  @override
  String get pathTrace_refreshTooltip => 'Обновить трассировку пути.';

  @override
  String get pathTrace_hopConfirmedNoDirectEchoTooltip =>
      'Хоп подтвержден, эхо не услышано напрямую';

  @override
  String get pathTrace_someHopsNoLocation =>
      'У одного или нескольких хопов не указано местоположение!';

  @override
  String get pathTrace_clearTooltip => 'Очистить путь';

  @override
  String get losSelectStartEnd => 'Выберите начальную и конечную ноду для LOS.';

  @override
  String losRunFailed(String error) {
    return 'Проверка прямой видимости не удалась: $error';
  }

  @override
  String get losClearAllPoints => 'Очистить все точки';

  @override
  String get losRunToViewElevationProfile =>
      'Запустите LOS, чтобы просмотреть профиль высот.';

  @override
  String get losMenuTitle => 'ЛОС Меню';

  @override
  String get losMenuSubtitle =>
      'Коснитесь узлов или нажмите и удерживайте карту для выбора пользовательских точек.';

  @override
  String get losShowDisplayNodes => 'Показать узлы отображения';

  @override
  String get losCustomPoints => 'Пользовательские точки';

  @override
  String losCustomPointLabel(int index) {
    return 'Пользовательский $index';
  }

  @override
  String get losPointA => 'Точка А';

  @override
  String get losPointB => 'Точка Б';

  @override
  String losAntennaA(String value, String unit) {
    return 'Антенна А: $value $unit';
  }

  @override
  String losAntennaB(String value, String unit) {
    return 'Антенна Б: $value $unit';
  }

  @override
  String get losRun => 'Запустить ЛОС';

  @override
  String get losNoElevationData => 'Нет данных о высоте';

  @override
  String losProfileClear(
    String distance,
    String distanceUnit,
    String clearance,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, свободная зона видимости, минимальный зазор $clearance $heightUnit';
  }

  @override
  String losProfileBlocked(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit, заблокирован $obstruction $heightUnit';
  }

  @override
  String get losStatusChecking => 'ЛОС: проверяю...';

  @override
  String get losStatusNoData => 'ЛОС: нет данных';

  @override
  String losStatusSummary(int clear, int total, int blocked, int unknown) {
    return 'LOS: $clear/$total без препятствий, $blocked заблокировано, $unknown неизвестно';
  }

  @override
  String get losErrorElevationUnavailable =>
      'Данные о высоте недоступны для одного или нескольких образцов.';

  @override
  String get losErrorInvalidInput =>
      'Неверные данные о точках/высоте для расчета LOS.';

  @override
  String get losRenameCustomPoint => 'Переименовать пользовательскую точку';

  @override
  String get losPointName => 'Имя точки';

  @override
  String get losShowPanelTooltip => 'Показать панель LOS';

  @override
  String get losHidePanelTooltip => 'Скрыть панель LOS';

  @override
  String get losElevationAttribution =>
      'Данные о высоте: Open-Meteo (CC BY 4.0)';

  @override
  String get losLegendRadioHorizon => 'Радиогоризонт';

  @override
  String get losLegendLosBeam => 'Линия прямой видимости';

  @override
  String get losLegendTerrain => 'Рельеф';

  @override
  String get losBlockedSpotsTitle => 'Препятствия';

  @override
  String get losBlockedSpotsHint =>
      'Щелкните по заблокированной области, чтобы выделить ее на карте.';

  @override
  String losBlockedSpotChip(
    String distance,
    String distanceUnit,
    String obstruction,
    String heightUnit,
  ) {
    return '$distance $distanceUnit • $obstruction $heightUnit';
  }

  @override
  String get losSelectedObstructionTitle =>
      'Выбранный объект, препятствующий движению';

  @override
  String losSelectedObstructionDetails(
    String obstruction,
    String heightUnit,
    String distanceFromA,
    String distanceUnit,
    String distanceFromB,
  ) {
    return 'Заблокировано препятствием $obstruction $heightUnit: $distanceFromA от A и $distanceFromB от B ($distanceUnit).';
  }

  @override
  String get losFrequencyLabel => 'Частота';

  @override
  String get losFrequencyInfoTooltip => 'Просмотреть детали расчёта';

  @override
  String get losFrequencyDialogTitle => 'Расчёт радиогоризонта';

  @override
  String losFrequencyDialogDescription(
    double baselineK,
    double baselineFreq,
    double frequencyMHz,
    double kFactor,
  ) {
    return 'Начиная с k=$baselineK на частоте $baselineFreq МГц, расчёт корректирует k-фактор до $kFactor для текущего диапазона $frequencyMHz МГц; он определяет изогнутую границу радиогоризонта.';
  }

  @override
  String get contacts_pathTrace => 'Трассировка пути';

  @override
  String get contacts_ping => 'Пинговать';

  @override
  String get contacts_repeaterPathTrace => 'Отследить путь к ретранслятору';

  @override
  String get contacts_repeaterPing => 'Пинговать репитер';

  @override
  String get contacts_roomPathTrace => 'Трассировка пути к серверу комнаты';

  @override
  String get contacts_roomPing => 'Пинговать сервер комнаты';

  @override
  String get contacts_chatTraceRoute => 'Трассировка маршрута';

  @override
  String contacts_pathTraceTo(String name) {
    return 'Показать маршрут к $name';
  }

  @override
  String get contacts_clipboardEmpty => 'Буфер обмена пуст.';

  @override
  String get contacts_invalidAdvertFormat =>
      'Недействительные контактные данные';

  @override
  String get contacts_contactImported => 'Контакт был импортирован';

  @override
  String get contacts_contactImportFailed => 'Контакт не удалось импортировать';

  @override
  String get discoveredContacts_export =>
      'Экспортировать обнаруженные контакты';

  @override
  String get discoveredContacts_import => 'Импортировать обнаруженные контакты';

  @override
  String discoveredContacts_exported(String path) {
    return 'Обнаруженные контакты экспортированы в $path.';
  }

  @override
  String discoveredContacts_exportFailed(String error) {
    return 'Не удалось экспортировать обнаруженные контакты: $error';
  }

  @override
  String discoveredContacts_imported(int count) {
    return 'Импортировано $count обнаруженных контактов.';
  }

  @override
  String get discoveredContacts_importNoContacts =>
      'В файле импорта не найдены контакты.';

  @override
  String discoveredContacts_importSummary(
    int imported,
    int skipped,
    int invalid,
  ) {
    return 'Импортировано: $imported, пропущено уже известных: $skipped, нечитаемых записей: $invalid.';
  }

  @override
  String get discoveredContacts_importInvalidFile =>
      'Файл не является экспортом обнаруженных контактов.';

  @override
  String discoveredContacts_importTooLarge(int maxMb) {
    return 'Файл импорта слишком большой (максимум $maxMb МБ).';
  }

  @override
  String discoveredContacts_importFailed(String error) {
    return 'Не удалось импортировать обнаруженные контакты: $error';
  }

  @override
  String get contacts_zeroHopAdvert => 'Анонс Zero Hop';

  @override
  String get contacts_floodAdvert => 'Flood-анонс';

  @override
  String get contacts_copyAdvertToClipboard =>
      'Копировать self-ссылку «meshcore://»';

  @override
  String get contacts_addContactFromClipboard =>
      'Добавить контакт из ссылки «meshcore://» из буфера обмена';

  @override
  String get contacts_scanQrCode => 'Сканировать QR-код';

  @override
  String get contacts_scanQrInstructions =>
      'Наведите камеру на QR-код контакта MeshCore';

  @override
  String get contacts_qrFromGallery => 'Сканировать QR-код из галереи';

  @override
  String get contacts_noQrCodeFound =>
      'QR-код на выбранном изображении не найден.';

  @override
  String get contacts_qrGalleryFailed => 'Не удалось открыть галерею.';

  @override
  String get contacts_ShareContact => 'Копировать контакт в буфер обмена';

  @override
  String get contacts_ShareContactZeroHop => 'Поделиться контактом через анонс';

  @override
  String get contacts_zeroHopContactAdvertSent =>
      'Контакт отправлен через анонс.';

  @override
  String get contacts_zeroHopContactAdvertFailed =>
      'Не удалось отправить контакт.';

  @override
  String get contacts_contactAdvertCopied => 'Анонс скопирован в буфер обмена.';

  @override
  String get contacts_contactAdvertCopyFailed =>
      'Не удалось скопировать анонс в буфер обмена.';

  @override
  String get notification_activityTitle => 'Активность MeshCore';

  @override
  String notification_messagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'сообщений',
      many: 'сообщений',
      few: 'сообщения',
      one: 'сообщение',
    );
    return '$count $_temp0';
  }

  @override
  String notification_channelMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'сообщений канала',
      many: 'сообщений канала',
      few: 'сообщения канала',
      one: 'сообщение канала',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newNodesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'новых узлов',
      many: 'новых узлов',
      few: 'новых узла',
      one: 'новый узел',
    );
    return '$count $_temp0';
  }

  @override
  String notification_newTypeDiscovered(String contactType) {
    return 'Обнаружен новый $contactType';
  }

  @override
  String get notification_receivedNewMessage => 'Получено новое сообщение';

  @override
  String get notification_sharedLocation => 'Отправлена геопозиция';

  @override
  String notification_sharedLocationNamed(String label) {
    return 'Отправлена геопозиция: $label';
  }

  @override
  String notification_reacted(String emoji) {
    return 'Реакция $emoji';
  }

  @override
  String get notification_sentGif => 'Отправлен GIF';

  @override
  String get notification_sentImage => 'Отправлено изображение';

  @override
  String get notification_actionReply => 'Ответить';

  @override
  String get notification_actionMarkRead => 'Отметить как прочитанное';

  @override
  String get notification_actionMuteChannel => 'Отключить уведомления канала';

  @override
  String get notification_replyHint => 'Сообщение';

  @override
  String get notification_you => 'Вы';

  @override
  String get notification_replyFailedTitle => 'Ответ не отправлен';

  @override
  String get notification_replyNotConnected =>
      'Нет соединения с радио. Восстановите подключение в MeshCore Open и отправьте ответ снова.';

  @override
  String get notification_replyTooLong =>
      'Ваш ответ слишком длинный для отправки из уведомления. Отправьте его из MeshCore Open.';

  @override
  String get notification_replyUnavailable =>
      'Этот чат больше недоступен на подключённом радио.';

  @override
  String get notification_replySendFailed =>
      'Возможно, ваш ответ не был отправлен. Проверьте в MeshCore Open и повторите попытку.';

  @override
  String get notification_replyAppNotRunning =>
      'MeshCore Open не запущен. Откройте его и отправьте ответ снова.';

  @override
  String get settings_gpxExportRepeaters =>
      'Экспортировать репитеры / сервер комнаты в GPX';

  @override
  String get settings_gpxExportRepeatersSubtitle =>
      'Экспортирует ретрансляторы / серверы комнат с местоположением в файл GPX.';

  @override
  String get settings_gpxExportContacts =>
      'Экспортировать companion-устройства в GPX';

  @override
  String get settings_gpxExportContactsSubtitle =>
      'Экспортирует companion-устройства с местоположением в файл GPX.';

  @override
  String get settings_gpxExportAll => 'Экспортировать все контакты в GPX';

  @override
  String get settings_gpxExportAllSubtitle =>
      'Экспортирует все контакты с местоположением в файл GPX.';

  @override
  String get settings_gpxExportSuccess => 'Успешно экспортирован файл GPX.';

  @override
  String get settings_gpxExportNoContacts => 'Нет контактов для экспорта.';

  @override
  String get settings_gpxExportNotAvailable =>
      'Не поддерживается на вашем устройстве/ОС';

  @override
  String get settings_gpxExportError => 'Произошла ошибка при экспорте.';

  @override
  String get settings_gpxExportRepeatersRoom =>
      'Местоположения повторителей и серверов комнат';

  @override
  String get settings_gpxExportChat => 'Местоположения companion-устройств';

  @override
  String get settings_gpxExportAllContacts => 'Все местоположения контактов';

  @override
  String get settings_gpxExportShareText =>
      'Данные карты экспортированы из meshcore-open';

  @override
  String get settings_gpxExportShareSubject =>
      'meshcore-open экспорт данных карты GPX';

  @override
  String get snrIndicator_nearByRepeaters => 'Ближайшие репитеры';

  @override
  String get snrIndicator_lastSeen => 'Последний раз видели';

  @override
  String get snrIndicator_nearByRepeatersDescription =>
      'Ретрансляторы, услышанные вашим радио напрямую, сначала самые недавние.';

  @override
  String get snrIndicator_unknownRepeater => 'Неизвестный репитер';

  @override
  String get snrIndicator_unknownRepeaterHint =>
      'Этого репитера ещё нет в контактах. Его имя, координаты и действия появятся, когда нода получит его объявление.';

  @override
  String get contactsSettings_title => 'Настройки контактов';

  @override
  String get contactsSettings_autoAddTitle => 'Автоматическое обнаружение';

  @override
  String get contactsSettings_otherTitle =>
      'Другие настройки, связанные с контактами';

  @override
  String get contactsSettings_autoAddUsersTitle =>
      'Автоматически добавлять пользователей';

  @override
  String get contactsSettings_autoAddUsersSubtitle =>
      'Разрешить компаньону автоматически добавлять обнаруженных пользователей';

  @override
  String get contactsSettings_autoAddRepeatersTitle =>
      'Автоматически добавлять репитеры';

  @override
  String get contactsSettings_autoAddRepeatersSubtitle =>
      'Разрешить компаньону автоматически добавлять обнаруженные репитеры';

  @override
  String get contactsSettings_autoAddRoomServersTitle =>
      'Автоматически добавлять серверы комнат';

  @override
  String get contactsSettings_autoAddRoomServersSubtitle =>
      'Разрешить компаньону автоматически добавлять обнаруженные сервера комнат.';

  @override
  String get contactsSettings_autoAddSensorsTitle =>
      'Автоматически добавлять датчики';

  @override
  String get contactsSettings_autoAddSensorsSubtitle =>
      'Разрешить компаньону автоматически добавлять обнаруженные датчики';

  @override
  String get contactsSettings_overwriteOldestTitle =>
      'Перезаписать самое старое';

  @override
  String get contactsSettings_overwriteOldestSubtitle =>
      'Когда список контактов заполнен, будет заменен самый старый контакт, который не находится в избранном.';

  @override
  String get discoveredContacts_Title => 'Добавить обнаруженные контакты';

  @override
  String get contactsSettings_evictDiscoveredContactsTitle =>
      'Удалять обнаруженные контакты';

  @override
  String contactsSettings_evictDiscoveredContactsSubtitle(int limit) {
    return 'Если включено, приложение удаляет самые старые обнаруженные контакты, когда список обнаруженных достигает лимита в $limit записей.';
  }

  @override
  String get discoveredContacts_noMatching => 'Нет совпадающих контактов';

  @override
  String get discoveredContacts_searchHint => 'Найденные контакты поиска';

  @override
  String get discoveredContacts_contactAdded => 'Контакт добавлен';

  @override
  String get discoveredContacts_addContact => 'Добавить контакт';

  @override
  String get discoveredContacts_copyContact =>
      'Копировать контакт в буфер обмена';

  @override
  String get discoveredContacts_deleteContact => 'Удалить контакт';

  @override
  String get discoveredContacts_deleteContactAll =>
      'Удалить Все Обнаруженные Контакты';

  @override
  String get discoveredContacts_discoverDevices => 'Обнаружить устройства';

  @override
  String get discoveredContacts_requestName => 'Запросить имя';

  @override
  String get discoveredContacts_nameRequestFailed =>
      'Не удалось запросить имя репитера';

  @override
  String discoveredContacts_discoveryFailed(String error) {
    return 'Не удалось обнаружить устройства: $error';
  }

  @override
  String get discoveredContacts_deleteContactAllContent =>
      'Вы уверены, что хотите удалить все обнаруженные контакты?';

  @override
  String get discoveredContacts_scan => 'Сканировать ближайшие ноды';

  @override
  String get discoveredContacts_scanTitle => 'Ближайшие ноды';

  @override
  String get discoveredContacts_scanExplanation =>
      'Просит ноды в зоне прямой радиосвязи представиться. Отвечают репитеры и датчики. Серверы комнат и компаньоны обычно не отвечают.';

  @override
  String get discoveredContacts_scanning => 'Сканирование…';

  @override
  String discoveredContacts_scanFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Найдено $count нод',
      many: 'Найдено $count нод',
      few: 'Найдено $count ноды',
      one: 'Найдена $count нода',
    );
    return '$_temp0';
  }

  @override
  String get discoveredContacts_scanNoResults =>
      'Ни одна нода не ответила. Репитеры ограничивают частоту ответов, повторите через минуту.';

  @override
  String get discoveredContacts_scanAgain => 'Сканировать снова';

  @override
  String get discoveredContacts_scanFailed =>
      'Не удалось отправить запрос сканирования.';

  @override
  String discoveredContacts_scanSignal(String snr, String remoteSnr) {
    return 'Сигнал $snr дБ · нас услышали с $remoteSnr дБ';
  }

  @override
  String get discoveredContacts_scanInContacts => 'Уже в контактах';

  @override
  String get discoveredContacts_scanNameLater =>
      'Имя появится после следующего анонса';

  @override
  String get chat_sendCooldown =>
      'Пожалуйста, подождите немного, прежде чем отправлять сообщение снова.';

  @override
  String get appSettings_jumpToOldestUnread =>
      'Перейти к самому старому непрочитанному сообщению';

  @override
  String get appSettings_jumpToOldestUnreadSubtitle =>
      'При открытии чата с непрочитанными сообщениями, прокрутите страницу, чтобы увидеть первое непрочитанное сообщение, а не последнее.';

  @override
  String get appSettings_languageHu => 'Венгерский';

  @override
  String get appSettings_languageJa => 'Японский';

  @override
  String get appSettings_languageKo => 'Корейский';

  @override
  String get radioStats_tooltip => 'Статистика радио и беспроводной сети';

  @override
  String get radioStats_screenTitle => 'Статистика радио';

  @override
  String get radioStats_sectionSignal => 'Сигнал';

  @override
  String get radioStats_sectionAirtime => 'Время в эфире';

  @override
  String get radioStats_notConnected =>
      'Подключитесь к устройству, чтобы просмотреть статистику радио.';

  @override
  String get radioStats_firmwareTooOld =>
      'Для работы радиостатистики требуется установленная версия прошивки v8 или более новая.';

  @override
  String get radioStats_waiting => 'Ожидаем данных…';

  @override
  String radioStats_noiseFloor(int noiseDbm) {
    return 'Уровень шума: $noiseDbm дБм';
  }

  @override
  String radioStats_lastRssi(int rssiDbm) {
    return 'Последнее значение RSSI: $rssiDbm дБм';
  }

  @override
  String radioStats_lastSnr(String snr) {
    return 'Последнее значение SNR: $snr дБ';
  }

  @override
  String radioStats_txAir(int seconds) {
    return 'Время эфира на телеканале TX (общее): $seconds секунд';
  }

  @override
  String radioStats_rxAir(int seconds) {
    return 'Общее время использования RX (в секундах): $seconds с';
  }

  @override
  String get radioStats_chartCaption =>
      'Уровень шума (дБм) на основе последних измерений.';

  @override
  String radioStats_stripNoise(int noiseDbm) {
    return 'Уровень шума: $noiseDbm дБм';
  }

  @override
  String get radioStats_stripWaiting => 'Получение данных о радио…';

  @override
  String get radioStats_settingsTile => 'Статистика радиовещания';

  @override
  String get radioStats_settingsSubtitle =>
      'Уровень шума, RSSI, SNR и время передачи';

  @override
  String get translation_title => 'Перевод';

  @override
  String get translation_enableTitle => 'Включить перевод';

  @override
  String get translation_enableSubtitle =>
      'Переводить входящие сообщения и позволять предварительный перевод перед отправкой.';

  @override
  String get translation_composerTitle => 'Переводить перед отправкой';

  @override
  String get translation_composerSubtitle =>
      'Управляет исходным состоянием значка перевода, предоставляемого редактором.';

  @override
  String get translation_autoIncomingTitle =>
      'Автоматически переводить сообщения';

  @override
  String get translation_autoIncomingSubtitle =>
      'Автоматически переводит сообщения для уведомлений, а также для чатов и каналов.';

  @override
  String get translation_translateMessage => 'Перевести сообщение';

  @override
  String get translation_targetLanguage => 'Целевой язык';

  @override
  String get translation_useAppLanguage => 'Используйте язык приложения';

  @override
  String get translation_downloadedModelLabel => 'Загруженная модель';

  @override
  String get translation_presetModelLabel =>
      'Предопределенная модель от Hugging Face';

  @override
  String get translation_manualUrlLabel => 'URL модели вручную';

  @override
  String get translation_downloadModel => 'Скачать модель';

  @override
  String get translation_downloading => 'Загрузка...';

  @override
  String get translation_working => 'Работа...';

  @override
  String get translation_stop => 'Прекратите';

  @override
  String get translation_mergingChunks =>
      'Объединение скачанных фрагментов в один финальный файл...';

  @override
  String get translation_downloadedModels => 'Загруженные модели';

  @override
  String get translation_deleteModel => 'Удалить модель';

  @override
  String get translation_modelDownloaded => 'Модель перевода загружена.';

  @override
  String get translation_downloadStopped => 'Процесс загрузки был прерван.';

  @override
  String translation_downloadFailed(String error) {
    return 'Не удалось скачать: $error';
  }

  @override
  String get translation_enterUrlFirst => 'Сначала введите URL модели.';

  @override
  String get scanner_linuxPairingShowPin => 'Показать PIN';

  @override
  String get scanner_linuxPairingHidePin => 'Скрыть PIN';

  @override
  String get scanner_linuxPairingPinTitle => 'PIN‑код сопряжения Bluetooth';

  @override
  String scanner_linuxPairingPinPrompt(String deviceName) {
    return 'Введите PIN‑код для $deviceName (оставьте пустым, если нет).';
  }

  @override
  String get translation_messageTranslation => 'Перевод сообщения';

  @override
  String get translation_translateBeforeSending => 'Перевести перед отправкой';

  @override
  String get translation_composerEnabledHint =>
      'Сообщения будут переведены перед отправкой.';

  @override
  String get translation_composerDisabledHint =>
      'Отправляйте сообщения на языке, в котором они были изначально набраны.';

  @override
  String translation_translateTo(String language) {
    return 'Перевести на $language';
  }

  @override
  String get translation_translationOptions => 'Варианты перевода';

  @override
  String get translation_systemLanguage => 'Язык системы';

  @override
  String get background_serviceTitle => 'MeshCore работает';

  @override
  String get background_serviceText => 'Поддерживаем соединение с нодой';

  @override
  String appSettings_translationModelDeleted(String name) {
    return 'Удалено $name';
  }

  @override
  String appSettings_translationModelDeleteFailed(String error) {
    return 'Не удалось удалить: $error';
  }

  @override
  String channels_channelUpdateFailed(String error) {
    return 'Не удалось обновить канал: $error';
  }

  @override
  String get channels_mcmpCompression => 'Сжатие MCMP';

  @override
  String get channels_mcmpCompressionDescription =>
      'Используется метод и модель mesh-compressor';

  @override
  String get channels_copyPath => 'Скопировать путь сообщения';

  @override
  String get channels_copyPathExtended =>
      'Скопировать путь сообщения (расширенно)';

  @override
  String get channels_copiedPath => 'Путь сообщения скопирован';

  @override
  String get channels_copyPathFailed => 'Не удалось скопировать путь сообщения';

  @override
  String get settings_copyMsgPathTitle =>
      'Настройка копирования пути сообщения';

  @override
  String get settings_copyMsgPathDscr =>
      'Редактировать шаблон сборки информации о пути сообщения из канала';

  @override
  String get settings_copyMsgPathEditTemplateTitle => 'Редактирование шаблона';

  @override
  String get settings_copyMsgPathEditTemplateDscr =>
      'Используйте подстановочные шаблоны:\n%hopInd% - порядок хопа\n%hopKey% - префикс хопа\n%hopName% - имя хопа\n%collisionMarker% - отметка коллизии репитеров\n%div% - разделитель (пропускается для последнего хопа)\n%hops% - количество хопов\n\\n - перенос строки';

  @override
  String get settings_copyMsgPathEditFinalTitle => 'Итоговое сообщение';

  @override
  String get settings_copyMsgPathEditFinalDscr =>
      'Доступные шаблоны:\n%senderName% - имя отправителя\n%path% - сформированный путь\n%hops% - количество хопов\n\\n - перенос строки';

  @override
  String get settings_channelsSendAsBinary =>
      'Отправлять расширенные форматы в бинарном виде (каналы)';

  @override
  String get settings_dmSendAsBinary =>
      'Отправлять расширенные форматы в бинарном виде (личные сообщения)';

  @override
  String get contact_typeChat => 'Пользователь';

  @override
  String get contact_typeRepeater => 'Репитер';

  @override
  String get contact_typeRoom => 'Комната';

  @override
  String get contact_typeSensor => 'Датчик';

  @override
  String get contact_typeUnknown => 'Неизвестно';

  @override
  String get map_zoomIn => 'Увеличить масштаб';

  @override
  String get map_zoomOut => 'Уменьшить масштаб';

  @override
  String get map_centerMap => 'Центрировать карту';

  @override
  String get chrome_bluetoothRequiresChromium =>
      'Для работы Web Bluetooth требуется браузер на основе Chromium.';

  @override
  String channels_communityShortId(String id) {
    return 'Идентификатор: $id...';
  }

  @override
  String get pathTrace_legendGpsConfirmed => 'GPS подтверждено';

  @override
  String get pathTrace_legendInferred => 'Выведенная позиция';

  @override
  String get pathMap_viewSingle => 'Одиночный';

  @override
  String get pathMap_viewCombined => 'Объединённые';

  @override
  String get pathMap_play => 'Воспроизвести';

  @override
  String get pathMap_pause => 'Пауза';

  @override
  String get pathMap_replay => 'Повтор';

  @override
  String get pathMap_stepBack => 'Предыдущий хоп';

  @override
  String get pathMap_stepForward => 'Следующий хоп';

  @override
  String get pathMap_animationOn => 'Показать анимацию пакета';

  @override
  String get pathMap_animationOff => 'Скрыть анимацию пакета';

  @override
  String pathMap_hopOf(int current, int total) {
    return 'Хоп $current из $total';
  }

  @override
  String pathMap_observedPaths(int count) {
    return 'Наблюдаемые маршруты: $count';
  }

  @override
  String get pathMap_primary => 'Основной';

  @override
  String pathMap_alternate(int index) {
    return 'Альт $index';
  }

  @override
  String pathMap_hopCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хопов',
      many: '$count хопов',
      few: '$count хопа',
      one: '$count хоп',
    );
    return '$_temp0';
  }

  @override
  String pathMap_gpsCount(int confirmed, int total) {
    return '$confirmed/$total GPS';
  }

  @override
  String get pathMap_legendShared => 'Общий сегмент';

  @override
  String get pathMap_legendEstimated => 'Расчётный сегмент';

  @override
  String pathMap_sharedNodeCount(int count) {
    return 'Используется в $count маршрутах';
  }

  @override
  String pathMap_partialAnimation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count хопов не имеют координат — показанный путь неполный',
      many: '$count хопов не имеют координат — показанный путь неполный',
      few: '$count хопа не имеют координат — показанный путь неполный',
      one: '$count хоп не имеет координат — показанный путь неполный',
    );
    return '$_temp0';
  }

  @override
  String get pathMap_showAllPaths => 'Показать всё';

  @override
  String get pathMap_hidePath => 'Скрыть путь';

  @override
  String get pathMap_showPath => 'Показать маршрут';

  @override
  String get pathMap_collapsePanel => 'Скрыть панель';

  @override
  String get pathMap_expandPanel => 'Расширить панель';

  @override
  String get pathMap_expandHopList => 'Развернуть список хопов';

  @override
  String get pathMap_showMap => 'Показать карту';

  @override
  String get pathMap_noLocation => 'Нет координат';

  @override
  String get pathMap_followPacket => 'Следить за пакетом';

  @override
  String get pathMap_unfollowPacket => 'Не следить за пакетом';

  @override
  String get chat_canvas => 'Холст MCOimg';

  @override
  String get chat_canvasV4Title => 'Векторный холст MCOimg v4';

  @override
  String get chat_canvasV4SetupTitle => 'Новый векторный холст';

  @override
  String get chat_canvasV4Grid => 'Координатная сетка';

  @override
  String get chat_canvasV4GridDescription =>
      'Меньшая сетка уменьшает payload, большая повышает точность расположения фигур.';

  @override
  String get chat_canvasV4Background => 'Фон';

  @override
  String get chat_canvasV4Transparent => 'Прозрачный';

  @override
  String get chat_canvasV4Fill => 'Заливка';

  @override
  String get chat_canvasV4Stroke => 'Контур';

  @override
  String get chat_canvasV4StrokeWidth => 'Толщина контура';

  @override
  String get chat_canvasV4Closed => 'Замкнуть фигуру';

  @override
  String get chat_canvasV4HideFigure => 'Скрыть фигуру';

  @override
  String get chat_canvasV4ShowFigure => 'Показать фигуру';

  @override
  String get chat_canvasV4MoveUp => 'Поднять выше';

  @override
  String get chat_canvasV4MoveDown => 'Опустить ниже';

  @override
  String get chat_canvasV4Objects => 'Фигуры';

  @override
  String get chat_canvasV4NoObjects => 'На холсте пока нет фигур';

  @override
  String get chat_canvasV4Calculate => 'Рассчитать итоговую картинку';

  @override
  String get chat_canvasV4Redo => 'Повторить';

  @override
  String get chat_canvasV4CanvasSettings => 'Настройки холста';

  @override
  String get chat_canvasV4InvalidSize => 'От 1 до 256';

  @override
  String get chat_canvasV4LoadReference => 'Загрузить подложку';

  @override
  String get chat_canvasV4HideReference => 'Скрыть подложку';

  @override
  String get chat_canvasV4ShowReference => 'Показать подложку';

  @override
  String get chat_canvasV4RemoveReference => 'Удалить подложку';

  @override
  String get chat_canvasV4ReferenceNotEncoded => 'Подложка не входит в payload';

  @override
  String get chat_canvasV4PaletteFull =>
      'В документе уже используются 64 цвета';

  @override
  String chat_canvasV4Payload(int bytes) {
    return 'Payload: $bytes байт';
  }

  @override
  String chat_canvasV4PayloadTooLarge(int bytes) {
    return 'Payload превышает доступный размер на $bytes байт';
  }

  @override
  String get chat_canvasV4ApplyStyle => 'Применить стиль';

  @override
  String get chat_canvasV4WaveHint => 'Укажите начало, конец и глубину волны';

  @override
  String get chat_canvasV4ToolSelect => 'Выбор и перемещение';

  @override
  String get chat_canvasV4ToolDot => 'Точка';

  @override
  String get chat_canvasV4ToolPencil => 'Карандаш';

  @override
  String get chat_canvasV4ToolLine => 'Линия';

  @override
  String get chat_canvasV4ToolPolyline => 'Ломаная';

  @override
  String get chat_canvasV4PolylineHint =>
      'Ставьте вершины контура. Нажмите первую вершину или выберите способ завершения.';

  @override
  String get chat_canvasV4FinishOpen => 'Завершить открытой';

  @override
  String get chat_canvasV4FinishClosed => 'Замкнуть';

  @override
  String get chat_canvasV4ToolRect => 'Прямоугольник';

  @override
  String get chat_canvasV4ToolEllipse => 'Овал';

  @override
  String get chat_canvasV4ToolCircle => 'Круг';

  @override
  String get chat_canvasV4ToolWave => 'Волна';

  @override
  String get chat_canvasCrop => 'Обрезать/расширить';

  @override
  String get chat_canvasResize => 'Сжать/растянуть';

  @override
  String get chat_canvasUnlockSize => 'Разблокировать размер холста';

  @override
  String get chat_canvasFormatVer => 'Версия кодека';

  @override
  String get chat_canvasPalette => 'Палитра';

  @override
  String get chat_canvasPaletteShow => 'Показать палитру';

  @override
  String get chat_canvasPaletteMode => 'Профиль палитры';

  @override
  String get chat_canvasPaletteDynamic => 'Динамическая';

  @override
  String get chat_canvasPaletteDynamicProfile =>
      'Базовый набор для динамической палитры';

  @override
  String get chat_canvasPaletteDynamicUsed => 'Реально используемые цвета';

  @override
  String get chat_canvasPaletteDynamicDscr =>
      'Внимание! Используйте динамическую палитру с умом! В первую очередь она предназначена для рисунков с градиентами, чтобы строить меньшую палитру, и использовать цвета, не входящие в одну и ту же базовую. Для справки: меньшая базовая палитра даёт меньшую стоимость кодирования информации об использованных оттенках, а меньшее итоговое количество цветов снижает стоимость каждого пикселя холста.';

  @override
  String get chat_canvasPaletteAlpha => 'Цвет прозрачности';

  @override
  String get chat_canvasChangeSize => 'Изменить размер холста';

  @override
  String get chat_canvasTrim => 'Обрезать пустое';

  @override
  String get chat_canvasWidth => 'Ширина';

  @override
  String get chat_canvasHeight => 'Высота';

  @override
  String get chat_canvasGridShow => 'Отображать сетку';

  @override
  String get chat_canvasRulerShow => 'Отображать линейку';

  @override
  String get chat_canvasGridColor => 'Цвет сетки';

  @override
  String get chat_canvasSave => 'Сохранить в файл';

  @override
  String get chat_canvasLoad => 'Загрузить из файла';

  @override
  String get chat_formatBold => 'Жирный';

  @override
  String get chat_formatItalic => 'Курсив';

  @override
  String get chat_formatUnderline => 'Подчёркнутый';

  @override
  String get chat_formatStrikethrough => 'Зачёркнутый';

  @override
  String get chat_formatMono => 'Моноширинный';

  @override
  String get chat_formatColor => 'Цвет текста';

  @override
  String chat_canvasSendPayloadExceed(int count) {
    return 'Не удалось отправить - превышен payload на $count байт. Уменьшите количество деталей или размер холста.';
  }

  @override
  String chat_canvasCurrentPayload(int payload) {
    return 'Текущий payload: $payload';
  }

  @override
  String get chat_canvasActive => 'Отображать холст';

  @override
  String get chat_canvasShowLockBtn => 'Отображать кнопку блокировки холста';

  @override
  String get chat_canvasSendToEdit => 'Отправить в холст';

  @override
  String get chat_canvasSendToGallery => 'Сохранить в галерею';

  @override
  String get chat_canvasGalleryShowPNG => 'Показать исходник (PNG)';

  @override
  String get chat_canvasGalleryShowBIN => 'Показать Bin';

  @override
  String get chat_canvasGalleryRemove => 'Удалить';

  @override
  String get chat_canvasGalleryRemoveConfirm =>
      'Удалить изображение из галереи?';

  @override
  String chat_canvasFormatNotSupported(int received, int current) {
    return 'Версия MCOimg: $received, текущий кодек поддерживает до $current';
  }

  @override
  String get chat_canvasSaveBinary => 'Сохранить в бинарный файл';

  @override
  String chat_canvasCannotSend(int count) {
    return 'Не удалось отправить - превышен payload на $count байт. Отредактируйте изображение и попробуйте снова.';
  }

  @override
  String get chat_canvasCompressionLevel => 'Уровень сжатия';

  @override
  String get chat_canvasCompressionLevelNormal => 'Обычный';

  @override
  String get chat_canvasCompressionLevelHigh => 'Высокий';

  @override
  String get chat_canvasCompressionLevelExtreme => 'Экстремальный';

  @override
  String get chat_showHops => 'Отображать хопы';

  @override
  String get settings_modSettings => 'Настройки модификации';

  @override
  String get settings_modSettingsSubtitle =>
      'В разделе собраны опции, отсутствующие в оригинальном meshcore_open';

  @override
  String get settings_modSettingsGeneral => 'Общее';

  @override
  String get settings_modSettingsVisual => 'Визуал';

  @override
  String get settings_modSettingsMessaging => 'Обмен сообщениями';

  @override
  String get settings_modSettingsMCMP => 'MCMP';

  @override
  String get settings_mcmp_version => 'Версия';

  @override
  String get settings_mcmp_useSign => 'Подпись сообщений';

  @override
  String get settings_mcmp_signed => 'С проверкой подписи';

  @override
  String get settings_mcmp_noSign => 'Без подписи';

  @override
  String get settings_mcmp_senderNameCollision =>
      'Имя отправителя не уникально!';

  @override
  String get chat_mcmpSignatureValid => 'Подпись действительна';

  @override
  String get chat_mcmpSignatureInvalid => 'Недействительная подпись!';

  @override
  String get chat_mcmpSignatureUnverifiable =>
      'Подпись нельзя проверить — отправителя нет в контактах';

  @override
  String get chat_mcmpSignatureTransport =>
      'Подтверждено шифрованием транспорта';

  @override
  String get chat_mcmpManualRecheckSign => 'Перепроверить подпись';

  @override
  String get chat_mcmpSignatureCheckStatus => 'Проверка подписи';

  @override
  String get chat_mcmpSigningFailed => 'Не удалось подписать сообщение';

  @override
  String get chat_mcmpAnswerTo => 'MCMPv3 ответ на';

  @override
  String get chat_mcmpSignedTimestamp => 'MCMP timestamp';

  @override
  String chat_mcmpTimestampQueerly(int time) {
    return 'MCMP-timestamp отличается от timestamp пакета на $time секунд';
  }

  @override
  String chat_mcmpTimestampQueerlyReceived(int time) {
    return 'Подписанная дата создания пакета сильно отличается от времени получения, на $time секунд';
  }

  @override
  String get chat_timestampPacket => 'Timestamp пакета';

  @override
  String get settings_modSettingsMCOimgSettings => 'Настройка MCOimg';

  @override
  String get settings_modSettingsMCOimg => 'MCOimg';

  @override
  String get settings_modSettingsVisualShowMCOimgFormat =>
      'MCOimg: отображать бейдж версии формата';

  @override
  String get settings_modSettingsVisualShowMCOimgAlgo =>
      'MCOimg: отображать бейдж алгоритма кодирования';

  @override
  String get settings_modSettingsVisualShowMCOimgBytes =>
      'MCOimg: отображать информационный вес картинки (байт)';

  @override
  String get settings_modSettingsVisualShowMCOimgResolution =>
      'MCOimg: отображать разрешение';

  @override
  String get settings_modSettingsMCOimg_showReplacements =>
      'Отображать оригиналы картинок вместо LoRa-версий';

  @override
  String get settings_modSettingsMCOimg_replacementsScale =>
      'Масштабировать оригиналы в чатах';

  @override
  String get settings_modSettingsMCOimg_replacementsLottieScale =>
      'Ограничение размеров lottie-замен';

  @override
  String get settings_modSettingsMCOimg_scaleNearestNeighbor =>
      'Масштабировать как Nearest Neighbor';

  @override
  String get settings_modSettingsMCOimg_replacementsSharp =>
      'Повысить резкость оригиналов в чатах';

  @override
  String get settings_modSettingsMCOimg_replacementsSharpDscr =>
      'Внимание! Отключает анимирование GIF!';

  @override
  String get settings_modSettingsHideChInd => 'Скрыть индекс канала';

  @override
  String get settings_modSettingsShowChannelPreviewSender =>
      'Отображать имя отправителя в превью канала';

  @override
  String get settings_modSettingsHideRadioStats =>
      'Скрыть статистику радиовещания в шапке';

  @override
  String get settings_modSettingsSNRindicatorAllRepActivity =>
      'Индикатор SNR: срабатывать на все ответы репитеров, не только advert';

  @override
  String get settings_modSettingsIncomingQuoteAsMentions =>
      'Отображать цитаты во входящих сообщениях как упоминания';

  @override
  String get settings_modSettingsSimplifiedMentions =>
      'Упрощённый стиль упоминаний в сообщениях';

  @override
  String get settings_modSettingsSharedMsgHistory => 'Общая история сообщений';

  @override
  String get settings_modSettingsSharedMsgHistoryDscr =>
      'Объединение истории сообщений, полученной от разных устройств; итоговая история хранится только в приложении';

  @override
  String get settings_modSettingsSharedMsgHistoryDisabled => 'Отключено';

  @override
  String get settings_modSettingsSharedMsgHistoryChannels => 'Только каналы';

  @override
  String get settings_modSettingsSharedMsgHistoryContacts => 'Только контакты';

  @override
  String get settings_modSettingsSharedMsgHistoryAll => 'Все чаты';

  @override
  String get settings_modSettingsMessagingShowCompressionRatio =>
      'Отображать степень сжатия';

  @override
  String get settings_modSettingsMessagingCompressionRatioWithSendername =>
      'При подсчёте учитывать имя ноды';

  @override
  String get settings_modSettingsVisualHideMapZoomControls =>
      'Скрыть на карте панель зума';

  @override
  String get settings_modSettingsVisualShowMsgRegion =>
      'Отображать регион сообщения';

  @override
  String channels_messageRegion(String region) {
    return 'Регион: $region';
  }

  @override
  String get channels_messageRegionUnknown => 'неизвестно';

  @override
  String get channels_messageRegionNotMatchesWithKnown => 'не знаком';

  @override
  String get channels_messageRegionEmpty => 'отсутствует';

  @override
  String get settings_defaultRegionScope => 'Регион ноды по умолчанию';

  @override
  String get settings_defaultRegionScopeChanged =>
      'Регион по умолчанию изменён';

  @override
  String get settings_defaultRegionScopeChangeFailed =>
      'Не удалось изменить регион';

  @override
  String get settings_defaultRegionScopeEmpty => 'Не задано';

  @override
  String get settings_defaultRegionScopeWaitForSync =>
      'Дождитесь конца синхронизации';

  @override
  String get common_reset => 'Сбросить';

  @override
  String get connection_autoconnect => 'Автоподключение';

  @override
  String settings_modSettingsNoRetraInfo(int time) {
    return 'Не услышано ретрансляций за $time сек.';
  }

  @override
  String get settings_modSettingsNoRetraHeading =>
      'Отмечать сообщения неотправленными, если не услышано ретрансляций за секунд:';

  @override
  String get settings_modSettingsNoRetraDscr =>
      'Внимание! Из-за механизма в прошивке ноды, сообщения для каналов весом более ~133 байт физически не могут получать подтверждения, и они всегда будут отмечены, как сбойные! Используйте эту опцию совместно с ограничением payload в настройках приложения!';

  @override
  String get settings_selfTelemetryShow => 'Просмотр датчиков';

  @override
  String get settings_modSettingsVisualChannelsUnreadSorting =>
      'Сортировка каналов по непрочитанным сообщениям';

  @override
  String get settings_modSettingsMessagingBackgroundTCP =>
      'Удерживать TCP-соединение в фоне';

  @override
  String get settings_modSettingsDPIchange => 'Регулировка DPI';

  @override
  String get settings_modSettingsDPIchangeToIcons => 'Применять к иконкам';

  @override
  String get settings_modSettingsMonochromeSenderNames =>
      'Монохромные имена отправителей';

  @override
  String get chat_MCOimgOpenGallery => 'Открыть галерею MCOimg';

  @override
  String get chat_additionalActions => 'Меню действий';

  @override
  String get mcogallery_buildStickerPack => 'Собери свой стикерпак';

  @override
  String get mcogallery_common => 'Общее';

  @override
  String get mcogallery_addPack => 'Добавить пакет';

  @override
  String get mcogallery_removePack => 'Удалить пакет';

  @override
  String mcogallery_removePackConfirm(String name) {
    return 'Подтвердите удаление пакета «$name»';
  }

  @override
  String get mcogallery_addGroup => 'Добавить группу';

  @override
  String get mcogallery_removeGroup => 'Удалить группу';

  @override
  String get mcogallery_showLora => 'Отобразить LoRa-вариант';

  @override
  String get mcogallery_showPacked => 'Отобразить улучшенный вариант';

  @override
  String get chat_sendSelfContact => 'Отправить свой контакт';

  @override
  String get chat_sendContact => 'Поделиться контактом';

  @override
  String get chat_addContact => 'Добавить контакт';

  @override
  String get chat_updateSharedContact => 'Обновить контакт';

  @override
  String get chat_sureToReplaceContact => 'Контакт уже существует, заменить?';

  @override
  String get contacts_addContactByPubkey => 'Добавить контакт по ключу';

  @override
  String get contacts_addContactByPubkey_contactType => 'Тип контакта';

  @override
  String get chat_contactIsYou => 'Это ваш собственный контакт';

  @override
  String chat_contactType(String contacttype) {
    return 'Тип контакта: $contacttype';
  }

  @override
  String get chat_contactTypeNode => 'Нода';

  @override
  String get chat_contactTypeRepeater => 'Репитер';

  @override
  String get chat_contactTypeRoom => 'Рум-сервер';

  @override
  String get chat_contactTypeSensor => 'Сенсор';

  @override
  String get chat_myLocation => 'Отправить моё местоположение';

  @override
  String get chat_locationFromMap => 'Отправить координаты с карты';

  @override
  String get settings_modSettingsRoomServer => 'Room-серверы и контакты';

  @override
  String get settings_modSettingsRoomServerShowNotemptyOnChatscreen =>
      'Отображать серверы с историей в одном экране с каналами';

  @override
  String get settings_modSettingsRoomServerShowNotemptyContactsOnChatscreen =>
      'Отображать контакты с историей в одном экране с каналами';

  @override
  String get settings_modSettingsRoomServerDisableRoomAndContactsSorting =>
      'Оставить прежнюю механику drag-n-drop: смена порядка каналов меняет их порядок на ноде, и нельзя сортировать контакты/сервера';

  @override
  String get settings_modSettingsMapAndLocation => 'Карта и геолокация';

  @override
  String get settings_modSettingsAlwaysRequestMapLocation =>
      'Всегда в картах запрашивать местоположение';

  @override
  String get settings_modSettingsExactQuote =>
      'Использовать уточнённое цитирование для обычных сообщений';

  @override
  String get settings_modSettingsExactQuoteLimit =>
      'Лимит байт для построения цитаты';

  @override
  String get settings_modSettingsExactQuoteLimitDscr =>
      'Лимит по умолчанию - 30. Кроме лимита к цитате добавляется еще 5 байт, в качестве оформления цитаты для неподдерживающих клиентов';

  @override
  String get settings_appSettingsCustomChemistry => 'Своя';

  @override
  String get map_clearDiscoveredContactsCache => 'Очистить локальный кэш узлов';

  @override
  String get map_clearDiscoveredContactsCacheDisclaimer =>
      'Вы уверены, что хотите удалить кэш обнаруженных контактов? Это не затронет контакты на самой ноде.';

  @override
  String get snrIndicator_v2_nearByRepeaters => 'Активность репитеров';

  @override
  String get app_connectionLostReconnect =>
      'Потеряно соединение с нодой, выполняется переподключение...';

  @override
  String get app_connectionLostReconnected =>
      'Соединение с нодой восстановлено';

  @override
  String get app_connectionLostBreaked => 'Соединение с нодой разорвано';

  @override
  String get contacts_batchOperations => 'Массовые операции';

  @override
  String get contacts_batchOperations_notSelected =>
      'Вы не выбрали контакты для обработки!';

  @override
  String get contacts_batchOperations_removeConfirm =>
      'Удалить выбранные контакты из памяти ноды?';

  @override
  String get contacts_batchOperations_removeWithCacheConfirm =>
      'Удалить выбранные контакты? Контакты, которых нет в памяти ноды, будут удалены из локального кэша.';

  @override
  String get contacts_batchOperations_removeSuccess =>
      'Выбранные контакты удалены';

  @override
  String get contacts_batchOperations_removeFail =>
      'Не удалось удалить контакты - проверьте их список снова';

  @override
  String get contacts_batchOperations_commonSuccess =>
      'Операция прошла успешно';

  @override
  String get contacts_batchOperations_commonFail =>
      'Не удалось завершить операцию';

  @override
  String get contacts_batchOperations_selectFiltered =>
      'Выбрать отфильтрованные';

  @override
  String get chat_searchMessages => 'Поиск сообщений';

  @override
  String get chat_searchMessages_placeholder =>
      'От 3 символов, регистронезависимо';

  @override
  String get chat_searchMessages_results => 'Результаты поиска';

  @override
  String chat_searchMessages_results_found(int count) {
    return 'Найдено $count сообщений';
  }

  @override
  String chat_searchMessages_results_channel(String name) {
    return 'Канал $name';
  }

  @override
  String chat_searchMessages_results_room(String name) {
    return 'Комната $name';
  }

  @override
  String chat_searchMessages_results_contact(String name) {
    return 'Диалог с $name';
  }

  @override
  String get app_offline => 'Оффлайн';

  @override
  String get app_offline_unableToMessage =>
      'Вы не можете отправлять сообщения или совершать иные действия в оффлайн-режиме';

  @override
  String get app_offline_sharedMode => 'Объединённая история';

  @override
  String get settings_infoHardware => 'Оборудование';

  @override
  String get appSettings_batteryLipoHv => 'LiPo HV (3,0–4,35 В)';

  @override
  String get chat_sendImage => 'Отправить изображение';

  @override
  String get chat_imagePickFailed => 'Не удалось открыть это изображение';

  @override
  String get imageMessages_enableTitle => 'Включить изображения в сообщения';

  @override
  String get imageMessages_enableSubtitle =>
      'Отправьте изображения через сеть. Требуется однократная загрузка шаблона изображения.';

  @override
  String get imageMessages_modelSectionTitle => 'Модель изображения';

  @override
  String get imageMessages_downloadModel => 'Скачать';

  @override
  String get imageMessages_cancelDownload => 'Отмена';

  @override
  String get imageMessages_removeModel => 'Удалить модель';

  @override
  String get imageMessages_modelReady => 'Готов';

  @override
  String get imageMessages_modelNotPublished =>
      'Пока не опубликовано — эта сборка не может скачать это.';

  @override
  String get imageMessages_downloadFailed =>
      'Модель изображения не удалось скачать.';

  @override
  String get imageMessages_autoProcessTitle =>
      'Автоматически обрабатывать изображения';

  @override
  String get imageMessages_autoProcessSubtitle =>
      'Примерно каждое изображение реконструируйте сразу после его поступления. Для этого на каждый раз используется около 2 ГБ памяти; отключите реконструкцию касанием.';

  @override
  String get imageSend_title => 'Отправить изображение';

  @override
  String get imageSend_cropNote =>
      'Меняется размер на 512 × 512 · соотношение сторон не сохраняется';

  @override
  String imageSend_lossyNote(int bytes) {
    return 'Сжато примерно до $bytes байт. Модель на получателе реконструирует изображение, поэтому детали будут отличаться.';
  }

  @override
  String get imageSend_viewOriginal => 'Оригинал';

  @override
  String get imageSend_viewReconstruction => 'Что увидят получатели';

  @override
  String get imageSend_reconstructionUnavailable =>
      'Это устройство не может показать реконструкцию.';

  @override
  String receivedImage_packetEchoes(int number, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repeated $count times',
      one: 'repeated once',
      zero: 'no repeater heard',
    );
    return 'Packet $number: $_temp0';
  }

  @override
  String receivedImage_recoveryPacketEchoes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'repeated $count times',
      one: 'repeated once',
      zero: 'no repeater heard',
    );
    return 'Recovery packet: $_temp0';
  }

  @override
  String get imageSend_preparingPreview => 'Preparing preview…';

  @override
  String get imageSend_tryAnother => 'Try another version';

  @override
  String get imageSend_versionsHint =>
      'Each version is reconstructed a little differently. Pick the one that looks most like your photo.';

  @override
  String imageSend_versionLabel(int number) {
    return 'Version $number';
  }

  @override
  String imageSend_versionPackets(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count packets',
      one: '1 packet',
    );
    return '$_temp0';
  }

  @override
  String get imageSend_modelNotDownloaded =>
      'Модель изображения ещё не загружена. Загрузите её в настройках, чтобы отправлять изображения.';

  @override
  String get imageSend_originalSize => 'Оригинал';

  @override
  String get imageSend_onAirSize => 'В эфире';

  @override
  String get imageSend_quality => 'Качество';

  @override
  String get imageSend_qualityStandard => 'Стандарт';

  @override
  String get imageSend_qualityHigh => 'Высота';

  @override
  String get imageSend_packetsLabel => 'Пакеты';

  @override
  String get imageSend_airtimeLabel => 'Время на эфире';

  @override
  String get imageSend_sizeLabel => 'Пакет';

  @override
  String imageSend_packetsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакета',
      many: 'пакетов',
      few: 'пакета',
      one: 'пакет',
    );
    return '$count $_temp0';
  }

  @override
  String imageSend_range(String min, String max) {
    return '$min–$max';
  }

  @override
  String get imageSend_unknownValue => '—';

  @override
  String get imageSend_radioUnknownTitle => 'Настройки радио неизвестны';

  @override
  String get imageSend_radioUnknownBody =>
      'Подключитесь к устройству, чтобы можно было рассчитать время эфирного времени.';

  @override
  String get imageSend_longSendTitle => 'Долгая передача';

  @override
  String imageSend_longSendBody(String duration) {
    return 'Это будет поддерживать канал примерно $duration.';
  }

  @override
  String get imageSend_floodNote =>
      'Flood-маршрутизация: каждый ретранслятор в зоне повторяет каждый пакет, поэтому канал будет занят дольше этого времени.';

  @override
  String get imageSend_parityTitle => 'Пакет восстановления';

  @override
  String get imageSend_paritySubtitle =>
      'Один дополнительный пакет. Групповые сообщения не подтверждаются, поэтому это позволяет получателю восстановить изображение, если один пакет потерян.';

  @override
  String get imageSend_send => 'Отправить';

  @override
  String get imageSend_cancel => 'Отмена';

  @override
  String get imageSend_encodeFailed =>
      'Это изображение не может быть закодировано.';

  @override
  String get imageSend_codecDownloading =>
      'Модель изображения всё ещё загружается.';

  @override
  String get imageSend_codecUnavailable =>
      'Отправка изображения на этом устройстве недоступна.';

  @override
  String get imageSend_codecDisabled =>
      'В настройках отключены сообщения с изображениями.';

  @override
  String get imageSend_deviceUnsupported =>
      'Это радио не может отправлять пакеты изображений. Подключите устройство, работающее на прошивке-компаньоне версии 1.15.0 или выше.';

  @override
  String get imageSend_directMessagesUnsupported =>
      'Изображения передаются как групповые данные, поэтому их можно отправлять только в канал, а не в личное сообщение.';

  @override
  String get imageSend_tooLarge =>
      'Изображение было закодировано в больше пакетов, чем позволяет формат сетки.';

  @override
  String imageSend_sentConfirmation(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'пакетов',
      one: 'пакет',
    );
    return 'Изображение отправлено как $count $_temp0.';
  }

  @override
  String imageSend_sendFailed(String error) {
    return 'Изображение не может быть отправлено: $error';
  }

  @override
  String imageSend_sendingProgress(int sent, int total) {
    return 'Отправка изображения — пакет $sent из $total';
  }

  @override
  String receivedImage_senderPrefix(String prefix) {
    return 'Узел $prefix';
  }

  @override
  String receivedImage_incoming(int received, int total) {
    return '$received из $total пакетов';
  }

  @override
  String get receivedImage_queued => 'Ожидание расшифровки';

  @override
  String get receivedImage_tapToDecode => 'Нажмите для декодирования';

  @override
  String get receivedImage_decoding => 'Реконструкция… примерно за 1 секунду';

  @override
  String receivedImage_incomplete(int received, int total) {
    return 'Отсутствует изображение — $received из $total пакетов пришло';
  }

  @override
  String get receivedImage_corrupt => 'Изображение не может быть восстановлено';

  @override
  String get receivedImage_decoderMissing =>
      'Изображение получено, декодирование изображений выключено';

  @override
  String get receivedImage_evicted => 'Изображение больше не сохраняется';

  @override
  String get receivedImage_retry => 'Попробуйте снова';

  @override
  String get receivedImage_decodeAgain => 'Декодируйте снова';

  @override
  String get receivedImage_openSettings => 'Настройте';

  @override
  String get receivedImage_tapToProcess => 'Нажмите для обработки';

  @override
  String get receivedImage_save => 'Сохранить изображение';

  @override
  String receivedImage_shareCaption(int bytes) {
    return 'Реконструировано ИИ по $bytes байтам; мелкие детали генерируются, а не передаются.';
  }

  @override
  String get receivedImage_packetInfo => 'Информация о пакете';

  @override
  String get receivedImage_parityRecovered =>
      'Один пакет восстановлен из пакета восстановления.';

  @override
  String receivedImage_decodeTime(int ms) {
    return 'Реконструировано за $ms мс';
  }

  @override
  String get receivedImage_saveFailed => 'Не удалось сохранить изображение';

  @override
  String receivedImage_awaiting(int bytes, int packets) {
    String _temp0 = intl.Intl.pluralLogic(
      packets,
      locale: localeName,
      other: 'пакетов',
      one: 'пакет',
    );
    return '$bytes байт · $packets $_temp0';
  }

  @override
  String imageSend_secondsValue(String seconds) {
    return '$seconds секунд';
  }

  @override
  String imageSend_minutesSecondsValue(String minutes, String seconds) {
    return '$minutes м $seconds с';
  }

  @override
  String get map_copyCoordsFromMap => 'Скопировать координаты точки';

  @override
  String get map_coordsCopied => 'Координаты скопированы';

  @override
  String get appSettings_yandexApiKey => 'Ключ Tiles API Яндекса';

  @override
  String get appSettings_yandexApiKeyMissing =>
      'Не задан — показывается OpenStreetMap';

  @override
  String get appSettings_yandexApiKeyDialogDescription =>
      'Введите свой ключ из кабинета разработчика Яндекса. Бесплатный тариф Tiles API допускает до 30 запросов в секунду. Данные карты © Яндекс.';

  @override
  String get appSettings_yandexSigningSecret => 'Секрет подписи Яндекса';

  @override
  String get appSettings_yandexSigningSecretMissing =>
      'Не задан — запросы отправляются без подписи';

  @override
  String get appSettings_yandexSigningSecretDialogDescription =>
      'Необязательно. Вставьте секрет подписи, привязанный к вашему ключу в кабинете Яндекса. При «опциональном» режиме подписи запросы без подписи тоже проходят.';

  @override
  String get appSettings_yandexTileScale => 'Разрешение тайлов Яндекса';

  @override
  String appSettings_yandexTileScaleSubtitle(String scale) {
    return 'Сейчас: $scale';
  }

  @override
  String get appSettings_yandexTileScaleDescription =>
      'Большие значения запрашивают тот же тайл в большем разрешении — чётче на плотных экранах, но больше трафика и места в кэше.';

  @override
  String get settings_aboutYandexMapsTerms =>
      'Тайлы карты: Яндекс Карты. Условия использования: \nhttps://yandex.ru/legal/maps_termsofuse/';

  @override
  String get map_showMarksFromChannels => 'Отображать метки от...';

  @override
  String get map_markerStyleTitle => 'Вид метки';

  @override
  String get map_markerStyleColor => 'Цвет заливки';

  @override
  String get map_markerStyleIcon => 'Иконка';

  @override
  String get map_removeMarkerForEveryone => 'Убрать для всех';

  @override
  String get chat_poiRemoved => 'Удалена точка интереса';

  @override
  String get chat_blockSender => 'Заблокировать контакт';

  @override
  String get chat_unblockSender => 'Разблокировать контакт';

  @override
  String get chat_senderBlocked => 'отправитель заблокирован';

  @override
  String get chat_blockedSenders => 'Заблокированные отправители';

  @override
  String get chat_blockedSendersEmpty => 'Заблокированных отправителей нет';

  @override
  String get chat_blockedSendersAllChannels => 'Все каналы';

  @override
  String get chat_blockSenderName => 'Имя отправителя';

  @override
  String get chat_hideBlockedSenderMessages => 'Скрывать виджеты сообщений';

  @override
  String get chat_showBlockedSenderMessages => 'Показывать виджеты сообщений';

  @override
  String get imageSend_previewShowAsReceived => 'Как увидят получатели';

  @override
  String get imageSend_previewShowOriginal => 'Показать оригинал';

  @override
  String get imageSend_previewAsReceived => 'Так изображение увидят получатели';

  @override
  String get imageSend_previewDecodeFailed => 'Не удалось декодировать превью';

  @override
  String get settings_modSettingsLastHopSignal =>
      'Отображать SNR/RSSI последнего хопа в каналах';

  @override
  String get repeater_cliClearNeighbors => 'Очистить Соседей';

  @override
  String get settings_backgroundPermissions =>
      'Перезапросить разрешения на работу в фоне';

  @override
  String get settings_backgroundPermissionsSubtitle =>
      'Проверить исключение из оптимизации батареи и запросить его заново';

  @override
  String get settings_backgroundPermissionsGranted => 'Разрешение уже выдано';

  @override
  String get chat_selectSendAction => 'Выберите действие отправки';

  @override
  String get chat_sendImageLora => 'Отправить изображение через MeshCore';

  @override
  String get reaction_report => 'Реакции эмодзи';

  @override
  String get messageHistoryMigrationWarningTitle =>
      'История сообщений перенесена частично';

  @override
  String messageHistoryMigrationWarningDescription(
    int histories,
    int messages,
  ) {
    return 'При переносе истории не удалось восстановить диалогов: $histories, отдельных сообщений: $messages. Остальная история сохранена.';
  }

  @override
  String get messageHistoryMigrationManage => 'Управление хранилищем';

  @override
  String get settings_modSettingsMessageStorage => 'Хранилище сообщений';

  @override
  String get messageHistoryDatabaseTitle => 'Управление базой данных';

  @override
  String get messageHistoryDatabaseSubtitle =>
      'Статистика, восстановление и обслуживание истории сообщений';

  @override
  String get messageHistoryDatabaseOverview => 'Состояние базы данных';

  @override
  String get messageHistoryDatabasePath => 'Путь к базе данных';

  @override
  String get messageHistoryDatabaseFileSize => 'Размер файла';

  @override
  String get messageHistoryDatabaseDirectCount => 'Личные сообщения';

  @override
  String get messageHistoryDatabaseChannelCount => 'Сообщения каналов';

  @override
  String get messageHistoryDatabaseReclaimable => 'Можно освободить';

  @override
  String get messageHistoryDatabaseQuarantine => 'Карантин миграции';

  @override
  String messageHistoryDatabaseQuarantineCount(int count, String size) {
    return 'Отклонено записей: $count · $size';
  }

  @override
  String get messageHistoryDatabaseQuarantineEmpty => 'Отклонённых записей нет';

  @override
  String get messageHistoryDatabaseRetry => 'Повторить восстановление';

  @override
  String get messageHistoryDatabaseRetryDescription =>
      'Повторно проверить карантин актуальным парсером и вернуть исправленные сообщения в историю.';

  @override
  String messageHistoryDatabaseRetryResult(int restored, int remaining) {
    return 'Восстановлено: $restored, осталось: $remaining';
  }

  @override
  String get messageHistoryDatabaseDiagnostic => 'Экспортировать диагностику';

  @override
  String get messageHistoryDatabaseDiagnosticDescription =>
      'Создать отчёт без текста сообщений и ключей контактов.';

  @override
  String get messageHistoryDatabaseRecovery =>
      'Экспортировать данные восстановления';

  @override
  String get messageHistoryDatabaseRecoveryDescription =>
      'Создать файл только с отклонёнными записями. Он может содержать личную переписку.';

  @override
  String get messageHistoryDatabaseRecoveryWarningTitle =>
      'Экспорт конфиденциальных данных';

  @override
  String get messageHistoryDatabaseRecoveryWarningDescription =>
      'Файл восстановления содержит исходный текст отклонённых сообщений и идентификаторы диалогов. Не отправляйте его посторонним без проверки содержимого.';

  @override
  String get messageHistoryDatabaseDeleteAfterExportTitle =>
      'Удалить карантин после экспорта?';

  @override
  String get messageHistoryDatabaseDeleteAfterExportDescription =>
      'Файл восстановления уже сохранён. Удалить экспортированные отклонённые данные из базы?';

  @override
  String get messageHistoryDatabaseClearQuarantine => 'Удалить карантин';

  @override
  String get messageHistoryDatabaseClearQuarantineDescription =>
      'Удалить отклонённые данные без возможности восстановления.';

  @override
  String get messageHistoryDatabaseClearWarningTitle =>
      'Удалить отклонённые данные?';

  @override
  String get messageHistoryDatabaseClearWarningDescription =>
      'После удаления сообщения из карантина нельзя будет повторно восстановить или экспортировать.';

  @override
  String get messageHistoryDatabaseMaintenance => 'Обслуживание';

  @override
  String get messageHistoryDatabaseIncrementalVacuum =>
      'Освободить неиспользуемое место';

  @override
  String get messageHistoryDatabaseIncrementalVacuumDescription =>
      'Постепенно вернуть операционной системе свободные страницы SQLite.';

  @override
  String get messageHistoryDatabaseIncrementalVacuumUnavailableDescription =>
      'Для этой базы сначала требуется выполнить полный VACUUM.';

  @override
  String get messageHistoryDatabaseFullVacuum =>
      'VACUUM (Полностью перестроить БД)';

  @override
  String get messageHistoryDatabaseFullVacuumDescription =>
      'Полностью перестроить файл базы. Операция может занять время и потребовать дополнительное свободное место.';

  @override
  String get messageHistoryDatabaseFullVacuumWarningTitle =>
      'Полностью перестроить базу данных?';

  @override
  String get messageHistoryDatabaseFullVacuumWarningDescription =>
      'Не закрывайте приложение до завершения. SQLite может потребоваться дополнительное место размером с текущую базу данных.';

  @override
  String get messageHistoryDatabaseCopyPath => 'Копировать путь';

  @override
  String get messageHistoryDatabasePathCopied => 'Путь скопирован';

  @override
  String messageHistoryDatabaseExportSaved(String path) {
    return 'Файл сохранён: $path';
  }

  @override
  String get messageHistoryDatabaseExportShared =>
      'Файл передан в системное меню отправки';

  @override
  String messageHistoryDatabaseDeleted(int count) {
    return 'Удалено записей: $count';
  }

  @override
  String get messageHistoryDatabaseOperationComplete => 'Операция завершена';

  @override
  String messageHistoryDatabaseOperationFailed(String error) {
    return 'Операция не выполнена: $error';
  }

  @override
  String get settings_supportDevelopment => 'Поддержать разработку';

  @override
  String get donate_intro =>
      'Спасибо, что заглянули!\nЕсли Вам понравилась модификация, Вы можете поддержать её разработку, отправив донат.';

  @override
  String get donate_tipLinkLabel => 'Ссылка для чаевых:';

  @override
  String get donate_upstreamAuthor =>
      'Автор оригинального meshcore_open — zjs81 — принимает донаты здесь:';

  @override
  String get chat_canvasV4ToolText => 'Текст';

  @override
  String get chat_canvasV4TextAlignLeft => 'Слева';

  @override
  String get chat_canvasV4TextAlignCenter => 'По центру';

  @override
  String get chat_canvasV4TextAlignRight => 'Справа';

  @override
  String chat_canvasV4TextWidth(int cells) {
    return 'Ширина области: $cells';
  }

  @override
  String chat_canvasV4TextFontSize(int size) {
    return 'Размер шрифта: $size';
  }

  @override
  String get channels_mcotxtPlainWhenSmaller =>
      'Отправлять обычное сообщение, если оно компактнее';

  @override
  String get settings_modSettingsRecoverLongEchoes =>
      'Восстанавливать ретрансляции длинных пакетов';

  @override
  String get settings_modSettingsRecoverLongEchoesDscr =>
      'Узнавать копию нашего сообщения в канале из RX-лога, обрезанную лимитом BLE-кадра';

  @override
  String get chat_canvasV4TextSize => 'Размер текста';

  @override
  String chat_unknownAppDataPlaceholder(
    String namespace,
    int subtype,
    int version,
  ) {
    return 'Получен пакет неизвестного подтипа ($namespace, подтип $subtype версия $version); возможно, требуется обновить приложение';
  }

  @override
  String chat_unknownAppDataPlaceholderNamespace(String namespace) {
    return 'Получен пакет в формате, который это приложение не умеет читать ($namespace); возможно, требуется обновить приложение';
  }

  @override
  String get chat_showWithoutMarkdown => 'Отобразить без Markdown';

  @override
  String get chat_showWithMarkdown => 'Отобразить с Markdown';

  @override
  String get channels_scanQrInstructions => 'Наведите камеру на QR-код канала';

  @override
  String get channels_invalidQrCode => 'Это не QR-код канала';

  @override
  String channels_qrAlreadyAdded(String name) {
    return 'Канал \"$name\" уже добавлен';
  }

  @override
  String get channels_shareQrHint =>
      'Отсканируйте QR-код, чтобы добавить канал.';

  @override
  String get channels_shareSecretKey => 'Секретный ключ';

  @override
  String get channels_shareRegionScope => 'Регион канала';

  @override
  String get channels_shareKeyCopied => 'Секретный ключ скопирован';

  @override
  String get channels_shareLinkCopied => 'Ссылка скопирована';

  @override
  String get channels_shareQrTapToCopy =>
      'Нажмите на QR-код, чтобы скопировать его как картинку.';

  @override
  String get channels_shareQrTapToShare =>
      'Нажмите на QR-код, чтобы сохранить его или поделиться им как картинкой.';

  @override
  String get channels_shareQrImageCopied => 'QR-код скопирован как картинка';

  @override
  String get channels_shareQrImageFailed =>
      'Не удалось подготовить картинку с QR-кодом';

  @override
  String channels_qrUpdateExisting(String name) {
    return 'Канал $name уже существует, обновить его свойства?';
  }

  @override
  String get settings_modSettingsDirectEchoRecovery =>
      'Получать личные сообщения, не дожидаясь полного прохождения маршрута';

  @override
  String get settings_modSettingsDirectEchoRecoveryDscr =>
      'Внимание! Будет экспортирован приватный ключ ноды в память приложения для расшифровки пакета своими силами, а не нодой.';

  @override
  String get settings_modSettingsSuppressPhantomChannels =>
      'Подавлять фантомные каналы';

  @override
  String get adaptiveTxPower => 'Адаптивный TX Power';

  @override
  String get adaptiveTxPowerRequiresMinHops =>
      'Включите повторы в каналах по минимальному числу хопов, чтобы использовать эту настройку.';

  @override
  String get adaptiveTxPowerTarget => 'Увеличить TX Power до';

  @override
  String get adaptiveTxPowerChannelRetries =>
      'Увеличивать для последних N попыток отправки';

  @override
  String get adaptiveTxPowerDirect => 'Использовать для личных сообщений';

  @override
  String get adaptiveTxPowerTryLna => 'Пробовать переключать LNA';

  @override
  String get messageSentWithTxPowerBoost => 'Отправлено с повышенной мощностью';

  @override
  String get messageSentWithTxPowerBoostAndLna =>
      'Отправлено с повышенной мощностью и включением LNA';

  @override
  String get adaptiveTxPowerFloodRetries =>
      'Увеличивать для последних N попыток Flood';

  @override
  String adaptiveTxPowerRecovery(int count, int initial) {
    return 'Мощность радиомодуля — $count dBm. Вернуть к $initial dBm?';
  }

  @override
  String get settings_modSettingsSuppressPhantomChannelsDscr =>
      'Игнорировать сообщения из безымянных слотов каналов с нулевым ключом.';

  @override
  String get settings_modSettingsDirectEchoRecoveryPrompt =>
      'Включить ускоренное получение личных сообщений?\nДля этого в оперативную память приложения будет извлекаться приватный ключ ноды.';

  @override
  String get channelPath_incompletePaths => 'Неполные пути';

  @override
  String channelPath_incompletePathTitle(int index, String hops) {
    return 'Неполный путь $index • $hops';
  }

  @override
  String get channelPath_copyInvertedPath => 'Скопировать обратный маршрут';

  @override
  String get channelPath_invertedPathCopied => 'Обратный маршрут скопирован';

  @override
  String get discoveredContacts_alreadyAdded => 'Узел уже добавлен в контакты';

  @override
  String get chat_floodRegionNode => 'Регион ноды';

  @override
  String chat_floodRegionNodeWith(String region) {
    return 'Регион ноды: $region';
  }

  @override
  String get chat_floodRegionNone => 'Без региона';

  @override
  String get chat_stopSending => 'остановить отправку';

  @override
  String get urlImage_enable => 'Показывать изображения по URL';

  @override
  String get urlImage_possible =>
      'Возможно изображение по URL; включите это в настройках.';

  @override
  String get settings_radioSettingsNotApplied =>
      'Радиомодуль не применил эти настройки';

  @override
  String get settings_publicKeyCopied => 'Публичный ключ скопирован';

  @override
  String get channels_noFreeSlots => 'Нет свободных слотов для каналов';

  @override
  String get repeater_frequencyRangeHelper => '150-2500 МГц';

  @override
  String get repeater_frequencyInvalid => 'Недопустимая частота (150-2500 МГц)';

  @override
  String get repeater_txPowerRangeHelper => 'от -9 до 30 dBm';

  @override
  String get repeater_recvErrors => 'Ошибки приёма';

  @override
  String get room_postsStored => 'Публикации';

  @override
  String get room_postsPushed => 'Отправлено публикаций';

  @override
  String get repeater_cliRegionLoadActive =>
      'Режим загрузки регионов: отправляйте по одному имени региона на строку, с отступом пробелами под родителем (добавьте F после имени, чтобы разрешить Flood). Строки не получают ответа. Отправьте пустую строку, чтобы завершить, затем \"region save\", чтобы сохранить результат.';

  @override
  String get repeater_cliRegionLoadHint =>
      'Строка региона или пусто для завершения';

  @override
  String get repeater_cliRegionLoadEnd => '(конец загрузки регионов)';

  @override
  String get repeater_cliHelpRegionDef =>
      'Задаёт цепочку регионов одной командой: каждое имя добавляется под предыдущим; \"name,parent\" добавляет имя и продолжает под указанным родителем. В ответ возвращается список регионов.';

  @override
  String get repeater_cliHelpSetFloodMaxUnscoped =>
      'Задаёт максимальное число хопов для пересылки Flood-пакетов без региональной области (0-64).';

  @override
  String get repeater_cliHelpSetFloodMaxAdvert =>
      'Задаёт максимальное число хопов для пересылки Flood-анонсов (0-64).';

  @override
  String get repeater_cliHelpGetFloodMaxUnscoped =>
      'Показывает максимальное число хопов для Flood-пакетов без региональной области.';

  @override
  String get repeater_cliHelpGetFloodMaxAdvert =>
      'Показывает максимальное число хопов для Flood-анонсов.';

  @override
  String get repeater_cliHelpSetRadioFemRxGain =>
      'Переключает усиление RX (LNA) входного модуля LoRa. Платы без него отвечают \"Error: unsupported\".';

  @override
  String get repeater_cliHelpSetRadioFemTxGain =>
      'Переключает усиление TX (PA) входного модуля LoRa. Платы без него отвечают \"Error: unsupported\".';

  @override
  String get repeater_cliHelpGetRadioFemRxGain =>
      'Показывает, включено ли усиление RX на входном модуле LoRa.';

  @override
  String get repeater_cliHelpGetRadioFemTxGain =>
      'Показывает, включено ли усиление TX на входном модуле LoRa.';

  @override
  String get repeater_bridgeNote =>
      'Доступно только на прошивке, собранной с мостом (RS232 или ESP-NOW).';

  @override
  String chat_longMessageRetryNote(int count) {
    return 'Более 158 байт: отправляется не более $count раз';
  }

  @override
  String get contacts_notInNodeMemory => 'Не добавлен в память ноды';

  @override
  String get contacts_addToNodeTitle => 'Добавить в память ноды?';

  @override
  String contacts_addToNodeMessage(String contactName) {
    return '$contactName известен только приложению. Для входа, запросов, отправки контакта и сообщений он должен быть в памяти ноды.';
  }

  @override
  String get contacts_addToNodeFailed => 'Не удалось добавить в память ноды';

  @override
  String get contacts_addToNodeFull => 'Память ноды заполнена';

  @override
  String get channels_shareCopyLink => 'Копировать ссылку';

  @override
  String get dataFolder_inUseTitle => 'Папка данных уже занята';

  @override
  String dataFolder_inUseBody(String path) {
    return 'Эту папку данных использует другая запущенная копия приложения:\n$path\n\nЗакройте ту копию и запустите приложение снова.';
  }

  @override
  String get dataFolder_unavailableTitle => 'Папку данных нельзя использовать';

  @override
  String dataFolder_unavailableBody(String path) {
    return 'Приложение хранит данные в этой папке, но не может её создать или записать в неё:\n$path\n\nПеренесите приложение в папку, куда есть право записи.';
  }

  @override
  String get dataFolder_missingPath =>
      'В параметре --data-dir не указана папка. Он пишется так: --data-dir=<путь>.';

  @override
  String get dataFolder_otherFolderHint =>
      'При запуске копии приложения можно задать свою папку данных: --data-dir=<путь>. Относительный путь считается от папки приложения.';

  @override
  String dataFolder_details(String error) {
    return 'Подробности: $error';
  }

  @override
  String get dataTransfer_offerTitle => 'Найдены данные прежней установки';

  @override
  String dataTransfer_offerBody(String target) {
    return 'Раньше приложение хранило данные в системных папках. Их можно скопировать в эту папку данных:\n$target';
  }

  @override
  String get dataTransfer_offerSources => 'Откуда копировать:';

  @override
  String dataTransfer_offerSize(String size) {
    return 'Объём: $size';
  }

  @override
  String get dataTransfer_offerSizeCounting => 'Объём: подсчёт…';

  @override
  String get dataTransfer_offerCopiedBefore => 'Эти данные уже копировались:';

  @override
  String get dataTransfer_offerNote =>
      'Исходные папки останутся как есть. Перед копированием закройте другие запущенные копии приложения.';

  @override
  String get dataTransfer_copy => 'Скопировать';

  @override
  String get dataTransfer_startEmpty => 'Начать с пустыми данными';

  @override
  String get dataTransfer_progressTitle => 'Копирование данных';

  @override
  String dataTransfer_progress(String copied, String total) {
    return 'Скопировано $copied из $total';
  }

  @override
  String get dataTransfer_progressNote =>
      'Если закрыть окно, копирование прервётся, и при следующем запуске перенос будет предложен снова.';

  @override
  String get dataTransfer_failedTitle => 'Не удалось скопировать данные';

  @override
  String get dataTransfer_failedBody =>
      'Исходные папки не изменились. При следующем запуске перенос будет предложен снова; перед этим закройте другие копии приложения.';

  @override
  String get dataCleanup_title => 'Удалить старые данные?';

  @override
  String get dataCleanup_body =>
      'При одном из прошлых запусков данные скопированы в эту папку данных. Оригиналы остались в системных папках, их можно удалить, если здесь всё на месте:';

  @override
  String get dataCleanup_note =>
      'Другим новым копиям приложения эти данные больше не будут предложены. Из общих временной папки и «Документов» удаляются только файлы, скопированные сюда.';

  @override
  String get dataCleanup_keep => 'Оставить';

  @override
  String get dataCleanup_progress => 'Удаление старых данных…';

  @override
  String dataCleanup_partial(int count) {
    return 'Не удалось очистить часть старых папок ($count): их файлы может держать другая запущенная копия приложения. При следующем запуске вопрос повторится.';
  }

  @override
  String get settings_modSettingsExactQuoteLatest =>
      'Использовать и для последнего сообщения';

  @override
  String get settings_modSettingsExactQuoteLatestDscr =>
      'Если выключено, ответ на последнее сообщение автора несёт только упоминание. Если включено, корректно обрабатывается случай, когда последнее сообщение у вас и остальных - рассинхронизировано и является разными сообщениями.';

  @override
  String get channelPath_deliveryConfirmedPath =>
      'Доставка подтверждена по пути';

  @override
  String get channelPath_deliveryPathUnknown =>
      'Для сообщения пока не получено подтверждения доставки, либо не удалось получить маршрут.';

  @override
  String get channelPath_deliveredDirectly =>
      'Доставлено напрямую, без репитеров';

  @override
  String get channelPath_incompletePathsNote =>
      'Пакеты личных сообщений хранят только оставшиеся хопы, а не полные маршруты: каждый следующий репитер вычитает себя из оставшегося пути.';

  @override
  String get discoveredContacts_previouslyHeard => 'ранее услышанные узлы';

  @override
  String map_wardriveBackgroundNeeds(String requirement) {
    return 'Для фонового режима нужно: $requirement. Нажмите пункт ещё раз, чтобы перейти к следующему разрешению.';
  }

  @override
  String map_wardriveBackgroundOff(String requirement) {
    return 'Фоновый режим выключен, не хватает: $requirement.';
  }

  @override
  String get map_wardriveRequirementNotifications =>
      'разрешение на уведомления';

  @override
  String get map_wardriveRequirementLocationServices =>
      'включённая геолокация телефона';

  @override
  String get map_wardriveRequirementLocationAlways =>
      'доступ к геолокации «Всегда»';

  @override
  String get map_wardriveRequirementBattery =>
      'отключённая оптимизация батареи для приложения';

  @override
  String get map_wardriveRequirementBackgroundActivity =>
      'разрешённая фоновая активность (без ограничения в настройках батареи)';

  @override
  String get settings_modSettingsSenderNameScale => 'Размер имён отправителей';

  @override
  String get reviewMode_dialogTitle => 'Войти в режим проверки?';

  @override
  String get reviewMode_dialogBody =>
      'Режим проверки подключается к имитируемому радио с примерами контактов, каналов и сообщений. Реальное радио не требуется.';

  @override
  String get reviewMode_confirm => 'Войти';

  @override
  String get reviewMode_cancel => 'Отмена';

  @override
  String get reviewMode_banner => 'Режим проверки — имитация данных';

  @override
  String get reviewMode_sendTest => 'Тестовое сообщение';

  @override
  String get reviewMode_testSent => 'Скоро придёт тестовое сообщение.';

  @override
  String get reviewMode_exit => 'Выйти';

  @override
  String reviewMode_connectFailed(Object error) {
    return 'Не удалось запустить режим проверки: $error';
  }

  @override
  String get channels_waitForSync =>
      'Каналы ещё загружаются с радио. Повторите после завершения синхронизации.';

  @override
  String channels_nameTooLong(Object maxBytes) {
    return 'Имя слишком длинное (макс. $maxBytes байт).';
  }

  @override
  String repeater_valueRequired(Object field) {
    return '$field: введите значение';
  }

  @override
  String get losMapDetailTooltip => 'Детализация карты';

  @override
  String get losUnitsTooltip => 'Единицы';

  @override
  String get losDistance => 'Расстояние';

  @override
  String get losClearance => 'Просвет';

  @override
  String get losBlockedBy => 'Заблокировано';

  @override
  String get losObstruction => 'Препятствие';

  @override
  String losDistanceFromA(Object distance) {
    return '$distance от A';
  }

  @override
  String get losWorstBadge => 'ХУДШЕЕ';

  @override
  String losBlockedAmount(Object amount) {
    return 'Перекрыто на $amount';
  }

  @override
  String get losFromA => 'От A';

  @override
  String get losFromB => 'От B';

  @override
  String get losElevation => 'Высота';

  @override
  String get losCenterOnMap => 'Центрировать на карте';

  @override
  String get losStatusClear => 'Чисто';

  @override
  String get losStatusMarginal => 'На грани';

  @override
  String get losStatusBlocked => 'Заблокировано';

  @override
  String get losStatusCheckingShort => 'Проверка';

  @override
  String get losStatusNoResult => 'Нет результата';

  @override
  String get losSelectedPill => 'Выбрано';

  @override
  String get gif_tapToLoad => 'Нажмите, чтобы загрузить GIF';

  @override
  String get gif_loadFailedRetry =>
      'Не удаётся загрузить GIF\nНажмите, чтобы повторить';

  @override
  String get qr_cameraPermissionDenied =>
      'Доступ к камере запрещён.\nВключите доступ к камере в настройках.';

  @override
  String get qr_cameraUnsupported =>
      'Камера не поддерживается на этом устройстве.';

  @override
  String qr_cameraStartFailed(Object details) {
    return 'Не удалось запустить камеру.\n$details';
  }

  @override
  String imageMessages_downloadFailedWithError(Object error) {
    return 'Не удалось загрузить модель изображений: $error';
  }

  @override
  String get map_nodeId => 'ID';

  @override
  String get map_markerHideHint =>
      'Скрыть: маркер скрыт, пока вы не покинете карту.';

  @override
  String get map_markerRemoveHint =>
      'Удалить: маркер останется скрытым, пока вы не восстановите его в меню фильтра.';

  @override
  String get map_markerRemoved => 'Маркер удалён';

  @override
  String get map_restoreRemovedMarkers => 'Восстановить удалённые маркеры';

  @override
  String map_restoreRemovedMarkersSubtitle(Object count) {
    return 'Удалено: $count';
  }

  @override
  String map_markersRestored(Object count) {
    return 'Восстановлено маркеров: $count';
  }

  @override
  String get map_setLocationConfirmTitle => 'Установить как вашу позицию?';

  @override
  String map_setLocationConfirmBody(Object lat, Object lon) {
    return 'Ваш узел будет анонсировать эту позицию:\n$lat, $lon';
  }

  @override
  String get map_setLocationAction => 'Установить позицию';

  @override
  String get map_locationSetSuccess => 'Позиция узла обновлена';

  @override
  String get map_locationSetFailed =>
      'Устройство не подтвердило новую позицию. Попробуйте снова.';

  @override
  String map_poiClusterTitle(Object count) {
    return 'Маркеров здесь: $count';
  }

  @override
  String map_poiClusterSemantics(Object count) {
    return 'Общих маркеров: $count. Нажмите, чтобы открыть список.';
  }

  @override
  String map_youWithMarkers(Object count) {
    return 'Вы и маркеров: $count';
  }

  @override
  String map_sharedMarkerSemantics(Object label) {
    return 'Общий маркер: $label';
  }

  @override
  String map_nodeMarkerSemantics(Object name, Object status, Object type) {
    return '$name, $type, $status';
  }

  @override
  String mapCache_zoomLevel(Object zoom) {
    return 'Масштаб $zoom';
  }

  @override
  String mapCache_sizeBytes(Object size) {
    return '$size Б';
  }

  @override
  String mapCache_sizeKilobytes(Object size) {
    return '$size КБ';
  }

  @override
  String mapCache_sizeMegabytes(Object size) {
    return '$size МБ';
  }

  @override
  String mapCache_sizeGigabytes(Object size) {
    return '$size ГБ';
  }

  @override
  String mapCache_downloadCancelled(Object count) {
    return 'Загрузка отменена. Кэшировано тайлов: $count.';
  }

  @override
  String get mapCache_tooManyTilesTitle => 'Область слишком большая';

  @override
  String mapCache_tooManyTiles(Object count, Object max) {
    return 'Для этой области нужно тайлов: $count, что больше лимита $max. Выберите область меньше или уменьшите максимальный масштаб.';
  }

  @override
  String get chat_clearChatConfirm =>
      'Это удалит все сообщения этого чата с данного устройства. Действие нельзя отменить.';

  @override
  String get channels_clearChatConfirm =>
      'Это удалит все сообщения этого канала с данного устройства, включая полученные изображения. Действие нельзя отменить.';

  @override
  String get channels_timeNow => 'сейчас';

  @override
  String channels_timeMinutes(Object minutes) {
    return '$minutesм';
  }

  @override
  String channels_timeHours(Object hours) {
    return '$hoursч';
  }

  @override
  String channels_timeDays(Object days) {
    return '$daysд';
  }

  @override
  String channels_indexChip(Object index) {
    return 'КАН $index';
  }

  @override
  String get reaction_unknownSender => 'Неизвестно';

  @override
  String get pathMap_noSelfGpsFix => 'У локального узла нет GPS-фиксации';

  @override
  String pathTrace_sendFailed(Object error) {
    return 'Не удалось отправить трассировку пути: $error';
  }

  @override
  String get losErrorNoInternet =>
      'Для данных о высотах нужно подключение к интернету';

  @override
  String get losResultStale => 'Устарело: высота антенны изменилась';

  @override
  String losSnrValue(Object snr) {
    return '$snr дБ';
  }

  @override
  String losFrequencyValue(Object frequency) {
    return '$frequency МГц';
  }

  @override
  String losKFactorValue(Object kFactor) {
    return 'k=$kFactor';
  }

  @override
  String get losEndpointA => 'A';

  @override
  String get losEndpointB => 'B';

  @override
  String get units_km => 'км';

  @override
  String get units_mi => 'миль';

  @override
  String get units_m => 'м';

  @override
  String get units_ft => 'фт';

  @override
  String get telemetry_loading => 'Загрузка телеметрии…';

  @override
  String telemetry_axisValue(Object x, Object y, Object z) {
    return 'X: $x, Y: $y, Z: $z';
  }

  @override
  String telemetry_colourValue(Object blue, Object green, Object red) {
    return 'R: $red, G: $green, B: $blue';
  }

  @override
  String telemetry_altitudeValueFeet(Object feet) {
    return '$feet фт';
  }

  @override
  String telemetry_distanceValueFeet(Object feet) {
    return '$feet фт';
  }

  @override
  String get settings_notConnectedError =>
      'Нет подключения к радио. Подключитесь и повторите попытку.';

  @override
  String get settings_requiresConnection =>
      'Подключитесь к радио, чтобы использовать это';

  @override
  String settings_txPowerInvalidRange(Object max, Object min) {
    return 'Недопустимая мощность TX (от $min до $max дБм)';
  }

  @override
  String get settings_contactSettingsSaved => 'Настройки контакта сохранены';

  @override
  String get settings_batteryToggleHint =>
      'Нажмите, чтобы переключить между процентами и напряжением';

  @override
  String get settings_publicKeyCopyHint => 'Копировать публичный ключ';

  @override
  String get settings_locationClearHelper =>
      'Оставьте оба поля пустыми, чтобы удалить вашу позицию.';

  @override
  String get settings_locationCleared => 'Позиция удалена';

  @override
  String get settings_regionFetchDiscovering => 'Поиск ближайших репитеров…';

  @override
  String settings_regionFetchProgress(Object current, Object total) {
    return 'Опрос репитера $current из $total…';
  }

  @override
  String get settings_regionFetchNoRepeaters =>
      'Репитеры пока не известны. Добавьте репитер в контакты или дождитесь его анонса, затем повторите попытку.';

  @override
  String get settings_regionFetchNoneResponded =>
      'Ближайшие репитеры не ответили. Подойдите ближе к репитеру и повторите попытку.';

  @override
  String appSettings_sourceSummary(Object description, Object label) {
    return '$label - $description';
  }

  @override
  String get appSettings_routingSection => 'Маршрутизация';

  @override
  String get appSettings_resetRoutingToDefault =>
      'Сбросить параметры маршрутизации';

  @override
  String get appSettings_resetRoutingToDefaultSubtitle =>
      'Вернуть стандартные параметры веса и число попыток отправки';

  @override
  String get appSettings_routingResetToDefault =>
      'Параметры маршрутизации сброшены';

  @override
  String get appSettings_imageMessagesSection => 'Сообщения-изображения';

  @override
  String get appSettings_showApiKey => 'Показать API-ключ';

  @override
  String get appSettings_hideApiKey => 'Скрыть API-ключ';

  @override
  String get translation_defaultModelName => 'Модель';

  @override
  String translation_downloadProgressBytes(Object current, Object fileName) {
    return '$fileName: $current МБ';
  }

  @override
  String translation_downloadProgressTotal(
    Object current,
    Object fileName,
    Object percent,
    Object total,
  ) {
    return '$fileName: $current / $total МБ ($percent%)';
  }

  @override
  String translation_downloadedModelDetails(Object size, Object source) {
    return '$size МБ • $source';
  }

  @override
  String get repeater_radioDisconnected => 'Радио отключено';

  @override
  String get repeater_radioDisconnectedHint =>
      'Переподключитесь к радио, чтобы отправлять команды, обновлять данные или сохранять изменения.';

  @override
  String get repeater_cliSend => 'Отправить команду';

  @override
  String get repeater_cliCopyTranscript => 'Копировать журнал';

  @override
  String get repeater_cliShareTranscript => 'Поделиться журналом';

  @override
  String get repeater_cliTranscriptCopied => 'Журнал скопирован';

  @override
  String get repeater_cliClearHistoryConfirm =>
      'Очистить историю команд? Действие нельзя отменить.';

  @override
  String get repeater_cliSearchCommands => 'Поиск команд';

  @override
  String get repeater_cliNoMatchingCommands => 'Нет подходящих команд';

  @override
  String get debugLog_clearConfirm =>
      'Очистить все записи журнала? Действие нельзя отменить.';

  @override
  String get repeater_unsavedChangesTitle => 'Несохранённые изменения';

  @override
  String get repeater_unsavedChangesMessage =>
      'У вас есть изменения, не сохранённые в репитере.';

  @override
  String get repeater_discardChanges => 'Отменить';

  @override
  String repeater_actionSentNoReply(Object action) {
    return '$action: команда отправлена. Репитер не отвечает на эту команду.';
  }

  @override
  String repeater_invalidSettingValue(Object setting, Object value) {
    return '$setting: значение $value недопустимо';
  }

  @override
  String repeater_txPowerOutOfRange(Object max, Object min, Object value) {
    return 'Мощность TX $value вне диапазона (от $min до $max дБм)';
  }

  @override
  String repeater_prvKeyLengthError(Object length) {
    return 'Приватный ключ должен содержать ровно $length шестнадцатеричных символов';
  }

  @override
  String get contacts_advertFailed => 'Не удалось отправить анонс';

  @override
  String get contacts_manageGroups => 'Управление группами';

  @override
  String contacts_keyPrefixSemantics(String prefix) {
    return 'Префикс ключа $prefix';
  }

  @override
  String community_shortId(Object id) {
    return 'ID: $id…';
  }

  @override
  String get tcpSectionTitle => 'TCP / IP';

  @override
  String get tcpConnectedToHeader => 'Подключено к';

  @override
  String get usbChooseSerialPort => 'Выберите последовательный порт';

  @override
  String neighbors_durationSeconds(Object seconds) {
    return '$secondsс';
  }

  @override
  String neighbors_durationMinutes(Object minutes, Object seconds) {
    return '$minutesм $secondsс';
  }

  @override
  String neighbors_durationHours(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String get channels_dataScopeQuestion =>
      'Удалить данные канала только для этой ноды или в объединённой истории всех нод приложения?';

  @override
  String get channels_dataScopeThisNode => 'Эта нода';

  @override
  String get channels_dataScopeAllNodes => 'Все ноды';

  @override
  String get chat_historyLinkBanner =>
      'Найдена история сообщений для контакта с таким же именем, но другим ключом.';

  @override
  String get chat_historyLinkAttach => 'Подтянуть';

  @override
  String get chat_historyLinkTitle => 'Подтянуть историю?';

  @override
  String chat_historyLinkBody(String name, String key) {
    return 'Найдена история для контакта с именем «$name», но другим ключом ($key). Подтягивайте её в этот диалог, только если уверены, что это тот же человек, а не тёзка. Два ключа станут одним контактом в приложении.';
  }

  @override
  String get chat_historyLinked => 'История подтянута.';

  @override
  String get scanner_getNodeTitle => 'Нужна новая нода?';

  @override
  String get scanner_getNodeBody =>
      'nRF, e-ink дисплей 2,9″-4,28″ с подсветкой, джойстик + экранная клавиатура, визуальная работа с чатами, поддержка MCOimg, MCOtxt, Cyr2Lat, автономная работа без смартфона, аккумулятор от 2000 mAh - хватает на ~5 дней автономной работы, карманный формат.';

  @override
  String get scanner_getNodeAction => 'Узнать подробнее';

  @override
  String get scanner_getNodeDisclosure =>
      'Партнёрская ссылка: каждая покупка поддерживает разработку.';

  @override
  String get scanner_getNodeHide => 'Больше не показывать';

  @override
  String get networkMap_settingsSection => 'Карта сети';

  @override
  String get networkMap_uploadTitle => 'Делиться тем, что слышит моё радио';

  @override
  String get networkMap_uploadExplanation =>
      'Когда это включено и радио подключено, приложение отправляет на карту сети MeshCore Open краткую сводку о пакетах, которые слышит ваше радио, чтобы все могли видеть, какие репитеры существуют и как они связаны. Отправляются тип, маршрут, число хопов, уровень сигнала и размер каждого пакета, а также имена репитеров и их примерное местоположение из их собственных анонсов. Никогда не отправляются текст сообщений, кто с кем общается, названия каналов, ваши контакты и ваше точное местоположение: координаты округляются примерно до 2 км, а приложение каждый день получает новый случайный ID.';

  @override
  String get networkMap_whatWeCollect => 'Что мы собираем';

  @override
  String get networkMap_promptTitle => 'Помочь построить карту сети?';

  @override
  String get networkMap_promptBody =>
      'MeshCore Open может делиться тем, что слышит ваше радио, с публичной картой сети на map.meshcoreopen.org, чтобы все могли видеть, какие репитеры существуют и как они связаны.\n\nНикогда не отправляются текст сообщений, кто с кем общается, названия каналов, ваши контакты и ваше точное местоположение. Координаты округляются примерно до 2 км.';

  @override
  String get networkMap_promptSettingsHint =>
      'Это можно изменить в любой момент: Настройки → Настройки приложения → Карта сети.';

  @override
  String get networkMap_promptAccept => 'Делиться';

  @override
  String get networkMap_promptDecline => 'Нет, спасибо';

  @override
  String get networkMap_statusOff => 'Выключено. Ничего не отправляется.';

  @override
  String get networkMap_statusWaiting =>
      'Включено. Ожидание подключения радио.';

  @override
  String get networkMap_statusNothingSent =>
      'Включено. Пока ничего не отправлено.';

  @override
  String networkMap_statusLastSent(String time, int count) {
    return 'Последняя отправка: $time. Пакетов сегодня: $count.';
  }

  @override
  String get networkMap_sourceLocal => 'Локальная';

  @override
  String get networkMap_sourceOnline => 'Онлайн';

  @override
  String get networkMap_sourceBoth => 'Обе';

  @override
  String get networkMap_sourceLocalHint =>
      'Ноды, обнаруженные вашим устройством';

  @override
  String get networkMap_sourceOnlineHint => 'Репитеры с онлайн-карты сети';

  @override
  String get networkMap_sourceBothHint =>
      'Ноды вашего устройства и онлайн-карта сети';

  @override
  String get networkMap_zoomInHint =>
      'Приблизьте, чтобы увидеть онлайн-карту сети';

  @override
  String get networkMap_loadFailed => 'Не удалось загрузить онлайн-карту сети';

  @override
  String get networkMap_inYourContacts => 'В ваших контактах';

  @override
  String get networkMap_status => 'Статус';

  @override
  String get networkMap_statusActive => 'Активен за последний час';

  @override
  String get networkMap_statusRecent => 'Слышен за последние сутки';

  @override
  String get networkMap_statusStale => 'Давно не слышен';

  @override
  String get networkMap_confirmed => 'Подтверждён';

  @override
  String get networkMap_singleSource => 'Один источник, пока не подтверждён';

  @override
  String get networkMap_reports => 'Отчёты';

  @override
  String get networkMap_locationEstimated =>
      'Примерное местоположение, оценено по тем, кто его слышал';

  @override
  String get networkMap_locationAdvertised =>
      'Примерное местоположение, из собственного анонса';

  @override
  String get networkMap_heardByRadio => 'Слышен вашим радио';

  @override
  String get networkMap_inYourArea => 'В вашем районе';

  @override
  String get networkMap_farAway => 'Далеко. Управление до него не дойдёт.';

  @override
  String get networkMap_addToContacts => 'Добавить в контакты';

  @override
  String get networkMap_manage => 'Управлять';

  @override
  String get networkMap_addedToContacts => 'Добавлено в контакты';

  @override
  String get networkMap_addFailed => 'Не удалось добавить в контакты';

  @override
  String get networkMap_unnamed => 'Репитер без имени';

  @override
  String get channelPath_sendAttemptsLabel => 'Попыток отправки';

  @override
  String get settings_modSettingsHideChannelMute =>
      'Скрыть переключатель уведомлений в канале';

  @override
  String appSettings_channelMinHopsDelay(int seconds) {
    return 'Пауза перед повтором: $seconds с';
  }

  @override
  String settings_modSettingsNoRetraInfoResends(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count попыток',
      few: '$count попытки',
      one: '$count попытку',
    );
    return 'Не распространилось по сети за $_temp0.';
  }

  @override
  String get channels_senderNameLabel => 'Отправитель';

  @override
  String get channels_senderNameDefault => 'по умолчанию';

  @override
  String get channels_senderNameTitle => 'Имя отправителя';

  @override
  String get channels_senderNameBody =>
      'Вы можете сменить имя для этого канала.';

  @override
  String channels_senderNameBytes(int count, int max) {
    return '$count / $max байт';
  }

  @override
  String get channels_senderNameLockedBySign =>
      'Канал с подписью MCMP отправляет под именем ноды.';

  @override
  String get channels_senderNameNeedsFirmware =>
      'Нужна прошивка с кодом версии 13 или новее.';

  @override
  String get channels_senderNamePrivateRegion =>
      'Ключ региона хранится на репитере, имя переопределить нельзя.';

  @override
  String get channels_senderNameResetBySign =>
      'Имя отправителя, заданное для канала, будет сброшено.';

  @override
  String get powerSaving_title => 'Энергосбережение';

  @override
  String get powerSaving_skipIdleDirectProgressParsing =>
      'Разбирать прогресс только при отправке';

  @override
  String get powerSaving_skipIdleDirectProgressParsingDescription =>
      'Не разбирает радиокадры для прогресса личной доставки, пока нет отслеживаемых отправок. Приём сообщений и подтверждения доставки сохраняются.';

  @override
  String get powerSaving_cacheChannelKeyHashes =>
      'Кэшировать параметры каналов';

  @override
  String get powerSaving_cacheChannelKeyHashesDescription =>
      'Повторно использует вычисленный хеш неизменного ключа канала при обработке входящих пакетов. Проверка и расшифровка сообщений сохраняются.';

  @override
  String get powerSaving_pauseHiddenStatusAnimations =>
      'Приостанавливать скрытые статусные анимации';

  @override
  String get powerSaving_pauseHiddenStatusAnimationsDescription =>
      'Останавливает точки отправки и пульсацию индикаторов вне видимой области, под другим экраном и при неактивном приложении. На экране анимация сохраняется.';

  @override
  String get powerSaving_disableContinuousStatusAnimations =>
      'Статичные индикаторы статуса';

  @override
  String get powerSaving_disableContinuousStatusAnimationsDescription =>
      'Заменяет анимацию точек отправки и плавную пульсацию статичными индикаторами, в том числе на экране. Статусы, счётчики повторов и обработка отправки сохраняются.';

  @override
  String get powerSaving_reduceBlePluginLogs => 'Меньше служебных BLE-логов';

  @override
  String get powerSaving_reduceBlePluginLogsDescription =>
      'Сокращает служебный вывод Bluetooth на Android, iOS и macOS. Предупреждения, ошибки и журнал кадров приложения сохраняются. На Windows, Linux и в браузере не действует.';

  @override
  String get powerSaving_deferBleLogDescriptions =>
      'Откладывать описание кадров журнала';

  @override
  String get powerSaving_deferBleLogDescriptionsDescription =>
      'Формирует текстовое описание, когда оно нужно для показа или копирования. Данные кадра и время записи сохраняются сразу; состав журнала и защита приватных данных не меняются.';

  @override
  String get powerSaving_uiNotificationInterval =>
      'Интервал обновления интерфейса';

  @override
  String get powerSaving_uiNotificationDescription =>
      'Объединяет обычные обновления при потоке событий. Больший интервал делает отображение менее оперативным. Обработка пакетов и подтверждений не задерживается; изменения состояния подключения сохраняют прежнее окно 50 мс.';

  @override
  String powerSaving_milliseconds(int milliseconds) {
    return '$milliseconds мс';
  }

  @override
  String get powerSaving_profile => 'Профиль';

  @override
  String get powerSaving_disabled => 'Выключено';

  @override
  String get powerSaving_balanced => 'Сбалансированный';

  @override
  String get powerSaving_economical => 'Экономный';

  @override
  String get powerSaving_maximum => 'Максимальная экономия';

  @override
  String get powerSaving_custom => 'Свои настройки';

  @override
  String get powerSaving_hiddenRadioStatsInterval =>
      'Интервал радиостатистики на скрытом экране';

  @override
  String powerSaving_seconds(int seconds) {
    return '$seconds с';
  }

  @override
  String get powerSaving_radioStatsDescription =>
      'Действует, когда экран радиостатистики перекрыт другим экраном или приложение неактивно. На видимом экране обновление остаётся раз в секунду. Другие функции могут запрашивать более частое обновление.';

  @override
  String get powerSaving_customDescription =>
      'Минимальные значения сохраняют исходное поведение. Свои настройки хранятся отдельно от готовых профилей.';

  @override
  String get powerSaving_presetDescription =>
      'Значения готового профиля фиксированы. Чтобы менять параметры отдельно, выберите «Свои настройки».';

  @override
  String get powerSaving_pauseHiddenRadioIndicator =>
      'Приостанавливать опрос скрытого радиоиндикатора';

  @override
  String get powerSaving_pauseHiddenRadioIndicatorDescription =>
      'Отключает опрос для индикатора, когда он скрыт, перекрыт другим экраном или приложение неактивно. Отправка сообщений и другие потребители сохраняют необходимые обновления.';

  @override
  String get powerSaving_batteryInterval => 'Интервал опроса батареи ноды';

  @override
  String powerSaving_batteryDescription(int minutes) {
    return 'Действует при открытом приложении и в фоне. Порог тишины для контроля связи: $minutes мин; увеличение интервала замедляет обнаружение молчащего соединения. Ручное обновление остаётся доступным.';
  }

  @override
  String get powerSaving_gpsInterval => 'Интервал обновления GPS ноды';

  @override
  String get powerSaving_gpsDescription =>
      'Действует при открытом приложении и в фоне, только если GPS включён на ноде. Больший интервал снижает актуальность отображаемых координат ноды. GPS телефона и wardrive настраиваются отдельно.';

  @override
  String get powerSaving_pauseIdleImageCleanup =>
      'Приостанавливать очистку изображений в простое';

  @override
  String get powerSaving_pauseIdleImageCleanupDescription =>
      'Очистка выполняется только пока есть незавершённые изображения или временно сохранённые данные для защиты от дубликатов. Срок ожидания недостающих пакетов не меняется.';

  @override
  String get powerSaving_pauseHiddenGifs => 'Приостанавливать скрытые GIF';

  @override
  String get powerSaving_pauseHiddenGifsDescription =>
      'Останавливает показ кадров GIF вне видимой области, под другим экраном и при неактивном приложении. При возвращении показ возобновляется, если GIF не был поставлен на паузу вручную.';

  @override
  String get powerSaving_backgroundReconnectInterval =>
      'Пауза переподключений в фоне';

  @override
  String get powerSaving_backgroundReconnectDescription =>
      'Только BLE и TCP, после первых шести пауз 1/2/4/8/16/30 секунд. Действует при неактивном приложении; возврат в приложение восстанавливает обычное расписание. Большая пауза может задержать восстановление связи. Время подключения добавляется к паузе.';

  @override
  String get powerSaving_cpuSleepAlways =>
      'Разрешать сон CPU всегда, когда возможно';

  @override
  String get powerSaving_cpuSleepBle => 'При BLE-подключении';

  @override
  String get powerSaving_cpuSleepDescription =>
      'Разрешать устройству спать между операциями. Отдельные галочки действуют в фоне; сон должны разрешать все активные сценарии. Общая галочка действует независимо от сценария.';

  @override
  String get powerSaving_cpuSleepProxy => 'При работающем companion-прокси';

  @override
  String get powerSaving_cpuSleepTcp => 'При TCP-подключении';

  @override
  String get powerSaving_cpuSleepTitle => 'Сон CPU (Android)';

  @override
  String get powerSaving_cpuSleepWardrive => 'При работающем wardrive';

  @override
  String get powerSaving_cpuSleepUnconditional => 'Всегда, без исключений';

  @override
  String get powerSaving_cpuSleepUnconditionalDescription =>
      'Полностью снимает наши удержания CPU, в том числе во время операций. Сон устройства может задержать или прервать их выполнение. Удержания Android и других компонентов не меняются.';

  @override
  String get powerSaving_blePriorityTitle => 'Режим BLE-подключения к ноде';

  @override
  String get powerSaving_blePriorityDescription =>
      'Применяется после переподключения к ноде. Исходный режим не запрашивает изменения; High отдаёт приоритет скорости, Low power — экономии энергии. Фактические параметры выбирают Android и нода; экономный режим может замедлить обмен.';

  @override
  String get powerSaving_bleOriginal => 'Исходный';

  @override
  String get powerSaving_bleBalanced => 'Сбалансированный (Balanced)';

  @override
  String get powerSaving_bleHigh => 'Высокая скорость (High)';

  @override
  String get powerSaving_bleLowPower => 'Экономия энергии (Low power)';

  @override
  String get powerSaving_releaseTcpWifiLock => 'Не удерживать Wi-Fi для TCP';

  @override
  String get powerSaving_releaseTcpWifiLockDescription =>
      'Разрешать штатное энергосбережение Wi-Fi при TCP-подключении к ноде, включая Tailscale. Применяется сразу, на экране и в фоне; фоновая служба и настройка сна CPU сохраняются. На некоторых устройствах возможны задержки или разрывы связи.';

  @override
  String get powerSaving_reduceDeliveryObservationWrites =>
      'Сокращать перезапись статистики доставки';

  @override
  String get powerSaving_reduceDeliveryObservationWritesDescription =>
      'Обновлять только изменившуюся часть накопленной статистики доставки. Содержимое и порядок статистики не меняются, запись не откладывается дополнительно.';

  @override
  String get powerSaving_iosImmortalizerTitle => 'iOS: фоновое удержание';

  @override
  String get powerSaving_iosImmortalizerDescription =>
      'Экспериментальные параметры встроенного удержания TCP в фоне. Доступны через «Свои настройки»; исходные значения сохраняют нынешнее поведение. Защита кадров и GPU остаётся включённой.';

  @override
  String get powerSaving_iosImmortalizerFrames =>
      'Приостанавливать планирование UI-кадров в фоне';

  @override
  String get powerSaving_iosImmortalizerHooks =>
      'Облегчённая обработка native hooks';

  @override
  String get powerSaving_iosImmortalizerMode => 'Режим фонового удержания';

  @override
  String get powerSaving_iosImmortalizerOriginal =>
      'Штатный (hooks и тихое аудио)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudio =>
      'Без аудио (эксперимент)';

  @override
  String get powerSaving_iosImmortalizerWithoutAudioDescription =>
      'Без тихого аудио iOS может приостановить приложение и доставку сообщений. Аудиопараметры сохраняются, но в этом режиме не применяются.';

  @override
  String get powerSaving_iosImmortalizerSampleRate => 'Частота файла тишины';

  @override
  String get powerSaving_iosImmortalizerEightKhz => 'Исходная: 8 кГц';

  @override
  String get powerSaving_iosImmortalizerOutputRate =>
      'По фактическому аудиовыходу';

  @override
  String get powerSaving_iosImmortalizerBuffer =>
      'Предпочтительный аудиобуфер I/O';

  @override
  String get powerSaving_iosImmortalizerBufferDescription =>
      'Запрос к iOS, а не гарантированная аппаратная длительность. «Системная» оставляет исходное предпочтение. Принятое значение смотрите в диагностике.';

  @override
  String get powerSaving_iosImmortalizerSystem =>
      'Системная (исходное предпочтение)';

  @override
  String get powerSaving_iosImmortalizerLoop => 'Длина цикла тишины';

  @override
  String get powerSaving_iosImmortalizerLoopDescription =>
      'Исходно 1 секунда. Длинный PCM-цикл занимает больше памяти; экономия батареи пока не установлена.';

  @override
  String get companionCli_title => 'CompanionCLI';

  @override
  String companionCli_nodeTitle(String nodeName) {
    return 'CLI ноды: $nodeName';
  }

  @override
  String get companionCli_description => 'Служебная консоль подключённой ноды';

  @override
  String get companionCli_noNode => 'Нода не выбрана';

  @override
  String get companionCli_localOnly =>
      'Команды выполняются только на текущей подключённой ноде';

  @override
  String get companionCli_sharedHistory => 'Общая история с указанием ноды';

  @override
  String get companionCli_empty =>
      'История консоли пуста. Попробуйте команду ver.';

  @override
  String get companionCli_command => 'Команда';

  @override
  String get companionCli_send => 'Выполнить команду';

  @override
  String get companionCli_emptyReply => 'Получен пустой ответ';

  @override
  String get companionCli_unavailable =>
      'Для отправки нужна подключённая companion-нода с версией протокола 14 или новее (MeshCore 1.18+). История доступна для просмотра.';

  @override
  String get companionCli_busy => 'Дождитесь ответа на текущую команду.';

  @override
  String get companionCli_invalidCommand =>
      'Введите одну команду без перевода строки и нулевых байтов, минимум два байта UTF-8.';

  @override
  String get companionCli_tooLong =>
      'Команда превышает допустимую длину: максимум 172 байта UTF-8; параметры set radio — максимум 131 байт.';

  @override
  String get companionCli_tagExhausted =>
      'Идентификаторы CLI-запросов исчерпаны. Перезапустите приложение, чтобы начать новую безопасную сессию.';

  @override
  String get companionCli_timeout =>
      'Ответ не получен вовремя. Команда могла исполниться; автоматического повтора нет. Соединение обновляется.';

  @override
  String get companionCli_protocolError => 'Нода или прокси отклонили запрос.';

  @override
  String get companionCli_disconnected =>
      'Соединение или нода изменились. Исполнение команды не возобновляется автоматически.';

  @override
  String get companionCli_historyError =>
      'Не удалось прочитать или сохранить историю консоли.';

  @override
  String get companionCli_sendFailed =>
      'Не удалось подтвердить отправку команды. Автоматического повтора нет.';

  @override
  String get cliHistory_temporary =>
      'В браузере история CLI хранится только до перезагрузки страницы. В настройки она не записывается.';

  @override
  String get cliHistory_clearCurrentNodeConfirm =>
      'Очистить историю этой консоли для текущей ноды? История других нод сохранится. Выполняемая команда не будет отменена.';

  @override
  String get companionCli_helpNote =>
      'Команды выполняются на подключённой companion-ноде. Нажмите команду для вставки, замените параметры <...> и нажмите отправку. Доступность зависит от прошивки и платы.';

  @override
  String get companionCli_helpGetTimezone =>
      'Показывает настроенное смещение относительно UTC в часах.';

  @override
  String get companionCli_helpSetTimezone =>
      'Задаёт смещение относительно UTC от −12 до +14 часов, в том числе дробное.';

  @override
  String get companionCli_helpSetPin =>
      'Задаёт PIN для BLE. После set pin введите свой числовой PIN.';

  @override
  String get companionCli_helpGetCad =>
      'Показывает, включено ли обнаружение активности канала (CAD).';

  @override
  String get companionCli_helpSetCad =>
      'Включает или выключает обнаружение активности канала (CAD).';

  @override
  String get companionCli_helpGetRxGain =>
      'Показывает состояние повышенного усиления приёма радиочипа.';

  @override
  String get companionCli_helpSetRxGain =>
      'Включает или выключает повышенное усиление приёма. Требуется поддержка драйвера радиочипа.';

  @override
  String get companionCli_helpGetPathHashMode =>
      'Показывает режим длины хеша пути flood-пакетов: 0 — 1 байт, 1 — 2 байта, 2 — 3 байта на хоп.';

  @override
  String get companionCli_helpSetTx =>
      'Задаёт мощность передачи LoRa в дБм и сразу применяет её через драйвер радиочипа.';

  @override
  String get companionCli_helpWifiTitle => 'Wi-Fi';

  @override
  String get companionCli_helpWifiNote =>
      'Эти команды доступны только в сборках с Wi-Fi-интерфейсом. Изменения настроек требуют перезагрузки.';

  @override
  String get companionCli_helpGetWifiSsid =>
      'Показывает настроенное имя сети Wi-Fi (SSID).';

  @override
  String get companionCli_helpGetWifiPassword =>
      'Показывает сохранённый пароль Wi-Fi открытым текстом.';

  @override
  String get companionCli_helpGetWifiEnabled =>
      'Показывает, разрешён ли Wi-Fi в настройках: 0 или 1.';

  @override
  String get companionCli_helpGetWifiStatus =>
      'Показывает, подключена ли нода сейчас к Wi-Fi.';

  @override
  String get companionCli_helpGetWifiIp =>
      'Показывает IP-адрес ноды в Wi-Fi либо отсутствие подключения.';

  @override
  String get companionCli_helpSetWifiSsid =>
      'Задаёт имя сети Wi-Fi. Для применения нужна перезагрузка.';

  @override
  String get companionCli_helpSetWifiPassword =>
      'Задаёт пароль Wi-Fi. Для применения нужна перезагрузка.';

  @override
  String get companionCli_helpSetWifiEnabled =>
      'Разрешает (1) или отключает (0) Wi-Fi. Для применения нужна перезагрузка.';

  @override
  String get companionCli_helpClearWifi =>
      'Удаляет сохранённые имя сети и пароль Wi-Fi. Для применения нужна перезагрузка.';

  @override
  String get companionCli_helpHardwareTitle => 'Команды конкретных плат';

  @override
  String get companionCli_helpHardwareNote =>
      'Команды усиления FEM зависят от платы и входного модуля. Команды вентилятора доступны на T-Beam 1W.';

  @override
  String get companionCli_helpGetFan =>
      'Показывает режим вентилятора, температуру, состояние и время охлаждения на T-Beam 1W.';

  @override
  String get companionCli_helpSetFan =>
      'Задаёт режим вентилятора T-Beam 1W: включён, выключен или автоматический.';

  @override
  String get companionCli_helpSetFanLow =>
      'Задаёт нижний температурный порог вентилятора в °C: 0–100, ниже fan.hi.';

  @override
  String get companionCli_helpSetFanHigh =>
      'Задаёт верхний температурный порог вентилятора в °C: выше fan.lo, не более 120.';

  @override
  String get updates_automaticCheck => 'Проверять обновления с GitHub';

  @override
  String get updates_check => 'Проверить обновления';

  @override
  String get updates_checking => 'Проверяем обновления…';

  @override
  String get updates_available => 'Доступно обновление! Перейти к нему...';

  @override
  String get updates_found =>
      'Обнаружена свежая версия! Нажмите, чтобы перейти к странице релизов.';

  @override
  String get updates_notFound => 'Обновления не найдены';

  @override
  String get updates_failed => 'Не удалось проверить обновления';

  @override
  String get updates_commitUnknown => 'не указан';

  @override
  String get updates_errorMissingCommit =>
      'В сборку не встроен полный SHA коммита приложения.';

  @override
  String get updates_errorUnknownCommit =>
      'Коммит установленной сборки недоступен в репозитории GitHub.';

  @override
  String get updates_errorDiverged =>
      'Истории установленной сборки и релиза разошлись; определить свежесть нельзя.';

  @override
  String get updates_errorNetwork =>
      'Нет доступа к GitHub. Проверьте подключение к интернету.';

  @override
  String get updates_errorTimeout => 'GitHub не ответил за отведённое время.';

  @override
  String get updates_errorRateLimit =>
      'GitHub временно ограничил число запросов. Повторите проверку позже.';

  @override
  String updates_errorHttp(int code) {
    return 'GitHub вернул ошибку HTTP $code.';
  }

  @override
  String get updates_errorResponse =>
      'GitHub вернул некорректные данные о релизе или коммите.';

  @override
  String get updates_errorStorage =>
      'Не удалось сохранить состояние проверки обновлений.';

  @override
  String get updates_errorBrowser =>
      'Не удалось открыть страницу релизов в браузере.';

  @override
  String get notification_lowBatteryTitle => 'Низкий заряд батареи';

  @override
  String notification_lowBatteryBody(String deviceName, int percent) {
    return 'Заряд батареи ноды «$deviceName»: $percent%';
  }

  @override
  String get settings_pathHashModeNotApplied =>
      'Настройки радио применены, но нода не подтвердила новый размер хэша маршрута';

  @override
  String get channels_notificationSettings => 'Настройки уведомлений';

  @override
  String get channels_notifyAll => 'Все сообщения';

  @override
  String get channels_notifyMentionsOnly => 'Только упоминания';

  @override
  String get channels_notifyNone => 'Полностью без уведомлений';

  @override
  String channels_notificationModeTooltip(String mode) {
    return 'Уведомления: $mode';
  }

  @override
  String get snrIndicator_ambiguousRepeaterHint =>
      'Этому префиксу соответствуют несколько контактов. Имя указано предположительно; действия с контактом для этой записи недоступны.';

  @override
  String get map_pathTraceAddMoreHint =>
      'Нажимайте на другие ноды, чтобы добавить хопы, выберите способ возврата трассировки и нажмите «Запустить трассировку пути».';

  @override
  String get manualTrace_title => 'Трассировка по хэшам';

  @override
  String get manualTrace_hashes => 'Хэши хопов';

  @override
  String get manualTrace_invalidHashes =>
      'Введите шестнадцатеричные хэши одинаковой ширины: 1, 2 или 3 байта.';

  @override
  String get manualTrace_requestTooLong =>
      'Маршрут превышает лимит запроса ноды. Уберите несколько хопов или выберите «Как введено».';

  @override
  String get manualTrace_unresolvedHop =>
      'Каждый трёхбайтовый хэш должен однозначно совпадать с известным узлом маршрута.';

  @override
  String get map_pathTraceModeRoundTrip => 'Туда и обратно';

  @override
  String get map_pathTraceModeRoundTripHint =>
      'Трассировка проходит через эти хопы и возвращается тем же путём.';

  @override
  String get map_pathTraceModeAsEntered => 'Как введено';

  @override
  String get map_pathTraceModeAsEnteredHint =>
      'Трассировка проходит строго через эти хопы. Хопы обратно к себе добавьте сами.';

  @override
  String get map_pathTraceViewLast => 'Показать последний результат';

  @override
  String get settings_modSettingsBattery => 'Батарея';

  @override
  String get settings_lowBatteryAlerts => 'Оповещать о низком заряде';

  @override
  String get contacts_removeFailed => 'Не удалось удалить контакт.';

  @override
  String get contacts_removeAutoAddNote =>
      'На ноде включено автоматическое добавление контактов этого типа. При следующем анонсе контакт может появиться снова.';

  @override
  String get appSettings_ipfsImageLinks => 'Настройки IPFS';

  @override
  String get appSettings_ipfsImageLinksSubtitle =>
      'Загрузка изображений и файлов в IPFS, шлюз для просмотра ссылок';

  @override
  String get appSettings_publicIpfsGateway => 'Шлюз для просмотра';

  @override
  String get appSettings_ipfsGatewayDeactivated => 'Отключено';

  @override
  String get appSettings_ipfsGatewayIpfsIo => 'ipfs.io';

  @override
  String get appSettings_ipfsGatewayPinata => 'Pinata';

  @override
  String get appSettings_ipfsGatewayFilebase => 'Filebase';

  @override
  String get appSettings_ipfsGatewayCustom => 'Свой (Kubo)';

  @override
  String get appSettings_uploadIpfsProvider => 'Сервис загрузки';

  @override
  String get appSettings_uploadIpfsGateway => 'Шлюз для отправляемых ссылок';

  @override
  String get appSettings_uploadIpfsGatewaySubtitle =>
      'Формирует ссылку на загруженное изображение или файл. Оставьте пустым для формата ipfs:, который поддерживают не все клиенты.';

  @override
  String get appSettings_uploadIpfsEndpoint => 'Адрес API загрузки';

  @override
  String get appSettings_uploadIpfsEndpointSubtitle =>
      'Адрес API, на который будут загружаться файлы';

  @override
  String get appSettings_uploadIpfsApiKey => 'Ключ API загрузки';

  @override
  String get appSettings_ipfsImageLinksDescription =>
      'Шлюз для просмотра используется для изображений по ссылкам ipfs:. Шлюз для отправляемых ссылок формирует адреса загруженных изображений и файлов.';

  @override
  String get chat_sendImageIpfs => 'Отправить изображение или файл через IPFS';

  @override
  String chat_ipfsUploadFailed(String error) {
    return 'Не удалось загрузить в IPFS: $error';
  }

  @override
  String get chat_ipfsUploadNotConfigured =>
      'Сначала настройте сервис загрузки IPFS в настройках приложения.';

  @override
  String get chat_ipfsSelectedFileEmpty => 'Выбранный файл пуст.';

  @override
  String get chat_ipfsEndpointInvalid =>
      'Адрес API загрузки IPFS должен начинаться с http:// или https://. Проверьте его в настройках приложения.';

  @override
  String get chat_ipfsPinataTokenMissing =>
      'Для Pinata нужен ключ API или JWT. Укажите его в настройках приложения.';

  @override
  String get chat_ipfsFilebaseTokenMissing =>
      'Для Filebase нужен токен API. Укажите его в настройках приложения.';

  @override
  String get chat_ipfsKuboPathInvalid =>
      'Адрес API загрузки Kubo должен оканчиваться на /api/v0/add. Проверьте его в настройках приложения.';

  @override
  String get chat_ipfsLinkNoRoom =>
      'Для ссылки недостаточно места. Сократите сообщение и попробуйте снова.';

  @override
  String get chat_ipfsLinkOverLimit =>
      'Ссылка добавлена, но сообщение слишком длинное. Сократите его перед отправкой.';

  @override
  String get urlImage_disabledInAppSettings =>
      'Отключено в настройках приложения';

  @override
  String get appSettings_loadLinkImages => 'Загружать изображения по ссылкам';

  @override
  String get appSettings_loadLinkImagesSubtitle =>
      'Показывать изображения по ссылкам в сообщениях. При загрузке сайт-источник получает ваш IP-адрес.';

  @override
  String get appSettings_showLinkImagesByDefault =>
      'Показывать изображения по ссылкам во всех чатах по умолчанию';

  @override
  String get appSettings_showLinkImagesByDefaultSubtitle =>
      'Применять к чатам без собственной настройки. Явно отключённые изображения останутся отключёнными. При загрузке сайты-источники получают ваш IP-адрес.';

  @override
  String get channels_scanQrCodeDesc =>
      'Присоединитесь к каналу или сообществу по QR-коду.';

  @override
  String get channels_joinChannelTitle => 'Присоединиться к каналу';

  @override
  String channels_joinChannelConfirm(String name) {
    return 'Добавить «$name» на ваше радио?';
  }

  @override
  String channels_alreadyOnRadio(String name) {
    return '«$name» уже есть на вашем радио';
  }

  @override
  String get channels_qrImportChanged =>
      'Подключение или каналы изменились. Повторите импорт.';

  @override
  String get map_requestLocation => 'Обновить позицию';

  @override
  String get map_locationUpdated => 'Местоположение обновлено';

  @override
  String map_locationNotShared(String name) {
    return '$name: ответ без координат';
  }

  @override
  String map_locationRequestFailed(String name) {
    return 'Не удалось получить координаты от $name';
  }

  @override
  String get repeater_floodMaxAdvert => 'Лимит хопов flood-анонсов';

  @override
  String get repeater_floodMaxAdvertHelper =>
      'Максимальное число хопов для анонсов, отправленных через flood (0–64; по умолчанию 8).';

  @override
  String get repeater_floodMaxUnscoped => 'Лимит хопов без региона';

  @override
  String get repeater_floodMaxUnscopedHelper =>
      'Максимальное число хопов для flood-пакетов без региона (0–64; по умолчанию 64). Небольшое значение, например 3, ограничивает распространение таких пакетов.';

  @override
  String get repeater_floodMaxUnscopedUnset => 'Как у общего лимита flood';

  @override
  String get repeater_rxDelay => 'Задержка ретрансляции';

  @override
  String get repeater_rxDelayHelper =>
      'Задерживает ретрансляцию flood-пакетов со слабым сигналом, давая приоритет путям с сильным сигналом и уменьшая число копий (0–20; 0 отключает задержку).';

  @override
  String get repeater_cad => 'Проверка занятости канала';

  @override
  String get repeater_cadHelper =>
      'Проверяет эфир перед передачей и ждёт освобождения занятого канала. Работает совместно с порогом помех.';

  @override
  String get repeater_adcMultiplier => 'Калибровка напряжения батареи';

  @override
  String get repeater_adcMultiplierHelper =>
      'Множитель показаний напряжения батареи (0–10). Значение 0 возвращает множитель платы по умолчанию.';

  @override
  String get repeater_boardSupportNote =>
      'Поддержка зависит от платы. Если функция недоступна, нода отклонит изменение.';

  @override
  String get repeater_extraSf => 'Дополнительные SF';

  @override
  String get repeater_extraSfHelper =>
      'До трёх дополнительных SF от 5 до 12 для одновременного приёма. Укажите их через запятую, например 9,10. Пустое значение отключает дополнительные SF.';

  @override
  String get repeater_lr2021Only =>
      'Требуется радиочип LR2021. На других радиочипах эта настройка недоступна.';

  @override
  String get chatBackground_choosePicture => 'Выбрать картинку';

  @override
  String get chatBackground_fade => 'Затемнение';

  @override
  String get chatBackground_none => 'Нет';

  @override
  String get chatBackground_picture => 'Картинка';

  @override
  String get chatBackground_pictureFailed =>
      'Не удалось использовать эту картинку';

  @override
  String get chatBackground_saveFailed => 'Не удалось сохранить фон чата';

  @override
  String chatBackground_themeOverrides(String name) {
    return 'Ваша тема «$name» задаёт фон во всех чатах. Отключите это в теме, чтобы использовать этот фон.';
  }

  @override
  String get chatBackground_thisChatOnly => 'Только для этого чата';

  @override
  String get chatBackground_title => 'Фон чата';

  @override
  String get themes_accent => 'Акцент';

  @override
  String get themes_accentHelp => 'Кнопки, выделения и ваши сообщения в чате';

  @override
  String get themes_background => 'Фон';

  @override
  String get themes_backgroundHelp => 'Тёмный фон даёт тёмную тему';

  @override
  String get themes_builtIn => 'Встроенные';

  @override
  String get themes_chatBackground => 'Фон чата';

  @override
  String get themes_chatBackgroundEverywhere => 'Использовать во всех чатах';

  @override
  String get themes_chatBackgroundEverywhereHelp =>
      'Также заменяет фоны, заданные в отдельных чатах';

  @override
  String get themes_chatBackgroundHelp =>
      'Показывается в чатах, у которых нет своего фона';

  @override
  String get themes_codeCopied => 'Код темы скопирован';

  @override
  String get themes_copyCode => 'Скопировать код темы';

  @override
  String themes_copyName(String name) {
    return 'Копия «$name»';
  }

  @override
  String get themes_create => 'Создать тему';

  @override
  String get themes_customize => 'Изменить копию';

  @override
  String get themes_default => 'MeshCore';

  @override
  String get themes_defaultSubtitle =>
      'Стандартные цвета, зависят от настройки «Светлая / Тёмная»';

  @override
  String themes_deleteConfirm(String name) {
    return 'Удалить тему «$name»?';
  }

  @override
  String get themes_editTitle => 'Изменить тему';

  @override
  String get themes_exportAll => 'Экспортировать мои темы';

  @override
  String get themes_exportFailed => 'Не удалось экспортировать темы';

  @override
  String get themes_exportFile => 'Экспорт в файл';

  @override
  String get themes_hexColor => 'HEX-цвет';

  @override
  String get themes_iconChanged => 'Изменён';

  @override
  String get themes_iconPictureFailed => 'Не удалось использовать эту картинку';

  @override
  String get themes_iconRepeater => 'Репитеры';

  @override
  String get themes_iconReset => 'Использовать значок по умолчанию';

  @override
  String get themes_iconRoom => 'Комнаты';

  @override
  String get themes_iconSend => 'Кнопка отправки';

  @override
  String get themes_iconSensor => 'Сенсоры';

  @override
  String get themes_iconUsePicture => 'Использовать картинку';

  @override
  String get themes_icons => 'Значки';

  @override
  String get themes_iconsHelp =>
      'Нажмите на значок, чтобы заменить его другим значком или своей картинкой';

  @override
  String get themes_import => 'Импортировать тему';

  @override
  String get themes_importFile => 'Импорт из файла';

  @override
  String get themes_importFileNone => 'В этом файле нет тем';

  @override
  String themes_importFileResult(int count) {
    return 'Импортировано тем: $count';
  }

  @override
  String get themes_importHint => 'Вставьте код темы';

  @override
  String get themes_importInvalid => 'Это неверный код темы';

  @override
  String themes_imported(String name) {
    return 'Тема «$name» добавлена';
  }

  @override
  String get themes_lowContrast => 'Акцентный цвет плохо виден на этом фоне';

  @override
  String get themes_mapMarkers => 'Маркеры на карте';

  @override
  String get themes_mapMarkersHelp =>
      'Замените маркеры для нод и для себя на карте';

  @override
  String get themes_myThemes => 'Мои темы';

  @override
  String get themes_myThemesEmpty =>
      'Создайте свою тему: выберите фон и акцентный цвет.';

  @override
  String get themes_name => 'Название';

  @override
  String get themes_nameRequired => 'Дайте теме название';

  @override
  String get themes_newTitle => 'Новая тема';

  @override
  String get themes_pasteCode => 'Вставить код темы';

  @override
  String get themes_preview => 'Предпросмотр';

  @override
  String get themes_previewChannelChat => 'Чат канала';

  @override
  String get themes_previewDirectChat => 'Direct-чат';

  @override
  String get themes_previewIncoming => 'Кто-нибудь сегодня на связи?';

  @override
  String get themes_previewOutgoing => 'Слышу вас отлично!';

  @override
  String get themes_previewSwitch => 'Уведомления';

  @override
  String get themes_saveAndUse => 'Сохранить и применить';

  @override
  String get themes_saveFailed => 'Не удалось сохранить тему';

  @override
  String get themes_title => 'Темы';

  @override
  String get appSettings_holidayAnimations => 'Анимации праздничных сообщений';

  @override
  String get appSettings_holidayAnimationsSubtitle =>
      'Летучие мыши, индейка, Дед Мороз или салют, когда кто-то отправляет праздничное поздравление';

  @override
  String get themes_holidays => 'Праздники';

  @override
  String get themes_holidayAutoSwitch => 'Переключать автоматически';

  @override
  String get themes_holidayAutoSwitchSubtitle =>
      'Тема каждого праздника включается за 17 дней до него и действует до самого праздника';

  @override
  String themes_holidayAutoApplied(String holiday) {
    return 'Тема «$holiday» включена автоматически. Ваша тема вернётся после праздника.';
  }

  @override
  String get themes_holidayAutoAppliedTag => 'Включена автоматически';

  @override
  String get holidayGreeting_halloween =>
      'С Хэллоуином|С Хеллоуином|Счастливого Хэллоуина|Счастливого Хеллоуина|Happy Halloween';

  @override
  String get holidayGreeting_thanksgiving =>
      'С Днём благодарения|С Днем благодарения|Счастливого Дня благодарения|Happy Thanksgiving';

  @override
  String get holidayGreeting_christmas =>
      'С Рождеством|С Рождеством Христовым|Счастливого Рождества|Весёлого Рождества|Веселого Рождества|Merry Christmas';

  @override
  String get holidayGreeting_newYear =>
      'С Новым годом|С Новым годом!|С Новым годом всех|С наступающим Новым годом|Счастливого Нового года|Happy New Year';

  @override
  String get messageFilter_title => 'Фильтр сообщений';

  @override
  String get messageFilter_enabled => 'Фильтровать сообщения';

  @override
  String get messageFilter_enabledSubtitle =>
      'Для входящих сообщений в каналах';

  @override
  String get messageFilter_displayTitle => 'Отфильтрованные сообщения';

  @override
  String get messageFilter_displayHide => 'Полностью скрывать строки';

  @override
  String get messageFilter_displayHideHelp =>
      'Загруженные отфильтрованные сообщения доступны в меню канала.';

  @override
  String get messageFilter_rulesSection => 'Ваши правила';

  @override
  String get messageFilter_rulesScope =>
      'Изменения правил применяются к новым сообщениям.';

  @override
  String get messageFilter_addRule => 'Добавить правило';

  @override
  String get messageFilter_editRule => 'Изменить правило';

  @override
  String get messageFilter_rulePattern => 'Слово, фраза, имя или MCMP-ключ';

  @override
  String get messageFilter_ruleWhere => 'Где искать';

  @override
  String get messageFilter_ruleFieldText => 'Текст сообщения';

  @override
  String get messageFilter_ruleFieldSender => 'Имя отправителя';

  @override
  String get messageFilter_ruleFieldBoth => 'Текст и имя';

  @override
  String get messageFilter_ruleMatch => 'Совпадение';

  @override
  String get messageFilter_ruleMatchContains => 'Содержит';

  @override
  String get messageFilter_ruleMatchWholeWord => 'Целое слово';

  @override
  String get messageFilter_ruleMatchExact => 'Точное';

  @override
  String get messageFilter_filteredMessagesEmpty =>
      'В загруженной истории нет отфильтрованных сообщений.';

  @override
  String get messageFilter_ghostSingle =>
      'Скрытое сообщение · Нажмите для просмотра';

  @override
  String messageFilter_ghostMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count скрытых сообщений · Нажмите для просмотра',
      many: '$count скрытых сообщений · Нажмите для просмотра',
      few: '$count скрытых сообщения · Нажмите для просмотра',
      one: '$count скрытое сообщение · Нажмите для просмотра',
    );
    return '$_temp0';
  }

  @override
  String get messageFilter_reasonManual => 'Отмечено как спам';

  @override
  String get messageFilter_notSpam => 'Не спам';

  @override
  String get messageFilter_markSpam => 'Отметить как спам';

  @override
  String get messageFilter_filterSender => 'Фильтровать этого отправителя';

  @override
  String messageFilter_filterSenderConfirm(String name) {
    return 'Скрывать сообщения от отправителей с именем «$name» во всех каналах, где включён фильтр?';
  }

  @override
  String get messageFilter_filterLikeThis => 'Фильтровать похожие сообщения…';

  @override
  String get messageFilter_currentChannelToggle =>
      'Фильтровать сообщения в этом канале';

  @override
  String get messageFilter_ruleSaved => 'Правило сохранено';

  @override
  String get messageFilter_channelToggle =>
      'Фильтровать сообщения в этих каналах';

  @override
  String get messageFilter_ghostIconTooltip => 'Скрыто фильтром сообщений';

  @override
  String get messageFilter_saveError =>
      'Не удалось сохранить изменение фильтра.';

  @override
  String get messageFilter_loadOlder => 'Загрузить более ранние сообщения';

  @override
  String get messageFilter_automaticSection => 'Автоматические проверки';

  @override
  String get messageFilter_duplicates => 'Повторные публикации';

  @override
  String get messageFilter_duplicatesSubtitle =>
      'Один и тот же текст опубликован снова или несколькими отправителями.';

  @override
  String get messageFilter_repeatSends => 'Порог повторных публикаций';

  @override
  String messageFilter_repeatSendsSubtitle(int count) {
    return 'Отмечать повтор с отправки № $count, если один автор публикует тот же текст с паузами до 10 минут.';
  }

  @override
  String get messageFilter_repeatedCharacters => 'Повторяющиеся символы';

  @override
  String get messageFilter_repeatedCharactersSubtitle =>
      'Цепочки из 20 и более одинаковых символов. Пробелы и цифры пропускаются.';

  @override
  String get messageFilter_reasonRepeatedCharacters =>
      'Скрыто: повторяющиеся символы';

  @override
  String get messageFilter_reasonDuplicate => 'Скрыто: повторная публикация';

  @override
  String get messageFilter_reasonCrossSenderDuplicate =>
      'Скрыто: один и тот же текст от нескольких отправителей';

  @override
  String get messageFilter_learning => 'Учиться на отметках о спаме';

  @override
  String get messageFilter_learningHelp =>
      'Локальная модель. На диск сохраняются только ручные отметки.';

  @override
  String messageFilter_learningSubtitle(int spam, int notSpam) {
    return 'Ручные примеры: $spam — спам, $notSpam — не спам';
  }

  @override
  String get messageFilter_resetLearning => 'Сбросить обучение';

  @override
  String get messageFilter_resetLearningConfirm =>
      'Очистить примеры и сбросить обученную модель? Правила и история сообщений сохранятся.';

  @override
  String get messageFilter_reasonLearned =>
      'Скрыто: похоже на сообщения, отмеченные как спам';

  @override
  String get messageFilter_learningSqlHelp =>
      'Локальная модель с общим для всех нод корпусом в SQLite.';

  @override
  String get messageFilter_enableLearningPrompt =>
      'Чтобы использовать все возможности спам-фильтра, включите обучение. Включить сейчас?';

  @override
  String get quickActions_title => 'Быстрые действия';

  @override
  String get quickActions_settings => 'Настройка виджетов';

  @override
  String get quickActions_configure => 'Настроить';

  @override
  String get quickActions_buttonDisplay => 'Кнопка в шапке';

  @override
  String get quickActions_showInMainHeader => 'Отображать в общей шапке';

  @override
  String get quickActions_showInChannelHeader => 'Отображать в каналах';

  @override
  String get quickActions_showInContactHeader => 'Отображать в контактах';

  @override
  String get quickActions_icon => 'Иконка';

  @override
  String get quickActions_updateInterval => 'Интервал обновления';

  @override
  String quickActions_intervalSeconds(String seconds) {
    return '$seconds с';
  }

  @override
  String get quickActions_noise => 'Уровень шума';

  @override
  String get quickActions_extraHops => 'Доп. хопы';

  @override
  String get quickActions_retries => 'Повтор отправок';

  @override
  String get quickActions_discover => 'Обнаружение';

  @override
  String get quickActions_companionProxy => 'Companion-прокси';

  @override
  String get quickActions_tcpProxy => 'Прокси TCP';

  @override
  String get quickActions_bleProxy => 'Прокси BLE';

  @override
  String get quickActions_radioNoise => 'Уровень шума';

  @override
  String get quickActions_radioTxPower => 'Мощность радио';

  @override
  String get quickActions_radioStats => 'Статистика радио';

  @override
  String get quickActions_sensors => 'Просмотр датчиков';

  @override
  String get quickActions_readChannels => 'Прочитать каналы';

  @override
  String get quickActions_readDirect => 'Прочитать direct';

  @override
  String get quickActions_readAll => 'Прочитать всё';

  @override
  String get quickActions_channelIndices => 'Индексы каналов';

  @override
  String get quickActions_keys => 'Управление ключами';

  @override
  String get quickActions_cliCommand => 'Команда CompanionCLI';

  @override
  String get quickActions_sendChannel => 'Отправка в канал';

  @override
  String get quickActions_name => 'Имя кнопки';

  @override
  String get quickActions_text => 'Текст';

  @override
  String get quickActions_required => 'Заполните поле.';

  @override
  String get quickActions_channelMissing =>
      'Имя должно совпадать ровно с одним каналом подключённой ноды.';

  @override
  String get quickActions_failed => 'Не удалось выполнить действие.';

  @override
  String get quickActions_empty => 'Включите кнопки в настройках виджетов.';

  @override
  String get extraKeys_settingsTitle => 'Дополнительные идентичности';

  @override
  String get extraKeys_manage => 'Управление дополнительными закрытыми ключами';

  @override
  String get extraKeys_setPassword => 'Задайте пароль';

  @override
  String get extraKeys_invalidPassword => 'Введите одинаковые пароли.';

  @override
  String get extraKeys_unlockError =>
      'Не удалось открыть хранилище ключей. Проверьте пароль.';

  @override
  String get extraKeys_actionError => 'Не удалось выполнить действие с ключом.';

  @override
  String get extraKeys_importNodeNever => 'Никогда для этой ноды';

  @override
  String get extraKeys_importNodePromptEnabled =>
      'Запрашивать закрытый ключ ноды при подключении для последующей оффлайн-работы';

  @override
  String get extraKeys_clearImportNodeBlocks =>
      'Очистить список нод, для которых запрещён запрос ключей';

  @override
  String get extraKeys_importNodeBlocksCleared =>
      'Список очищен. Запросы ключей возобновятся при следующих подключениях.';

  @override
  String get extraKeys_importNodePrompt =>
      'Сохранить закрытый ключ и имя узла в списке ключей, чтобы иметь возможность получать адресованные ему сообщения даже без физического подключения и отправлять от его имени личные сообщения?';

  @override
  String get extraKeys_nodeExportUnavailable =>
      'Прошивка не разрешает экспорт закрытого ключа узла.';

  @override
  String get extraKeys_advertise => 'Отправить flood-анонс';

  @override
  String get extraKeys_deleteConfirm =>
      'Удалить этот закрытый ключ из приложения?';

  @override
  String get extraKeys_publicKey => 'Открытый ключ';

  @override
  String get extraKeys_name => 'Имя ключа';

  @override
  String get extraKeys_privateKey => 'Закрытый ключ';

  @override
  String get extraKeys_generate => 'Сгенерировать закрытый ключ';

  @override
  String get extraKeys_encrypted =>
      'Ключ будет сохранён в приложении в зашифрованном виде.';

  @override
  String get extraKeys_invalidKey =>
      'Введите допустимое имя и 64-байтовый закрытый ключ MeshCore.';

  @override
  String get extraKeys_rememberUnlock =>
      'Запомнить разблокировку на этом устройстве';

  @override
  String get extraKeys_loadOlder => 'Загрузить более ранние сообщения';

  @override
  String get extraKeys_locked => 'Ключ недоступен';

  @override
  String get extraKeys_roomLoginFailed =>
      'Не удалось подтвердить право отправки с этого ключа. Проверьте пароль комнаты и связь.';

  @override
  String get themes_mcoaHeading => 'Настройки MCOa:';

  @override
  String get themes_mcoaInterface => 'Интерфейс';

  @override
  String get themes_mcoaIncoming => 'Входящие';

  @override
  String get themes_mcoaOutgoing => 'Исходящие';

  @override
  String get themes_mcoaOptions => 'Настройки MCOa';

  @override
  String get themes_mcoaStatusBar => 'Цвет статусбара';

  @override
  String get themes_mcoaHeader => 'Цвет шапки';

  @override
  String get themes_mcoaHeaderText => 'Цвет текста в шапке';

  @override
  String get themes_mcoaQuoteBackground => 'Фон цитаты';

  @override
  String get themes_mcoaQuoteText => 'Текст цитаты';

  @override
  String get themes_mcoaMentionBorder => 'Граница упоминания';

  @override
  String get themes_mcoaMentionBackground => 'Фон упоминания';

  @override
  String get themes_mcoaMentionText => 'Цвет текста упоминания';

  @override
  String get themes_mcoaAccent2 => 'Акцентный цвет 2 (текст кнопок и т.д.)';

  @override
  String get themes_mcoaDpi => 'Регулировка DPI, %';

  @override
  String get themes_mcoaSenderSize => 'Размер имён отправителей, %';

  @override
  String get themes_mcoaIncomingBorder => 'Граница входящего сообщения';

  @override
  String get themes_mcoaIncomingBackground => 'Фон входящего сообщения';

  @override
  String get themes_mcoaIncomingText => 'Текст входящего сообщения';

  @override
  String get themes_mcoaIncomingBadges => 'Бейджи входящего сообщения';

  @override
  String get themes_mcoaOutgoingBorder => 'Граница исходящего сообщения';

  @override
  String get themes_mcoaOutgoingBackground => 'Фон исходящего сообщения';

  @override
  String get themes_mcoaOutgoingText => 'Текст исходящего сообщения';

  @override
  String get themes_mcoaOutgoingBadges => 'Бейджи исходящего сообщения';

  @override
  String get themes_mcoaOpacity => 'Непрозрачность';

  @override
  String get themes_mcoaComposerBackground => 'Фон нижней области';

  @override
  String get themes_mcoaComposerActionIcon => 'Цвет иконки действий в чате';

  @override
  String get themes_mcoaComposerInputBorder => 'Граница поля ввода';

  @override
  String get themes_mcoaComposerInputBackground => 'Фон поля ввода';

  @override
  String get themes_mcoaComposerInputHint => 'Заполнитель в поле ввода';

  @override
  String get themes_mcoaComposerInputText => 'Текст в поле ввода';

  @override
  String get themes_mcoaComposerSendBackground => 'Фон кнопки отправки';

  @override
  String get themes_mcoaComposerSendIcon => 'Цвет иконки отправки';

  @override
  String get themes_mcoaComposerCounter => 'Цвет счётчика байт';

  @override
  String get themes_mcoaComposerCounterWarning =>
      'Цвет счётчика байт (почти заполнено)';

  @override
  String get themes_mcoaComposerCounterError =>
      'Цвет счётчика байт (превышено)';

  @override
  String get themes_mcoaHopBorder => 'Счётчик хопов: граница';

  @override
  String get themes_mcoaHopBackground => 'Счётчик хопов: фон';

  @override
  String get themes_mcoaHopText => 'Счётчик хопов: текст';

  @override
  String get themes_mcoaIncomingSenderName => 'Имя отправителя';

  @override
  String get themes_mcoaLink => 'Цвет ссылок';

  @override
  String get themes_mcoaMetadataBackground => 'Фон метаданных';

  @override
  String get themes_mcoaMetadataTopPadding => 'Внутренний отступ метаданных';

  @override
  String get themes_mcoaSearchBorder => 'Поиск: граница';

  @override
  String get themes_mcoaSearchContactsBackground => 'Поиск: фон (контакты)';

  @override
  String get themes_mcoaSearchBackground => 'Поиск: фон';

  @override
  String get themes_mcoaSearchText => 'Поиск: текст';

  @override
  String get themes_mcoaSearchHintIcons => 'Поиск: заполнитель и иконки';

  @override
  String get themes_mcoaChats => 'Чаты';

  @override
  String get themes_mcoaChatBorder => 'Граница карточки';

  @override
  String get themes_mcoaChatBackground => 'Фон карточки';

  @override
  String get themes_mcoaChatTitle => 'Название чата';

  @override
  String get themes_mcoaChatPreview => 'Превью сообщений';

  @override
  String get themes_mcoaChatIcons => 'Цвет иконок';

  @override
  String get themes_mcoaIndexBorder => 'Граница индекса';

  @override
  String get themes_mcoaIndexBackground => 'Фон индекса';

  @override
  String get themes_mcoaIndexText => 'Текст индекса';

  @override
  String get themes_mcoaIndexDot => 'Точка в индексе';

  @override
  String get themes_mcoaUnreadBackground => 'Фон счётчика';

  @override
  String get themes_mcoaUnreadText => 'Текст счётчика';

  @override
  String get themes_mcoaContactKey => 'Цвет ключа';

  @override
  String get themes_mcoaPrefixBorder => 'Граница префикса';

  @override
  String get themes_mcoaPrefixBackground => 'Фон префикса';

  @override
  String get themes_mcoaPrefixText => 'Текст префикса';

  @override
  String get themes_mcoaChannelIndices => 'Индексы каналов';

  @override
  String get themes_mcoaSeparateMetadata => 'Отделить метаданные';

  @override
  String get themes_mcoaMetadataSpacing => 'Отступ метаданных от сообщения';

  @override
  String get themes_mcoaSignal => 'Цвет сигнала';

  @override
  String get themes_mcoaSenderNameBrightness => 'Яркость имени отправителя';

  @override
  String get extraKeys_ackWithoutPath =>
      'Подтверждать доставку не передавая маршрут';

  @override
  String get extraKeys_ackWithoutPathHelper =>
      'Не отправлять PATH с вложенным ACK, чтобы не влиять на сохранённый у отправителя маршрут; в случае flood-отправки отправляется ответный flood-ACK, по которому отправитель всё же сможет назначить маршрут.';

  @override
  String get backup_officialFormat =>
      'Экспорт в формат официального приложения MeshCore';

  @override
  String get backup_officialFormatHint =>
      'Создаётся незашифрованный JSON. Пароль не применяется. Включаются только данные официального формата; настройки MCOa и дополнительные ключи не экспортируются.';

  @override
  String dataTransfer_portableOfferBody(String target) {
    return 'Рядом с приложением найдены данные предыдущей портативной версии. Скопировать их в новую пользовательскую папку?\n$target';
  }

  @override
  String get messageFilter_senderByKey => 'По ключу MCMP';

  @override
  String get messageFilter_senderByName => 'По имени отправителя';

  @override
  String get messageFilter_senderKeyHelp =>
      'Сообщения с этим проверенным ключом фильтруются и после смены имени. Другой проверенный ключ пропускается. Без проверенной подписи используется имя отправителя.';

  @override
  String messageFilter_filterSenderKeyConfirm(String name) {
    return 'Фильтровать сообщения от «$name» во всех каналах, где включён фильтр, по проверенному ключу MCMP, если он известен, иначе — по имени?';
  }

  @override
  String get messageFilter_ruleFieldMcmpKey => 'MCMP-ключ';

  @override
  String get messageFilter_invalidMcmpKey =>
      'Введите открытый ключ из 64 hex-символов';

  @override
  String get messageFilter_unblockSender => 'Разблокировать отправителя';

  @override
  String get channelRegionFilter_noFilter => 'Без фильтра';

  @override
  String get channelRegionFilter_menu => 'Фильтр по региону';

  @override
  String get channelRegionFilter_title => 'Показывать сообщения с регионом';

  @override
  String get channelRegionFilter_noneAllowed => 'Нет';

  @override
  String get channelRegionFilter_saveError =>
      'Не удалось сохранить фильтр регионов';

  @override
  String get channelRegionFilter_unknown => 'Неизвестные регионы';

  @override
  String get themes_mcoaAttention => 'Акцентный цвет (Attention)';

  @override
  String get themes_mcoaWarning => 'Акцентный цвет (Warning)';

  @override
  String get appSettings_languagePtPt => 'Португальский (Португалия)';

  @override
  String get receivedImage_syntheticBadge => 'Реконструировано ИИ';

  @override
  String appBar_offlineSubtitle(String name) {
    return 'Не в сети · $name';
  }

  @override
  String get appBar_offline => 'Не в сети';

  @override
  String get appBar_reconnecting => 'Переподключение…';

  @override
  String get connectSheet_title => 'Подключить радио';

  @override
  String connectSheet_reconnect(String name) {
    return 'Переподключиться к $name';
  }

  @override
  String get connectSheet_chooseRadio => 'Выбрать радио';

  @override
  String get connectSheet_chooseRadioSubtitle => 'Bluetooth, USB или TCP';

  @override
  String get connectSheet_stopReconnecting => 'Остановить переподключение';

  @override
  String connectSheet_reconnectFailed(String name) {
    return 'Не удалось связаться с $name. Убедитесь, что оно включено и находится рядом.';
  }

  @override
  String get chat_composerOffline =>
      'Подключитесь к радио, чтобы отправлять сообщения';

  @override
  String get backupRestore_bookmarks => 'Закладки';

  @override
  String get chat_bookmark => 'Добавить в закладки';

  @override
  String get chat_removeBookmark => 'Удалить из закладок';

  @override
  String get chat_showBookmarks => 'Показать закладки';

  @override
  String get bookmarks_title => 'Закладки';

  @override
  String get bookmarks_empty => 'Нет сообщений в закладках';

  @override
  String get bookmarks_channel => 'Канал';

  @override
  String get bookmarks_contact => 'Контакт';

  @override
  String get bookmarks_remove => 'Удалить из закладок';

  @override
  String get settings_exportBookmarks => 'Экспорт закладок в Markdown';

  @override
  String get settings_exportBookmarksSubtitle =>
      'Поделиться сообщениями из закладок или сохранить их в файл Markdown.';

  @override
  String get settings_exportBookmarksSuccess => 'Закладки экспортированы.';

  @override
  String get settings_exportBookmarksNoBookmarks =>
      'Нет закладок для экспорта.';

  @override
  String get bookmarks_saveFailed => 'Не удалось обновить закладки.';

  @override
  String get settings_modSettingsChannelRouting =>
      'Управлять маршрутами для каналов';

  @override
  String get settings_modSettingsHistoryDeduplication =>
      'Дедупликация истории сообщений';

  @override
  String get settings_modSettingsHistoryDeduplicationChannels =>
      'Активно для каналов';

  @override
  String get settings_modSettingsHistoryDeduplicationDescription =>
      'Внимание! Синхронизируемые с других нод сообщения будут объединены с историей другой ноды, если она уже передавала эти сообщения!';

  @override
  String get channels_setRoute => 'Задать маршрут';

  @override
  String get channels_routeHint =>
      'Маршрут действует для всех отправок в канал, включая изображения и повторы. Последний репитер передаёт пакет компаньонам в своём радиусе; дальше пакет не распространяется флудом. GRP_TXT по маршруту требует поддержки raw-пакетов (код версии прошивки 13 или новее).';

  @override
  String get channels_routeSharedHint =>
      'Сохраняется для этого канала на всех подключаемых нодах, независимо от имени и слота.';

  @override
  String get channels_routeInvalid => 'Маршрут недоступен';

  @override
  String get channels_routeInvalidHint =>
      'Не удалось получить доступ к настройкам канала. Попробуйте позже.';

  @override
  String get channels_routeSaveFailed => 'Не удалось сохранить маршрут канала.';

  @override
  String channels_routeHopLimit(int count) {
    return 'Не более $count хопов при этой ширине ID.';
  }

  @override
  String get channels_routeHistoryConfirmed => 'Услышан последний хоп';

  @override
  String channels_routeWidth(int width) {
    return 'Байт в ID хопа: $width';
  }

  @override
  String get chess_menuGames => 'Шахматные партии';

  @override
  String chess_menuGamesCount(int count) {
    return 'Шахматные партии ($count)';
  }

  @override
  String get chess_sheetTitle => 'Шахматы';

  @override
  String get chess_sectionNewGame => 'Новая партия';

  @override
  String get chess_sectionYourGames => 'Ваши партии';

  @override
  String get chess_sectionInvites => 'Открытые приглашения';

  @override
  String get chess_sectionLive => 'Идут сейчас';

  @override
  String get chess_sectionFinished => 'Завершённые';

  @override
  String get chess_newChallenge => 'Бросить вызов';

  @override
  String get chess_newChallengeSubtitle =>
      'Выберите того, кто недавно писал в этом канале';

  @override
  String get chess_newOpenInvite => 'Опубликовать открытое приглашение';

  @override
  String get chess_newOpenInviteSubtitle =>
      'Принять приглашение может любой участник этого канала';

  @override
  String get chess_emptyTitle => 'Партий пока нет';

  @override
  String get chess_emptySubtitle =>
      'Бросьте кому-нибудь вызов или опубликуйте открытое приглашение. Наблюдать может любой в канале.';

  @override
  String chess_vs(String white, String black) {
    return '$white против $black';
  }

  @override
  String get chess_unknownPlayer => 'Неизвестный';

  @override
  String chess_rowChallenge(String inviter, String target) {
    return '$inviter бросает вызов: $target';
  }

  @override
  String get chess_rowYourOpenInvite => 'Ваше открытое приглашение';

  @override
  String chess_rowYourChallenge(String name) {
    return 'Вы бросили вызов: $name';
  }

  @override
  String chess_rowInviteFrom(String name) {
    return 'Партия с $name';
  }

  @override
  String get chess_rowStarting => 'Ожидание начала партии';

  @override
  String chess_rowMoveTurn(int number, String turn) {
    return 'Ход $number · $turn';
  }

  @override
  String chess_rowOpenInvite(String name) {
    return '$name ищет партнёра для игры';
  }

  @override
  String chess_rowChallengedYou(String name) {
    return '$name бросает вам вызов';
  }

  @override
  String chess_rowInviteDetails(String deadline) {
    return 'Время на ход: $deadline';
  }

  @override
  String get chess_accept => 'Принять';

  @override
  String get chess_decline => 'Отклонить';

  @override
  String get chess_remove => 'Удалить';

  @override
  String get chess_cancelInvite => 'Отменить приглашение';

  @override
  String get chess_cancelInviteTitle => 'Отменить это приглашение?';

  @override
  String get chess_sendFailed =>
      'Не удалось отправить. Проверьте подключение к радио.';

  @override
  String chess_challengeSent(String name) {
    return 'Вызов отправлен: $name';
  }

  @override
  String get chess_inviteSent => 'Открытое приглашение опубликовано';

  @override
  String get chess_pickOpponent => 'Кому бросить вызов';

  @override
  String get chess_noRecentSenders => 'Недавно в этом канале никто не писал.';

  @override
  String get chess_deadlineLabel => 'Время на ход';

  @override
  String get chess_deadlineNone => 'Без ограничения';

  @override
  String get chess_deadline15m => '15 минут';

  @override
  String get chess_deadline1h => '1 час';

  @override
  String get chess_deadline6h => '6 часов';

  @override
  String get chess_deadline1d => '1 день';

  @override
  String get chess_deadline3d => '3 дня';

  @override
  String get chess_colourLabel => 'Ваш цвет';

  @override
  String get chess_colourRandom => 'Случайно';

  @override
  String get chess_colourWhite => 'Белые';

  @override
  String get chess_colourBlack => 'Чёрные';

  @override
  String get chess_sendChallenge => 'Отправить вызов';

  @override
  String get chess_postInvite => 'Опубликовать';

  @override
  String get chess_gameGone => 'Эта партия больше недоступна.';

  @override
  String chess_playerYou(String name) {
    return '$name (вы)';
  }

  @override
  String get chess_toMoveChip => 'Ход';

  @override
  String get chess_statusYourMove => 'Ваш ход';

  @override
  String chess_statusWaiting(String name) {
    return 'Ожидание: $name';
  }

  @override
  String chess_statusToMove(String name) {
    return 'Ход: $name';
  }

  @override
  String chess_statusTimeLeft(String time) {
    return 'Осталось на этот ход: $time';
  }

  @override
  String get chess_statusOverdue => 'Время на этот ход истекло';

  @override
  String chess_statusDrawOffered(String name) {
    return '$name предлагает ничью';
  }

  @override
  String get chess_statusUnknownPosition =>
      'Доска появится после следующего хода.';

  @override
  String get chess_statusUnverified =>
      'Участники ещё не подтверждены. Запросите обновление, чтобы проверить их.';

  @override
  String get chess_statusPlayersUnchecked =>
      'Игроки не подтверждены: приложение не получило приглашение на эту партию.';

  @override
  String get chess_statusMoveUnconfirmed =>
      'Возможно, ваш ход не был отправлен. Нажмите «Запросить обновление», чтобы отправить его снова.';

  @override
  String get chess_actionResign => 'Сдаться';

  @override
  String get chess_actionOfferDraw => 'Предложить ничью';

  @override
  String get chess_actionAcceptDraw => 'Принять ничью';

  @override
  String get chess_actionClaimTimeout => 'Требовать победу по времени';

  @override
  String get chess_actionNudge => 'Запросить обновление';

  @override
  String get chess_actionNudgeTooltip =>
      'Попросить игроков повторно отправить последний ход';

  @override
  String get chess_resignConfirmTitle => 'Сдаться в этой партии?';

  @override
  String get chess_resignConfirmBody => 'Победит ваш соперник.';

  @override
  String get chess_movesTitle => 'Ходы';

  @override
  String get chess_noMovesYet => 'Ходов пока нет';

  @override
  String get chess_movesMissed => '(пропущено)';

  @override
  String get chess_promoteTitle => 'Превращение в';

  @override
  String get chess_pieceQueen => 'Ферзь';

  @override
  String get chess_pieceRook => 'Ладья';

  @override
  String get chess_pieceBishop => 'Слон';

  @override
  String get chess_pieceKnight => 'Конь';

  @override
  String get chess_pieceKing => 'Король';

  @override
  String get chess_piecePawn => 'Пешка';

  @override
  String chess_squareWhitePiece(String square, String piece) {
    return '$square: $piece, белые';
  }

  @override
  String chess_squareBlackPiece(String square, String piece) {
    return '$square: $piece, чёрные';
  }

  @override
  String get chess_resultDraw => 'Ничья';

  @override
  String chess_resultWon(String name) {
    return 'Победа: $name';
  }

  @override
  String chess_resultWithReason(String result, String reason) {
    return '$result · $reason';
  }

  @override
  String get chess_endCheckmate => 'Мат';

  @override
  String get chess_endResignation => 'Сдача партии';

  @override
  String get chess_endTimeout => 'По времени';

  @override
  String get chess_endDrawAgreed => 'Ничья по соглашению';

  @override
  String get chess_endStalemate => 'Пат';

  @override
  String get chess_endInsufficient => 'Недостаточно материала для мата';

  @override
  String get chess_endFiftyMoves => 'Правило 50 ходов';

  @override
  String get chess_endRepetition => 'Повторение позиции';

  @override
  String get chess_endCancelled => 'Приглашение отменено';

  @override
  String get chess_endDeclined => 'Вызов отклонён';

  @override
  String get chess_endExpired => 'Срок действия приглашения истёк';

  @override
  String get chess_endTaken => 'Другой игрок принял раньше';

  @override
  String chess_timeMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String chess_timeHours(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String chess_timeDays(int days, int hours) {
    return '$days д $hours ч';
  }

  @override
  String get chess_notificationSender => 'Шахматы';

  @override
  String chess_notifyChallenge(String name) {
    return '$name бросает вам вызов';
  }

  @override
  String chess_notifyAccepted(String name) {
    return '$name принимает ваше приглашение на партию';
  }

  @override
  String chess_notifyAcceptedYourMove(String name) {
    return '$name принимает ваше приглашение на партию. Вы играете белыми, ваш ход.';
  }

  @override
  String chess_notifyDeclined(String name) {
    return '$name отклоняет ваш вызов';
  }

  @override
  String get chess_notifyTaken => 'Другой игрок принял эту партию раньше';

  @override
  String get chess_notifyGameStartedYourMove =>
      'Ваша партия началась. Вы играете белыми, ваш ход.';

  @override
  String chess_notifyYourMove(String name, String move) {
    return '$name делает ход $move. Ваш ход.';
  }

  @override
  String chess_notifyGameOver(String name) {
    return 'Ваша партия с $name завершена';
  }

  @override
  String chess_notifyResigned(String name) {
    return '$name сдался. Вы победили.';
  }

  @override
  String chess_notifyDrawOffered(String name) {
    return '$name предлагает ничью';
  }

  @override
  String chess_notifyDrawAccepted(String name) {
    return '$name принимает ничью';
  }

  @override
  String chess_notifyTimeout(String name) {
    return '$name требует победу по времени';
  }

  @override
  String chess_noticeStarted(String name, String opponent) {
    return '$name начал партию в шахматы с $opponent';
  }

  @override
  String chess_noticePlayed(String name, String move) {
    return '$name сыграл $move';
  }

  @override
  String chess_noticeResigned(String name) {
    return '$name сдался';
  }

  @override
  String get chess_noticeWatch => 'Смотреть';

  @override
  String get appSettings_gameNotices => 'Уведомления об играх в каналах';

  @override
  String get appSettings_gameNoticesSubtitle =>
      'Показывает шахматные партии в чате канала. Для одного канала их можно скрыть в его меню. Скрытие не останавливает игру.';

  @override
  String get channels_gameNotices => 'Уведомления об играх';

  @override
  String get channels_gameNoticesShown => 'Показаны в этом канале';

  @override
  String get channels_gameNoticesHidden => 'Скрыты в этом канале';

  @override
  String get channels_gameNoticesDefault => 'Как в настройках приложения';

  @override
  String get chess_moveConfirmTitle => 'Сделать этот ход?';

  @override
  String chess_moveConfirmBody(String move) {
    return 'Вы уверены, что хотите сыграть $move?';
  }

  @override
  String get chess_moveConfirmPlay => 'Сделать ход';

  @override
  String get chatCompression_menuTitle => 'Сжатие';

  @override
  String get chatCompression_off => 'Выключено';

  @override
  String chess_noticeInviteReceived(String name) {
    return '$name предлагает партию в шахматы';
  }

  @override
  String get chess_noticeInviteSent => 'Вы отправили запрос игры в шахматы';

  @override
  String get meshseq_play => 'Воспроизвести мелодию';

  @override
  String get meshseq_pause => 'Приостановить мелодию';

  @override
  String get meshseq_resume => 'Продолжить мелодию';

  @override
  String get meshseq_seek => 'Нажмите для перемотки мелодии';

  @override
  String get meshseq_loopOn => 'Повтор включён';

  @override
  String get meshseq_loopOff => 'Повтор выключен';

  @override
  String get meshseq_draftPreview => 'Прослушать перед отправкой';

  @override
  String get meshseq_unavailable =>
      'Воспроизведение мелодий пока недоступно на этой платформе';

  @override
  String get meshseq_audioFailed => 'Не удалось воспроизвести мелодию';

  @override
  String get meshseq_activity =>
      'Активность мелодии (оценка уровней нот и ударных)';

  @override
  String get meshseq_unknownPacketSize => 'Размер пакета неизвестен';

  @override
  String meshseq_packetBytes(int bytes) {
    return '$bytes Б';
  }

  @override
  String meshseq_estimatedPacketBytes(int bytes) {
    return '≈$bytes Б';
  }
}
