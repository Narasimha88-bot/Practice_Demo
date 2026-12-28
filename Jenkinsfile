pipeline {
    agent { label 'slave_node' }
    stages {
        stage ('checkout stage') {
            steps {
                git branch: 'main', url: 'https://github.com/Narasimha88-bot/Practice_Demo.git'
            }
        }
        stage ('package the code'){
            steps {
                sh 'mvn clean package'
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