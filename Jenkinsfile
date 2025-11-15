pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/OulaliSamya/jenkins-demo',
                    credentialsId: 'github-token'
            }
        }

        stage('Build Docker Image') {
            steps {
                // Juste pour vérifier que Jenkins voit bien Docker
                bat 'docker --version'

                // Construire l'image Docker
                bat 'docker build -t samya16394/jenkins-python-test:latest .'
            }
        }

        stage('Run container (test)') {
            steps {
                // Lancer le container pour vérifier que tout marche
                bat 'docker run --rm samya16394/jenkins-python-test:latest'
            }
        }

        stage('Push to DockerHub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    // Login DockerHub avec les credentials que tu as créés
                    bat 'docker login -u %DOCKER_USER% -p %DOCKER_PASS%'

                    // Push de l'image vers DockerHub
                    bat 'docker push samya16394/jenkins-python-test:latest'
                }
            }
        }
    }
}
