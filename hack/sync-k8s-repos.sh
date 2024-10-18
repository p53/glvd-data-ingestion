#!/bin/bash

skopeo --insecure-policy sync \
--src yaml \
--dest docker hack/sync-k8s-repos.yaml \
--dest-creds=${MTR_GITLAB_LOGIN}:${MTR_GITLAB_PASSWORD} \
${MTR_GITLAB_HOST}/osc/gardener
