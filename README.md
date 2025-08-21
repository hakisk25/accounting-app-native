# Accounting App (Native Wrapper)

React Native (Expo) app that wraps the Accounting Web App in a fullscreen WebView.

## What this is
- **Native app** loads that URL in a WebView so you can publish to iOS/Android.

---

## Prerequisites
- Node.js and npm
- Expo Go app on your phone (iOS/Android)
- For corporate networks, you may need to force npm to use the public registry

```bash
npm config get registry
# if it's not npmjs, use per-command override:
npm install --registry=https://registry.npmjs.org/
```

---

---

## 1) Install & Run
```bash
npm install --registry=https://registry.npmjs.org/
npm start
```
- Press `i` for iOS simulator, `a` for Android emulator, or scan the QR with Expo Go.

---

## Fix “Expo version is older/newer”
If you see a version mismatch warning, update to the latest Expo SDK:
```bash
npx expo install expo@latest
# then re-run
npm start
```

---

## Release Builds (optional)
Use EAS (Expo Application Services):
```bash
npm install -g eas-cli --registry=https://registry.npmjs.org/
eas login
eas build:configure
eas build -p ios   # or: eas build -p android
```
See: https://docs.expo.dev/build/introduction/
