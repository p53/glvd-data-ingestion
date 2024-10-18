#!/bin/bash

start=`date +%s`
function timing()
{
  end=`date +%s`
  # shellcheck disable=SC2046
  echo Execution time was `expr $end - $start` seconds.
}
trap timing EXIT

echo "run ${0}"

# shellcheck disable=SC2046
go vet $(cat .osc-packages-test)
rc=$?
if [ $rc -ne 0 ]; then
  echo "testing failed" >&2
  exit $rc
fi
