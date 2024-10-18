#!/bin/bash

set -e
start=`date +%s`
function timing()
{
  end=`date +%s`
  # shellcheck disable=SC2046
  # disable=SA1019
  echo Execution time was `expr $end - $start` seconds.
}
trap timing EXIT

# shellcheck disable=SC2046
# disable=SA1019
staticcheck -checks all,-ST1000,-ST1003,-ST1005,-SA1019 $(cat .osc-packages-test)
