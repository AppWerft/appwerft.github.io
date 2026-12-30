from pathlib import Path
import markdown

BASE = Path(__file__).resolve().parent
HTTPDOCS = BASE / "httpdocs"

source = (HTTPDOCS / "index.md").read_text(encoding="utf-8")
template = (HTTPDOCS / "index.template").read_text(encoding="utf-8")

content = markdown.markdown(
    source,
    extensions=["extra", "sane_lists"]
)

if "{{CONTENT}}" not in template:
    raise SystemExit("Platzhalter {{CONTENT}} fehlt in index.template")

html = template.replace("{{CONTENT}}", content)

(HTTPDOCS / "index.html").write_text(html, encoding="utf-8")

print("index.html erfolgreich erzeugt.")