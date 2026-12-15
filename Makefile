.PHONY: check
check:
	@grep -q 'location.replace("http://127.0.0.1:7468/callback"' site/mychart-cli/callback.html
	@grep -q 'location.replace("http://127.0.0.1:7470/callback"' site/modmed-cli/callback.html
	@for f in site/pixoo/index.html site/divoom-64-cli/index.html; do grep -q 'content="0; url=https://briochepixels.com/"' $$f || { echo "$$f: no redirect to briochepixels.com"; exit 1; }; done
	@for f in site/mychart-cli/terms.html site/mychart-cli/privacy.html site/index.html; do test -s $$f; done
	@for f in site/meta-cli/index.html site/meta-cli/callback.html site/youtube-cli/index.html site/tiktok-cli/index.html site/creator-portal/index.html site/404.html; do grep -qF 'location.replace("https://creator-desk.github.io"+location.pathname+location.search+location.hash)' $$f || { echo "$$f: no redirect keeping path, query and fragment"; exit 1; }; grep -q '<noscript>' $$f || { echo "$$f: no noscript note"; exit 1; }; done
	@for f in site/creator-portal/privacy.html site/youtube-cli/privacy.html site/youtube-cli/terms.html site/tiktok-cli/privacy.html site/tiktok-cli/terms.html; do grep -q 'rel="canonical" href="https://creator-desk.github.io/' $$f || { echo "$$f: no canonical"; exit 1; }; grep -qE '<h1[^>]*>(Privacy policy|Terms of use)' $$f || { echo "$$f: no policy heading"; exit 1; }; [ $$(sed -e 's/<[^>]*>/ /g' $$f | wc -w) -ge 150 ] || { echo "$$f: too little policy text"; exit 1; }; grep -q '<base href="https://creator-desk.github.io/' $$f || { echo "$$f: no base href"; exit 1; }; ! grep -q 'location.replace' $$f || { echo "$$f: policy pages carry the text, not a redirect"; exit 1; }; done
	@python3 -I check_csp.py
	@echo ok
