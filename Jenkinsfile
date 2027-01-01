pipeline {
    agent any

    // PASO 1: cada minuto Jenkins mira si hay un commit nuevo en Git. Si lo hay, arranca.
    triggers {
        pollSCM('* * * * *')
    }

    options {
        // Si llega un commit nuevo, se cancela la ejecución anterior que siga esperando
        disableConcurrentBuilds(abortPrevious: true)
    }

    environment {
        // Cada ejecución crea su propia versión: miapp:1, miapp:2, miapp:3...
        IMAGEN = "miapp:${BUILD_NUMBER}"
    }

    stages {

        // PASO 2a
        stage('Compilar') {
            steps {
                sh 'docker build -t $IMAGEN .'
            }
        }

        // PASO 2b: si el código no cumple las reglas o fallan los tests, el pipeline se para aquí
        stage('Quality Gate') {
            steps {
                sh 'docker run --rm $IMAGEN npm run lint'
                sh 'docker run --rm $IMAGEN npm test'
            }
        }

        // PASO 3
        stage('Desplegar en DESA') {
            steps {
                sh 'bash scripts/desplegar.sh app-desa 8081 DESARROLLO'
            }
        }

        // PASO 4
        stage('Pruebas en DESA') {
            steps {
                sh 'bash scripts/probar.sh 8081 DESARROLLO'
            }
        }

        // PASO 5a: una persona decide si la versión pasa a producción
        stage('Aprobar paso a PRODUCCIÓN') {
            options {
                timeout(time: 1, unit: 'HOURS')
            }
            steps {
                input message: "¿Desplegar ${IMAGEN} en PRODUCCIÓN?", ok: 'Desplegar'
            }
        }

        // PASO 5b: se despliega LA MISMA imagen que se ha probado en DESA, no se compila otra vez
        stage('Desplegar en PRODUCCIÓN') {
            steps {
                sh 'bash scripts/desplegar.sh app-prod 8082 PRODUCCION'
                sh 'bash scripts/probar.sh 8082 PRODUCCION'
            }
        }
    }
}
