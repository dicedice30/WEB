#!/usr/bin/env bash
set -Eeuo pipefail

KIT_DIR="${HOME}/Legacy-iOS-Kit"
DOWNLOAD_DIR="${HOME}/Downloads"
PLUME_TAG="v2.7.1-patch.24"
PLUME_REPO="bitxeno/PlumeImpactor"

say() { printf '\n\033[1;34m==> %s\033[0m\n' "$*"; }
die() { printf '\nERROR: %s\n' "$*" >&2; exit 1; }

[[ "$(uname -s)" == "Linux" ]] || die "This installer is for Linux Mint/Ubuntu."
ARCH="$(uname -m)"
[[ "$ARCH" == "x86_64" ]] || die "This release workflow expects an x86_64 Linux host; detected: $ARCH"

say "Installing workstation dependencies"
sudo apt-get update
sudo apt-get install -y git curl ca-certificates python3 xz-utils tar unzip usbmuxd libimobiledevice-utils

mkdir -p "$DOWNLOAD_DIR"

say "Cloning or updating Legacy iOS Kit"
if [[ -d "$KIT_DIR/.git" ]]; then
  git -C "$KIT_DIR" pull --ff-only
elif [[ -e "$KIT_DIR" ]]; then
  die "$KIT_DIR exists but is not a Git checkout. Move it aside or choose another location."
else
  git clone https://github.com/LukeZGD/Legacy-iOS-Kit.git "$KIT_DIR"
fi

say "Finding the pinned PlumeImpactor Linux x86_64 release asset"
python3 - "$PLUME_REPO" "$PLUME_TAG" "$DOWNLOAD_DIR" <<'PY'
import json, pathlib, sys, urllib.request

repo, tag, outdir = sys.argv[1:]
api = f"https://api.github.com/repos/{repo}/releases/tags/{tag}"
req = urllib.request.Request(api, headers={"Accept":"application/vnd.github+json","User-Agent":"ipad2-jailbreak-setup"})
with urllib.request.urlopen(req, timeout=30) as response:
    release = json.load(response)

assets = release.get("assets", [])
candidates = [
    a for a in assets
    if "linux" in a["name"].lower()
    and ("x86_64" in a["name"].lower() or "amd64" in a["name"].lower())
    and (a["name"].lower().endswith(".tar.gz") or a["name"].lower().endswith(".tgz"))
]
if len(candidates) != 1:
    names = "\n".join(a["name"] for a in assets) or "(no release assets listed)"
    raise SystemExit(
        f"Expected exactly one Linux x86_64 tar.gz asset for {tag}; found {len(candidates)}. "
        f"Available assets:\n{names}\nCheck the upstream release page and update the script."
    )

asset = candidates[0]
destination = pathlib.Path(outdir) / asset["name"]
download = urllib.request.Request(asset["browser_download_url"], headers={"User-Agent":"ipad2-jailbreak-setup"})
with urllib.request.urlopen(download, timeout=120) as response, destination.open("wb") as target:
    while True:
        chunk = response.read(1024 * 1024)
        if not chunk:
            break
        target.write(chunk)
print(f"Downloaded: {destination}")
print(f"Upstream release: {release.get('html_url', api)}")
print(f"Asset size (GitHub metadata): {asset.get('size', 'unknown')} bytes")
print("No checksum was assumed. Verify the asset against upstream release metadata before use.")
PY

say "Setup complete"
cat <<EOF

Legacy iOS Kit: $KIT_DIR
Downloads:       $DOWNLOAD_DIR

Next:
  1. Read the repository's NEXT-STEPS.md.
  2. Inspect the downloaded archive before extracting it:
       tar -tzf "$DOWNLOAD_DIR"/*linux*x86_64*.tar.gz
  3. Do not overwrite Legacy iOS Kit's bundled PlumeSign until compatibility is verified.

This script has not signed an IPA or modified the iPad.
EOF
