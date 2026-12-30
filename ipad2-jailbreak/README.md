# iPad 2 (A1396) iOS 9.3.5 jailbreak workstation setup

This folder documents and prepares a Linux Mint/Ubuntu workstation for the iPad 2 GSM (A1396 / iPad2,2) on iOS 9.3.5.

> **Important:** This repository does not contain jailbreak binaries, Apple credentials, certificates, or firmware. It downloads tools from their upstream projects. Review the upstream release pages before running downloaded software. Jailbreaking is at your own risk.

## Target and intended method

- Device: iPad 2 GSM, model A1396 / iPad2,2 (32-bit A5)
- Firmware: iOS 9.3.5
- Intended jailbreak: [EverPwnage](https://github.com/LukeZGD/EverPwnage)
- Untether for iOS 9.3.5–9.3.6: **iocaste**. In EverPwnage, leave **Install Untether** enabled (default) if the goal is an untethered jailbreak.
- Linux sideloading path: [Legacy iOS Kit](https://github.com/LukeZGD/Legacy-iOS-Kit)
- PlumeImpactor patched fork: [bitxeno/PlumeImpactor releases](https://github.com/bitxeno/PlumeImpactor/releases)

EverPwnage's upstream README lists iPad 2 among supported A5 devices and says iOS 9.3.5–9.3.6 uses iocaste. It also says Linux/macOS users can sideload the IPA with Legacy iOS Kit. Read the upstream instructions before proceeding.

## Start over on a fresh Linux Mint/Ubuntu install

1. Download this repository's branch or clone it:
   ```bash
   git clone --branch ipad2-jailbreak-setup https://github.com/dicedice30/WEB.git
   cd WEB/ipad2-jailbreak
   ```
2. Run the setup script:
   ```bash
   chmod +x install.sh
   ./install.sh
   ```
3. The script installs basic Linux packages, clones/updates Legacy iOS Kit into `~/Legacy-iOS-Kit`, and downloads the pinned PlumeImpactor Linux x86_64 release archive into `~/Downloads`. It does **not** enter Apple credentials, sideload an IPA, jailbreak the iPad, alter the iPad, or overwrite Legacy iOS Kit's bundled PlumeSign.
4. Read `NEXT-STEPS.md` for the manual steps and safety checks.

## Important cautions

- Your iPad does not need to be signed into an Apple Account for the jailbreak process. PlumeImpactor/Apple authentication on the Linux computer may request Apple Account credentials. Never put credentials in this repository, a shell script, or a GitHub issue.
- An Apple authentication HTTP 503 is a server/client response, not proof that the password is wrong. Do not repeatedly change your password in response to that error.
- Do not disable **Install Untether** if you want the untethered result.
- Do not restore, downgrade, or erase the iPad as part of this setup. This project assumes it remains on iOS 9.3.5.
- Keep the original Legacy iOS Kit PlumeSign executable intact until compatibility of any replacement has been confirmed.
- Do not run random binaries as root. The installer uses sudo only for package installation.

## Upstream references

- [EverPwnage README](https://github.com/LukeZGD/EverPwnage)
- [EverPwnage releases](https://github.com/LukeZGD/EverPwnage/releases)
- [Legacy iOS Kit](https://github.com/LukeZGD/Legacy-iOS-Kit)
- [Legacy iOS Kit jailbreak guide](https://github.com/LukeZGD/Legacy-iOS-Kit/wiki/Jailbreaking)
- [PlumeImpactor patched releases](https://github.com/bitxeno/PlumeImpactor/releases)
- [iocaste project](https://github.com/staturnzz/iocaste)

## Recovery

If the laptop or live USB session is lost, repeat the clone and install steps above. Keep a copy of this repository somewhere persistent (or bookmark the GitHub branch). The setup script is safe to re-run: it updates the Legacy iOS Kit checkout and re-downloads the pinned PlumeImpactor release archive.
