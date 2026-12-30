pipeline {
    agent none
    stages {
        stage('Build') {
            agent { label 'build' }
            steps {
                sh 'make clean'
                sh 'make'
                stash name: 'program', includes: 'app.exe'
            }
        }
        stage('Test') {
            agent { label 'test' }
            steps {
                unstash 'program'
                sh './app.exe'
                sh 'python3 -m pytest -v --junitxml=results.xml'
            }
            post {
                always {
                    junit 'results.xml'
                }
            }
        }
    }
}
