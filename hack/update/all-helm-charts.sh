#!/bin/bash

if [ -z "$GITLAB_TOKEN" ]; then
    echo "valid gitlab token (GITLAB_TOKEN env variable) with read only privileges needs to be set"
    echo "example: export GITLAB_TOKEN=oauth2:glpat-xxxxxxxxxxx"
    exit 2
fi

# in osc-gardener-controller base dir
cd manifests/extensions

# upstream github.com hosted projects
bash ../../hack/update/github-helm-chart.sh networking-cilium-deployment.yaml https://github.com/gardener/gardener-extension-networking-cilium 1.21.0 gardener-extension-networking-cilium
bash ../../hack/update/github-helm-chart.sh os-gardenlinux-deployment.yaml https://github.com/gardener/gardener-extension-os-gardenlinux 0.17.0 gardener-extension-os-gardenlinux
bash ../../hack/update/github-helm-chart.sh provider-openstack-deployment.yaml https://github.com/gardener/gardener-extension-provider-openstack 1.30.3 gardener-extension-provider-openstack
bash ../../hack/update/github-helm-chart.sh shoot-dns-service-deployment.yaml https://github.com/gardener/gardener-extension-shoot-dns-service 1.37.1 gardener-extension-shoot-dns-service

# internal (prefix osc-)
bash ../../hack/update/internal-helm-chart.sh osc-minio-deployment.yaml https://$GITLAB_TOKEN@gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-extension-minio v0.7.1-11 osc-gardener-extension-minio
bash ../../hack/update/internal-helm-chart.sh osc-otc-deployment.yaml https://$GITLAB_TOKEN@gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-extension-otc 0.7.8 osc-gardener-extension-otc
bash ../../hack/update/internal-helm-chart.sh osc-powerdns-deployment.yaml https://$GITLAB_TOKEN@gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-extension-powerdns v0.12.9-11 osc-gardener-extension-powerdns
bash ../../hack/update/internal-helm-chart.sh osc-shoot-dexclient-deployment.yaml https://$GITLAB_TOKEN@gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-extension-shoot-dexclient v0.5.9-11 osc-gardener-extension-shoot-dexclient
bash ../../hack/update/internal-helm-chart.sh osc-cert-manager-deployment.yaml https://$GITLAB_TOKEN@gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-extension-cert-manager v0.7.4-11 osc-gardener-extension-cert-manager
