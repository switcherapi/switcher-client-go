.PHONY: test fmt cover cover-html lint lint-install godoc-install docs vulncheck vulncheck-install

GOLANGCI_LINT_VERSION=v2.16.0
GOVULNCHECK_VERSION=v1.11.0

test-clean:
	go clean -testcache
	
test:
	go test -p 1 -v ./...

fmt-check:
	gofmt -s -l .

fmt:
	gofmt -s -w .

lint-install:
	go install github.com/golangci/golangci-lint/v2/cmd/golangci-lint@$(GOLANGCI_LINT_VERSION)

lint:
	golangci-lint run

docs:
	go doc -http

cover:
	go test -p 1 -coverprofile="coverage.out" ./...

cover-html:
	go tool cover -html="coverage.out"

vulncheck-install:
	go install golang.org/x/vuln/cmd/govulncheck@$(GOVULNCHECK_VERSION)

vulncheck:
	govulncheck ./...