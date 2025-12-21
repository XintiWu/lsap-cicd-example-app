pipeline {
    agent any
    
    environment {
        DISCORD_WEBHOOK = credentials('discord-webhook-url')
        APP_NAME = 'myapp'
        // User information for notifications
        USER_NAME = credentials('user-name')
        STUDENT_ID = credentials('student-id')
    }
    
    stages {
        stage('Get Branch Name') {
            steps {
                script {
                    // Get branch name - try multiple methods
                    if (!env.BRANCH_NAME || env.BRANCH_NAME.isEmpty() || env.BRANCH_NAME == 'HEAD') {
                        // Method 1: Use GIT_BRANCH if available
                        def gitBranch = sh(
                            script: 'echo ${GIT_BRANCH:-}',
                            returnStdout: true
                        ).trim()
                        
                        if (gitBranch && !gitBranch.isEmpty()) {
                            env.BRANCH_NAME = gitBranch.replaceAll('origin/', '').replaceAll('.*/', '')
                        } else {
                            // Method 2: Get from remote branch that contains current commit
                            def branchName = sh(
                                script: 'git branch -r --contains HEAD | grep -E "(origin/dev|origin/main)" | head -1 | sed "s|origin/||" | xargs',
                                returnStdout: true
                            ).trim()
                            
                            if (branchName && !branchName.isEmpty()) {
                                env.BRANCH_NAME = branchName
                            } else {
                                // Method 3: Try to get from git name-rev
                                branchName = sh(
                                    script: 'git name-rev --name-only HEAD 2>/dev/null | sed "s|remotes/origin/||" | sed "s|^origin/||" | sed "s|~.*||"',
                                    returnStdout: true
                                ).trim()
                                env.BRANCH_NAME = branchName ?: 'unknown'
                            }
                        }
                    }
                    echo "Current branch: ${env.BRANCH_NAME}"
                }
            }
        }
        
        stage('Install Dependencies') {
            steps {
                sh 'npm install'
            }
        }
        
        stage('Static Analysis') {
            steps {
                script {
                    echo "Running ESLint on branch: ${env.BRANCH_NAME}"
                    sh 'npm run lint'
                }
            }
        }
        
        stage('Build & Deploy') {
            when {
                expression {
                    def branch = env.BRANCH_NAME
                    if (!branch || branch.isEmpty() || branch == 'HEAD' || branch == 'unknown') {
                        // Try to get branch name
                        def gitBranch = sh(
                            script: 'echo ${GIT_BRANCH:-}',
                            returnStdout: true
                        ).trim()
                        
                        if (gitBranch && !gitBranch.isEmpty()) {
                            branch = gitBranch.replaceAll('origin/', '').replaceAll('.*/', '')
                        } else {
                            branch = sh(
                                script: 'git branch -r --contains HEAD | grep -E "(origin/dev|origin/main)" | head -1 | sed "s|origin/||" | xargs',
                                returnStdout: true
                            ).trim()
                        }
                        env.BRANCH_NAME = branch ?: 'unknown'
                    }
                    echo "Checking branch for Build & Deploy: ${env.BRANCH_NAME}"
                    return env.BRANCH_NAME == 'dev' || env.BRANCH_NAME == 'main'
                }
            }
            steps {
                script {
                    // Ensure branch name is set correctly
                    if (!env.BRANCH_NAME || env.BRANCH_NAME.isEmpty() || env.BRANCH_NAME == 'HEAD' || env.BRANCH_NAME == 'unknown') {
                        def gitBranch = sh(
                            script: 'echo ${GIT_BRANCH:-}',
                            returnStdout: true
                        ).trim()
                        
                        if (gitBranch && !gitBranch.isEmpty()) {
                            env.BRANCH_NAME = gitBranch.replaceAll('origin/', '').replaceAll('.*/', '')
                        } else {
                            env.BRANCH_NAME = sh(
                                script: 'git branch -r --contains HEAD | grep -E "(origin/dev|origin/main)" | head -1 | sed "s|origin/||" | xargs',
                                returnStdout: true
                            ).trim()
                        }
                    }
                    
                    // Get Docker Hub username from credentials
                    withCredentials([usernamePassword(credentialsId: 'docker-hub-credentials', usernameVariable: 'DOCKER_USER', passwordVariable: 'DOCKER_PASS')]) {
                        env.DOCKER_HUB_USER = "${DOCKER_USER}"
                        
                        if (env.BRANCH_NAME == 'dev') {
                            // Staging Environment (dev branch)
                            stage('Read Version') {
                                script {
                                    // Read version from package.json using node (since npm install already ran)
                                    env.APP_VERSION = sh(
                                        script: 'node -p "require(\'./package.json\').version"',
                                        returnStdout: true
                                    ).trim()
                                    echo "Application version: ${env.APP_VERSION}"
                                }
                            }
                            
                            stage('Build Docker Image') {
                                sh """
                                    docker build -t ${env.DOCKER_HUB_USER}/${env.APP_NAME}:dev-${env.BUILD_NUMBER} .
                                    docker tag ${env.DOCKER_HUB_USER}/${env.APP_NAME}:dev-${env.BUILD_NUMBER} ${env.DOCKER_HUB_USER}/${env.APP_NAME}:v${env.APP_VERSION}
                                """
                            }
                            
                            stage('Push to Docker Hub') {
                                sh """
                                    echo \$DOCKER_PASS | docker login -u \$DOCKER_USER --password-stdin
                                    docker push ${env.DOCKER_HUB_USER}/${env.APP_NAME}:dev-${env.BUILD_NUMBER}
                                    docker push ${env.DOCKER_HUB_USER}/${env.APP_NAME}:v${env.APP_VERSION}
                                """
                            }
                            
                            stage('Deploy to Staging') {
                                sh """
                                    docker rm -f dev-app || true
                                    docker run -d --name dev-app -p 8081:3000 ${env.DOCKER_HUB_USER}/${env.APP_NAME}:dev-${env.BUILD_NUMBER}
                                """
                            }
                            
                            stage('Verify Staging') {
                                sh """
                                    sleep 5
                                    curl -f http://localhost:8081/health || exit 1
                                """
                            }
                        } else if (env.BRANCH_NAME == 'main') {
                            // Production Environment (main branch) - GitOps
                            stage('Read GitOps Config') {
                                script {
                                    def deployConfig = readFile('deploy.config').trim()
                                    env.TARGET_TAG = deployConfig
                                    echo "Deploying version: ${env.TARGET_TAG}"
                                }
                            }
                            
                            stage('Pull & Retag Artifact') {
                                sh """
                                    echo \$DOCKER_PASS | docker login -u \$DOCKER_USER --password-stdin
                                    docker pull ${env.DOCKER_HUB_USER}/${env.APP_NAME}:${env.TARGET_TAG}
                                    docker tag ${env.DOCKER_HUB_USER}/${env.APP_NAME}:${env.TARGET_TAG} ${env.DOCKER_HUB_USER}/${env.APP_NAME}:prod-${env.BUILD_NUMBER}
                                    docker push ${env.DOCKER_HUB_USER}/${env.APP_NAME}:prod-${env.BUILD_NUMBER}
                                """
                            }
                            
                            stage('Deploy to Production') {
                                sh """
                                    docker rm -f prod-app || true
                                    docker run -d --name prod-app -p 8082:3000 ${env.DOCKER_HUB_USER}/${env.APP_NAME}:prod-${env.BUILD_NUMBER}
                                """
                            }
                            
                            stage('Verify Production') {
                                sh """
                                    sleep 5
                                    curl -f http://localhost:8082/health || exit 1
                                """
                            }
                        }
                    }
                }
            }
        }
    }
    
    post {
        failure {
            script {
                // Format Discord message with all required fields
                def message = """🚨 **Build Failed** ❌

**Name:** ${env.USER_NAME}
**Student ID:** ${env.STUDENT_ID}
**Job Name:** ${env.JOB_NAME}
**Build Number:** ${env.BUILD_NUMBER}
**GitHub Repo URL:** ${env.GIT_URL}
**Branch:** ${env.BRANCH_NAME}
**Status:** ${currentBuild.currentResult}"""
                
                // Send to Discord webhook
                if (env.DISCORD_WEBHOOK) {
                    def jsonPayload = groovy.json.JsonOutput.toJson([content: message])
                    sh """
                        curl -X POST '${env.DISCORD_WEBHOOK}' \\
                             -H 'Content-Type: application/json' \\
                             -d '${jsonPayload}'
                    """
                } else {
                    echo "Discord webhook not configured. Message would be:"
                    echo message
                }
            }
        }
        always {
            cleanWs()
        }
    }
}
