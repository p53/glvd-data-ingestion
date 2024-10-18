#!/bin/bash -x

echo "${MTR_GITLAB_PASSWORD}" | docker login --username "${MTR_GITLAB_LOGIN}" --password-stdin "${MTR_GITLAB_HOST}"
while read -r repo target version; do

    repo_basename="${repo#*/}"
    if [ -z "${repo_basename}" ]; then
	    continue
    fi

    target_basename="${target#*/}"
    mtr_status=$(curl -sw '%{http_code}' "https://${MTR_GITLAB_HOST}/v1/repositories/${target_basename}/tags" -o /dev/null)
    if [[ "${mtr_status}" == "200" ]]; then
      res=$(curl -s "https://${MTR_GITLAB_HOST}/v1/repositories/${target_basename}/tags" | jq -r ".[\"${version}\"]")
      if [[ "${res}" != "null" ]]; then
          echo "${repo}:${version} appears to be present in MTR"
          continue
      fi
    fi
    if [ -n "${repo}" ]; then 
        docker pull -q "${repo}:${version}" && \
        docker tag "${repo}:${version}" "${target}:${version}" && \
        docker push -q "${target}:${version}"
        curl -H "Authorization: Bearer $MTR_GITLAB_TOKEN" -H 'Content-Type: application/json' -XPOST https://${MTR_GITLAB_HOST}/api/v1/repository/${target_basename}/changevisibility -d '{"visibility": "public"}'
    fi

done < hack/osc-images.list
