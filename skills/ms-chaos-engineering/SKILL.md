---
name: ms-chaos-engineering
description: "Plans game days and controlled chaos experiments to validate the resilience of Spring services, and runs blameless postmortems. Use when the user wants to test what happens if a service, database or broker goes down, prepare the system for production, or analyze an incident."
---

# Chaos engineering and blameless culture

Base: ch. 12, "Chaos Engineering" (game days, experiments in production) and "Blame" (p. 513-517).

## Game day (start here, outside production)
1. Hypothesis: "if the notifications service goes down, subscriptions keep being created and notifications are sent when it comes back".
2. Experiment: stop the container or inject latency (Toxiproxy, `docker pause`, Chaos Monkey for Spring Boot in staging).
3. Observe metrics, alerts and logs: did the alert fire? did the fallback work? did the circuit breaker open?
4. Record learnings and fixes.

## Production (only with maturity)
Small experiments, with limited blast radius, a stop button and an agreed time window.

## Blameless postmortem
Ask "how did the system allow this?", not "who got it wrong?". Structure: timeline, impact, contributing causes, what worked, actions (with owner and deadline). Blaming people makes people hide information, and information is what prevents the next incident.
