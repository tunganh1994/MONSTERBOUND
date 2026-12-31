# ONLINE BACKEND, SESSION RECOVERY & PERSISTENCE — REVIEW PROPOSAL

**Status:** Reference proposal, partly superseded (2026-12-29). The Product Owner approved offline first with online PvP later, on the terms in [ADR-0012](../decisions/ADR/0012-offline-first-online-pvp-later.md) and Decision Register O1 to O8. Where this file differs (online PvE, the 45-second battle checkpoint, the client checkpoint, the broad technology comparison, network ports in M1), the ADR wins. "PO approved" below is not a decision record. Review: [T-005](../handoffs/T-005_online_architecture/claude_report.md)  
**Audience:** Claude Code — Technical Lead / Architect  
**Target branch for review:** `claude/project-thread-g454ap`  
**Scope:** Record decisions and questions from the PO discussion. This document does not authorize immediate implementation of the full online infrastructure.

## 1. Purpose

MONSTERBOUND is expected to evolve toward online PvE and PvP gameplay. The architecture must support authoritative server-side game rules, reconnect/recovery, durable player data, and eventual multi-node operation without making the current Foundation milestone unnecessarily complex.

This proposal records the approved product/architecture directions and asks the technical lead to validate implementation boundaries, failure semantics, and future test strategy.

## 2. Approved architectural directions

### 2.1 Server-authoritative gameplay

Adopt a **server-authoritative** model from the beginning of online gameplay.

The server is the sole authority for:
- Creature and player combat state, including HP.
- Turn order and accepted battle actions.
- Damage/effect resolution and battle outcomes.
- Capture results and rewards.
- Persistent creature/player state relevant to online play.

The client sends player intent/actions and renders server-confirmed state/events. Client-side data must never be trusted to overwrite authoritative battle or progression state.

### 2.2 Separate application lifecycle from online session lifecycle

These are related but distinct state machines:

- **Application Lifecycle:** app launch, foreground/background, focus loss/gain, process termination and relaunch.
- **Online Session Lifecycle:** connected, disconnected, reconnecting, reconnected, expired, completed/terminated.

A manual Pause button is not a requirement for online gameplay. Backgrounding or losing connectivity should trigger automatic lifecycle/session handling. Domain gameplay rules should not depend on OS lifecycle notifications.

The existing Godot cross-platform lifecycle handling remains relevant for focus/input/audio/resource safety, but its offline pause semantics must be reviewed and reconciled with online session behavior.

### 2.3 Reconnect policy

The PO approved a maximum **30-second player reconnect window** for both PvE and PvP, with different expiry outcomes:

| Mode | Reconnect window | If reconnect does not succeed in time |
|---|---:|---|
| PvE | 30 seconds | Do not automatically declare a PvP-style loss; apply an explicit PvE interruption/expiry policy to be designed |
| PvP | 30 seconds | Disconnected player loses |

The 30-second window is a player-facing reconnect policy. It must be distinguished from infrastructure recovery time. A service outage caused by our own infrastructure must not blindly consume the player's reconnect window and cause an unfair PvP loss. Claude Code should propose precise timer semantics, including how server-side outage/failover is accounted for.

### 2.4 PvE battle recovery

PvE battle state should be recoverable from server-controlled persistence/checkpoints. At minimum, recovery design must identify:
- Battle/session ID and owner.
- Current turn/phase and accepted action sequence.
- Player and enemy runtime state.
- Randomness/determinism strategy where applicable.
- Checkpoint version and timestamp/sequence.
- Expiry and cleanup policy.

The exact PvE behavior after the 30-second reconnect window remains to be specified. The PO approved the 30-second maximum reconnect window, not a specific post-expiry outcome.

### 2.5 Multi-node readiness

The target architecture should be able to evolve to multiple Game Server nodes behind a gateway/load balancer. A battle session must not be recoverable only from the RAM of the node that originally handled it.

Design for:
- Session ownership/routing and reconnect to a different node.
- Node failure and failover.
- Checkpoint/version consistency.
- Idempotent action processing (the same client action retried must not apply twice).
- Observability: structured logs, metrics, tracing/correlation IDs.

Do not deploy a multi-node cluster in M1 solely to satisfy this future direction.

