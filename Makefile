.PHONY: check
check:
	@grep -q 'location.replace("http://127.0.0.1:7468/callback"' site/mychart-cli/callback.html
	@grep -q 'location.replace("http://127.0.0.1:7470/callback"' site/modmed-cli/callback.html
	@grep -q 'content="0; url=https://creator-desk.github.io/divoom-64-cli/"' site/pixoo/index.html
	@for f in site/mychart-cli/terms.html site/mychart-cli/privacy.html site/index.html; do test -s $$f; done
	@for f in site/404.html site/meta-cli/callback.html site/meta-cli/index.html site/youtube-cli/index.html site/youtube-cli/privacy.html site/youtube-cli/terms.html site/tiktok-cli/index.html site/tiktok-cli/privacy.html site/tiktok-cli/terms.html site/creator-portal/index.html site/creator-portal/privacy.html site/divoom-64-cli/index.html; do grep -q 'https://creator-desk.github.io' $$f || { echo "$$f: no redirect"; exit 1; }; done
	@echo ok
