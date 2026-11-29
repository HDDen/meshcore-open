# Проверка энергосбережения и учёта операций

Команды выполняет владелец из корня репозитория. Выбирайте группу, затронутую изменением;
не нужно запускать все перечисленные проверки после правки текста. Для документационных
изменений генерация локализаций, форматирование Dart и Flutter-тесты не нужны.
Общие требования к регрессиям и измерениям: [development workflow](development-workflow.md).

## Настройки и применение

```powershell
flutter test test/models/power_saving_settings_test.dart test/screens/power_saving_screen_test.dart
flutter test test/models/cpu_sleep_options_test.dart test/widgets/cpu_sleep_settings_card_test.dart test/helpers/cpu_sleep_binding_test.dart
flutter test test/models/ios_immortalizer_power_options_test.dart test/widgets/ios_immortalizer_settings_card_test.dart test/helpers/ios_immortalizer_power_binding_test.dart
flutter test test/helpers/tcp_wifi_lock_policy_test.dart test/services/tcp_wifi_power_test.dart test/services/tcp_wifi_lock_baseline_test.dart
flutter test test/storage/delivery_observation_power_test.dart
```

Проверять исходный профиль, готовые значения, сохранность своих настроек, применение
последнего выбранного значения и отсутствие лишнего reconnect. Подробности платформ:
[Android CPU sleep](android-cpu-sleep.md), [iOS Immortalizer](ios-immortalizer-power.md).

## Незавершённые операции

Для изменения реестра или CPU-привязки:

```powershell
flutter test test/helpers/background_work_tracker_test.dart test/helpers/cpu_sleep_binding_test.dart
```

Затем выбрать helper-тест и интеграционный тест конкретной границы. Например, запись
кадра проверяется через `test/connector/send_frame_boundary_work_tracking_test.dart`,
получение очереди — `test/connector/queued_message_work_tracking_test.dart`, сохранение —
`test/storage/history_persistence_work_tracking_test.dart`.
Найти актуальные имена остальных файлов:

```powershell
rg --files test | rg '(background_work|work_tracking|reconnect_power_baseline)'
```

Проверять успешное завершение, ошибку, отмену, внешний timeout при незавершённом исходном
Future, ранний ответ при незавершённой записи, закрытие реестра и поздний callback старой
сессии. Одна законченная операция не должна освобождать другую. Пассивная пауза retry
и активное исполнение проверяются раздельно. Контракт: [учёт работы](background-activity.md).

## На устройстве

Сравнивать одинаковые сценарии с «Выключено» и выбранной настройкой: foreground,
свёрнутое приложение, выключенный экран; отдельно BLE и TCP. Проверять приём и отправку,
повторы/поздний ACK, сохранение истории и изображений, уведомления, reconnect и ручную
отмену, возврат в приложение. Для BLE priority выполнить reconnect после смены режима.
Для CPU-политики проверить нативное применение и восстановление worker по профильному
руководству; для Wi-Fi — задержки и устойчивость TCP при выключенном экране.

Фиксировать устройство, версию ОС, транспорт, профиль, длительность и нагрузку.
Синтетические тесты подтверждают логику и границы Future, но не фактический сон CPU,
доставку уведомления ОС или экономию батареи. Тайминги UI измерять через DevTools на
устройстве; сравнение производительности проводить одним корпусом до и после.
