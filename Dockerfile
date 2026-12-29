FROM jenkins/jenkins:lts-jdk21
USER root
RUN apt-get update && apt-get install -y python3 python3-pytest
USER jenkins
RUN jenkins-plugin-cli --plugins blueocean docker-workflow warnings-ng coverage
