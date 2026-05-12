# Installing Java ADT Trainer on Your Personal iPhone

This project is a native SwiftUI iOS app, so the normal way to use it on your own iPhone is to build it with Xcode on a Mac and install it directly to your device. In Xcode, the project and scheme are named `JavaADTTrainer`, while the installed app appears on the phone as **Java ADT Trainer**.

## What You Need

- A Mac
- Xcode installed from the Mac App Store
- An iPhone running iOS 17 or newer
- A Lightning or USB-C cable, or wireless device pairing in Xcode
- An Apple ID signed into Xcode

## Step-by-Step

1. Download or clone this repository to your Mac.
2. Open `JavaADTTrainer.xcodeproj` in Xcode, or open the project file from Finder.
3. Wait for Xcode to finish loading the project.
4. Connect your iPhone to your Mac.
5. If your iPhone asks whether to trust the computer, tap **Trust**.
6. In Xcode, select the **JavaADTTrainer** scheme.
7. In the device selector near the Run button, choose your physical iPhone instead of a simulator.
8. In the project navigator, click the top-level **JavaADTTrainer** project.
9. Under **Targets**, select **JavaADTTrainer**.
10. Open the **Signing & Capabilities** tab.
11. Sign in with your Apple ID in Xcode if you have not already.
12. Set **Team** to your personal Apple account.
13. Keep signing set to **Automatically manage signing**.
14. If Xcode reports that the bundle identifier is not unique, change it from `com.example.JavaADTTrainer` to something unique such as `com.yourname.JavaADTTrainer`.
15. Press the **Run** button.
16. If Xcode prompts you to enable Developer Mode on the iPhone, follow the on-screen steps and reconnect the device if needed.
17. After the app installs, unlock your iPhone and look for **Java ADT Trainer**.
18. If iOS blocks the app the first time, go to **Settings > Privacy & Security** and approve Developer Mode if requested.
19. Open the app on your iPhone and start using it.

## If the App Will Not Open

Try these checks:

- Make sure your iPhone is on iOS 17 or newer.
- Confirm your Apple ID is selected as the signing team in Xcode.
- Make sure the bundle identifier is unique.
- Rebuild after accepting any signing prompts in Xcode.
- Disconnect and reconnect the iPhone, then run again.

## Important Notes

- This repository is set up for automatic signing, but the development team is blank by default, so you must choose your own Apple account in Xcode.
- The current deployment target is iOS 17.0, so older iPhones or older iOS versions will not run this build without project changes.
- With a free Apple Developer account, apps installed this way may need to be reinstalled periodically.
- If you want a simpler install flow in the future, the project owner would need to distribute builds through TestFlight or the App Store.
