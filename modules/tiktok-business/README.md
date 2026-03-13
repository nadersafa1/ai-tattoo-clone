# TikTok Business SDK - Expo Module

Local Expo module wrapping the [TikTok Business SDK](https://github.com/tiktok/tiktok-business-ios-sdk) for ad tracking and conversion events.

## Setup

### 1. Environment variables

Add to `.env.local`:

```
EXPO_PUBLIC_TIKTOK_APP_ID=your_app_id
EXPO_PUBLIC_TIKTOK_TT_APP_ID=your_tiktok_app_id
```

Both IDs come from **TikTok Ads Manager > Events Manager > App Events**. They are NOT your iOS bundle ID.

### 2. Prebuild

```bash
npx expo prebuild --clean
```

The podspec and build.gradle handle native dependencies automatically -- no config plugin needed.

## API

### `initialize(config)`

```typescript
import TiktokBusiness from "@/modules/tiktok-business";

await TiktokBusiness.initialize({
  appId: "6751748193",        // From TikTok Events Manager
  tiktokAppId: "76131839...", // From TikTok Events Manager
  debugMode: __DEV__,         // Enables debug logging + test event code
});
```

Returns `Promise<boolean>` -- `true` if SDK initialized successfully.

### `trackEvent(eventName, params)`

```typescript
await TiktokBusiness.trackEvent("CompletePayment", {
  value: 9.99,
  currency: "USD",
});
```

Standard event names: `LaunchApp`, `InstallApp`, `ViewContent`, `AddToCart`, `InitiateCheckout`, `CompletePayment`, `Subscribe`, `Search`, `AddToWishlist`.

### `getTestEventCode()`

```typescript
const code = TiktokBusiness.getTestEventCode();
```

Returns the auto-generated test event code (only available when `debugMode: true`).

## Auto-tracked events

Once initialized, the SDK automatically tracks:

- **InstallApp** -- first app launch
- **LaunchApp** -- every app open
- **2DRetention** -- app opened the day after install
- **Purchase** -- via App Store / Google Play billing

## Integration example

In `_layout.tsx`, initialize after ATT permission (iOS):

```typescript
useEffect(() => {
  if (Platform.OS !== "ios") return;
  (async () => {
    const { requestTrackingPermissionsAsync } = await import(
      "expo-tracking-transparency"
    );
    const { status } = await requestTrackingPermissionsAsync();
    Settings.setAdvertiserTrackingEnabled(status === "granted");

    TiktokBusiness.initialize({
      appId: process.env.EXPO_PUBLIC_TIKTOK_APP_ID!,
      tiktokAppId: process.env.EXPO_PUBLIC_TIKTOK_TT_APP_ID!,
      debugMode: __DEV__,
    });
  })();
}, []);
```

## Testing events

1. Enable `debugMode: true` in the init config
2. Open **TikTok Ads Manager > Events Manager > Test Events**
3. Select **Manual debug mode**
4. Run the app and interact with it
5. Events should appear in the "Event activity" section
6. Check Xcode console for `TikTok SDK test event code: ...` to confirm init succeeded

## Gotchas

- **`appId` is NOT your bundle ID.** Both `appId` and `tiktokAppId` are numeric IDs from TikTok Ads Manager. Using the bundle ID will fail with "Invalid appId or tiktokAppId".
- **Debug mode auto-generates the test event code.** You don't need to set one manually -- the SDK creates it when `enableDebugMode()` is called.
- **ATT first, then init.** On iOS, always request tracking permission before initializing the SDK so it can access the IDFA.
- **JS-only changes don't need a rebuild.** Changing env vars or init params just needs a Metro restart. Only native code changes (Swift/Kotlin) require `npx expo prebuild --clean`.
- **Web is a no-op.** The web export returns `false` for all methods so imports don't break universal builds.
- **Remove `debugMode` for production.** When debug mode is on, all events include a test_event_code and may be excluded from campaigns. Use `debugMode: __DEV__` to keep it automatic.
- **Test events won't verify your integration.** TikTok's "Pending Verification" status only turns to "Verified" once it receives events from a **non-debug** production build. Test mode events are excluded. ([source](https://ads.tiktok.com/help/article/how-to-generate-a-tiktok-app-id))
- **Multiple TikTok App IDs are supported.** Since SDK 1.3.1, you can pass multiple TikTok App IDs as a comma-separated string (e.g., `"id1,id2"`) if your app is linked to multiple ad accounts.

## SDK versions

- iOS: `TikTokBusinessSDK` (latest via CocoaPods, currently 1.6.0)
- Android: `com.github.tiktok:tiktok-business-android-sdk:1.6.0` (via JitPack)
