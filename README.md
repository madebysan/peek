<p><img src="assets/app-icon.png" width="128" height="128" alt="Peek app icon"></p>

<h1>Peek</h1>

<p>A digital privacy screen for Mac.<br>
It blurs everything except a clear circle around your cursor.</p>

<p><strong>Version 1.3</strong> · macOS 13+ · Apple Silicon & Intel</p>

<p>
  <img src="https://img.shields.io/badge/Swift-f05138" alt="Swift">
  <img src="https://img.shields.io/badge/AppKit-0066cc" alt="AppKit">
  <img src="https://img.shields.io/badge/macOS-000000" alt="macOS">
</p>

<p><a href="https://apps.apple.com/us/app/peek-screen-privacy/id6800797352?mt=12">Download Peek on the Mac App Store</a></p>

![Peek blurring the screen with a clear circle following the cursor](assets/peek-preview.gif)

Peek is a menu bar app for working in coffee shops, trains or anywhere someone sits next to you.

- Only the area around your cursor stays readable.
- Clicks pass straight through to whatever is underneath.
- Toggle it with `⌥⌘P`, or a shortcut you pick.

## How it works

Turn Peek on from the menu bar icon or the shortcut. Choose Light Blur, Dark Blur or Blackout, how strong it is, and a circle size from 100 to 1200 px; the circle follows your cursor with no lag. Settings opens with `Cmd ,`. Every shortcut and menu item is in [docs/how-it-works.md](docs/how-it-works.md).

## Privacy

Peek collects and sends nothing, and it doesn't need Accessibility, Input Monitoring or Screen Recording permission. See the [privacy policy](PRIVACY.md).

## Limits

Peek is for nearby eyes, not a security control. How screenshots, recordings, screen sharing, AirPlay and Sidecar see it varies by macOS version and capture method, so don't rely on it alone for sensitive information.

## Install

Get it on the [Mac App Store](https://apps.apple.com/us/app/peek-screen-privacy/id6800797352?mt=12). Help is in [SUPPORT.md](SUPPORT.md).

### Build locally

Open the included `Peek.xcodeproj`, select Peek and run the Debug configuration on your Mac. Or run `./build-app.sh` with Xcode installed. It builds a locally signed copy in `.build/local/Build/Products/Debug/`. No Developer ID or notarization profile is needed. See [release packaging](docs/how-it-works.md#release-packaging) for distribution.

---

[MIT](LICENSE)

Made by [santiagoalonso.com](https://santiagoalonso.com)
