---
kind: fix
area: inventory
platforms: [all]
weight: minor
onboarding: no
onboarding_reason:
---

Amounts written like ".5" are now read as half, not five, so an item with a half-gallon reorder point no longer shows as running low when it isn't, and the − and + buttons step it properly.
