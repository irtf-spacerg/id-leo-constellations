# draft-fraire-spacerg-constellation-registry
# draft-fraire-spacerg-constellation-registry-01
versioned:
	@mkdir -p $@
.INTERMEDIATE: versioned/draft-fraire-spacerg-constellation-registry-01.md
.SECONDARY: versioned/draft-fraire-spacerg-constellation-registry-01.xml
versioned/draft-fraire-spacerg-constellation-registry-01.md: | versioned
	git show "draft-fraire-spacerg-constellation-registry-01:draft-fraire-spacerg-constellation-registry.md" | sed -e 's/draft-fraire-spacerg-constellation-registry-date/2026-12-18/g' -e 's/draft-fraire-spacerg-constellation-registry-latest/draft-fraire-spacerg-constellation-registry-01/g' -e '/^{::include [^\/]/{ s/^{::include /{::include versioned\/draft-fraire-spacerg-constellation-registry-01\//; }' >$@
	$(LIBDIR)/make-includes.sh "draft-fraire-spacerg-constellation-registry-01" "draft-fraire-spacerg-constellation-registry-01" "$@"
.INTERMEDIATE: versioned/draft-fraire-spacerg-constellation-registry-02.md
versioned/draft-fraire-spacerg-constellation-registry-02.md: draft-fraire-spacerg-constellation-registry.md | versioned
	sed -e 's/draft-fraire-spacerg-constellation-registry-date/2026-12-18/g' -e 's/draft-fraire-spacerg-constellation-registry-latest/draft-fraire-spacerg-constellation-registry-02/g' -e '/^{::include [^\/]/{ s/^{::include /{::include versioned\/draft-fraire-spacerg-constellation-registry-02\//; }' $< >$@
	$(LIBDIR)/make-includes.sh "HEAD" "draft-fraire-spacerg-constellation-registry-02" "$@"
diff-draft-fraire-spacerg-constellation-registry.html: versioned/draft-fraire-spacerg-constellation-registry-01.txt versioned/draft-fraire-spacerg-constellation-registry-02.txt
	-$(iddiff) $^ > $@
