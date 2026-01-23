pipeline {
    agent any

    environment {
        DOCKER_USER = 'adrielmaximus'
        IMAGE_NAME = 'backup'
    }

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/AdrielMaximus/Docker'
            }
        }

        stage('Build Image') {
            steps {
                script {
                    def date = sh(
                        script: "date +%Y-%m-%d",
                        returnStdout: true
                    ).trim()

                    env.IMAGE_TAG = "${IMAGE_NAME}-${date}"

                    sh """
                        docker build -t ${DOCKER_USER}/${IMAGE_TAG} .
                    """
                }
            }
        }

        stage('Login Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh "echo $DOCKER_PASS | docker login -u $DOCKER_USER --password-stdin"
                }
            }
        }

        stage('Push Image') {
            steps {
                sh "docker push ${DOCKER_USER}/${IMAGE_TAG}"
            }
        }
    }
}
