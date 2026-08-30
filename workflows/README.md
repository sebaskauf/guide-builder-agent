# n8n-Workflows

## dm-automation.json — Instagram Comment-to-DM Automation

Die komplette Automation aus dem Video: Kommentar mit Keyword → automatische DM mit deinem Guide-Link. Inklusive Follow-Gate (Nicht-Follower bekommen erst eine "Folg mir kurz"-DM mit Button), Dedup (keine Doppel-DMs, 30 Tage), Rate-Limit (max. 5 DMs pro Person pro Stunde), menschlicher Versand-Verzögerung (30 bis 60 Sekunden), öffentlichen Kommentar-Antworten (jeder 2. Kommentar) und Story-Triggern.

**Import:** In n8n einen neuen Workflow erstellen → die JSON-Datei einfach ins Canvas ziehen.

**Danach nötig (macht der Setup-Prompt aus dem Resource Pack mit dir):**
1. Instagram-Credential anlegen: alle HTTP-Nodes erwarten eine Header-Auth-Credential "Instagram API (Header Auth)" mit Header `Authorization: Bearer <DEIN_INSTAGRAM_TOKEN>` (der Token aus dem Format-Video).
2. Deine Keywords eintragen: im Node "Keyword Match + Dedup" die `KEYWORD_CONFIG` (Beispiele + Felddoku stehen im Code). Bei gated Keywords zusätzlich die `RESPONSE_MAP` im Node "Resolve Postback Data" (muss synchron sein).
3. Webhook bei Meta eintragen, Feld "comments" abonnieren (Dashboard UND `POST /me/subscribed_apps`), App auf **Live** stellen.
4. Workflow aktivieren.

Story-Trigger (Antworten auf deine Story mit einem Keyword) stehen im Node "Extract Route Event" (`STORY_TRIGGERS`). Die optionale Follow-up-DM (z.B. Community-Einladung nach dem Asset) steckt im Node "Community Gate" und ist standardmäßig AUS.

**Spielregeln (Meta):** 1 automatische Antwort pro Kommentar · innerhalb von 7 Tagen · antwortet die Person, öffnet sich ein normales 24h-Chat-Fenster. Kein App-Review nötig für deinen eigenen Account.

## lead-empfaenger.json — Lead-Empfänger für die Guide-Pages

Kleiner Workflow: `POST /webhook/guide-leads` mit `{name, email, quelle}` → Validierung → Zeile in die CSV `/home/node/.n8n/guide-leads.csv` (Spalten: zeitpunkt,name,email,quelle) → Antwort 200. Ungültige Eingaben bekommen 400.

**Import:** Datei in n8n ziehen, Workflow aktivieren. Die Webhook-URL (`https://<dein-n8n>/webhook/guide-leads`) trägt der Guide-Builder beim Setup in deine `guide-config.md` ein — jede Guide-Page schickt ihre Formular-Leads dorthin. Keine Credentials nötig.

Leads ansehen: die CSV im n8n-Container öffnen, oder frag deinen Guide-Builder ("zeig mir die neuen Leads") — er kann sie über einen kleinen Lese-Workflow oder direkt vom Server holen, je nach Setup.
