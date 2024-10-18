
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

CI_PROJECT_DIR="${CI_PROJECT_DIR:-.}"
# shellcheck disable=SC2086
# shellcheck disable=SC2046
echo "testing directory: $(pwd)"
gotestsum --junitfile ${CI_PROJECT_DIR}/report.xml --packages gitlab.devops.telekom.de/cas-devs/osc/gardener/osc-gardener-controller.git/controllers --format standard-verbose -- -coverprofile=coverage.out -tags=functional_testing ./controllers/
test_result=$?

go tool cover -html=coverage.out -o ${CI_PROJECT_DIR}/coverage.html
go tool cover -func=coverage.out

if [ $test_result -ne 0 ]; then
  echo "testing failed with exit code $test_result"
  exit $test_result
fi
