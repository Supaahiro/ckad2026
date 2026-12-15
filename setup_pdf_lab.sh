#!/bin/bash

#############################################################
# CKAD Practice Lab Setup - PDF Dump (Relevant Questions Only)
# Platform: Killercoda (https://killercoda.com/playgrounds/scenario/kubernetes)
# Total Questions: 17 (filtered from 33)
# Source: DumpsGate PDF - Relevant questions only
#############################################################

set -e

echo "=========================================="
echo "CKAD Practice Lab Setup - PDF Edition"
echo "17 Relevant Questions Only"
echo "=========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

#############################################################
# QUESTION 2: Create Secret and Consume in Pod
#############################################################

setup_pdf_q2() {
    echo -e "${YELLOW}[PDF-Q2] Setting up: Secret with nginx pod${NC}"
    
    echo -e "${GREEN}✓ PDF-Q2 Setup Complete (No initial resources needed)${NC}"
    echo "Task: Create secret 'another-secret' (key1=value4), pod 'nginx-secret'"
    echo "      Environment variable: COOL_VARIABLE"
    echo ""
}

#############################################################
# QUESTION 3: Pod with Resource Requests
#############################################################

setup_pdf_q3() {
    echo -e "${YELLOW}[PDF-Q3] Setting up: Resource Requests${NC}"
    
    # Create namespace
    kubectl create ns pod-resources --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q3 Setup Complete${NC}"
    echo "Task: Create pod 'nginx-resources' requesting 200m CPU, 1Gi memory"
    echo ""
}

#############################################################
# QUESTION 5: Update Deployment ServiceAccount
#############################################################

setup_pdf_q5() {
    echo -e "${YELLOW}[PDF-Q5] Setting up: Update Deployment SA${NC}"
    
    # Create namespace
    kubectl create ns production --dry-run=client -o yaml | kubectl apply -f -
    
    # Create ServiceAccount
    kubectl create sa restrictedservice -n production --dry-run=client -o yaml | kubectl apply -f -
    
    # Create deployment with default SA
    kubectl create deploy app-a --image=nginx -n production --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q5 Setup Complete${NC}"
    echo "Task: Update 'app-a' to use SA 'restrictedservice'"
    echo ""
}

#############################################################
# QUESTION 11: Rolling Update with Strategy
#############################################################

setup_pdf_q11() {
    echo -e "${YELLOW}[PDF-Q11] Setting up: Rolling Update Strategy${NC}"
    
    # Create namespace
    kubectl create ns kdpd00202 --dry-run=client -o yaml | kubectl apply -f -
    
    # Create app deployment
    kubectl create deploy app --image=nginx:1.20 -n kdpd00202 --dry-run=client -o yaml | kubectl apply -f -
    
    # Create web1 deployment
    kubectl create deploy web1 --image=lfccncf/nginx:1.12 -n kdpd00202 --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q11 Setup Complete${NC}"
    echo "Task: Update maxSurge=5%, maxUnavailable=2%, update web1 to 1.13, rollback app"
    echo ""
}

#############################################################
# QUESTION 12: Scale Deployment and Create NodePort Service
#############################################################

setup_pdf_q12() {
    echo -e "${YELLOW}[PDF-Q12] Setting up: Scale + NodePort Service${NC}"
    
    # Create namespace
    kubectl create ns kdsn00101 --dry-run=client -o yaml | kubectl apply -f -
    
    # Create deployment
    kubectl create deploy kdsn00101-deployment --image=nginx -n kdsn00101 --replicas=2 --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q12 Setup Complete${NC}"
    echo "Task: Add label func=webFrontEnd, scale to 4, create NodePort service 'cherry'"
    echo ""
}

#############################################################
# QUESTION 14: Create CronJob
#############################################################

setup_pdf_q14() {
    echo -e "${YELLOW}[PDF-Q14] Setting up: CronJob${NC}"
    
    mkdir -p /opt/KDPD00301
    
    echo -e "${GREEN}✓ PDF-Q14 Setup Complete${NC}"
    echo "Task: Create CronJob 'hello' running 'date' every minute (22s timeout)"
    echo "      Save to /opt/KDPD00301/periodic.yaml"
    echo ""
}

