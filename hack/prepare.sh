#!/usr/bin/env bash

set -o errexit
set -o nounset
set -o pipefail

CURRENT_VERSION=$(cat VERSION)
NEXT_VERSION=$(echo ${CURRENT_VERSION} | awk -F. -v OFS=. 'NF==1{print ++$NF}; NF>1{if(length($NF+1)>length($NF))$(NF-1)++; $NF=sprintf("%0*d", length($NF), ($NF+1)%(10^length($NF))); print}')
echo $NEXT_VERSION > VERSION
