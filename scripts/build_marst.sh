#!/bin/bash
# Download, verify and build GNU MARST (Algol 60 -> C translator) into ~/projects/testai/tools/marst
set -euo pipefail
cd ~/projects/testai/downloads && mkdir -p marst && cd marst
V=2.8
wget -q -N https://ftp.gnu.org/gnu/marst/marst-$V.tar.gz https://ftp.gnu.org/gnu/marst/marst-$V.tar.gz.sig
sha256sum marst-$V.tar.gz
if command -v gpg >/dev/null; then
  wget -q -N https://ftp.gnu.org/gnu/gnu-keyring.gpg
  gpg --no-default-keyring --keyring ./gnu-keyring.gpg --verify marst-$V.tar.gz.sig marst-$V.tar.gz 2>&1 | grep -E "Good signature|BAD|key ID|using" || true
fi
rm -rf marst-$V && tar xzf marst-$V.tar.gz && cd marst-$V
./configure --prefix=$HOME/projects/testai/tools/marst > ../configure.log 2>&1
make -j8 > ../make.log 2>&1
make install > ../install.log 2>&1
ls $HOME/projects/testai/tools/marst/bin $HOME/projects/testai/tools/marst/lib
echo BUILD_OK
