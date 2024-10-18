#!/bin/bash

set -ex
start=`date +%s`
function timing()
{
  end=`date +%s`
  # shellcheck disable=SC2046
  echo Build execution time was `expr $end - $start` seconds.
}
trap timing EXIT

export GOPRIVATE="gitlab.devops.telekom.de"
export GOPROXY="https://proxy.golang.org"
export GOFLAGS="-mod=vendor"

OSC_VERSION="${OSC_VERSION:-$(cat VERSION)}"
OSC_COMMIT_SHA="${OSC_COMMIT_SHA:-$(git rev-parse --short HEAD)}"

LDFLAGS="${LDFLAGS} -X gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-controller.git/pkg/version.OperatorVersion=${OSC_VERSION} \
-X gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-controller.git/pkg/version.Commit=${OSC_COMMIT_SHA}"

go build -a -installsuffix cgo -o build/_output/controller -ldflags "${LDFLAGS}" ./main.go
