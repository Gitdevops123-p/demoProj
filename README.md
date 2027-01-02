# DevSecOps Mini Project

A Jenkins CI/CD pipeline that checks code and images before deploying a website to AWS EC2.

![Pipeline](screenshots/1-pipeline.png)

## Setup
| Server | Role |
|---|---|
| Developer | Pushes code to GitHub |
| Jenkins | Runs checks, builds and pushes the image |
| Web server | Pulls and runs the container |

A GitHub webhook is configured to trigger the Jenkins job.

## Security checks
| Tool | Checks | Build stops on |
|---|---|---|
| Gitleaks | Secrets in the code | Any leak found |
| Hadolint | Dockerfile | Errors |
| Trivy | Docker image | Critical vulnerabilities with a fix |

## Results
**Gitleaks: no leaks found**
![Gitleaks](screenshots/2-gitleaks.png)

**Hadolint: blocked a Dockerfile that used sudo**
![Hadolint](screenshots/3-hadolint.png)

**Trivy: 21 critical vulnerabilities in an old base image**
![Trivy](screenshots/4-trivy.png)

**Passing build and live website**
![Success](screenshots/5-success.png)

## Pipeline script
See [build.sh](build.sh). Docker Hub access is stored in Jenkins Credentials.
