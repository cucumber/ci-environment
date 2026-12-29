CI_ENVIRONMENTS = lib/src/ci_environments.g.dart

.PHONY: copy-ci-environment clean-ci-environment

copy-ci-environment:
	jq -r -f tool/generate.jq ../CiEnvironments.json > $(CI_ENVIRONMENTS)

clean-ci-environment:
	rm -f $(CI_ENVIRONMENTS)
