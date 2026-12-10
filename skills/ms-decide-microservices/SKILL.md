---
name: ms-decide-microservices
description: "Decides whether a feature, module or the whole system should become a microservice, stay in the modular monolith, or wait. Use ALWAYS when the user asks 'should I split this into a service?', 'is a microservice worth it?', 'when do I extract?', when planning new architecture, or before creating any new deployable, even if they don't use the word microservice."
---

# Decide: microservice, module or wait

Based on *Building Microservices* (2nd ed.), ch. 1, "Should I Use Microservices?" (p. 52-55) and ch. 3, "Have a Goal" (p. 101).

## Principle
Microservices are not a goal, they are a means. Buying the complexity of a distributed system only pays off when there is a concrete problem that the modular monolith does not solve. This project's default is **modular monolith first** (Spring Modulith) and incremental extraction when there is a reason.

## Step 1 - Require an explicit goal
Ask (or look in the request) what result the separation should bring. Valid reasons:
- independent deployment of a part that changes much more than the rest;
- different scaling (e.g. niche module X receives 20x more load);
- isolation of failure or of sensitive data (security, data protection law (GDPR/LGPD));
- a genuinely needed different technology;
- another team will take over that part.
If there is no measurable goal, the default answer is **do not extract**.

## Step 2 - Weigh the costs (ch. 1, "Microservice Pain Points", p. 46-52)
For each candidate, assess: local development experience, infrastructure cost, reports that cross data, monitoring, security between services, end-to-end testing, network latency and data consistency. List which of these will get worse.

## Step 3 - Signs it is not time yet
- domain still unstable (startup, product without traction): boundaries will change, and moving a boundary between services is expensive;
- team of 1-3 people;
- no CI/CD, no centralized logs, no tracing;
- the module still reads other modules' tables.

## Step 4 - Output
Answer with:
1. Recommendation: `keep in the monolith` | `isolate better as a module` | `extract now` | `prepare to extract later`.
2. The goal that justifies it (or the lack of one).
3. The costs that apply.
4. Missing prerequisites (see the `ms-service-checklist` skill).
5. Next concrete step (e.g. use `ms-extract-module`).

## Project rule
Eureka and Spring Cloud Gateway only come in when the **second deployable** exists. While everything is one process, communication between modules goes through the module's public API and application events, not HTTP.
