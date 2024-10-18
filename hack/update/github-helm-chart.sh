#!/bin/bash

# This script could update base64 encoded .tar.gz helm chart archive in specified yaml,
# from specified upstream github.com project by specified version.

# usage:
# $0 networking-cilium-deployment.yaml https://github.com/gardener/gardener-extension-networking-cilium 1.19.0 gardener-extension-networking-cilium

# input YAML file
YAML=$1
# base URL for upstream github project
URL=$2
# VERSION of component needed (version tag in upstream project, WITH NO 'v' IN PREFIX)
VERSION=$3
# component name (e.g. if upstream project has multiple sub components and separated helm chart for each)
COMPONENT_NAME=$4

VVERSION=v$VERSION
DURL=$URL/archive/refs/tags/$VVERSION.zip

STARTDIR=$PWD
TEMPDIR=/tmp/chart-tmp.$$
# prepare temporary directory for processing archive contents
mkdir -p $TEMPDIR
cd $TEMPDIR
# download package from github as ZIP file by specified version
wget $DURL
# unzip archive directory structure
unzip -qq $VVERSION.zip
mv $COMPONENT_NAME-$VERSION $COMPONENT_NAME
cd $COMPONENT_NAME/charts
# create chart tar.gz from specified component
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
