# Changelog

All notable changes to this project are listed here. Versions follow
[Semantic Versioning](https://semver.org/), and the version lives in
`.claude-plugin/plugin.json`.

## 2026-12-14

### Changed

- Added the `design-critique-reviewer` agent to `.claude/agents/client/` —
  critiques the design of a screen, component, or flow against this pack's
  contracts (screen states, accessibility, tokens and theming, platform
  conventions, microcopy and micro-interactions) with a
  Present/Missing/Fabricated verdict per design contract and severity +
  file:line + smallest-fix findings. A Facta-Dev customization of the ei2
  `specialist-design` methodology (https://facta.dev/products/ei2), MIT;
  provenance in `.claude/agents/client/CREDITS.md`.
- The series registry sweep: the README now reads the twenty-one
  implementations of the single playbook set, with
  [`beautiful-devops-cli`](https://github.com/Facta-Dev/beautiful-devops-cli),
  [`beautiful-devops-mobile`](https://github.com/Facta-Dev/beautiful-devops-mobile)
  and [`beautiful-devops-extension`](https://github.com/Facta-Dev/beautiful-devops-extension)
  joining as the three delivery companions — this repository's count and
  Siblings list match the registry in
  [`ai-coding-playbook`](https://github.com/Facta-Dev/ai-coding-playbook), so
  every sibling points at the same twenty-one-companion series.
- Established the changelog convention: every change to this repository ships a dated entry here in the same change; README.md carries the synthesis and link.

## [Unreleased]

## [0.1.2] - 2026-12-14

Released with this date's content: see the details below.


- Added an Open Code Review (`ocr`) pre-pass to the `review` skill: `ocr delegate preview|rule` selects the reviewable files and seeds the rule set, and a native `ocr review --model <tier>` pass can fold its line-level findings into the verdict.
- Added [`beautiful-devops`](https://github.com/Facta-Dev/beautiful-devops) as the fifteenth implementation; the series now reads fifteen implementations in the README and routing rule. The kit count stays thirteen.

- Added [`beautiful-mcp`](https://github.com/Facta-Dev/beautiful-mcp) as the fourteenth implementation; the series now reads fourteen implementations in the README and routing rule. The kit count stays thirteen.

- Documented the pre-code design contract ([`PLAYBOOK_BLUEPRINT.md`](https://github.com/Facta-Dev/ai-coding-playbook/blob/main/PLAYBOOK_BLUEPRINT.md)) in the routing rule and README; corrected the series count to thirteen.

### Added

- **Three skills for React Native + Expo.** `reactnative-best-practices`
  steers new mobile code toward the View → ViewModel → SDK contract, the five
  screen states, TanStack Query and the outbox, deep-link and push parsing,
  device tiers and the quality governor, recycled lists and memory-safe
  images, the tiered `SceneEngine` port, secure storage, accessibility and
  the unbreakable layer contract. `reactnative-review` reviews a screen,
  ViewModel, parser, offline path, push handler, or diff and ranks
  architecture and device tiers first. `reactnative-port` ports a web React
  app, a bare RN app, or a native screen to Expo + the New Architecture.
- **A drop-in ESLint config.** `lints/eslint.config.mjs` (ESLint 9 flat
  config + typescript-eslint 8, strictTypeChecked) turns the layer contract
  into red-on-save output: `no-restricted-imports` keeps the View off the SDK
  and the ViewModel off the platform; hooks rules, promise discipline and the
  silencing requirements are pinned as errors.
- **Proof that every rule fires.** `lints/check/` holds one deliberate
  violation per rule plus a clean file, and `scripts/check-lints.sh` runs
  eslint and tsc over both, bounded and with stderr surfaced.
- **A skill validator, an example compiler, and a test suite.**
  `scripts/check-skill.py` checks frontmatter, links, eval cases and the
  plugin manifests; `scripts/check-examples.py` compiles every `ts` block;
  `tests/` covers the unit, contract, integration and CI-gate layers.
- **A worked review.** `examples/review-mobile-screen.md` shows the report
  shape and the architecture-first ranking on a small orders screen.

[Unreleased]: https://github.com/Facta-Dev/beautiful-react-native/compare/v0.1.2...HEAD
[0.1.2]: https://github.com/Facta-Dev/beautiful-react-native/compare/v0.1.1...v0.1.2
