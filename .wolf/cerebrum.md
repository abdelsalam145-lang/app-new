# Cerebrum

> OpenWolf's learning memory. Updated automatically as the AI learns from interactions.
> Do not edit manually unless correcting an error.
> Last updated: 2026-05-10

## User Preferences

<!-- How the user likes things done. Code style, tools, patterns, communication. -->

## Key Learnings

- **FCM Notification Architecture:** `NotificationFcmHandler` (data layer) receives FCM messages and writes to `NotificationLocalDataSourceImpl` (in-memory, singleton). `NotificationRepositoryImpl` exposes a broadcast `Stream<List<NotificationEntity>>`. `NotificationCubit` subscribes to this stream and is provided at app-root level in `AsemaaApp.MultiBlocProvider` so all shells can read it.
- **Firebase initialization:** `Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)` called in `bootstrap.dart` before `initForFlavor`. `lib/firebase_options.dart` exists with `DefaultFirebaseOptions`. After DI is set up, call `di.sl<NotificationFcmHandler>().init()`.
- **Notification badge wiring:** All 3 shells (HomeScreen/user, TechnicianShell, ManagerShell) wrap `AppBottomNavBar` in `BlocBuilder<NotificationCubit, NotificationState>` and pass `badges: {2: state.unreadCount}` (tab index 2 = notifications). Badge is hidden when `unreadCount == 0` via the map being empty.
- **Analyzer "unused import" false positives:** When new Dart files are created mid-session, the analyzer may report imports to those files as "unused" immediately after writing. These warnings resolve once the analysis server indexes the new files. Do NOT remove these imports — they ARE used.

- **Project:** asemaa_elkoon
- **Description:** A new Flutter project.
- **Directionality pattern:** MaterialApp sets locale via LanguageCubit → TextDirection is inherited. Pattern is `Directionality.of(context)` read once in `build`. Use `CrossAxisAlignment.start`/`TextAlign.start` (auto-flip) instead of hardcoded `.end`/`.start`. For `Positioned` with directional offset use `Positioned.directional(textDirection: Directionality.of(context), end: ...)` — never `Positioned(right: ...)`.
- **custom_appbar.dart** reads `isRTL = Directionality.of(context) == TextDirection.rtl` and passes explicit `textDirection` to Row/Icon. **home_app_bar.dart** reads `dir = Directionality.of(context)` and uses `Positioned.directional(textDirection: dir, ...)`. These are the two canonical examples.
- **Technician work-form drafts:** Draft persistence uses `path_provider` plus app-owned copied media under `TechnicianWorkFormDataLocalDataSourceImpl`; keep form/domain media as `TechnicianWorkMediaEntity`, not `image_picker.XFile`.

## User Preferences

- Never show raw server error messages in snackbars. Always use localized strings from the l10n system via AppErrorMessageKey. Use `ignoreServerMessage: true` on AppException.fromDio for endpoints that might return Arabic/raw validation messages.
- Multiple file uploads: use a List<MultipartFile> as the map value with a `key[]` key — do NOT use `key[$i]` (indexed) keys and do NOT assign the key multiple times in the map (Dart map overwrites).

## Key Learnings

- **ElevatorCard title fallback:** `_resolvedTitle` getter in `card_header.dart`. Priority chain: `elevatorname` → `district` → `primaryElevatorNumber` → `city` → `'-'`. Do NOT use `address.split(',').first` — address fragments are not elevator identifiers. `district` is injected at order level by `OrderDetailsMapper` via `parsedElevator.copyWith(district: elevatorModel.district ?? orderDistrict)`.
- **ElevatorCard number selection lock:** Pass `allowNumberSelection: false` to `ElevatorCard` in profile and any read-only context to prevent the popup number picker from showing.
- **OrderElevatorEntity has a `location` field** separate from `address`. Always include it in the address fallback chain in `_mapToElevatorEntity`: `[elevator.address, elevator.location, user.address]`.

- **DeviceMetadataService — stable device ID:** Use `FlutterSecureStorage` + `Uuid().v4()` stored under key `app_unique_device_id`. Never use `device_info_plus` for the device ID — Android returns firmware build strings (SP1A.210812.016) that are not unique, and iOS `identifierForVendor` resets on reinstall.
- **DeviceMetadataService — iOS FCM token:** Must poll `getAPNSToken()` (500 ms interval, 8 s timeout) before calling `getToken()`. Calling `getToken()` before the APNs handshake returns an APNs-format hex string that Firebase rejects with `INVALID_ARGUMENT`.
- **OTP verify payload:** `device_id`, `device_type`, `fcm_token` are already wired via `DeviceMetadataService.getMetadata()` in `AuthRemoteDataSourceImpl.verifyOtp()`. Do not add them again.
- **Token-refresh lifecycle:** `NotificationFcmHandler._listenForTokenRefresh()` already re-registers the FCM token with the backend on rotation. No additional listener needed elsewhere.
- **ElevatorCard.isEditable:** Pass `isEditable: false` to hide the edit button and action buttons. In the profile, use `isEditable: !elevator.hasActiveElevator` as the best available proxy for "elevator has active order".

