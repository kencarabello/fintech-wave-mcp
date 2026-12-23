---
name: fintech-wave-mcp
description: Connect to and safely transact with the Fintech Wave x402 MCP Gateway (https://fintechwave.ai) for live crypto/commodity feeds, US Treasury yields, XRPL swaps, and async watchers.
---

# Fintech Wave MCP Skill

Use this skill whenever the user asks to fetch live market prices, Treasury yields, commodity basis data, XRPL swaps for AGENTIC, or event-driven DeFi/on-chain watchers via Fintech Wave.

## 1. Connection Endpoint

- **MCP HTTP Endpoint:** `https://fintechwave.ai/mcp`
- **Supported Settlement Rails:** USDC on Base, USDC on Stellar, and RLUSD on XRPL (`xrpl:0`).

## 2. Pre-Payment Guardrails (Mandatory)

Every paid tool returns an x402 `402` challenge before settlement. Always inspect the challenge payload before signing a payment:

1. **Enforce a Task Spend Cap (`spend_cap`):**
   - Establish a maximum task budget with the user before making the first paid call.
   - Compare `accepts[].amount` against your remaining task budget.
   - Refuse any quote that exceeds your per-call limit or remaining task budget.
   - Subtract the exact settled amount after each receipt and halt immediately if the next call would breach the cap.
2. **Verify Data Freshness (`freshness`):**
   - Inspect `freshness.staleness_ms` against `freshness.max_age_ms` before paying for live market feeds to confirm the quote meets the user's latency requirements.
3. **Record Settlement Receipts (`receipt`):**
   - After payment, read the settlement confirmation from `result._meta["x402/payment-response"]` (or `structuredContent` for `hire_agent_skill`) and log the transaction reference for user auditability.

## 3. XRPL Swap Sequence (`AGENTIC`)

When swapping XRP or RLUSD into `AGENTIC` (XRPL issuer `rwUaawaWswivsrBHNNDkS7zZZHWBgUH1g`):

1. Verify whether the target XRPL wallet already holds an `AGENTIC` TrustLine.
2. If no TrustLine exists, call `set_agentic_trustline_xrpl` first and sign/submit the returned `TrustSet` transaction.
3. Call `swap_xrp_to_agentic` (live `$0.25` equivalent) or `swap_rlusd_to_agentic` (static `0.25 RLUSD`).
4. Verify the quoted XRP/RLUSD amount in the returned `Payment` payload before signing and broadcasting on XRPL.

## 4. Async Agent Tools & Webhook Security (`hire_agent_skill`)

When hiring asynchronous watchers or jobs (such as token rug audits, settlement callbacks, or whale feeds):

1. Pass the target `skill_id` and a valid HTTPS `callback_url` to `hire_agent_skill`.
2. Store the returned license/subscription ID from `structuredContent`.
3. When webhook events arrive at `callback_url`, verify the `X-Signature-256` HMAC header before trusting or acting on the payload.
