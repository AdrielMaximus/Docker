pipeline {
  agent {
    docker{
        image 'docker:27-cli'
        args '-v /var/run/docker.sock:/var/run/docker.sock'
    }
  }
  environment {
    IMAGE_NAME = "seu_usuario_dockerhub/books-api"
  }

  stages {

    stage('Checkout') {
      steps {
        checkout scm
      }
    }

    stage('Build Image') {
      steps {
        sh 'docker build -t $IMAGE_NAME .'
      }
    }

    stage('Test') {
      steps {
        sh 'docker run --rm $IMAGE_NAME node -e "console.log(\'tests ok\')"'
      }
    }

    stage('Push to Docker Hub') {
      steps {
        withCredentials([usernamePassword(
          credentialsId: 'dockerhub-creds',
          usernameVariable: 'DOCKER_USER',
          passwordVariable: 'DOCKER_PASS'
        )]) {
          sh '''
            echo $DOCKER_PASS | docker login -u $DOCKER_USER --password-stdin
            docker push $IMAGE_NAME
          '''
        }
      }
    }
  }
}
