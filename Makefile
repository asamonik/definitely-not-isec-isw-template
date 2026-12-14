package := local/definitely-not-isec-isw-template
version := 1.0.0
source := $(CURDIR)/$(version)

data := $(or $(XDG_DATA_HOME),$(HOME)/.local/share)
packages := $(or $(TYPST_PACKAGE_PATH),$(data)/typst/packages)
target := $(packages)/$(package)/$(version)

.PHONY: preview install

# Test the starter in a temporary package directory.
preview:
	@mkdir -p output/pdf
	@work=$$(mktemp -d) && \
	trap 'rm -rf "$$work"' EXIT && \
	export TYPST_PACKAGE_PATH="$$work" && \
	mkdir -p "$$work/$(package)" && \
	ln -s "$(source)" "$$work/$(package)/$(version)" && \
	if typst init @$(package):$(version) "$$work/report" 2>"$$work/init.log"; then \
		typst compile "$$work/report/report.typ" output/pdf/report.pdf; \
	else \
		cat "$$work/init.log" >&2; exit 1; \
	fi
	@echo "Built output/pdf/report.pdf"

install:
	@mkdir -p "$(packages)/$(package)"
	@test "$(source)" -ef "$(target)" || ln -sT "$(source)" "$(target)"
	@echo "Ready for typst init @$(package):$(version) my-report"
