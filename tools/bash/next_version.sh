#!/bin/bash
WEEKDAY=$(date +%w)
DIFF=$(( ((2-$WEEKDAY)+7)%7 ))
VERSION=$(date -d"$(date)+$DIFF days"  +"%y.%V.0")
echo "$VERSION"
