Jenkins CI learning project

A practice project for learning Jenkins pipelines with Docker on Windows. It builds a small C program on one Jenkins agent, then runs it and the Python tests on another.

Status (30 December 2026)
Part	State
Jenkins controller in Docker, with plugins	Working
Pipeline from Jenkinsfile, Python test report	Working on the controller
build agent	Connected
test agent	Image built, connection not yet confirmed
Two-node Jenkinsfile	Written, not yet confirmed
Flow
git push -> GitHub -> Jenkins (polls every 2 min)
   Build stage (build agent): make -> stash app.exe
   Test stage  (test agent):  unstash -> run app.exe -> pytest -> report
Layout
Path	Purpose
calc.py, text_utils.py	Python scripts
test_*.py	Python tests
src/	C source code
Makefile	Compiles the C program (Windows and Linux)
Jenkinsfile	The pipeline
Dockerfile	Jenkins controller image
agents/Dockerfile	Build agent image (gcc, make)
agents/test.Dockerfile	Test agent image (Python, pytest)
Build the images

Run from the project folder:

docker build -t my-jenkins .
docker build -t jenkins-build-agent agents
docker build -t jenkins-test-agent -f agents\test.Dockerfile agents
Start after a reboot

Open Docker Desktop, then:

docker start jenkins build-agent test-agent

Jenkins: http://localhost:8080 (job hello, branch Master).

First-time setup (network, nodes, secrets) is in the reference document, "Jenkins with Docker: From Zero to Two Agents".

Never commit agent secrets or passwords.
