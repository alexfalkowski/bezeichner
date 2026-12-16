COVERAGE_WORKSPACE := /tmp/bezeichner-reports

include bin/build/make/help.mak
include bin/build/make/grpc.mak
include bin/build/make/git.mak
include bin/build/make/claude.mak
include bin/build/make/codex.mak

# Run application listing features across HTTP and gRPC.
features-list:
	@$(MAKE) features tags="@list"

# Run identifier generation features across HTTP and gRPC.
features-generate:
	@$(MAKE) features tags="@generate"

# Run identifier mapping features across HTTP and gRPC.
features-map:
	@$(MAKE) features tags="@map"

# Run service features, including configuration and observability.
features-service:
	@$(MAKE) features tags="not (@list or @generate or @map)"

# Run HTTP-tagged features.
features-http:
	@$(MAKE) features tags="@http"

# Run gRPC-tagged features.
features-grpc:
	@$(MAKE) features tags="@grpc"