## 3. Persistence and recovery model — candidate, not final implementation

The PO approved investigating a multi-layer persistence/recovery model. The responsibilities should be separated rather than treating all copies as equal authoritative backups.

| Layer | Candidate responsibility | Trust/authority |
|---|---|---|
| Game Server | Active in-memory simulation/session state | Authoritative while processing |
| Redis-compatible store | Fast session/presence/reconnect state and cache | Transient/recoverable; not automatically the durable source of truth |
| Durable database | Persistent player data and validated battle checkpoints | Durable recovery source according to agreed commit policy |
| Client device | Local recovery/cache copy, proposed 45-second refresh | Untrusted; never overwrites server-authoritative state |

### 3.1 Checkpoint cadence

A **45-second interval** was discussed and accepted as an initial design target to investigate, not as a proven performance or durability guarantee.

Candidate policy:
- Update fast session state after accepted actions as appropriate.
- Persist important state transitions/checkpoints according to a durability policy.
- Create a periodic checkpoint no less frequently than the proposed 45-second interval while state is changing, subject to technical review.
- Sync a client-side cache asynchronously only after receiving a server-confirmed checkpoint/version.
- Avoid forcing every gameplay action to synchronously wait for writes to Redis, SQL database, and client device.

Claude Code must define which events require durable commit before acknowledging success, which writes may be asynchronous, and the maximum accepted rollback/loss window for each event type.

### 3.2 Client-side checkpoint safety

A local copy on the player's device may help identify the last known checkpoint or restore non-authoritative presentation/cache data. It is not a trusted recovery authority.

The client must not be allowed to submit modified HP, damage, turn state, capture result, reward, inventory or progression as truth. Any client-provided checkpoint must be treated as untrusted input and reconciled against server-owned checkpoint IDs, sequence numbers and integrity/authentication mechanisms.

### 3.3 Redis replication and sharding

Research both:
- **Sharding:** partitioning data across nodes for capacity/throughput.
- **Replication:** copying shard data to replicas for availability/recovery.

Do not assume Redis replication is synchronous or that a replica always contains the latest acknowledged write. Evaluate persistence mode, replication lag, failover behavior, acknowledged-write guarantees and recovery-point objectives. Redis/Valkey should not be the only durable copy of critical progression or battle state unless a tested durability design explicitly supports that decision.

### 3.4 Inconsistency and recovery precedence

The agreed safety principle is:
- Never use client cache to overwrite authoritative server state.
- If transient cache and durable storage disagree, recover from the latest checkpoint that has met the defined durable-commit guarantee, then reconcile only verified events after that checkpoint.
- Do not blindly select the newest timestamp; use monotonic sequence/version and session ownership to prevent stale or duplicated state from winning.

The precise transaction/event protocol is requested for technical review.

## 4. Database and infrastructure research scope — Option B approved

The PO approved broad but controlled research. The list is an evaluation pool, not a mandate to deploy every technology.

| Category | Candidates | Research focus |
|---|---|---|
| Relational SQL | PostgreSQL, MySQL/InnoDB | ACID transactions, write latency/throughput, indexing, durability, recovery |
| Document NoSQL | MongoDB Community | Flexible document workloads, transaction needs, licensing |
| Distributed SQL | YugabyteDB, TiDB, CockroachDB | Horizontal scaling, consistency, transaction latency, operational complexity and edition/license limits |
| Wide-column | Apache Cassandra | High-volume distributed writes, query-first data modeling, consistency trade-offs |
| In-memory/session/cache | Redis, Valkey, Hazelcast Community | Session/presence, replication, failover, persistence, cluster/community feature limits |
| Event streaming | Apache Kafka, Apache Pulsar | Asynchronous event distribution, replay, consumer processing, operational cost |

### 4.1 Licensing and cost

Prefer free, self-hostable editions and verify the exact license and feature limits for the version evaluated. “Free to download” does not automatically mean OSI-approved open source or unrestricted use.

Evaluate total operating cost, not only license cost:
- VPS/compute, RAM, disk and network.
- Backup and monitoring.
- Operational and upgrade complexity.
- Replication/failover requirements.
- Skills and maintenance burden.

### 4.2 No database selected yet