#############################################################
# QUESTION 15: Fix Deployment Image
#############################################################

setup_pdf_q15() {
    echo -e "${YELLOW}[PDF-Q15] Setting up: Fix Deployment Image${NC}"
    
    # Create deployment with wrong image
    kubectl create deploy hello-deploy --image=nginx:wrongtag --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q15 Setup Complete${NC}"
    echo "Task: Find and fix deployment with incorrect image (use nginx:1.17.4)"
    echo ""
}

#############################################################
# QUESTION 16: NetworkPolicy for New Pod
#############################################################

setup_pdf_q16() {
    echo -e "${YELLOW}[PDF-Q16] Setting up: NetworkPolicy${NC}"
    
    # Create namespace
    kubectl create ns default --dry-run=client -o yaml | kubectl apply -f -
    
    # Create web and storage pods
    kubectl run web --image=nginx --labels="app=web" --dry-run=client -o yaml | kubectl apply -f -
    kubectl run storage --image=nginx --labels="app=storage" --dry-run=client -o yaml | kubectl apply -f -
    kubectl run kdsn00201-newpod --image=nginx --labels="app=newpod" --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q16 Setup Complete${NC}"
    echo "Task: Create NetworkPolicy for 'kdsn00201-newpod' to communicate with web and storage only"
    echo ""
}

#############################################################
# QUESTION 21: Update Deployment ServiceAccount (Frontend)
#############################################################

setup_pdf_q21() {
    echo -e "${YELLOW}[PDF-Q21] Setting up: Update Deployment SA (Frontend)${NC}"
    
    # Create namespace
    kubectl create ns frontend --dry-run=client -o yaml | kubectl apply -f -
    
    # Create ServiceAccount
    kubectl create sa app -n frontend --dry-run=client -o yaml | kubectl apply -f -
    
    # Create deployment
    kubectl create deploy app-1 --image=nginx -n frontend --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q21 Setup Complete${NC}"
    echo "Task: Update 'app-1' to use ServiceAccount 'app'"
    echo ""
}

#############################################################
# QUESTION 22: Fix Deployment RBAC Errors
#############################################################

setup_pdf_q22() {
    echo -e "${YELLOW}[PDF-Q22] Setting up: Fix RBAC Errors${NC}"
    
    # Create namespace
    kubectl create ns gorilla --dry-run=client -o yaml | kubectl apply -f -
    
    # Create ServiceAccount and Role
    kubectl create sa buffalo-sa -n gorilla --dry-run=client -o yaml | kubectl apply -f -
    
    cat <<'EOF' | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: deployment-reader
  namespace: gorilla
rules:
- apiGroups: ["apps"]
  resources: ["deployments"]
  verbs: ["get", "list", "watch"]
EOF
    
    kubectl create rolebinding buffalo-rb --role=deployment-reader --serviceaccount=gorilla:buffalo-sa -n gorilla --dry-run=client -o yaml | kubectl apply -f -
    
    # Create deployment with default SA (will have errors)
    cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: buffale-deployment
  namespace: gorilla
spec:
  replicas: 1
  selector:
    matchLabels:
      app: buffalo
  template:
    metadata:
      labels:
        app: buffalo
    spec:
      serviceAccountName: default
      containers:
      - name: kubectl
        image: curlimages/curl:latest
        command:
        - sh
        - -c
        - |
          SA=/var/run/secrets/kubernetes.io/serviceaccount
          while true; do
            out=$(curl -s --cacert $SA/ca.crt -H "Authorization: Bearer $(cat $SA/token)" https://kubernetes.default.svc/apis/apps/v1/namespaces/gorilla/deployments)
            case "$out" in
              *DeploymentList*) echo "OK: request to /apis/apps/v1/namespaces/gorilla/deployments allowed" ;;
              *) echo "$out" | grep '"message"' ;;
            esac
            sleep 10
          done
EOF
    
    # Save manifest for user
    mkdir -p ~/prompt/escargot
    kubectl get deploy buffale-deployment -n gorilla -o yaml > ~/prompt/escargot/buffalo-deployment.yaml
    
    echo -e "${GREEN}✓ PDF-Q22 Setup Complete${NC}"
    echo "Task: Check logs, fix SA in deployment (use buffalo-sa)"
    echo "      Manifest at ~/prompt/escargot/buffalo-deployment.yaml"
    echo ""
}

