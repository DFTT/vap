#!/bin/sh
set -eu

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 /path/to/vap-assets-v1.tar.gz" >&2
    exit 2
fi

repo_root=$(CDPATH='' cd -- "$(dirname -- "$0")/.." && pwd)
archive=$1
archive_hash=$(shasum -a 256 < "$archive")
expected_hash=f83a50f0c4fc68c8cc6e01e459cd730772e0c4eb0e800b6387ecc814e77abf8d
if [ "${archive_hash%% *}" != "$expected_hash" ]; then
    echo "Asset archive checksum does not match vap-assets-v1.tar.gz." >&2
    exit 1
fi

tar -xzf "$archive" -C "$repo_root"
