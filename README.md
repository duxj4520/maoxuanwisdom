# maoxuanwisdom

Claude Code skill: a personal startup advisor powered byErta (Mao Zedong's Selected Works).

When you're facing a startup dilemma - strategic pivots, co-founder conflicts, competitive pressure, team morale, resource constraints - ask this skill for counsel grounded in the original texts with full citations.

## How It Works

1. You describe your problem in plain language
2. The skill matches it against a structured knowledge base of 109 distilled entries from volumes 1-5
3. It retrieves relevant passages with original quotes and source citations
4. It translates Mao's strategic thinking into your current context

Two query modes:
- **Problem Diagnosis** ("X is happening, what do I do?") - identifies the nature of the problem, then prescribes methods
- **Decision Advisory** ("Should I do X?") - presents both sides, especially warnings

## Install

```bash
git clone https://github.com/duxj4520/maoxuanwisdom.git
cd maoxuanwisdom
bash install.sh
```

Then get the source texts for full-text fallback:

```bash
git clone https://github.com/NpTime/MaoZeDongAnthology.git ~/MaoZeDongAnthology
```

## Usage

In Claude Code, just describe your situation:

```
"We're burning cash fast but can't decide which product line to cut. What would Mao say?"
```

```
"My co-founder wants to pivot but I think we should double down. How do I think about this?"
```

```
"We just closed a big round and I'm worried the team is getting complacent."
```

The skill triggers automatically when it detects startup/business problems that map to strategic thinking patterns.

## Knowledge Base

**109 entries** covering 90 articles from all 5 official volumes:

| Volume | Articles | Entries |
|--------|----------|---------|
| Vol 1: Civil War Period | 17 | 28 |
| Vol 2: Anti-Japanese War (I) | 8 | 12 |
| Vol 3: Anti-Japanese War (II) | 14 | 14 |
| Vol 4: Third Civil War | 29 | 31 |
| Vol 5: Socialist Construction | 22 | 26 |

Each entry contains:
- Structured points (thesis / antithesis / warning) with original quotes
- Derivation chains where the original text provides step-by-step reasoning
- Method tags from a controlled vocabulary of 40+ Mao-style thinking tools
- Key quotes for direct citation

### Three-Layer Retrieval

1. **Modern scenarios** (`modern_scenarios.yaml`) - maps business situations to problem archetypes
2. **Problem archetypes** (`problem_archetypes.yaml`) - abstract patterns that recur across history
3. **Method tags** (`method_tags.yaml`) - the actual thinking tools (contradiction analysis, concentration of forces, etc.)

## Core Principles

- **Source is truth**: every answer traces back to original text with citations
- **Mao first, then modern**: explain what Mao said (with quotes), then translate to your context
- **Warnings first**: in decision mode, warnings from the texts take priority - Mao's cautionary notes often save you from common mistakes
- **Zero subjective inference in knowledge base**: all entries record only what the original text objectively contains. Modern-context mapping happens at query time, not build time.

## Extend the Knowledge Base

Want to add more articles? Use `build.md` with the extraction prompt in `prompts/extract.md`:

1. Read the source article from MaoZeDongAnthology
2. Follow the extraction spec (zero subjective inference, quotes must be verbatim)
3. Write the YAML entry to `knowledge/entries/`
4. Update `knowledge/index.md`

## Credits

- Source texts: [NpTime/MaoZeDongAnthology](https://github.com/NpTime/MaoZeDongAnthology) (Markdown edition of the five official volumes)
- Skill framework: Built for [Claude Code](https://claude.ai/claude-code)

## License

MIT
