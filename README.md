# Bitcoin Node Status Script

```bash
sudo apt install jq watch -y
```

## Usage

```bash
wget -O nodestatus.sh https://raw.githubusercontent.com/notoshi404/nodestatus_script/refs/heads/master/nodestatus.sh
```

```bash
chmod +x nodestatus.sh
```

```bash
./nodestatus.sh
```

## Example Output

```
Mon Aug 25 10:30:00 UTC 2025
Chain Status
--------------------------------------------
Height:      850123
Progress:    100.00%
Headers:     850123
Node:        mainnet
Mempool
--------------------------------------------
Txs:         1234
Usage:       567890 bytes
Bytes:       567890 bytes
Fee min/max: min 10 max 150 sats/vB
Peers: 10 connected
```
