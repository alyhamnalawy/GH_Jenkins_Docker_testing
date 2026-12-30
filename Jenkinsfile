pipeline {
    agent none
    stages {
        stage('Build') {
            agent { label 'build' }
            steps {
                echo "Start build process"
                sh 'make clean'
                sh 'make'
                stash name: 'program', includes: 'app.exe'
            }
        }
        stage('Test') {
            agent { label 'test' }
            steps {
                echo "Start test process"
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