No final choice has been made between PostgreSQL, MySQL, MongoDB, distributed SQL or other candidates. Redis/Valkey/Hazelcast are not interchangeable with durable relational storage.

Use workload-based benchmarks with equivalent durability settings. Do not compare a relaxed/asynchronous durability configuration against a synchronous durable configuration and call the faster result equivalent.

## 5. Performance and resilience testing — defer infrastructure tuning, not architectural testability

Detailed benchmarking and production topology selection may be deferred until Online Backend / Online Infrastructure, but testability and observability should be designed earlier.

Required future test groups:

### 5.1 Database and persistence benchmark
- Transaction write throughput.
- P50/P95/P99 commit latency.
- CPU, RAM, disk IOPS and write latency.
- Lock contention and deadlocks.
- Equivalent durability configuration across candidates.
- Snapshot/event-log storage overhead.
- Recovery time and recovery-point loss.

### 5.2 Failure and recovery
- Game Server process crash.
- Redis primary failure and replica failover.
- Redis replication lag / stale replica.
- Durable database unavailable or failover.
- Network partition between services.
- Client disconnect and reconnect within/after 30 seconds.
- Reconnect to a different Game Server node.
- Duplicate/retried action delivery.
- Client cache tampering.
- Conflicting checkpoint versions.
- Crash during checkpoint write.
- Recovery after restart and after node replacement.

### 5.3 Load and operations
- Concurrent PvE/PvP sessions.
- Session creation/reconnect bursts.
- Checkpoint write amplification.
- Database saturation and backpressure.
- Multi-node distribution and hot-key/session imbalance.
- Monitoring, alerting, backup restore and disaster-recovery drills.

Performance targets and simulated player counts must be set from product expectations and measured infrastructure; do not invent production capacity from synthetic benchmark results.

## 6. Milestone boundaries

### M1 — Foundation (keep lightweight)

M1 is game/runtime foundation, not full online infrastructure. Prepare:
- Application lifecycle handling for foreground/background/focus/process interruption.
- Clear separation between Presentation, Application, Domain and Infrastructure.
- Save/load and repository boundaries that do not hard-code a future database vendor.
- Network boundary/ports where justified, without implementing a complete online backend.
- Structured logging and error reporting.
- Tests for app interruption, safe local save behavior and scene/input recovery.

Do not require Redis, PostgreSQL/MySQL, Kafka/Pulsar, sharding or multi-node deployment in M1.

### Online Backend

Implement authentication/session lifecycle, server-authoritative battle, reconnect protocol, durable persistence and PvE/PvP disconnect rules.

### Online Infrastructure / Pre-release

Select technology from benchmark evidence; implement required replication/sharding/multi-node topology; run load, failover, recovery, backup/restore and security tests before release.

## 7. Required review from Claude Code

Please review this proposal as Technical Lead / Architect and return:

1. **Conflicts with current canonical documents:** especially TDD section 9.7 (currently describes app pause/resume and save behavior), MILESTONES M1 exit criteria, ARCHITECTURE boundaries and DECISION_REGISTER/ADR policy.
2. **Recommended state machines:** Application Lifecycle, Online Session Lifecycle, Battle Lifecycle and node ownership/failover.
3. **Durability contract:** which actions must be durably committed before acknowledgment; what can be asynchronous; acceptable RPO/RTO.
4. **Checkpoint design:** event log vs snapshot vs hybrid, sequence/versioning, idempotency and 45-second proposal validation.
5. **Reconnect semantics:** exact 30-second timer behavior, PvE expiry policy and infrastructure-outage exception for PvP.
6. **Storage responsibility:** validate or revise Redis/Valkey + durable SQL + untrusted client cache boundaries.
7. **Database benchmark plan:** representative workload, equivalent durability settings, metrics and candidate down-selection.
8. **M1 changes:** minimum changes required now so future online architecture does not force a rewrite, without expanding M1 into backend operations.
9. **Recommended ADRs and document updates:** identify exact canonical docs to update only after review.

Please distinguish:
- PO-approved product/architecture directions;
- technical proposals requiring validation;
- decisions still open.

Do not treat every technology in the research list as selected or approved for production. Do not implement infrastructure as part of this review task.
