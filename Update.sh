#!/bin/bash

set -e
# set -x

cd "$(dirname "$0")"

DEB_DIR="./debs"

if [ ! -d "$DEB_DIR" ]; then
  echo "Error: Directory $DEB_DIR does not exist."
  exit 1
fi

# ls -lh "$DEB_DIR"

rm -f Packages Packages.*

dpkg-scanpackages --multiversion "$DEB_DIR" >> Packages

cat Packages | xz > Packages.xz
cat Packages | bzip2 > Packages.bz2
cat Packages | zstd > Packages.zst

apt-ftparchive \
-o APT::FTPArchive::Release::Origin="0x340c Repo" \
-o APT::FTPArchive::Release::Label="0x340c Repo" \
-o APT::FTPArchive::Release::Suite="stable" \
-o APT::FTPArchive::Release::Version="1.0" \
-o APT::FTPArchive::Release::Codename="0x340c" \
-o APT::FTPArchive::Release::Architectures="iphoneos-arm iphoneos-arm64 iphoneos-arm64e" \
-o APT::FTPArchive::Release::Components="main" \
-o APT::FTPArchive::Release::Description="0x340c opens the repository for sharing" \
release . > Release

# git add .
# git commit -s -m "sync repo"
# git push