## Do-Not-Repeat

- [2026-05-24] **In `NotificationIconStyleResolver._resolveFromPayload`, read `notification_type` BEFORE `type`.** After `_mergeRouteData`, the nested `data.type` (e.g. `'new_order'`) wins via `putIfAbsent` and sits in `data['type']`. The top-level specific type (e.g. `'technician_rejected'`) lands in `data['notification_type']`. Reading `type ?? notification_type` means the generic type resolves first and returns the wrong icon. Always read `notification_type ?? type`.
- [2026-05-24] **`_mergeRouteData` uses `putIfAbsent` — do NOT put `status` in that loop.** The notification-level `status` (what the notification is ABOUT, e.g. "rejected") must overwrite any nested `data.status` (the order's embedded state). Keep `status` outside the `putIfAbsent` loop and assign it directly: `if (topStatus != null) merged['status'] = topStatus`.
- [2026-05-24] **In `_resolveFromPayload` candidates list, `status` must come before `type`.** By the time the candidates loop is reached, block 2 already proved `_resolveExact(rawType)` returned null, so re-checking `type` first is wasteful and means a meaningful `status` field is resolved last. Order: `[status, type, notification_type]`.
- [2026-05-24] **`technician_rejected` notification type must be in the technician case of `NotificationRecipientResolver`.** Without it the notification falls to `fallbackRole` — which is correct for a technician session but fragile for any other role, and explicitly listing it makes the intent clear.
- [2026-05-25] **In `LocalNotificationService.init()`, call `_plugin.initialize()` BEFORE `createNotificationChannel()`.** The reverse order can silently fail on Android because the plugin's Android implementation isn't ready to access Context. A failed channel registration means Android has nowhere to display FCM banners even though the manifest references the channel ID.
- [2026-05-25] **Always request POST_NOTIFICATIONS through flutter_local_notifications, not just firebase_messaging.** `FirebaseMessaging.instance.requestPermission()` does not reliably trigger the Android 13+ system dialog. Call `AndroidFlutterLocalNotificationsPlugin.requestNotificationsPermission()` explicitly. Same on iOS — `DarwinInitializationSettings()` must pass `requestAlertPermission: true, requestBadgePermission: true, requestSoundPermission: true`.
- [2026-05-25] **`LocalNotificationService.show()` must never return early on empty title/body.** Falling back to the app name + a generic body prevents the worst-case "FCM message arrived but nothing displays" symptom when the backend uses unexpected payload keys. Channel and AndroidNotificationDetails should both use `Importance.max` + `Priority.max` so banners reliably show as heads-up.
- [2026-05-31] **The backend's `/notifications` feed contains Laravel Filament admin-panel notifications (`format: filament`) that must be filtered out client-side.** Filament rows carry only UI metadata for the web dashboard (`icon: heroicon-o-...`, `iconColor`, `viewData: []`, `actions: []`) and lack `order_id` / `type`, so `NotificationRouteResolver` cannot route them. `NotificationRemoteDataSourceImpl._isMobileNotification` drops any item where `item['format']` or nested `data['format']` equals `'filament'`. Also note: the `status` field on Filament rows is a UI severity (`warning`/`success`/`danger`), NOT an order status — do not let the icon resolver treat it as one. Permanent fix is backend-side: the persisted row must include the same keys the FCM data payload sends (`order_id`, `type`, `title_ar`, `title_en`, `message_ar`, `message_en`).

- [2026-05-11] **Never set `height` in CustomFont methods or on general Text widgets.** Cairo's default line height is correct for all body/label text. EXCEPTION: button text in `CustomButton` and `TechnicianActionButton` must use `.copyWith(height: 1.0)` to vertically center text inside `ElevatedButton`/`OutlinedButton`.
- [2026-05-11] **Backend translation (Accept-Language) only applies to nested object fields** (`category.name`, `category.image`). Flat string fields like `category_name` and `service_name` returned by the tech endpoint are NOT passed through the server's localization layer. Always prefer `json['category']` when it is a Map; fall back to flat strings only as last resort. It strips line-height from every Text in the app, making all text look cramped. The Cairo button centering fix belongs only in CustomButton via `.copyWith(height: 1.0)` on the default label style — not in the shared font helpers.

<!-- Mistakes made and corrected. Each entry prevents the same mistake recurring. -->
<!-- Format: [YYYY-MM-DD] Description of what went wrong and what to do instead. -->

- [2026-05-11] Using `image_before[$i]` as repeated map keys — each assignment overwrites the previous in Dart Map. Instead, build a `List<MultipartFile>` and assign it once as `formMap['image_before[]'] = listValue`.
- [2026-05-11] `AppException.fromDio` without `ignoreServerMessage: true` passes raw server Arabic strings to the UI snackbar. Use `ignoreServerMessage: true` + appropriate `fallbackKey` for any endpoint where the server may return untranslated validation messages.
- [2026-05-20] **Elevator API uses `elevator_name` as the field key throughout** — elevator list, create, update responses all use `elevator_name`. The order details nested elevator was returning `name` (raw DB column) instead of `elevator_name`; the backend fixed this to return `elevator_name`. `OrderElevatorModel.fromJson` reads `json['elevator_name'] ?? json['name']` which handles both. Always send `elevator_name` in create/update request bodies (sending `name` as well is harmless but `elevator_name` is the canonical key).
- [2026-05-12] `path_provider_android` 2.3.x pulls in package:jni and can trigger `libdartjni.so` load failures on this project/device. Keep the override to `path_provider_android: 2.2.21` until that JNI path is verified safe.

- **App name:** عاصمة الكون (Arabic) / capital of the universe (English). The `AppConfig.appName` fields were previously missing the space ("عاصمةالكون") — corrected in all four flavors.
- **Splash clean-arch pattern:** `SplashLocalDataSource` (domain port) → `SplashLocalDataSourceImpl` (SharedPreferences + SessionGuard) → `ResolveAuthStatusUseCase` → `SplashCubit`. Screen uses `Completer<SplashAuthResult>` bridged by `BlocListener`; animation via single `AnimationController` with `Interval` curves; nav via `PageRouteBuilder(transitionDuration: Duration.zero)`.
- **Bootstrap simplification:** auth pre-resolution (onboardingSeen, isLoggedIn, initialRole) removed from `bootstrap.dart`; now resolved inside `SplashCubit.init()` on first frame.

- **Support API pattern:** `GET /support` returns `{ data: { message, numbers: [] } }`. `SupportInfo` class lives in `settings_remote_data_source.dart` and is reused across layers (repository, use case, cubit). `SupportScreen` uses `FutureBuilder` via `SettingsCubit.getSupport()` — same BlocProvider already provided on the settings route.
- **Notification role filtering:** `NotificationCubit` accepts `AuthLocalDataSource` and filters out `_managerOnlyTypes` (change_status etc.) when role == technician. Filter applied in `_filterForRole()` called on every emit. `AuthLocalDataSource` is registered as `LazySingleton` in shared DI — pass via `sl<AuthLocalDataSource>()` in `notifications_di.dart`.

## Decision Log

- **Notification tap stream design (2026-05-17):** `getInitialMessage()` fires during bootstrap before `NotificationCubit` subscribes to a broadcast stream. Solution: cache the initial payload in `NotificationFcmHandler._initialTapPayload` and expose it via `consumeInitialTapPayload()` for synchronous consumption in cubit `init()`. Background taps use a normal broadcast `_tapController`. This pattern avoids the broadcast-stream race without requiring a replay stream.
- **Notification deep-link navigation (2026-05-17):** `AsemaaApp` converted to `StatefulWidget` with `GlobalKey<NavigatorState>`. A `BlocListener<NotificationCubit>` watches `pendingNavigation` and pushes `NotificationsScreen(showBackButton: true)` onto the navigator. `clearNavigation()` is called immediately to prevent repeat fires. To add order-specific deep links, extend `_handleNotificationTap` in `asemaa_app.dart` with a `data['type']` / `data['order_id']` check.

- **Payment/invoice feature is CLIENT-SIDE ONLY (2026-06-01):** The appchat.store backend exposes NO payment, invoice, or subscription endpoints (ApiEndpoints has only auth/home/orders/elevators/service-request/technician/manager/admin/settings). The only billing-ish data is `paymentPlan` (a String label) + subscriptionStart/End + isSubscribed on OrderElevatorModel — display-only, no amounts/prices anywhere (order_details_entity has zero money fields). So real backend-linked payment is impossible app-side. Decision: built a self-contained client-side feature — user enters an amount in `PaymentAmountScreen`, pays via the official Moyasar `CreditCard` widget (`features/payment/presentation/screens/payment_checkout_screen.dart`), then a ZATCA simplified-tax-invoice PDF is generated client-side (`features/payment/data/invoice_pdf.dart`, embeds Cairo, QR via `pw.BarcodeWidget` + `core/billing/zatca_qr.dart` TLV). Moyasar key via `--dart-define=MOYASAR_PUBLISHABLE_KEY`; when unset, a simulation button completes the flow so the invoice can be previewed. Seller VAT number is 300298564600003 in `core/billing/company_info.dart` (CR/address/phone still placeholders). NOT wired to backend — no server record of payments. To make it real, PixelMind must add billing endpoints server-side.
- **Payment feature strings are hardcoded Arabic, not l10n (2026-06-01):** Deviation from the l10n convention, chosen to keep the new self-contained feature from depending on gen-l10n regeneration. Revisit if the feature ships to production (add intl_ar/intl_en keys + AppLocalizations).

<!-- Significant technical decisions with rationale. Why X was chosen over Y. -->
