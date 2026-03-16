# Multi-Agent Research Team

Spawns parallel subagents to research topics comprehensively.

## Usage

```bash
node research-orchestrator.js "artificial intelligence trends 2026"
```

## Architecture

1. **Orchestrator** - Coordinates subagents
2. **Research Subagents** - Each investigates one aspect
3. **Synthesizer** - Combines findings into report

## Files

- `research-orchestrator.js` - Main coordinator
- `subagent-researcher.js` - Individual researcher template