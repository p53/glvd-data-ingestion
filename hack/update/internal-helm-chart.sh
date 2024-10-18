#!/bin/bash

# This script could update base64 encoded .tar.gz helm chart archive in specified yaml,
# from specified internal gitlab gardener project by specified version.

# usage:
# $0 osc-minio-deployment.yaml https://gitlab.devops.telekom.de/cas-devs/gardener/osc-gardener-extension-minio 0.3.3 osc-gardener-extension-minio

# input YAML file
YAML=$1
# base URL for upstream github project
URL=$2
# VERSION of component needed (version tag in upstream project, WITH NO 'v' IN PREFIX)
VERSION=$3
# component name (e.g. if upstream project has multiple sub components and separated helm chart for each)
COMPONENT_NAME=$4

VVERSION=v$VERSION

STARTDIR=$PWD
TEMPDIR=/tmp/chart-tmp.$$
# prepare temporary directory for processing archive contents
mkdir -p $TEMPDIR
cd $TEMPDIR
# clone repo from git. URL should contain access token in case it is required to access defined repo.
git clone $URL
cd $COMPONENT_NAME
git checkout $VVERSION
cd charts
# create chart tar.gz from specified component
#tar zcvf chart.tar.gz $COMPONENT_NAME/charts/$COMPONENT_NAME
tar zcvf chart.tar.gz $COMPONENT_NAME

# encode content with base64, with platform specific switches to base64 cmd
PLATFORM=$(uname -s)
if [ "$PLATFORM" == "Darwin" ]; then
	# MacOS X
	CHARTBASE64=$(base64 -i chart.tar.gz)
else
	# Linux, Windows/WSL
	CHARTBASE64=$(base64 -w0 chart.tar.gz)
fi
cd $STARTDIR
echo $CHARTBASE64
# now sed chart in source yaml file
sed -E "s#chart: (.*)#chart: $CHARTBASE64#" $YAML > $TEMPDIR/outfile.$$
mv -f $TEMPDIR/outfile.$$ $YAML
# cleanup temp directory
rm -rf $TEMPDIR
