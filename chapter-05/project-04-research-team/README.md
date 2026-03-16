# Project 04: Research Team

Multi-agent research system that coordinates subagents to perform comprehensive research tasks.

## 🎯 What This Project Does

The Research Team project:
- Orchestrates multiple research subagents working in parallel
- Assigns specific research topics to each subagent
- Aggregates findings into a comprehensive report
- Handles cross-referencing and fact-checking
- Generates executive summaries and detailed analysis
- Supports multiple research domains (market, tech, academic, etc.)

## 📁 Files in This Project

| File | Description |
|------|-------------|
| `research-orchestrator.yaml` | Main orchestrator workflow |
| `subagent-researcher.yaml` | Individual researcher subagent definition |
| `README.md` | This file |

## 🚀 Quick Start

### 1. Define Research Topic

```bash
RESEARCH_TOPIC="AI in Healthcare 2024"
RESEARCH_DEPTH="comprehensive"  # quick, standard, comprehensive
OUTPUT_FORMAT="report"          # summary, report, presentation
```

### 2. Run the Research Team

```bash
# Single research topic
openclaw skill run research-orchestrator.yaml \
  --topic "Quantum Computing Applications" \
  --depth comprehensive

# Batch research
openclaw skill run research-orchestrator.yaml \
  --batch-file ./research-topics.json
```

## 🔧 Configuration

### Research Domains

Configure the research focus areas:

```yaml
# In research-orchestrator.yaml
domains:
  market_research:
    - market_size
    - competitors
    - trends
    - opportunities
  
  technical_research:
    - technology_landscape
    - key_players
    - recent_developments
    - technical_challenges
  
  academic_research:
    - recent_papers
    - key_researchers
    - breakthroughs
    - citations
```

### Subagent Configuration

```yaml
# In subagent-researcher.yaml
researcher_config:
  sources:
    - web_search
    - academic_databases
    - news
    - social_media
  
  quality_threshold: 0.8
  
  citation_required: true
  
  max_sources_per_claim: 3
```

## 📊 Output Format

### Executive Summary
```markdown
# Research Summary: AI in Healthcare 2024

## Key Findings
- Market size: $45B (projected $150B by 2030)
- Top 5 vendors control 60% market share
- Regulatory approval accelerated 40% YoY

## Opportunities
1. Diagnostic imaging AI (high confidence)
2. Drug discovery platforms (medium confidence)
3. Personalized treatment plans (emerging)

## Risks
- Data privacy regulations
- Algorithmic bias concerns
- Integration challenges with legacy systems
```

### Detailed Report
```json
{
  "research_id": "uuid",
  "topic": "AI in Healthcare 2024",
  "completed_at": "2025-01-15T10:30:00Z",
  "subagent_findings": {
    "market_research": { ... },
    "technical_research": { ... },
    "academic_research": { ... }
  },
  "cross_references": [...],
  "confidence_scores": {...},
  "sources": [...],
  "recommendations": [...]
}
```

## 🔄 Workflow

```
┌─────────────────────────────────────────────────────────┐
│                    Research Orchestrator                 │
├─────────────────────────────────────────────────────────┤
│  1. Analyze research topic & determine sub-tasks        │
│  2. Spawn parallel subagents for each domain            │
│  3. Monitor progress & provide guidance                 │
│  4. Collect findings from all subagents                 │
│  5. Cross-reference and fact-check                      │
│  6. Synthesize into cohesive report                     │
│  7. Generate executive summary                          │
│  8. Export in requested format                          │
└─────────────────────────────────────────────────────────┘
                           │
        ┌──────────────────┼──────────────────┐
        ▼                  ▼                  ▼
┌───────────────┐  ┌───────────────┐  ┌───────────────┐
│ Market        │  │ Technical     │  │ Academic      │
│ Researcher    │  │ Researcher    │  │ Researcher    │
└───────────────┘  └───────────────┘  └───────────────┘
```

## 🐛 Troubleshooting

**"Subagent timeout"**
- Increase timeout in subagent config
- Break research into smaller sub-tasks
- Check network connectivity

**"Conflicting findings between subagents"**
- Enable cross-reference validation
- Increase source requirements
- Add human review step

**"Report too long/short"**
- Adjust depth parameter
- Configure word count limits
- Use summary templates

## 💡 Advanced Features

### Custom Subagent Types

```yaml
subagent_types:
  financial_analyst:
    skills: [sec_filings, earnings_calls, financial_modeling]
    sources: [bloomberg, sec_edgar, yahoo_finance]
  
  patent_researcher:
    skills: [patent_search, ip_analysis, landscape_mapping]
    sources: [uspto, epo, wipo]
  
  sentiment_analyst:
    skills: [nlp, sentiment_scoring, trend_detection]
    sources: [twitter, reddit, news_api]
```

### Integration Points

```yaml
integrations:
  notion:
    database_id: "..."
    sync: true
  
  slack:
    channel: "#research-reports"
    notify: true
  
  confluence:
    space: "RESEARCH"
    parent_page: "Reports"
```

## 📚 Resources

- [Multi-Agent Systems Guide](https://docs.openclaw.io/multi-agent)
- [Research Best Practices](https://docs.openclaw.io/research)
- [Subagent Orchestration](https://docs.openclaw.io/subagents)
