# Next steps after workstation setup

## 1. Confirm the environment

```bash
uname -m
git -C ~/Legacy-iOS-Kit status --short --branch
ls -lh ~/Downloads/*Plume* ~/Downloads/*plume* 2>/dev/null
```

The Linux host should report `x86_64`. The iPad's 32-bit architecture does not determine the Linux computer's architecture.

## 2. Inspect the PlumeImpactor archive

The installer downloads the Linux x86_64 archive for the pinned upstream release into `~/Downloads`. List its contents before extracting:

```bash
cd ~/Downloads
for f in *linux*x86_64*.tar.gz *Linux*x86_64*.tar.gz; do
  [ -f "$f" ] && { echo "=== $f ==="; tar -tzf "$f"; }
done
```

Then extract to a separate directory (do not replace Legacy iOS Kit's helper yet):

```bash
mkdir -p ~/PlumeImpactor-patched
tar -xzf ~/Downloads/ARCHIVE_NAME.tar.gz -C ~/PlumeImpactor-patched
find ~/PlumeImpactor-patched -maxdepth 3 -type f -print
```

Replace `ARCHIVE_NAME.tar.gz` with the actual downloaded filename. Check the upstream release notes and executable's own help/version output. Do not assume the fork is a drop-in replacement for the Legacy iOS Kit-bundled executable.

## 3. Read the current upstream sideload instructions

Legacy iOS Kit changes over time. Use its own menu and current wiki:
- https://github.com/LukeZGD/Legacy-iOS-Kit
- https://github.com/LukeZGD/Legacy-iOS-Kit/wiki/Jailbreaking

Do not rely on old menu numbers or commands copied from previous sessions.

## 4. EverPwnage setup on the iPad

- Verify the iPad is still A1396 / iPad2,2 and iOS 9.3.5.
- Obtain the EverPwnage IPA from the official releases page: https://github.com/LukeZGD/EverPwnage/releases
- Sideload it using the current Legacy iOS Kit instructions.
- In EverPwnage, keep **Install Untether** enabled. Upstream documents iocaste as the untether for iOS 9.3.5–9.3.6.
- Follow the app's on-device instructions and allow the device to complete its process. Do not interrupt power during installation.
- Verify the result by rebooting only after the app reports success and checking that the jailbreak remains available without reopening the sideloaded app.

## 5. Apple sign-in errors

If PlumeImpactor returns HTTP 503 from Apple's `gsa.apple.com/grandslam/gsservice2`, record the full error and the PlumeImpactor version. HTTP 503 is a service response; it does not establish that the password is incorrect. Do not store Apple credentials in this repo or paste them into chat.

## 6. Troubleshooting bundle

Collect diagnostics without including credentials:

```bash
uname -a
lsb_release -a 2>/dev/null || cat /etc/os-release
file ~/Legacy-iOS-Kit/saved/plumesign-Linux-x86 2>/dev/null || true
find ~/PlumeImpactor-patched -maxdepth 3 -type f -exec file {} \; 2>/dev/null
```

Do not post logs containing Apple IDs, session tokens, app-specific passwords, or other secrets.
