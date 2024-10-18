#!/bin/bash

if [[ -n $OSC_CI_USER && -n $OSC_CI_PASSWORD ]]; then
    git config --global url."https://${OSC_CI_USER}:${OSC_CI_PASSWORD}@gitlab.devops.telekom.de/".insteadOf "https://gitlab.devops.telekom.de/"
fi

# shellcheck disable=SC2155
go list ./... |  grep -v -E "/vendor/" > .osc-packages
go list ./... |  grep -v -E "/vendor/|/e2e" > .osc-packages-test

echo "All Packages:"
cat .osc-packages
echo "Test Packages:"
cat .osc-packages-test