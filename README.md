# OSC Engineering Review Agent

**Weekly agent that monitors the external Engineering Team (AI Agent) via GitHub Actions and ensures best practice compliance.**

## Overview

The Engineering Review Agent closes the feedback loop between OSC Agents and the Engineering Team:
- **OSC Agents** (PM/Security/Catalog) → Create GitHub issues
- **Humans** → Review and assign to Engineering Team
- **Engineering Team** (GitHub Actions) → Implements changes
- **Engineering Review Agent** → Monitors health, creates improvement issues

## Features

- 🔍 **Monitors GitHub Actions** workflows at `Eyevinn/osaas-app/actions`
- 📚 **Researches best practices** from GitHub, Anthropic, and OpenAI (2026)
- ✅ **Compares against 3 frameworks:**
  - GitHub Actions Best Practices
  - Anthropic Agent Engineering
  - OpenAI Codex CI/CD
- 🐛 **Creates improvement issues** (max 5/week, ER-{n} prefix)
- 📊 **Generates weekly reports** with pass rates, trends, correlations
- 🚨 **RED ALERTS** for CRITICAL findings (main branch broken, 100% failures)
- 🔗 **Correlates failures** with OSC agent outputs

## Schedule

**Weekly (Mondays)** via `osc-orchestrator`
- Cron: `30 7 * * 1` (7:30 AM every Monday)
- Catch-up run if no report exists for current week

## Token Budget

- **Model:** Sonnet
- **Weekly cost:** ~70K tokens (~$0.21/week, ~$11/year)
- **ROI:** 99% cost reduction vs manual review (~$10K/year engineer time)

## Usage

### Manual Run

```bash
cd "/Users/alexanderbjorneheim/OSC Agents/osc-engineering-review-agent"
./run-engineering-review.sh
```

### Automated Run (via Orchestrator)

The agent runs automatically every Monday via the orchestrator at 7:30 AM.

## Outputs

- **Report:** `output/engineering-review-{date}.md`
- **Slack Summary:** `output/slack-summary-{date}.txt`
- **Progress:** `progress.md` (ER-{n} counter, tracked issues)
- **GitHub Issues:** Created in `Eyevinn/osaas-app` with `engineering-review` label

## Issue Format

```markdown
# ER-{n}: {Title}

## Severity
[HIGH | CRITICAL]

## Category
[Test Failure | Performance Regression | Security | Best Practice Violation | Workflow Inefficiency]

## Affected Workflow
**Workflow Name:** {workflow_name}
**Run ID:** {run_id}

## Evidence
{Log snippets, metrics, failure rates}

## Best Practice Reference
- **GitHub Actions:** [URL]
- **Anthropic Agent Engineering:** [URL]
- **OpenAI Codex CI/CD:** [URL]

## Recommended Remediation
1. {Actionable step}
2. {Actionable step}

## Status
NEW
```

## Best Practice Frameworks

### GitHub Actions (2026)
- Minimum permissions principle
- No secrets in logs
- All PRs require human review
- AI-generated PRs tagged
- Comprehensive observability

**Sources:**
- [Continuous AI in Practice: Agentic CI](https://github.blog/ai-and-ml/generative-ai/continuous-ai-in-practice-what-developers-can-automate-today-with-agentic-ci/)
- [Integrating Agentic AI](https://docs.github.com/en/copilot/tutorials/roll-out-at-scale/enable-developers/integrate-ai-agents)

### Anthropic Agent Engineering (2026)
- Long-running agent architecture
- Agent teams & parallelization
- Skills/CLAUDE.md for workflows
- Extended reasoning controls
- Clear feedback loops

**Sources:**
- [Effective Harnesses for Long-Running Agents](https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents)
- [Claude Code Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)
- [Agent Skills Overview](https://platform.claude.com/docs/en/agents-and-tools/agent-skills/overview)

### OpenAI Codex CI/CD (2026)
- GPT-5.2-Codex for strongest accuracy
- Automated review before every push
- Compliance checks in pipeline
- AGENTS.md for navigation
- Clear "done" criteria
- Agent code treated like junior developer

**Sources:**
- [OpenAI Codex Platform](https://openai.com/codex/)
- [Build Code Review with Codex SDK](https://cookbook.openai.com/examples/codex/build_code_review_with_codex_sdk)
- [AGENTS.md Custom Instructions](https://developers.openai.com/codex/guides/agents-md/)

## Agent Phases

1. **Phase 0:** Read progress file (ER-{n} counter, tracked issues)
2. **Phase 1:** Collect GitHub Actions data (7 days, logs, metrics)
3. **Phase 2:** Research best practices (parallel web searches)
4. **Phase 3:** Analysis (compare frameworks, correlate with OSC agents)
5. **Phase 4:** Create issues (max 5, ER-{n} prefix)
6. **Phase 5:** Generate report (pass rate, trends, recommendations)
7. **Phase 6:** Slack notification (RED ALERT if CRITICAL)
8. **Phase 7:** Update progress file

## Correlation with OSC Agents

The agent checks if Engineering Team failures correlate with recent OSC agent outputs:

| Engineering Failure | OSC Agent Correlation |
|---------------------|----------------------|
| Test failures | PM proposals (P-{n}, I-{n}, MC-{n}) introduced breaking changes |
| Performance regressions | Catalog Agent added services that stress infrastructure |
| Security test failures | Security Agent findings (SEC-{n}) revealed vulnerabilities |
| Infrastructure errors | Analytics Agent detected traffic spikes → load issues |

## Success Metrics (After 4 Weeks)

1. **Issue Quality:** >80% of ER-{n} issues marked "valid" by humans
2. **Coverage:** >90% of actual Engineering Team failures detected
3. **Timeliness:** <24 hours from failure to issue creation
4. **Actionability:** >70% of ER-{n} issues resolved within 2 weeks
5. **Best Practice Adoption:** >50% of recommendations implemented over 3 months

## Integration

This agent is part of the OSC Agents ecosystem:
- **Orchestrator:** `osc-orchestrator` coordinates all agents
- **Dependencies:** None (runs independently)
- **Consumers:** Human engineers review ER-{n} issues

## Files

- `CLAUDE.md` — Full agent instructions (7 phases, frameworks, self-eval)
- `run-engineering-review.sh` — Runner script (executable)
- `progress.md` — Session continuity (ER-{n} counter, tracked issues)
- `workflows/issue-template.md` — GitHub issue template
- `output/` — Weekly reports
- `logs/` — Execution logs

## License

Same as other OSC Agents (check organization policy)

## Contributing

This agent is part of the OSC Agents internal tooling. For questions or improvements, contact the OSC team.

---

**Last Updated:** 2026-02-10
**Version:** 1.0.0
**Model:** Sonnet
**Token Budget:** ~70K/week (~$0.21/week)
