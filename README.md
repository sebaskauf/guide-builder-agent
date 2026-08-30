# Guide-Builder-Agent — Claude-Code-Agent

Macht aus jedem Video eine Lead-Maschine: Ein Claude-Code-Agent, der aus deinem Video-Skript eine fertige Guide-Page baut (Inhalt, Design, Lead-Formular, Impressum + Datenschutz automatisch), sie kostenlos auf Cloudflare Pages veröffentlicht (`<slug>.pages.dev`, keine eigene Domain nötig) und auf Wunsch das Video-Keyword in deine Instagram-DM-Automation einträgt.

Dazu liegen die beiden n8n-Workflows aus dem Video im Repo: die komplette **Comment-to-DM-Automation** (ersetzt ManyChat, läuft über deinen eigenen Meta-Zugang ohne App-Review) und der **Lead-Empfänger** für die Formulare.

Aus dem KI-Content-System-Modul der [SKAILE Academy](https://www.skool.com/skaile-academy).

## Wichtig: nicht kopieren, einrichten

Beim Setup interviewt dich Claude (Impressums-Angaben, Lead-Ziel, Stil, Standard-Abschluss) und schreibt deine Antworten in eine `guide-config.md`. Beweis am Ende: eine Mini-Testseite geht live, ein Test-Lead läuft durch, dann wird sie gelöscht. Danach ist jede neue Page ein Einzeiler.

## Was drin ist

```
agent/guide-builder.md            Agent (Setup-Interview, Fact-Check, Page-Bau, Prüflauf, Deploy, Keyword-Pflege)
workflows/dm-automation.json      Instagram Comment-to-DM Automation (41 Nodes: Follow-Gate, Dedup, Rate-Limit, Story-Trigger)
workflows/lead-empfaenger.json    Webhook → Validierung → Lead-CSV
workflows/README.md               Import-Anleitung + was der Setup-Prompt einrichtet
install.sh                        kopiert den Agenten nach ~/.claude/agents/ (mit Backup)
SETUP-PROMPT.md                   der Prompt, der alles einrichtet
```

## Installation

Die Setup-Prompts aus dem Resource Pack des Videos (oder [`SETUP-PROMPT.md`](SETUP-PROMPT.md)) in Claude Code kopieren:
1. **Cloudflare anbinden** (einmalig; kostenloses Konto, API-Token mit einziger Berechtigung "Cloudflare Pages: Edit")
2. **Guide-Builder installieren + Interview** (dieser Prompt; inkl. Import des Lead-Empfängers und Test-Lead als Beweis)
3. **DM-Workflow verbinden** (optional; Meta-Berechtigungen, Webhook, App auf Live)

## Benutzung (nach dem Setup)

```
Bau die Guide-Page zu diesem Skript, Keyword GUIDE: [dein Skript + was in den Guide soll]
```

Der Agent fact-checkt das Skript, baut und prüft die Page, deployed sie, verifiziert die Live-URL und trägt das Keyword ein (mit Backup und Kollisions-Check).

## Voraussetzungen

- [Claude Code](https://claude.com/claude-code)
- Kostenloses [Cloudflare](https://dash.cloudflare.com/login)-Konto (Pages ist im Free-Plan unbegrenzt für statische Seiten)
- Für die DM-Automation: self-hosted n8n + deine Meta-App aus dem Format-Video (kein App-Review nötig, nur der Live-Schalter)

## Lizenz

MIT (siehe [LICENSE](LICENSE)).

Gebaut von [Sebastian Kauffmann](https://github.com/sebaskauf) (SKAILE) mit Claude Code.