#############################################################
# QUESTION 23: Update Deployment and Create NodePort Service
#############################################################

setup_pdf_q23() {
    echo -e "${YELLOW}[PDF-Q23] Setting up: Deployment + NodePort${NC}"
    
    # Create namespace
    kubectl create ns ckad00017 --dry-run=client -o yaml | kubectl apply -f -
    
    # Create deployment
    kubectl create deploy cka00017-deployment --image=nginx -n ckad00017 --replicas=1 --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q23 Setup Complete${NC}"
    echo "Task: Scale to 2 replicas, add label Role=userUI, create NodePort 'cherry' on 8888"
    echo ""
}

#############################################################
# QUESTION 24: Pod with Resource Specifications
#############################################################

setup_pdf_q24() {
    echo -e "${YELLOW}[PDF-Q24] Setting up: Resource Specifications${NC}"
    
    # Create namespace
    kubectl create ns pod-resources --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q24 Setup Complete${NC}"
    echo "Task: Create pod 'nginx resources' requesting 300m CPU, 1Gi memory"
    echo ""
}

#############################################################
# QUESTION 26: Fix API Deprecation
#############################################################

setup_pdf_q26() {
    echo -e "${YELLOW}[PDF-Q26] Setting up: Fix API Deprecation${NC}"
    
    # Create namespace
    kubectl create ns cobra --dry-run=client -o yaml | kubectl apply -f -
    
    # Create broken manifest
    mkdir -p ~/credible-mite
    cat > ~/credible-mite/www.yaml <<'EOF'
apiVersion: extensions/v1beta1
kind: Deployment
metadata:
  name: www-app
  namespace: cobra
spec:
  replicas: 2
  template:
    metadata:
      labels:
        app: www
    spec:
      containers:
      - name: web
        image: nginx
EOF
    
    echo -e "${GREEN}✓ PDF-Q26 Setup Complete${NC}"
    echo "Task: Fix API version in ~/credible-mite/www.yaml and deploy"
    echo ""
}

#############################################################
# QUESTION 27: Create Secret and Use in Pod
#############################################################

setup_pdf_q27() {
    echo -e "${YELLOW}[PDF-Q27] Setting up: Secret in Pod${NC}"
    
    echo -e "${GREEN}✓ PDF-Q27 Setup Complete${NC}"
    echo "Task: Create secret 'app-secret' (Key3=value1), pod 'ngnix secret'"
    echo "      Use env variable BEST_VARIABLE"
    echo ""
}

#############################################################
# QUESTION 28: Rolling Update with Strategy v2
#############################################################

setup_pdf_q28() {
    echo -e "${YELLOW}[PDF-Q28] Setting up: Rolling Update Strategy v2${NC}"
    
    # Create namespace
    kubectl create ns ckad00015 --dry-run=client -o yaml | kubectl apply -f -
    
    # Create deployment
    kubectl create deploy web1 --image=lfccncf/nginx:1.12 -n ckad00015 --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q28 Setup Complete${NC}"
    echo "Task: maxSurge=2, maxUnavailable=59, update to 1.13.7, rollback"
    echo ""
}

#############################################################
# QUESTION 29: Security Context in Deployment
#############################################################

setup_pdf_q29() {
    echo -e "${YELLOW}[PDF-Q29] Setting up: Security Context${NC}"
    
    # Create namespace
    kubectl create ns quetzal --dry-run=client -o yaml | kubectl apply -f -
    
    # Create deployment
    kubectl create deploy broker-deployment --image=nginx -n quetzal --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q29 Setup Complete${NC}"
    echo "Task: Set runAsUser=30000, allowPrivilegeEscalation=false"
    echo ""
}

#############################################################
# QUESTION 30: NetworkPolicy for Pod Communication
#############################################################

