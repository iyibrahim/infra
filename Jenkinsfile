pipeline {
  agent any
  environment {
    TERRAGRUNT = "terragrunt"
    GOOGLE_CREDENTIALS = credentials('gcp-service-account-json') // Jenkins file credential with ID
  }
  parameters {
    string(name: 'ENV', defaultValue: 'dev', description: 'Environment to deploy')
    booleanParam(name: 'APPLY', defaultValue: false, description: 'Set to true to apply the changes')
  }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Prepare') {
      steps {
        sh '''
          echo "$GOOGLE_CREDENTIALS" > /tmp/gcp-sa.json
          export GOOGLE_APPLICATION_CREDENTIALS=/tmp/gcp-sa.json
        '''
      }
    }
    stage('Lint & Static Analysis') {
      steps {
        sh '''
          # run tflint (if installed) or tfsec, checkov etc.
          echo "Skipping optional lint tools in this demo"
        '''
      }
    }
    stage('Terragrunt Init & Plan') {
      steps {
        dir("live/envs/${params.ENV}/webserver") {
          sh 'terragrunt init -no-color'
          sh 'terragrunt plan -out=plan.tfplan -no-color'
          sh 'terragrunt show -json plan.tfplan > plan.json || true'
          archiveArtifacts artifacts: 'plan.json', allowEmptyArchive: true
        }
      }
    }
    stage('Apply') {
      when { expression { return params.APPLY == true } }
      steps {
        dir("live/envs/${params.ENV}/webserver") {
          sh 'terragrunt apply -auto-approve plan.tfplan'
        }
      }
    }
    stage('Post') {
      steps {
        echo "Done pipeline"
      }
    }
  }
}
