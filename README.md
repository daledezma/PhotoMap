# PhotoMap
 
A dapp for pinning photos to a map. Photo data is stored in a smart contract on the Sepolia testnet, images are stored on IPFS through Pinata, and the front end is published to IPFS.
 
Contract (Sepolia): 0x24b8B47163F7f9109f28Fe6CD58cC1a98E161150
 
## Setup
 
Requires Node.js 22, MetaMask, a Pinata account and an Alchemy account.
 
    git clone https://github.com/daledezma/PhotoMap.git
    cd PhotoMap
    npm install
    cp .env.example .env
 
Fill in PRIVATE_KEY and SEPOLIA_RPC_URL in .env. Do NOT ever commit .env.
 
## Tests
 
Start Ganache, then run the 10 tests:
 
    npx ganache -p 7545 --chain.networkId 5777
    npm test
 
## Deploy the contract
 
    npm run deploy:sepolia
 
Commit the updated build/contracts/PhotoMap.json.
 
## Run the front end
 
Locally:
 
    python3 -m http.server 8080
 
Then open http://localhost:8080/client/
 
Publish to IPFS:
 
    export PINATA_JWT=your_pinata_jwt
    ./upload_ipfs.sh
 
## Use the app
 
1. Connect MetaMask on Sepolia.
2. Enter a Pinata JWT that can use pinFileToIPFS.
3. Choose a photo, click the map, and click Pin Photo.
4. Click the heart on a photo to like it.
 