setup_pdf_q30() {
    echo -e "${YELLOW}[PDF-Q30] Setting up: NetworkPolicy v2${NC}"
    
    # Create namespace
    kubectl create ns ckad00018 --dry-run=client -o yaml | kubectl apply -f -
    
    # Create pods
    kubectl run web --image=nginx --labels="app=web" -n ckad00018 --dry-run=client -o yaml | kubectl apply -f -
    kubectl run db --image=nginx --labels="app=db" -n ckad00018 --dry-run=client -o yaml | kubectl apply -f -
    kubectl run ckad00018-newpod --image=nginx --labels="app=newpod" -n ckad00018 --dry-run=client -o yaml | kubectl apply -f -
    
    echo -e "${GREEN}✓ PDF-Q30 Setup Complete${NC}"
    echo "Task: Create NetworkPolicy for 'ckad00018-newpod' to communicate with web and db"
    echo ""
}

#############################################################
# QUESTION 31: Canary Deployment with Traffic Split
#############################################################

setup_pdf_q31() {
    echo -e "${YELLOW}[PDF-Q31] Setting up: Canary Deployment${NC}"
    
    # Create namespace
    kubectl create ns goshark --dry-run=client -o yaml | kubectl apply -f -
    
    # Create deployment
    # (pods labelled app=krill,version=v1; the service selects app=krill only,
    #  so a canary with app=krill,version=v2 receives traffic too)
    cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: current-krill-deployment
  namespace: goshark
  labels:
    app: krill
spec:
  replicas: 5
  selector:
    matchLabels:
      app: krill
      version: v1
  template:
    metadata:
      labels:
        app: krill
        version: v1
    spec:
      containers:
      - name: nginx
        image: nginx:1.20
---
apiVersion: v1
kind: Service
metadata:
  name: krill-service
  namespace: goshark
spec:
  selector:
    app: krill
  ports:
  - port: 80
    targetPort: 80
EOF
    
    echo -e "${GREEN}✓ PDF-Q31 Setup Complete${NC}"
    echo "Task: Create 'canary-krill-deployment', max 10 pods total, 40% traffic to canary"
    echo ""
}

#############################################################
# QUESTION 32: Resource Limits Based on Quota
#############################################################

setup_pdf_q32() {
    echo -e "${YELLOW}[PDF-Q32] Setting up: Resource Limits${NC}"
    
    # Create namespace
    kubectl create ns craytisn --dry-run=client -o yaml | kubectl apply -f -
    
    # Create ResourceQuota
    cat <<'EOF' | kubectl apply -f -
apiVersion: v1
kind: ResourceQuota
metadata:
  name: mem-quota
  namespace: craytisn
spec:
  hard:
    limits.memory: "4Gi"
EOF
    
    # Create deployment that will fail
    cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nosql
  namespace: craytisn
spec:
  replicas: 1
  selector:
    matchLabels:
      app: nosql
  template:
    metadata:
      labels:
        app: nosql
    spec:
      containers:
      - name: mongo
        image: mongo:latest
        resources: {}
EOF
    
    echo -e "${GREEN}✓ PDF-Q32 Setup Complete${NC}"
    echo "Task: Update 'nosql' - request 160M, limit to half of namespace limit (2Gi)"
    echo ""
}

#############################################################
# QUESTION 33: Build Container Image
#############################################################

setup_pdf_q33() {
    echo -e "${YELLOW}[PDF-Q33] Setting up: Container Image Build${NC}"
    
    # Create directory structure
    mkdir -p ~/human-stork/build
    
    # Create Dockerfile
    cat > ~/human-stork/build/Dockerfile <<'EOF'
FROM alpine:latest
RUN apk add --no-cache curl
CMD ["sh", "-c", "echo 'Macque v3.0 Container'; sleep 3600"]
EOF
    
    echo -e "${GREEN}✓ PDF-Q33 Setup Complete${NC}"
    echo "Task: Build 'macque:3.0', export OCI to ~/human-stork/macque_3.0.tar"
    echo ""
}

#############################################################
# MAIN EXECUTION
#############################################################

