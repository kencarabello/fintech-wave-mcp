#!/usr/bin/env bash
set -euo pipefail

# Inspects the pre-payment x402 challenge (quote, freshness TTL, spend_cap, and receipt path)
curl -sS -X POST 'https://fintechwave.ai/mcp' \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json, text/event-stream' \
  --data '{
    "jsonrpc": "2.0",
    "id": 1,
    "method": "tools/call",
    "params": {
      "name": "get_xrp_live_price",
      "arguments": {}
    }
  }'
