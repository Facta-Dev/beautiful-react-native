<p align="center">
  <img src="assets/icon.png" alt="Beautiful React Native: a phone with a React atom" width="160">
</p>

# Beautiful React Native

Three standard [Agent Skills](https://agentskills.io) and a lints config that
teach coding agents to write, review, port, and enforce idiomatic
**React Native + Expo** apps on TypeScript:

- **`reactnative-best-practices`** loads whenever an agent writes or changes a
  mobile app, and steers it toward the View → ViewModel → SDK contract, the
  five screen states, device tiers and a safe offline path.
- **`reactnative-review`** reviews existing code — a screen, ViewModel,
  deep-link parser, offline path, push handler, or diff — and writes a
  prioritized report where every finding cites the rule it breaks and shows
  the fix.
- **`reactnative-port`** ports a web React app, a bare RN app, or a legacy
  screen to Expo + the New Architecture with the same behavior, porting the
  original tests first.
- **`lints/`** is a drop-in ESLint 9 flat config whose layer walls and
  no-remote-code rules run in CI.

They work with Claude Code, OpenAI Codex, GitHub Copilot, Cursor, Gemini CLI,
and any other agent that reads the Agent Skills format.

### Changelog

Every change to this repository is recorded in [CHANGELOG.md](CHANGELOG.md) —
Keep a Changelog format, dated entries, newest first (see CLAUDE.md for the
convention). Latest, in one line: the Siblings registry was updated to the
twenty-one implementations of the playbook set (the three delivery
companions, `beautiful-devops-cli` / `-mobile` / `-extension`, added), the
dated-changelog convention was established, and the `design-critique-reviewer`
agent joined the client agent layer — a Facta-Dev customization of the ei2
`specialist-design` methodology (https://facta.dev/products/ei2); details in
the changelog.

## The playbooks

These skills are the runnable, machine-checked enforcement of the
[facta playbooks](https://github.com/Facta-Dev/ai-coding-playbook). Start with
[`PLAYBOOK_MASTER.md`](https://github.com/Facta-Dev/ai-coding-playbook/blob/main/PLAYBOOK_MASTER.md) — the catalog, precedence and
cross-playbook invariants — then read
[`PLAYBOOK_FRONTEND_MOBILE.md`](https://github.com/Facta-Dev/ai-coding-playbook/blob/main/PLAYBOOK_FRONTEND_MOBILE.md) for this stack, and use this repository as
the worked example. The set has the master plus the platform playbooks indexed in the playbook set's README §3,
split into `_PART<n>` files where needed; the repository also ships thirteen
runnable kits (Go, Rust, Node.js, Python, Java, extension, desktop, desktop-electron, React
Native, Android, iOS, frontend, CLI), the model-routing guide and the
instruction-budget tooling. The shared contracts (`PLAYBOOK_URLS.md`,
`PLAYBOOK_TESTS.md`, `PLAYBOOK_SECURITY.md`, `PLAYBOOK_AUDIT.md`,
`PLAYBOOK_CLAUDE_CODE.md`) apply across the series.

This repository is one of the twenty-one implementations of the single playbook
set (the **1:n** series: `ai-coding-playbook` is the 1, the Beautiful
repositories are the n). It implements `PLAYBOOK_FRONTEND_MOBILE.md`; the playbook governs this
repository, and implementation gaps are reported upstream. The rule is in
[`PLAYBOOK_MASTER_PART3.md` §12](https://github.com/Facta-Dev/ai-coding-playbook/blob/main/PLAYBOOK_MASTER_PART3.md).

Before this repository's build, review or port skills run, a system or change is designed under [`PLAYBOOK_BLUEPRINT.md`](https://github.com/Facta-Dev/ai-coding-playbook/blob/main/PLAYBOOK_BLUEPRINT.md): the user-scope `blueprint` skill interviews, locks the stack, and hands off a self-contained bundle naming this repository as the implementation.


## Why

Mobile failures are usually the same few contracts:

- A screen calls the SDK, so the offline, forbidden and error states never
  exist.
- A flagships-only feature ships with no low-end fallback.
- A deep link or push payload navigates without validation, or performs an
  action.
- A token lands in AsyncStorage/MMKV instead of the OS keystore.
- A mutation is optimistic with no rollback, and the outbox is lost on
  restart.
- A list or image budget is fine on a flagship and fatal on the phones most
  people own.

Beautiful React Native is the contract that catches those before review.

## Agent kit (Claude Code)

This repo carries the `frontend-mobile` kit plane from
[`ai-coding-playbook`](https://github.com/Facta-Dev/ai-coding-playbook):
`.claude/agents`, `.claude/skills`, `.claude/commands`, and the
`model-routing:ollama` block in `CLAUDE.md`.

Some agents in this pack are Facta-Dev customizations of ei2 methodology agents
(https://facta.dev/products/ei2), used under their MIT license.

Verify or repair the wiring from the playbook checkout:

```
bash ai-coding-playbook/scripts/claude-kit/configure-repo.sh . --kit=frontend-mobile --check
```

`configure-repo.sh` is idempotent, never deletes, and backs up
`.claude/settings.json` under `.claude/backups/` before any merge.

## Toolchain

The repository is built and maintained with the same code-intelligence and
token stack as the Beautiful series, installed and wired by
[`ai-coding-playbook`](https://github.com/Facta-Dev/ai-coding-playbook):

| Tool | Role in this repository |
| --- | --- |
| [Archify](https://github.com/tt-a1i/archify) | Generates the repository diagrams in `docs/architecture/` as explorable HTML, typed JSON and SVG exports. |
| [Graphify](https://github.com/Graphify-Labs/graphify) | Builds the queryable knowledge graph at `graphify-out/graph.json`; `/graphify` and `graphify query` answer cross-file questions. |
| [CodeGraph](https://github.com/colbymchenry/codegraph) | Indexes symbols into `.codegraph/`; `codegraph explore`, `impact` and `affected` answer structural questions before grep. |
| [RTK](https://github.com/rtk-ai/rtk) | Token-optimized shell proxy: a `PreToolUse` hook rewrites commands and `rtk gain` reports the savings. |
| [Open Code Review](https://github.com/Facta-Dev/open-code-review) | Runs the deterministic review pre-pass: `ocr delegate` selects the reviewable files and rules, and `ocr review` adds line-level findings with a per-run model tier. |
| [claudectx](https://github.com/Horilla/claudectx) | Audits what the context loads and what it costs; `npx claudectx analyze` is read-only. |
| [Codebase Memory MCP](https://github.com/DeusData/codebase-memory-mcp) | Optional second code graph over MCP, with the startup timeouts its large binary needs. |
| [Understand Anything](https://github.com/Egonex-AI/Understand-Anything) | Codebase-comprehension plugin: layers, guided tours and the knowledge-graph dashboard. |
| [claude-code-cli-cost-tracker](https://github.com/Facta-Dev/claude-code-cli-cost-tracker) | Stop-hook accounting: per-model token totals, with USD, land in `.claude/costs.json`. |

`scripts/hooks/knowledge-sync.sh` runs `codegraph sync` and `graphify update`
after an edit and when a response ends; `scripts/hooks/cost-sync.sh` bills the
session. The `memory-ops` rule in `.claude/rules/memory-ops.md` makes the order
explicit: CodeGraph and Graphify before grep, the repository `MEMORY.md` before
re-deriving history. The indexes and the cost file are local to the checkout and
gitignored; nothing here is imported by the product build.

Install reference and the verified versions: [`PLAYBOOK_INSTALL.md` §4.2](https://github.com/Facta-Dev/ai-coding-playbook/blob/main/PLAYBOOK_INSTALL.md#42-code-intelligence-and-token-tools) and the [playbook README §4.4](https://github.com/Facta-Dev/ai-coding-playbook/blob/main/README.md#44-the-ai-toolchain).

## Install

### Claude Code

```bash
/plugin marketplace add Facta-Dev/beautiful-react-native
/plugin install beautiful-reactnative@beautiful-reactnative
```

### OpenAI Codex and ChatGPT

The repository ships a portable `plugin.json` with the `com.openai` interface
block. Point Codex at the repository, or package it with:

```bash
python3 scripts/package-openai-plugin.py --out beautiful-reactnative.zip
```

### Any agent

Copy `skills/reactnative-best-practices`, `skills/reactnative-review`, and
`skills/reactnative-port` into your agent's skills directory. Each skill is a
`SKILL.md` plus a `references/` digest; no runtime, no network.

## A worked example

Without the skill, an agent writes a screen that works on a flagship dev
build:

```tsx
// Without the skill: fetch in the screen, two booleans, no offline state.
export function OrdersScreen() {
  const [orders, setOrders] = useState([]);
  const [loading, setLoading] = useState(true);
  useEffect(() => {
    fetch("/api/v1/app/orders")
      .then((r) => r.json())
      .then((data) => { setOrders(data); setLoading(false); });
  }, []);
  if (loading) return <Text>Loading...</Text>;
  return <FlatList data={orders} renderItem={({ item }) => <Text>{item.id}</Text>} />;
}
```

Problems: the screen talks to the network, loading is a boolean with no
error/offline/empty state, the list is not virtualized with recycling, and a
network loss shows a blank screen.

With the skill, the screen renders one state and calls one ViewModel:

```tsx
// With the skill: ViewModel state, five states, recycled list.
export function OrdersScreen(): React.ReactElement {
  const { state, refresh } = useOrders();
  switch (state.status) {
    case "loading": return <Text>Loading…</Text>;
    case "empty": return <Text>No orders yet.</Text>;
    case "offline": return <Text>You are offline. Pull to retry.</Text>;
    case "forbidden": return <Text>You do not have permission to view orders.</Text>;
    case "error": return <Pressable accessibilityRole="button" onPress={() => void refresh()}><Text>Retry</Text></Pressable>;
    case "ready": return <FlashList data={state.data} renderItem={renderOrder} estimatedItemSize={72} />;
  }
}
```

The ViewModel owns the query, the states and the retry; the View renders and
forwards. The layer contract is in
[`skills/reactnative-best-practices/references/mobile-architecture.md`](skills/reactnative-best-practices/references/mobile-architecture.md).

## The architecture contract

```text
View (screens)  ──►  ViewModel hook  ──►  SDK  ──►  API
     ▲                  │                  │
     └── state/events ──┘                  └── ports: TokenStore, Transport, Clock
                        └── ports: Navigator, Notifier, Permissions
```

| Layer | Owns | Must not import |
|---|---|---|
| **View** | Native components, navigation, a11y, event forwarding | the SDK, `fetch`, tokens |
| **ViewModel** | Presentation state, commands, derived values | `react-native`, `react-dom`, views |
| **SDK** | Typed HTTP client, DTOs, error normalization | React, React Native |
| **Ports** | Platform capabilities behind an interface | platform APIs |

The unbreakable rules:

1. The View never talks to the network.
2. The ViewModel is platform-free.
3. The SDK never imports React or React Native.
4. Every screen renders every state, including offline.
5. Authorization is server-side.

## Architecture diagrams

<p align="center">
  <img src="docs/architecture/c4-containers.svg" alt="C4 container diagram of Beautiful React Native: the Expo app binary with its View, ViewModel and SDK layers, the system browser that runs the OIDC + PKCE sign-in, the backend API as the server-authoritative system, the push service, and the OS keystore and typed local store behind the credential boundary">
</p>

This repo ships eight [Archify](https://github.com/tt-a1i/archify) diagrams under
[`docs/architecture/`](docs/architecture/README.md), each explorable as a standalone
HTML page and delivered as a static SVG beside it.

| Diagram | SVG | What it shows |
|---|---|---|
| [Containers](docs/architecture/c4-containers.html) | [svg](docs/architecture/c4-containers.svg) | The Expo binary, the system browser, the API, the push service and the platform stores |
| [Layers & feature packs](docs/architecture/services-slices.architecture.html) | [svg](docs/architecture/services-slices.architecture.svg) | View → ViewModel → SDK → API, the ports, and the lint rule that pins each wall |
| [Auth algorithm](docs/architecture/auth-algorithm.workflow.html) | [svg](docs/architecture/auth-algorithm.workflow.svg) | OIDC + PKCE in the system browser, tokens in the OS keystore, server-side authorization |
| [Outbox algorithm](docs/architecture/outbox-algorithm.workflow.html) | [svg](docs/architecture/outbox-algorithm.workflow.svg) | The offline outbox: enqueue, idempotency key, settle or roll back, drain |
| [Auth sequence](docs/architecture/auth-sequence.sequence.html) | [svg](docs/architecture/auth-sequence.sequence.svg) | The sign-in chain from the user to the keystore and back |
| [Outbox sequence](docs/architecture/outbox-sequence.sequence.html) | [svg](docs/architecture/outbox-sequence.sequence.svg) | One mutation end to end, and the conflict branch |
| [Dataflow](docs/architecture/database-dataflow.dataflow.html) | [svg](docs/architecture/database-dataflow.dataflow.svg) | Where state goes: keystore, MMKV, the typed store, the query cache, the API |
| [Runtime lifecycle](docs/architecture/runtime-lifecycle.lifecycle.html) | [svg](docs/architecture/runtime-lifecycle.lifecycle.svg) | Cold start, hydration, the session gate, steady state and its branches |

The `auth-*` and `outbox-*` roles are adapted to the real React Native mechanisms - the
OS keystore and the offline outbox - and the index says so.

## The lints config

[`lints/eslint.config.mjs`](lints/eslint.config.mjs) is a copy-in ESLint 9
flat config. It pins:

- **Layer walls:** `no-restricted-imports` for views, viewmodels and the SDK.
- **Hooks:** `react-hooks/rules-of-hooks`, `react-hooks/exhaustive-deps`.
- **No remote code:** `no-eval`, `no-new-func`, `no-implied-eval`.
- **Type discipline:** `ban-ts-comment`, `consistent-type-imports`,
  `explicit-module-boundary-types`, `no-unnecessary-type-assertion`,
  `switch-exhaustiveness-check`.
- **Async discipline:** `no-floating-promises`, `no-misused-promises`.
- **Silencing:** eslint-comments requires a description and rejects an
  unlimited disable.
- **One logger:** `no-console`.

[`lints/check/`](lints/README.md) is the violation harness: one deliberate
file per rule with a `// expect:<rule>` marker, plus a clean control.
[`scripts/check-lints.sh`](scripts/check-lints.sh) fails if a marked rule stays
quiet, if anything unmarked fires, or if `tsc --noEmit` fails on the same
files.

## What it does not do

- The skills contain instructions and reference text only. They make no
  network calls and collect no data ([PRIVACY.md](PRIVACY.md)).
- When a Node.js toolchain is available, the skills run `tsc`, `eslint`, and
  `vitest` on your project; without one, they work from the code alone.
- The lint config is a copy-in unit, not a dependency.
- The skills do not replace a device lab or a store review; they tell the
  agent what those must prove.

## Repository layout

```text
skills/
  reactnative-best-practices/  SKILL.md + references/ (platform, patterns,
                               architecture, strict TypeScript)
  reactnative-review/          SKILL.md (report format, ranking, waived gates)
  reactnative-port/            SKILL.md (web/bare RN/native → Expo RN)
lints/
  eslint.config.mjs            the drop-in
  check/                       the violation harness + byte-identical config
scripts/
  check-skill.py               frontmatter, links, evals, manifests
  check-lints.sh               every pinned rule fires
  check-examples.py            TypeScript blocks compile
  examples.json                the ledger of deliberately skipped blocks
  package-openai-plugin.py
tests/                         unit, contracts, integration, e2e
examples/
  review-mobile-screen.md      a full worked review
docs/
  architecture/                eight Archify diagrams (C4, slices, auth,
                               outbox, dataflow, lifecycle)
```

## Sources

- The React Native and Expo documentation (New Architecture, Hermes, lists,
  images, notifications, EAS).
- The facta mobile handbook (`PLAYBOOK_FRONTEND_MOBILE.md`): device tiers, the
  quality governor, offline/outbox, push, navigation, scene engines.
- The mobile performance guidance: JS-thread discipline, memory budgets, the
  low-end path.

## Contributing

Rule proposals are welcome; open an issue with the
[rule template](.github/ISSUE_TEMPLATE/propose-a-rule.yml) and a source. A
rule without a source and a failing example is a preference, not a rule. See
[CONTRIBUTING.md](CONTRIBUTING.md).

## Siblings

Beautiful React Native is part of the Beautiful series for the facta playbooks, the
21 implementations of [ai-coding-playbook](https://github.com/Facta-Dev/ai-coding-playbook):
[beautiful-android](https://github.com/Facta-Dev/beautiful-android),
[beautiful-cli](https://github.com/Facta-Dev/beautiful-cli),
[beautiful-cli-rust](https://github.com/Facta-Dev/beautiful-cli-rust),
[beautiful-desktop-gpui](https://github.com/Facta-Dev/beautiful-desktop-gpui),
[beautiful-devops](https://github.com/Facta-Dev/beautiful-devops),
[beautiful-devops-cli](https://github.com/Facta-Dev/beautiful-devops-cli),
[beautiful-devops-extension](https://github.com/Facta-Dev/beautiful-devops-extension),
[beautiful-devops-frontend](https://github.com/Facta-Dev/beautiful-devops-frontend),
[beautiful-devops-mobile](https://github.com/Facta-Dev/beautiful-devops-mobile),
[beautiful-electron](https://github.com/Facta-Dev/beautiful-electron),
[beautiful-extension](https://github.com/Facta-Dev/beautiful-extension),
[beautiful-go](https://github.com/Facta-Dev/beautiful-go),
[beautiful-ios](https://github.com/Facta-Dev/beautiful-ios),
[beautiful-j2ee](https://github.com/Facta-Dev/beautiful-j2ee),
[beautiful-mcp](https://github.com/Facta-Dev/beautiful-mcp),
[beautiful-nodejs](https://github.com/Facta-Dev/beautiful-nodejs),
[beautiful-python](https://github.com/Facta-Dev/beautiful-python),
[beautiful-qt](https://github.com/Facta-Dev/beautiful-qt),
[beautiful-react](https://github.com/Facta-Dev/beautiful-react),
[beautiful-rust](https://github.com/Facta-Dev/beautiful-rust).

The playbook is the normative 1 in the 1:n series; this repository is one of the
21 implementations, and every sibling ships the same three-skill shape.

## License

MIT — see [LICENSE](LICENSE).
