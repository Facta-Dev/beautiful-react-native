# Credits

Provenance for agents in this directory that are adapted from external
methodologies, in the same convention as the adapted skills' `CREDITS.md` files
(see `.claude/skills/*/CREDITS.md`). One row per adapted agent.

| Artifact | Source | License | Customization |
|---|---|---|---|
| `design-critique-reviewer.md` | ei2 package [`specialist-design`](https://facta.dev/products/ei2) — Design-Role Family Archetype | MIT (Facta Knowledge Database) | Facta-Dev kept the source methodology — foundation-first systems auditing, the five-dimension relevance scoring with the do-not-stack rule, the Present/Fabricated/Absent verdict with quoted evidence, and the honesty guardrail against fabricated accessibility, research, and engagement claims — and re-anchored every example and section reference to this pack's contracts (the layer table and screen-state enum of `mobile-architecture.md`, the accessibility and i18n category of the `reactnative-review` skill, `PLAYBOOK_FRONTEND_MOBILE.md` §2.2 tokens, §3 budgets and governor, §4.1 layers and ports, §6 navigation, §7.6 permission primers, `PLAYBOOK_FRONTEND_MOBILE_PART3.md` §17 a11y suite, §21 checklist), dropped the ei2 plumbing (skills, slash commands, MCP connectors, image-prompt and storytelling disciplines that do not apply to a code pack), and set the severity + file:line + smallest-fix output contract. |

Upstream license (MIT):

> Permission is hereby granted, free of charge, to any person obtaining a
> copy of this software and associated documentation files (the "Software"),
> to deal in the Software without restriction, including without limitation
> the rights to use, copy, modify, merge, publish, distribute, sublicense,
> and/or sell copies of the Software, and to permit persons to whom the
> Software is furnished to do so, subject to the following conditions:
>
> The above copyright notice and this permission notice shall be included in
> all copies or substantial portions of the Software.
