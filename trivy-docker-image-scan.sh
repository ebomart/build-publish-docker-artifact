```bash
#!/bin/bash

dockerImageName="$1"

if [[ -z "$dockerImageName" ]]; then
    echo "ERROR: Docker image name is required"
    exit 2
fi

echo "Scanning Docker image: $dockerImageName"

docker run --rm \
  -v "$WORKSPACE:/root/.cache/" \
  aquasec/trivy:0.58.1 \
  -q image --exit-code 1 --severity CRITICAL --light "$dockerImageName"

exit_code=$?

echo "Trivy Exit Code: $exit_code"

if [[ "$exit_code" -eq 1 ]]; then
    echo "CRITICAL vulnerabilities found"
    exit 1
elif [[ "$exit_code" -ne 0 ]]; then
    echo "Trivy scan failed due to an execution error"
    exit "$exit_code"
else
    echo "Trivy scan passed"
fi
```