main() {
    echo "Starting lab setup for 17 relevant PDF questions..."
    echo ""
    
    # Wait for Kubernetes to be ready
    echo "Waiting for Kubernetes cluster..."
    kubectl wait --for=condition=Ready nodes --all --timeout=300s
    
    echo ""
    echo "Setting up questions..."
    echo ""
    
    setup_pdf_q2
    setup_pdf_q3
    setup_pdf_q5
    setup_pdf_q11
    setup_pdf_q12
    setup_pdf_q14
    setup_pdf_q15
    setup_pdf_q16
    setup_pdf_q21
    setup_pdf_q22
    setup_pdf_q23
    setup_pdf_q24
    setup_pdf_q26
    setup_pdf_q27
    setup_pdf_q28
    setup_pdf_q29
    setup_pdf_q30
    setup_pdf_q31
    setup_pdf_q32
    setup_pdf_q33
    
    echo "=========================================="
    echo -e "${GREEN}ALL SETUPS COMPLETE!${NC}"
    echo "=========================================="
    echo ""
    echo "Available Questions (17 Relevant from PDF):"
    echo "  Q2  - Create Secret and consume in nginx pod"
    echo "  Q3  - Pod with resource requests (200m/1Gi)"
    echo "  Q5  - Update deployment ServiceAccount"
    echo "  Q11 - Rolling update with strategy (maxSurge/maxUnavailable)"
    echo "  Q12 - Scale deployment and create NodePort service"
    echo "  Q14 - Create CronJob running every minute"
    echo "  Q15 - Fix deployment with incorrect image"
    echo "  Q16 - NetworkPolicy for new pod"
    echo "  Q21 - Update deployment SA (frontend namespace)"
    echo "  Q22 - Fix deployment RBAC errors"
    echo "  Q23 - Update deployment and create NodePort"
    echo "  Q24 - Pod with resource specifications (300m/1Gi)"
    echo "  Q26 - Fix API deprecation in manifest"
    echo "  Q27 - Create secret and use in pod"
    echo "  Q28 - Rolling update strategy v2"
    echo "  Q29 - Security context in deployment"
    echo "  Q30 - NetworkPolicy for pod communication"
    echo "  Q31 - Canary deployment with traffic split"
    echo "  Q32 - Resource limits based on ResourceQuota"
    echo "  Q33 - Build container image and export"
    echo ""
    echo "Reference: /root/pdf_questions.txt for detailed instructions"
    echo ""
}

