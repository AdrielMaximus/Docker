pipeline {
  agent {
    docker {
      image 'docker:27-cli'
      args '-v /var/run/docker.sock:/var/run/docker.sock'
    }
  }

  environment {
    DOCKERHUB_USER = 'adrielmaximus'
    IMAGE_NAME = 'backup'
  }

  stages {

    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build Image') {
      steps {
        script {
          def DATE = sh(
            script: "date +%Y-%m-%d",
            returnStdout: true
          ).trim()

          env.TAG = "${IMAGE_NAME}-${DATE}"

          sh """
            docker build -t ${DOCKERHUB_USER}/${TAG} .
          """
        }
      }
    }

    stage('Login Docker Hub') {
      steps {
        withCredentials([usernamePassword(
          credentialsId: 'dockerhub-creds',
          usernameVariable: 'USER',
          passwordVariable: 'PASS'
        )]) {
          sh 'echo $PASS | docker login -u $USER --password-stdin'
        }
      }
    }

    stage('Push Image') {
      steps {
        sh 'docker push ${DOCKERHUB_USER}/${TAG}'
      }
    }
  }
}
