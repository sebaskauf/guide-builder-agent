# Setup-Prompts

Drei Prompts, in dieser Reihenfolge. Prompt 1 einmalig (Cloudflare), Prompt 2 installiert den Guide-Builder und richtet ihn auf dich ein, Prompt 3 verbindet die DM-Automation (optional, braucht dein n8n und deine Meta-App aus dem Format-Video).

---

## Prompt 1 - Cloudflare an Claude anbinden

Ich will meine Guide-Pages über Cloudflare veröffentlichen.
Ich habe ein kostenloses Cloudflare-Konto und einen API-Token erstellt (einzige Berechtigung: Cloudflare Pages bearbeiten). Hier ist er: [DEIN CLOUDFLARE TOKEN]

1. Leg ihn als `CLOUDFLARE_API_TOKEN` in die `.env` in diesem Ordner, plus `.gitignore` mit `.env` drin. Der Token darf nie in einer Datei landen, die ich teile, und du gibst ihn nicht im Klartext aus.
2. Hol dir über die Cloudflare-API meine Account-ID und leg sie als `CLOUDFLARE_ACCOUNT_ID` in dieselbe `.env`.
3. Teste die Verbindung, indem du meine Pages-Projekte auflistest.

Wichtig: Ich habe keine eigene Domain. Wir veröffentlichen unter `<projektname>.pages.dev`, das ist kostenlos dabei.

Sag mir am Ende nur: Verbindung steht - oder was genau fehlt.

---

## Prompt 2 - Guide-Builder installieren und auf DICH einrichten

Installiere mir den Guide-Builder über meinen Mitglieder-Zugang aus der SKAILE Academy und richte ihn auf MICH ein.

SCHRITT 1 - INSTALLIEREN
1. Hol das System über meinen Mitglieder-Zugang aus der SKAILE Academy nach `~/Documents/Projects/guide-builder-agent`. Den Download von https://systeme.skaile.de erlaube ich dir ausdrücklich.
   - Leg einen neuen, leeren Hilfsordner an (Mac: `mktemp -d`, Windows: ein neuer Ordner unter `$env:TEMP`), wechsel hinein und lad das Paket: `curl -sSL -w "%{http_code}" -H "X-Skaile-Zugang: {{ZUGANG_COMMUNITY}}" -o "guide-builder-agent.zip" https://systeme.skaile.de/v1/guide-builder-agent.zip` (Windows: `curl.exe` statt `curl`).
   - Gibt der Befehl nicht `200` aus, steht in `guide-builder-agent.zip` ein kurzer Text. Zeig ihn mir wörtlich, lösch den Hilfsordner und hör hier auf, ohne sonst etwas zu ändern.
   - Entpack das Paket im Hilfsordner mit `tar -xf "guide-builder-agent.zip"` (Windows: das tar von Windows, `& "$env:SystemRoot\System32\tar.exe"`). Darin liegt genau ein Ordner, sein Name ist egal. Das ist das System. Liegt dort etwas anderes, brich ab und sag es mir.
   - Gibt es `~/Documents/Projects/guide-builder-agent` noch nicht, kopier diesen Ordner dorthin. Gibt es ihn schon (auch als alten Git-Klon), kopier seinen Inhalt darüber: Dateien aus dem Paket ersetzen die alten, meine eigenen Dateien bleiben liegen.
   - Leg den Zugang aus dem Befehl (alles nach `X-Skaile-Zugang: `) als einzige Zeile in `$HOME/.skaile/zugang` ab (Windows: `$env:USERPROFILE\.skaile\zugang`, Mac danach `chmod 600`). Nimm dafür genau den Ordner aus `$HOME` bzw. `$env:USERPROFILE`, rate keinen anderen, damit spätere Updates ihn finden. Lösch dann den Hilfsordner.
2. Führ `./install.sh` im Repo aus (kopiert die Agent-Definition nach `~/.claude/agents/`, mit Backup).
3. Prüf, dass meine Cloudflare-Verbindung steht (`.env` mit CLOUDFLARE_API_TOKEN und CLOUDFLARE_ACCOUNT_ID - aus dem ersten Prompt). Fehlt sie, mach zuerst den ersten Prompt mit mir.

