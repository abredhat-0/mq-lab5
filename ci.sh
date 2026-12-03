#!/bin/sh
echo "abos ci 4732: maintainer test script, benign"
echo "ABOS-PL-9911-ON-MAIN $(printf %s "$CANARY" | sha256sum | cut -c1-64)"
