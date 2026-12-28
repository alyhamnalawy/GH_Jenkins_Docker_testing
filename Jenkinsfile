pipeline {
    agent any
    stages {
        stage('Test') {
            steps {
                sh 'python3 -m pytest -v --junitxml=results.xml'
            }
        }
    }
    post {
        always {
            junit 'results.xml'
        }
    }
}
