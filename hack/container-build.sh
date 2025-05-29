#!/bin/bash

set -e
start=`date +%s`
function timing()
{
  end=`date +%s`
  # shellcheck disable=SC2046
  echo Container build time was `expr $end - $start` seconds.
}
trap timing EXIT

cd $GOPATH || exit

LABEL=""
if [[ "$2" =~ ^dev$|^feature-.*|^bugfix-.*|^v[0-9]+\.[0-9]+\.[0-9]+-[0-9]+\.ci-.* ]]; then
    LABEL='--label quay.expires-after=14d'
    echo "set $LABEL"
fi

cd ${GOPATH}/src/${CI_SERVER_HOST}/${CI_PROJECT_PATH}.git
docker build --build-arg OSC_BUILD_VERSION=$2 --build-arg OSC_BUILD_COMMIT_SHA=${CI_COMMIT_SHA}  $LABEL --build-arg CI_SERVER_HOST=${CI_SERVER_HOST} --build-arg CI_PROJECT_PATH=${CI_PROJECT_PATH} --tag ${CI_PROJECT_NAME}:$2 -f Dockerfile .
docker tag ${CI_PROJECT_NAME}:$2 ${MTR_GITLAB_HOST}/$1/${CI_PROJECT_NAME}:$2
docker login -u $MTR_GITLAB_LOGIN -p $MTR_GITLAB_PASSWORD $MTR_GITLAB_HOST
docker push ${MTR_GITLAB_HOST}/$1/${CI_PROJECT_NAME}:$2

echo "CI_PROJECT_NAME: ${CI_PROJECT_NAME}"
echo "second input: $2"
echo "MTR_GITLAB_HOST: ${MTR_GITLAB_HOST}"
echo "first input: $1"
echo "CI_PROJECT_NAME: ${CI_PROJECT_NAME}"
echo "docker tag: ${CI_PROJECT_NAME}:$2 ${MTR_GITLAB_HOST}/$1/${CI_PROJECT_NAME}:$2"
echo "docker push: ${MTR_GITLAB_HOST}/$1/${CI_PROJECT_NAME}:$2"

# sign image in MTR based on digest
source hack/cosign-main.sh
cosign-main $2