# Create questions reference file
create_reference() {
    cat > /root/pdf_questions.txt <<'REFEOF'
CKAD PRACTICE QUESTIONS - PDF Dump (Relevant Questions Only)
=============================================================

PDF-Q2: Create Secret and Consume in Pod
-----------------------------------------
Task:
- Create secret 'another-secret' with key1=value4
- Create nginx pod 'nginx-secret' using nginx image
- Add environment variable COOL_VARIABLE exposing secret key1
Verify: kubectl get secret another-secret
        kubectl describe pod nginx-secret

PDF-Q3: Pod with Resource Requests
-----------------------------------
Task:
- Create pod 'nginx-resources' in namespace 'pod-resources'
- Use nginx image
- Request: 200m CPU, 1Gi memory
Verify: kubectl describe pod nginx-resources -n pod-resources

PDF-Q5: Update Deployment ServiceAccount
-----------------------------------------
Task:
- Update deployment 'app-a' in namespace 'production'
- Use ServiceAccount 'restrictedservice'
Verify: kubectl get deploy app-a -n production -o yaml | grep serviceAccount

PDF-Q11: Rolling Update with Strategy
--------------------------------------
Task:
- Update 'app' deployment in 'kdpd00202': maxSurge=5%, maxUnavailable=2%
- Update 'web1' deployment image to lfccncf/nginx:1.13
- Rollback 'app' deployment to previous version
Verify: kubectl rollout history deploy/app -n kdpd00202

PDF-Q12: Scale Deployment and Create NodePort Service
------------------------------------------------------
Task:
- Edit deployment 'kdsn00101-deployment' in namespace 'kdsn00101'
- Add label func=webFrontEnd to pod template
- Scale to 4 replicas
- Create NodePort service 'cherry' exposing port 8080
Verify: kubectl get deploy,svc -n kdsn00101

PDF-Q14: Create CronJob
------------------------
Task:
- Create CronJob 'hello' in /opt/KDPD00301/periodic.yaml
- Run 'date' command in busybox container
- Schedule: every minute (*/1 * * * *)
- activeDeadlineSeconds: 22
Verify: kubectl get cronjob hello

PDF-Q15: Fix Deployment Image
------------------------------
Task:
- Find deployment with incorrect image
- Update image to nginx:1.17.4
Verify: kubectl get deploy hello-deploy -o jsonpath='{.spec.template.spec.containers[0].image}'

PDF-Q16: NetworkPolicy for New Pod
-----------------------------------
Task:
- Create NetworkPolicy for 'kdsn00201-newpod'
- Allow traffic only to/from 'web' and 'storage' pods
Verify: kubectl get networkpolicy

PDF-Q21: Update Deployment ServiceAccount (Frontend)
-----------------------------------------------------
Task:
- Update deployment 'app-1' in namespace 'frontend'
- Use ServiceAccount 'app'
Verify: kubectl get deploy app-1 -n frontend -o yaml | grep serviceAccount

PDF-Q22: Fix Deployment RBAC Errors
------------------------------------
Task:
- Check logs: kubectl logs -n gorilla <pod-name>
- Find error: "cannot list resource 'deployment'"
- Update deployment to use SA 'buffalo-sa'
- Manifest at ~/prompt/escargot/buffalo-deployment.yaml
Verify: kubectl logs -n gorilla <pod-name> (no errors)

PDF-Q23: Update Deployment and Create NodePort
-----------------------------------------------
Task:
- Update 'cka00017-deployment' in 'ckad00017': 2 replicas
- Add label: Role=userUI
- Create NodePort service 'cherry' on TCP port 8888
Verify: kubectl get deploy,svc -n ckad00017

PDF-Q24: Pod with Resource Specifications
------------------------------------------
Task:
- Create pod 'nginx resources' in 'pod-resources' namespace
- Use nginx:stable image
- Request: 300m CPU, 1Gi memory
Verify: kubectl describe pod nginx-resources -n pod-resources

PDF-Q26: Fix API Deprecation
-----------------------------
Task:
- Fix ~/credible-mite/www.yaml (change extensions/v1beta1 to apps/v1)
- Add selector.matchLabels
- Deploy to namespace 'cobra'
Verify: kubectl get deploy www-app -n cobra

PDF-Q27: Create Secret and Use in Pod
--------------------------------------
Task:
- Create secret 'app-secret' with Key3=value1
- Create pod 'ngnix secret' with nginx:stable
- Add environment variable BEST_VARIABLE consuming Key3
Verify: kubectl get secret app-secret
        kubectl describe pod ngnix-secret

PDF-Q28: Rolling Update Strategy v2
------------------------------------
Task:
- Update 'web1' in 'ckad00015': maxSurge=2, maxUnavailable=59
- Update image to lfccncf/nginx:1.13.7
- Rollback to previous version
Verify: kubectl rollout history deploy/web1 -n ckad00015

PDF-Q29: Security Context in Deployment
----------------------------------------
Task:
- Modify 'broker-deployment' in namespace 'quetzal'
- Run with user ID 30000
- Set allowPrivilegeEscalation: false
Verify: kubectl get deploy broker-deployment -n quetzal -o yaml | grep -A 5 securityContext

PDF-Q30: NetworkPolicy for Pod Communication
---------------------------------------------
Task:
- Update pod 'ckad00018-newpod' in namespace 'ckad00018'
- Create NetworkPolicy allowing traffic only to/from 'web' and 'db'
Verify: kubectl get networkpolicy -n ckad00018

PDF-Q31: Canary Deployment with Traffic Split
----------------------------------------------
Task:
- Create 'canary-krill-deployment' identical to 'current-krill-deployment'
- Maximum 10 pods total in namespace
- 40% traffic to canary (4 replicas canary, 6 replicas current)
Verify: kubectl get deploy -n goshark

PDF-Q32: Resource Limits Based on Quota
----------------------------------------
Task:
- Check quota: kubectl describe quota -n craytisn
- Update deployment 'nosql'
- Request: 160M memory
- Limit: 2Gi (half of namespace limit 4Gi)
Verify: kubectl describe deploy nosql -n craytisn

PDF-Q33: Build Container Image
-------------------------------
Task:
- cd ~/human-stork/build
- Build image: podman build -t macque:3.0 .
- Export: podman save -o ~/human-stork/macque_3.0.tar macque:3.0
Verify: ls -lh ~/human-stork/macque_3.0.tar
REFEOF
}

# Run main function
create_reference
main
