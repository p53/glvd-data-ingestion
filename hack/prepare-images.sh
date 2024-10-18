#!/bin/bash

work_dir=$(pwd)
bin_path=$(go env GOPATH)
tmp_dir=$(mktemp -d -t local-build)
echo $tmp_dir
cd $tmp_dir
export GOPRIVATE="gitlab.devops.telekom.de"
export GOFLAGS=""
git clone https://gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-image-helper
echo "build binary..."
cd osc-gardener-image-helper
go build -o ${bin_path}/bin/osc-gardener-image-helper main.go

echo "cleanup..."
rm -rf $tmp_dir

echo "prepare..."
${bin_path}/bin/osc-gardener-image-helper -work-dir $work_dir