#!/bin/bash

#Fetch hash of last commited tag.
TAG_COMMIT=$(git rev-list --tags --max-count=1)
COMMIT_COUNT=0

#if the tag exists, fetch the amount of commits since last tag.
if [ -n "$TAG_COMMIT" ]
then
  TAG=$(git describe --tags "$TAG_COMMIT")
  COMMIT_COUNT=$(git rev-list "$TAG"..HEAD --count)
else
  COMMIT_COUNT=$(git rev-list HEAD --count)
fi

WEEKDAY=$(date +%w)
DIFF=$(( (2-$WEEKDAY)%7 ))
VERSION=$(date -d"$(date)+$DIFF days"  +"%y.%V.$COMMIT_COUNT")
echo "$VERSION"
