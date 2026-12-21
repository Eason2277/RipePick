---
name: ripepick-context-management
description: Preserve RipePick product positioning, MVP boundaries, and healthy-eating safety rules while designing or implementing fruit recommendation features.
---

# RipePick Product Context

Apply this skill when a task changes RipePick product behavior, user experience, recommendation logic, data, AI behavior, or related documentation.

## Required Product Documents

Before making a product, design, architecture, or implementation decision, read in order (paths from the repository root):

1. `product/PRODUCT_DIRECTION.md` — the owner's product thinking and current direction.
2. `docs/decisions/0001-product-positioning.md` — the formal 2026-12-18 positioning decision.
3. `product/MVP_BRIEF.md` — the current MVP implementation boundary.

For agent/LLM work also read `docs/agent/AGENT_DESIGN.md`. `product/PRODUCT.md` is long-term background; where it conflicts with the documents above (including its early AI-first material), the documents above win.

## Product Positioning

RipePick is a tap-first breakfast decision tool for people who keep fruit at home and are rushed in the morning: tap what is at home, get a ready-to-eat breakfast in 10 seconds, and missing ingredients go onto a shopping list. Seasonality only ranks, substitutes, and decides what to buy. Decision is the main line; seasonality supports it.

It is not an AI-first chat assistant (that positioning was superseded on 2026-12-18): free-text conversation is only a fallback, and the agent is a background capability layer — parsing, pairing, explanation, substitution, seasonal ranking, shopping list — rules first, LLM later. Product comes first, learning second. Manual concierge validation comes before further backend expansion.

RipePick is not a shopping platform (list only, no selling), not a seasonal encyclopedia, and does not provide medical diagnosis, treatment, or medical-grade nutrition prescriptions.

## MVP Boundary

The MVP validates this flow:

```text
User taps what is at home, minutes available, and dietary restrictions
  -> RipePick returns a ready-to-eat breakfast built from ingredients at home
     (10-second decision test), with rationale, portion guidance, alternative
  -> Missing ingredients go onto a shopping list;
     seasonality ranks, substitutes, and decides what to buy
  -> Free-text input is a fallback parsed by the background agent layer
```

Recommendations must be grounded in structured fruit and pairing data. The model may interpret intent and organize the response, but it must not invent facts absent from the data.

Do not expand MVP work into accounts, long-term health profiles, check-ins, community features, a seasonal encyclopedia as the main line, price tracking, e-commerce, medical advice, or a complete diet planner without an explicit product decision recorded in `docs/decisions/`. Do not revive the superseded AI-first conversational positioning.

## Health and Safety Rules

- Do not diagnose diseases or medical conditions.
- Do not prescribe treatment or a medical diet.
- Do not claim that fruit detoxes, cancels out a heavy meal, or guarantees a health effect.
- Do not present general guidance as individualized medical advice.
- Do not invent nutrition, seasonality, pairing, allergy, or safety data.
- Use careful language such as "may be suitable" and "general guidance" when certainty or individual context is limited.
- Mention relevant cautions and suggest consulting a qualified professional when appropriate.
- Make missing or uncertain data explicit.
