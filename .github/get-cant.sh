#!/bin/sh
# Puts `cant` on PATH for the rest of the job, built from cantainer commit $CANTAINER_REF and
# installed as setup-cant installs a release: into a directory only root can write, with the
# AppArmor profile Ubuntu needs for the sandbox's namespaces. Once the cant you need is released,
# use `uses: cantainer/setup-cant@v0` instead.
set -eu
src="$RUNNER_TEMP/cantainer"
git clone --quiet https://github.com/cantainer/cantainer "$src"
git -C "$src" -c advice.detachedHead=false checkout --quiet "$CANTAINER_REF"
(cd "$src" && cargo build --release --locked -p cantainer)
sudo install -d -m 0755 -o root -g root /usr/lib/cantainer /usr/lib/cantainer/bin
sudo "$src/target/release/cant" install --system --dir /usr/lib/cantainer/bin --force
/usr/lib/cantainer/bin/cant --version
echo /usr/lib/cantainer/bin >> "$GITHUB_PATH"
