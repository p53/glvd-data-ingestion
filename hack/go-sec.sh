#!/bin/bash

set -e
start=`date +%s`
function timing()
{
  end=`date +%s`
  # shellcheck disable=SC2046
  echo Execution time was `expr $end - $start` seconds.
}
trap timing EXIT

echo "run ${0}"
gosec -severity medium -confidence medium -exclude=G110 ./...
