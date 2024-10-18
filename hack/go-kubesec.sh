#!/bin/bash

start=`date +%s`
function timing()
{
  end=`date +%s`
  # shellcheck disable=SC2046
  echo Execution time was `expr $end - $start` seconds.
}
trap timing EXIT

KUBESEC_FILES=$(find . -name '*.yaml' -exec grep -l "apiVersion" {} +)

ISSUES_FOUND=false
for FILE_TO_CHECK in $KUBESEC_FILES
do
  echo "kubesec scan $FILE_TO_CHECK"
	kubesec scan $FILE_TO_CHECK | jq --exit-status '.[].score < 0' >/dev/null
	rc=$?
	if [ $rc -eq 0 ]; then
    echo "kubesec issue for $FILE_TO_CHECK"
    kubesec scan $FILE_TO_CHECK
    ISSUES_FOUND=true
  fi
done

if $ISSUES_FOUND; then
  echo "exit with error..."
  exit 1
fi
