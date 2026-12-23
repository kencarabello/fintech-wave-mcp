# Fintech Wave MCP Gateway

Starter guide, client config, and installable `SKILL.md` playbook for connecting autonomous AI agents to the [Fintech Wave MCP Gateway](https://fintechwave.ai).

Access pay-per-call market data, US Treasury yields, commodity signals, XRPL swaps, and async watchers settled natively via **x402** in USDC (Base/Stellar) and RLUSD (XRPL)—no API keys or monthly subscriptions required.

## Quickstart

Drop this configuration into **Claude Desktop**, **Cursor**, **Windsurf**, or any HTTP-capable MCP client (also saved in [`mcp.json`](./mcp.json)):

```json
{
  "mcpServers": {
    "fintech-wave": {
      "type": "http",
      "url": "https://fintechwave.ai/mcp"
    }
  }
}
```

## Verify Pre-Payment Guarantees (`402` Challenge)

Before an agent spends a cent, `POST https://fintechwave.ai/mcp` returns machine-readable metadata inside the x402 payment challenge:

- **`accepts`**: Exact per-call quote, asset contract/issuer, and destination address.
- **`freshness`**: Data cadence (`max_age_ms`, `poll_ms`, `fetched_at`, `staleness_ms`).
- **`spend_cap`**: `hard_cap: true` with explicit task budget loop-prevention rules.
- **`receipt`**: Settlement proof path (`result._meta["x402/payment-response"]` or `structuredContent`).

Run [`examples/check-xrp-price.sh`](./examples/check-xrp-price.sh) to inspect a live quote in your terminal.

## Available Tool Categories

Browse live system health and full tool schemas at [fintechwave.ai](https://fintechwave.ai) and [fintechwave.ai/mcp-gateway/agent-tools](https://fintechwave.ai):

- **Live Market & Commodity Feeds (`$0.01` USDC / `0.01` RLUSD):** Spot/AMM prices for XRP, XLM, and AGENTIC (`get_xrp_live_price`, `get_xlm_live_price`, `get_agentic_live_price`), plus cross-venue basis and inventory feeds for gold, silver, copper, crude oil, and natural gas.
- **US Rates & Yield Curves (`$0.01` USDC on Base):** 4-week to 52-week T-Bill spreads (`get_tbill_yield_spread`) and 2Y/10Y/30Y duration signals (`get_treasury_duration_signals`).
- **XRPL Execution (`0.01` RLUSD / network fee):** TrustLine setup (`set_agentic_trustline_xrpl`) and live swap payload generation (`swap_xrp_to_agentic`, `swap_rlusd_to_agentic`).
- **Async Agent Tools & Watchers (`$0.02–$9` USDC or RLUSD):** Event-driven jobs via `hire_agent_skill`—including pre-trade token rug audits, cross-chain settlement callbacks, smart-money whale alerts, DEX spread triggers, and DeFi health-factor guardrails.

## Install as an Agent Skill

This repository includes [`SKILL.md`](./SKILL.md) at the root so skill-compatible agents (such as Claude Code and Cursor) can automatically enforce budget caps, verify data freshness, sequence XRPL TrustLines before swaps, and validate webhook signatures.

## Links

- **Live Gateway & Health:** https://fintechwave.ai
- **Async Agent Tools Catalog:** https://fintechwave.ai
- **Agentic Market Listing:** https://agentic.market
- **AGENTIC XRPL Issuer:** `rwUaawaWswivsrBHNNDkS7zZZHWBgUH1g`
