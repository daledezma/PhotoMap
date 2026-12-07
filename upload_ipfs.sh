#!/bin/bash
# Deploy the PhotoMap UI to IPFS via Pinata (adapted from the course upload_ipfs.sh)
set -euo pipefail

BUILD_DIR="dist"

if [ -z "${PINATA_JWT:-}" ]; then
    echo "PINATA_JWT is not configured."
    exit 1
fi

# 1. Package the static site. Keep the repo layout because app.js
#    loads ../build/contracts/PhotoMap.json (ABI + Sepolia address).
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR/client" "$BUILD_DIR/build/contracts"
cp client/index.html client/app.js "$BUILD_DIR/client/"
cp build/contracts/PhotoMap.json "$BUILD_DIR/build/contracts/"
# Root page just forwards to the app
cat > "$BUILD_DIR/index.html" <<'HTML'
<!DOCTYPE html>
<html><head><meta charset="utf-8"><meta http-equiv="refresh" content="0; url=client/"><title>PhotoMap</title></head>
<body><a href="client/">Open PhotoMap</a></body></html>
HTML

grep -q '"11155111"' "$BUILD_DIR/build/contracts/PhotoMap.json" \
    || { echo "No Sepolia deployment in PhotoMap.json. Run npm run deploy:sepolia first."; exit 1; }

# 2. Upload the folder to Pinata
FILES=()
while IFS= read -r -d '' file; do
    relative="${file#"$BUILD_DIR"/}"
    FILES+=( -F "file=@${file};filename=website/${relative}" )
done < <(find "$BUILD_DIR" -type f -print0)

echo "Uploading PhotoMap UI to Pinata..."

RESPONSE=$(curl --fail-with-body --silent --show-error \
    -X POST \
    "https://api.pinata.cloud/pinning/pinFileToIPFS" \
    -H "Authorization: Bearer $PINATA_JWT" \
    "${FILES[@]}" \
    -F 'pinataMetadata={"name":"PhotoMap-UI"}' \
    -F 'pinataOptions={"cidVersion":1}')

echo "$RESPONSE" | jq .

CID=$(echo "$RESPONSE" | jq -er '.IpfsHash')

echo ""
echo "Upload successful!"
echo "CID: $CID"
echo "Application URL:"
echo "https://ipfs.io/ipfs/$CID/client/"

