# GitHub Actions APK Build Setup

This project includes automated APK building using GitHub Actions. Every push and pull request automatically builds the APK.

## How It Works

The `.github/workflows/build_apk.yml` workflow:
1. ✅ Triggers on: push to main/master, tags (v*), and pull requests
2. ✅ Sets up Java 17 and Flutter SDK
3. ✅ Installs dependencies (`flutter pub get`)
4. ✅ Analyzes code (`flutter analyze`)
5. ✅ Runs tests (`flutter test`)
6. ✅ Builds release APK (`flutter build apk --release`)
7. ✅ Uploads APK to GitHub Artifacts
8. ✅ Creates GitHub Release when you tag a version

## Quick Start

### 1. Push Code to GitHub

```bash
# Initialize git if not already done
git init
git add .
git commit -m "Initial commit: Hardware Shop Inventory App"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/hardware-shop.git
git push -u origin main
```

### 2. Trigger an APK Build

The workflow automatically runs on every push. To track the build:

1. Go to your GitHub repository
2. Click **Actions** tab
3. Click the latest workflow run
4. Watch the build progress in real-time

### 3. Download the APK

**From Artifacts:**
1. After the workflow completes, click the workflow run
2. Scroll down to "Artifacts"
3. Download `hardware-shop-apk`
4. Extract the ZIP to get `app-release.apk`

## Creating Releases with APK

To automatically create a GitHub Release with the APK:

```bash
# Create and push a version tag
git tag v1.0.0
git push origin v1.0.0
```

The workflow will automatically:
- Build the APK
- Create a GitHub Release
- Attach the APK to the release
- You can then download from "Releases" tab

## Signing APK for Production

The unsigned APK is suitable for testing. For production distribution, follow these steps:

### Generate a Keystore

```bash
# Create a keystore for signing
keytool -genkey -v -keystore ~/.android/release-key.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias hardware_shop

# Or on Windows:
# keytool -genkey -v -keystore %USERPROFILE%\.android\release-key.jks ^
#   -keyalg RSA -keysize 2048 -validity 10000 ^
#   -alias hardware_shop
```

### Create Signing Configuration

Create `android/key.properties`:

```properties
storePassword=YOUR_STORE_PASSWORD
keyPassword=YOUR_KEY_PASSWORD
keyAlias=hardware_shop
storeFile=/home/runner/.android/release-key.jks
```

### Store Secrets in GitHub

1. Go to Repository Settings → Secrets and variables → Actions
2. Add these secrets:
   - `KEYSTORE_BASE64`: Base64 encoded keystore file
   - `KEYSTORE_PASSWORD`: Your keystore password
   - `KEY_ALIAS`: hardware_shop
   - `KEY_PASSWORD`: Your key password

### Encode Keystore to Base64

```bash
# Linux/Mac
base64 -i ~/.android/release-key.jks

# Windows PowerShell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("$env:USERPROFILE\.android\release-key.jks")) | Set-Clipboard
```

### Update Workflow to Sign APK

Add this to your workflow before building:

```yaml
      - name: Create keystore
        if: startsWith(github.ref, 'refs/tags/v')
        run: |
          echo "${{ secrets.KEYSTORE_BASE64 }}" | base64 --decode > /tmp/release-key.jks
          
      - name: Build signed APK
        if: startsWith(github.ref, 'refs/tags/v')
        run: |
          flutter build apk --release \
            --dart-define=KEYSTORE_PATH=/tmp/release-key.jks \
            --dart-define=KEYSTORE_PASSWORD=${{ secrets.KEYSTORE_PASSWORD }} \
            --dart-define=KEY_ALIAS=${{ secrets.KEY_ALIAS }} \
            --dart-define=KEY_PASSWORD=${{ secrets.KEY_PASSWORD }}
```

## Publish to Google Play

To automatically publish to Google Play Store:

1. Create a Google Play service account
2. Create a JSON key file
3. Add `GOOGLE_PLAY_KEY_FILE` secret (base64 encoded)
4. Use `r0adkll/upload-google-play` action

Example:

```yaml
      - name: Upload to Google Play
        uses: r0adkll/upload-google-play@v1
        with:
          serviceAccountJsonPlainText: ${{ secrets.GOOGLE_PLAY_KEY_FILE }}
          packageName: com.hardwareshop.inventory
          releaseFile: build/app/outputs/flutter-apk/app-release.apk
          track: internal
```

## Build Status Badge

Add this to your README.md to show build status:

```markdown
[![Build APK](https://github.com/YOUR_USERNAME/hardware-shop/actions/workflows/build_apk.yml/badge.svg)](https://github.com/YOUR_USERNAME/hardware-shop/actions/workflows/build_apk.yml)
```

## Troubleshooting

### Build Fails with "Flutter SDK not found"
- Check that `subosito/flutter-action@v2` is correctly configured
- Verify the Flutter version is available (currently 3.13.0)

### Tests Fail
- Run locally first: `flutter test`
- Fix failing tests before pushing

### APK Not Generated
- Check that `build/app/outputs/flutter-apk/app-release.apk` path is correct
- Run locally: `flutter build apk --release`

### Release Not Created
- Ensure your tag format matches: `v*` (e.g., v1.0.0)
- Check that GITHUB_TOKEN has write permissions

## Manual Local Build

To build APK locally without GitHub:

```bash
# Build unsigned APK
flutter build apk --release

# APK location: build/app/outputs/flutter-apk/app-release.apk

# Install on device
flutter install
```

## GitHub Actions Pricing

Free tier includes:
- **2000** minutes per month
- **500MB** storage
- Suitable for hobby projects

Each build takes ~5-7 minutes, so you get 300+ free builds per month.

## Monitoring Builds

### Email Notifications
- GitHub sends emails when builds fail
- Configure in Repository Settings → Notifications

### Slack Integration
- Add Slack webhook to get instant notifications
- Use `slackapi/slack-notify-action`

### Custom Notifications
- Create a workflow that sends notifications on failure

## Next Steps

1. Push this code to GitHub
2. Go to Actions tab and watch the build
3. Download the APK from artifacts
4. Install on your Android device or emulator
5. Test the app
6. Create a release tag when ready

## Commands Reference

```bash
# View workflow status
git log --oneline

# Re-run a failed workflow (via GitHub UI)
# Actions > Your Workflow > Run

# View workflow logs
# Actions > Click workflow run > See logs

# Build locally for testing
flutter build apk --release

# Install APK on device
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

## Documentation Links

- [GitHub Actions Docs](https://docs.github.com/en/actions)
- [Flutter CI/CD](https://docs.flutter.dev/deployment/cd)
- [Flutter Google Play Deployment](https://docs.flutter.dev/deployment/android)
- [Signing Android APKs](https://developer.android.com/studio/publish/app-signing)

---

**Happy building!** 🚀
