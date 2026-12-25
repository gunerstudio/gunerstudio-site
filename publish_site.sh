#!/bin/bash
# Lägger upp webbsidan gunerstudio.se på GitHub Pages (gratis). Kör en gång på Macen i den här mappen:
#   bash publish_site.sh
# Webbsidor på GitHubs gratiskonto måste ligga i ett publikt projekt. Det är bara den här sidan som blir publik,
# inte Bohus Strips kod.
set -uo pipefail
cd "$(dirname "$0")"
fail() { echo; echo "STOPP: $1"; exit 1; }
grep -q "000000-0000" index.html && fail "fyll i KGAB:s organisationsnummer i index.html först (sök efter 000000-0000)"
command -v gh >/dev/null || brew install gh || fail "kunde inte installera GitHubs verktyg (gh)"
gh auth status >/dev/null 2>&1 || gh auth login --web || fail "inloggningen på GitHub avbröts"
[ -d .git ] || git init -q -b main
git add index.html beta.html robots.txt sitemap.xml og-image.jpg CNAME bohus-strip.jpg logo.png logo-160.png favicon.png img audio video *.html llms.txt && git commit -qm "gunerstudio.se" || true
if ! git remote get-url origin >/dev/null 2>&1; then
    gh repo create gunerstudio-site --public --source . --push || fail "kunde inte skapa projektet på GitHub"
else
    git push -q origin main || fail "kunde inte skicka upp sidan"
fi
OWNER="$(gh api user -q .login)"
gh api -X POST "repos/$OWNER/gunerstudio-site/pages" -f "source[branch]=main" -f "source[path]=/" >/dev/null 2>&1 || true
gh api -X PUT "repos/$OWNER/gunerstudio-site/pages" -f "cname=gunerstudio.se" >/dev/null 2>&1 || true
echo
echo "Klart på GitHub. Lägg nu in DNS-posterna hos Strato (se instruktionen från Claude)."
echo "www-posten ska peka på:  $OWNER.github.io"
