#!/bin/bash
set -e

IMAGE=$1
if [ -z "$IMAGE" ]; then
    echo "Usage: $0 <image-name>"
    exit 1
fi

SEVERITY="CRITICAL"

echo "Scanning image $IMAGE for $SEVERITY vulnerabilities..."
trivy image --severity $SEVERITY --no-progress --exit-code 1 $IMAGE