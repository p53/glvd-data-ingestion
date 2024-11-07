#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail

# init
if [[ -n $OSC_CI_USER && -n $OSC_CI_PASSWORD ]]; then
    git config --global url."https://${OSC_CI_USER}:${OSC_CI_PASSWORD}@gitlab.devops.telekom.de/".insteadOf "https://gitlab.devops.telekom.de/"
fi
git config --global user.email "osc-gardener-bot@t-systems.com"
git config --global user.name "OSC Gardener Release BOT"

# checkout main branch
git remote set-url --push origin https://gitlab.devops.telekom.de/cas-devs/osc/gardener/upstream/glvd/glvd-data-ingestion.git
git checkout osc-main
git fetch --all
git reset --hard origin/osc-main
git pull

CURRENT_VERSION=$(cat VERSION)
NEXT_VERSION=$(echo ${CURRENT_VERSION} | awk -F. -v OFS=. 'NF==1{print ++$NF}; NF>1{if(length($NF+1)>length($NF))$(NF-1)++; $NF=sprintf("%0*d", length($NF), ($NF+1)%(10^length($NF))); print}')
echo $NEXT_VERSION > VERSION

git add VERSION
git commit -m "version $NEXT_VERSION"
git push