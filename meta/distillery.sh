#!/bin/bash

VERSION="1.11.3"
ARCH="linux-amd64"
PACKAGE_NAME="distillery"
REPOSITORY_URL="https://github.com/ekristen/${PACKAGE_NAME}"
ARCHIVE_FILE="${PACKAGE_NAME}-v${VERSION}-${ARCH}.tar.gz"
ARCHIVE_URL="${REPOSITORY_URL}/releases/download/v${VERSION}/${ARCHIVE_FILE}"
CHECKSUM="043ae3ffc018be9896ace5f968d9427d99debf7387797c541f0c54ffdfe1a395"

OLD_PWD=$(pwd)

# Create a temporary directory for the installation process
TEMP_DIR=$(mktemp -d)
cd "$TEMP_DIR"

# Download the archive and verify its integrity
curl -fsSL "${ARCHIVE_URL}" -o "${ARCHIVE_FILE}" || { echo "Failed to download ${ARCHIVE_URL}"; exit 1; }
echo "${CHECKSUM}  ${ARCHIVE_FILE}" | sha256sum -c || { echo "Checksum verification failed for ${ARCHIVE_FILE}"; exit 1; }
tar -xzf ${ARCHIVE_FILE} dist || { echo "Failed to extract ${ARCHIVE_FILE}"; exit 1; }
chmod +x dist

# Install the binary
./dist install ekristen/${PACKAGE_NAME}@${VERSION}

# Restore the original working directory and clean up
cd "$OLD_PWD"
rm -rf "$TEMP_DIR"

