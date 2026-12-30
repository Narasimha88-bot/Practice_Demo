pipeline {
    agent { label 'slave_node' }
    stages {
        stage ('Build the docker image') {
            steps {
                script {
                    sh 'docker build -t demo-webapp:1.0 .'
                }
            }
        }
        stage ('Run the docker image') {
            steps {
                script {
                    sh 'docker run -d -p 8084:8080 demo-webapp:1.0'
                }
            }
        }

    }
    post {
        failure {
            echo "build failed kindly check the console output for more details"
        }
        success {
            echo "Build completed successfully without any errors"
        }
    }
}