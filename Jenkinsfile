pipeline {
    agent any

    triggers {
        cron('00 19 * * *')
    }
    // MINUTO  HORA  DIA_DO_MÊS  MÊS  DIA_DA_SEMANA

    environment {
        COMPOSE_BUILD = 'docker-compose.build.yml'
        COMPOSE_TEST  = 'docker-compose.test.yml'
    }

    stages {
        stage('Verificar Docker') {
            steps {
                sh 'docker version'
                sh 'docker compose version'
            }
        }

        stage('Build (container)') {
            steps {
                // Constrói a imagem e sobe o container de build; o exit code do container define o resultado
                sh 'docker compose -f $COMPOSE_BUILD -p conversor-build up --build --abort-on-container-exit --exit-code-from build'
            }
            post {
                always {
                    sh 'docker compose -f $COMPOSE_BUILD -p conversor-build down --remove-orphans || true'
                }
            }
        }

        stage('Testes (container)') {
            steps {
                catchError(buildResult: 'UNSTABLE', stageResult: 'UNSTABLE') {
                    sh 'docker compose -f $COMPOSE_TEST -p conversor-test up --build --abort-on-container-exit --exit-code-from test'
                }
            }
            post {
                always {
                    // Copia os relatórios de dentro do container de teste para o workspace do Jenkins
                    sh '''
                        rm -rf reports coverage
                        docker cp conversor-test:/app/reports ./reports || true
                        docker cp conversor-test:/app/coverage ./coverage || true
                    '''
                    sh 'docker compose -f $COMPOSE_TEST -p conversor-test down --remove-orphans || true'
                    junit allowEmptyResults: true, testResults: 'reports/junit.xml'
                    recordCoverage(tools: [[parser: 'COBERTURA', pattern: 'coverage/cobertura-coverage.xml']])
                }
            }
        }
    }
}
