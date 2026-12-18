# Android App Links Setup (`linksfare.app`)

1. Host `web/.well-known/assetlinks.json` at:
   `https://linksfare.app/.well-known/assetlinks.json` (HTTP 200, `application/json`, no auth redirect).
2. Replace `com.linksfare.app` if your Android `applicationId` differs.
3. Replace `REPLACE_WITH_RELEASE_KEYSTORE_SHA256_FINGERPRINT` with your signing key's SHA-256 fingerprint (colon-separated uppercase hex).
4. In `android/app/src/main/AndroidManifest.xml`, add an `intent-filter` on your main `<activity>`:
   - `ACTION_VIEW`, `CATEGORY_DEFAULT`, `CATEGORY_BROWSABLE`
   - `<data android:scheme="https" android:host="linksfare.app" android:pathPrefix="/l/" />`
   - `android:autoVerify="true"`