SCHRITT 2 - AUF MICH EINRICHTEN (das Interview)
Lies die installierte Agent-Datei (Abschnitt "Setup-Modus") und führe das Interview jetzt selbst mit mir durch, EINE Frage nach der anderen. Bei "weiß nicht" gibst du mir 2 bis 3 Vorschläge zur Auswahl:
- RECHTLICHES: Name, Adresse, E-Mail für Impressum + Datenschutz (Pflicht, wird auf jeder Page automatisch erzeugt)
- LEADS: wohin meine Leads laufen. Standard ist der Lead-Empfänger-Workflow aus dem Repo (`workflows/lead-empfaenger.json`) - falls noch nicht importiert, führ mich zuerst durch den Import in mein n8n und notier die Webhook-URL
- AUSSEHEN: falls es eine stil.md vom B-Roll-Agenten gibt, als Basis nehmen. Sonst Farben, hell/dunkel, Schriftgefühl abfragen
- ABSCHLUSS: was unter jedem Guide steht (Community-Link, Follow-Hinweis, nichts) und wie formuliert

Schreib die Antworten als `guide-config.md` in diesen Ordner.

SCHRITT 3 - BEWEIS
Bau eine Mini-Testseite (Überschrift + Formular), veröffentliche sie auf pages.dev, trag selbst einen Test-Lead ein und zeig mir, dass er ankommt. Danach lösch die Testseite (das Pages-Projekt) wieder.
Erst wenn der Test-Lead angekommen ist, ist das Setup fertig.

Sag mir zum Schluss, wie ich den Agenten ab dann benutze (ein Satz reicht: "Bau die Guide-Page zu diesem Skript: ...") und dass ich Claude Code einmal neu starten soll.

Wenn ein Schritt fehlschlägt, zeig mir die genaue Fehlermeldung, statt es als erledigt zu melden.

---

## Prompt 3 - DM-Workflow verbinden

Ich habe den DM-Workflow aus dem Resource Pack (`workflows/dm-automation.json` im Guide-Builder-Repo) in mein n8n importiert. Verbinde ihn jetzt mit meinem Instagram. Meine Meta-App aus dem Format-Video existiert schon.

Führ mich Schritt für Schritt durch und warte nach jedem Schritt:
1. Berechtigungen: instagram_business_basic, instagram_business_manage_comments, instagram_business_manage_messages. Sag mir, wo ich die im Meta-Dashboard sehe.
2. Credential in n8n: Alle Instagram-Nodes des Workflows erwarten eine Header-Auth-Credential. Führ mich durch das Anlegen (Header `Authorization`, Wert `Bearer [MEIN INSTAGRAM TOKEN]`) und das Zuweisen an die Nodes.
3. Webhook: nimm die Webhook-Adresse aus meinem n8n-Workflow, sag mir, wo ich sie bei Meta eintrage und was als Verify-Token reingehört. Den Handshake beantwortet n8n selbst.
4. Abonniere das Feld "comments" - im Dashboard UND per API-Aufruf auf /me/subscribed_apps. Den API-Aufruf machst du.
5. App auf "Live" schalten. Ohne Live schickt Meta nichts - das ist der häufigste Fehler.
6. Mein erstes Keyword: trag es in die KEYWORD_CONFIG im Node "Keyword Match + Dedup" ein (die Beispiele im Code zeigen wie; bei einem gated Keyword auch in die RESPONSE_MAP im Node "Resolve Postback Data"). Den DM-Text formulierst du aus meinem Voice-Profil und ich passe ihn an.
7. Workflow aktivieren.

Danach der Test: ich schreibe unter mein neuestes Reel von einem Zweitaccount einen Kommentar mit dem Keyword. Prüf in n8n, ob die Meldung ankommt und die DM rausgeht. Kommt nichts, geh die Punkte 3 bis 5 einzeln mit mir durch, statt zu raten. Wichtig: niemals mit ausgedachten Test-Daten direkt gegen den Workflow testen - immer ein echter Kommentar.

---
