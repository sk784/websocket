# WebSocket — Flutter (Clean Architecture + Cubit)

Демо живого WebSocket-соединения: подключение, поток входящих сообщений в
`ListView`, отправка, индикатор состояния и **авто-reconnect с экспоненциальной
задержкой**. Сделано как пет-проект под собеседования (real-time: чаты,
котировки, статусы платежей).

## Что показывает

- **Двунаправленный канал** поверх одного TCP вместо REST «запрос-ответ».
- **Reconnect с backoff** — пауза 1 → 2 → 4 → 8 … до 32 с, сбрасывается при
  успешном подключении. Проверяется выключением/включением интернета.
- **Heartbeat (ping)** — периодический application-level ping, чтобы канал не
  «уснул» и чтобы быстро задетектить молча умершее соединение.
- **Чистка ресурсов** — таймеры, подписка на стрим и контроллеры гасятся в
  `dispose`/`close` (типичный источник утечек на WebSocket).

## Эндпоинты (переключаются в шапке)

| Сервер | URI | Особенность |
|---|---|---|
| **Binance BTC/USDT** | `wss://stream.binance.com:9443/ws/btcusdt@trade` | Без ключей, сам шлёт поток сделок — видно, что входящие данные ложатся на `Stream` |
| **Echo** | `wss://echo.websocket.org` | Возвращает отправленное — проверка кнопки «Отправить» и round-trip |

> Для Binance heartbeat — это валидный служебный запрос `LIST_SUBSCRIPTIONS`,
> а не сырой `ping`: на мусор Binance закрыл бы соединение. Деталь из реальной
> практики.

## Архитектура (Clean Architecture)

Структура повторяет `kpi_drive_test`: domain ← data → presentation, DI на
`get_it`/`injectable`, иммутабельные модели/состояния на `freezed`.

```
lib/
├── domain/                      # контракты и модели, без зависимостей от Flutter/сети
│   ├── model/
│   │   ├── connection_status.dart
│   │   ├── ws_endpoint.dart
│   │   └── ws_message.dart
│   └── repository/
│       └── ws_repository.dart   # abstract interface — транспорт в терминах домена
├── data/
│   ├── remote/
│   │   └── ws_client.dart       # web_socket_channel: reconnect + heartbeat + cleanup
│   └── repository/
│       └── ws_repository_impl.dart  # сырой текст → WsMessage
├── presentation/
│   ├── ws_cubit.dart            # состояние экрана, лог, ограничение в 200 сообщений
│   ├── ws_state.dart            # freezed-состояние
│   ├── ws_screen.dart
│   └── widget/                  # статус, строка лога, поле ввода
├── injectable/                  # configureDependencies()
└── utils/colors.dart
```

Поток данных: `WsClient` (сокет) → `WsRepositoryImpl` (маппинг в домен) →
`WsCubit` (состояние) → UI. UI знает только про `WsRepository`-интерфейс, не про
`web_socket_channel`.

## Запуск

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs   # freezed + injectable
flutter run
flutter test                                                # юнит-тесты на Cubit
```

После подключения к Binance сообщения о сделках пойдут сразу. Чтобы увидеть
reconnect — выключи и включи интернет: индикатор переключится на
«Переподключаюсь…», затем обратно на «Подключено».
