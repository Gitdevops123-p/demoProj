# Jenkins Freestyle job > Execute shell
# DH_USER and DH_TOKEN come from Jenkins Credentials
set -e
IMAGE=$DH_USER/myweb:$BUILD_NUMBER
WEB_HOST=WEB_PRIVATE_IP   # replace in Jenkins

echo "--- Gitleaks ---"
docker run --rm -v "$PWD:/repo" ghcr.io/gitleaks/gitleaks:latest dir /repo --redact

echo "--- Hadolint ---"
docker run --rm -i hadolint/hadolint hadolint --failure-threshold error - < Dockerfile

echo "--- Build ---"
docker build -t $IMAGE .

echo "--- Trivy ---"
docker run --rm -v /var/run/docker.sock:/var/run/docker.sock -v trivy-cache:/root/.cache/ \
  aquasec/trivy:latest image --severity CRITICAL --ignore-unfixed --exit-code 1 $IMAGE

echo "--- Push ---"
echo "$DH_TOKEN" | docker login -u "$DH_USER" --password-stdin
docker push $IMAGE
docker logout

echo "--- Deploy ---"
ssh admin@$WEB_HOST "docker pull $IMAGE && (docker rm -f myweb || true) && docker run -d --name myweb --restart unless-stopped -p 80:80 $IMAGE"
