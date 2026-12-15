#!/bin/bash

#############################################################
# CKAD Practice Lab Setup - GitHub Repository Questions (FIXED)
# Platform: Killercoda
# Total Questions: 16
#############################################################

set -e

echo "=========================================="
echo "CKAD Practice Lab Setup - GitHub Edition"
echo "=========================================="
echo ""

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

#############################################################
# QUESTION 1: Create Secret from Hardcoded Variables
#############################################################

setup_q1() {
    echo -e "${YELLOW}[Q1] Setting up: Create Secret from Hardcoded Variables${NC}"
    
    # Create deployment with hardcoded env variables
    cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api-server
  namespace: default
spec:
  replicas: 1
  selector:
    matchLabels:
      app: api-server
  template:
    metadata:
      labels:
        app: api-server
    spec:
      containers:
      - name: nginx
        image: nginx:latest
        env:
        - name: DB_USER
          value: "admin"
        - name: DB_PASS
          value: "Secret123!"
EOF
    
    echo -e "${GREEN}✓ Q1 Setup Complete${NC}"
    echo "Task: Create secret 'db-credentials' and update deployment 'api-server' to use it"
    echo ""
}

#############################################################
# QUESTION 2: Create CronJob with Schedule and History Limits
#############################################################

setup_q2() {
    echo -e "${YELLOW}[Q2] Setting up: Create CronJob${NC}"
    
    echo -e "${GREEN}✓ Q2 Setup Complete (No initial resources needed)${NC}"
    echo "Task: Create CronJob 'backup-job' with schedule */30 * * * *"
    echo ""
}

#############################################################
# QUESTION 3: Create ServiceAccount, Role, RoleBinding from Logs Error
#############################################################

setup_q3() {
    echo -e "${YELLOW}[Q3] Setting up: ServiceAccount/Role/RoleBinding${NC}"
    
    # Create namespace
    kubectl create ns audit --dry-run=client -o yaml | kubectl apply -f -
    
    # Create a pod that tries to list pods (will fail)
    cat <<'EOF' | kubectl apply -f -
apiVersion: v1
kind: Pod
metadata:
  name: log-collector
  namespace: audit
spec:
  serviceAccountName: default
  containers:
  - name: collector
    image: curlimages/curl:latest
    command:
    - sh
    - -c
    - |
      SA=/var/run/secrets/kubernetes.io/serviceaccount
      while true; do
        out=$(curl -s --cacert $SA/ca.crt -H "Authorization: Bearer $(cat $SA/token)" https://kubernetes.default.svc/api/v1/namespaces/audit/pods)
        case "$out" in
          *PodList*) echo "OK: request to /api/v1/namespaces/audit/pods allowed" ;;
          *) echo "$out" | grep '"message"' ;;
        esac
        sleep 10
      done
  restartPolicy: Always
EOF
    
    sleep 2
    
    echo -e "${GREEN}✓ Q3 Setup Complete${NC}"
    echo "Task: Check logs, create SA 'log-sa', Role 'log-role', RoleBinding 'log-rb'"
    echo "Command: kubectl logs -n audit log-collector"
    echo ""
}

#############################################################
# QUESTION 4: Fix Broken Pod with Correct ServiceAccount
#############################################################

setup_q4() {
    echo -e "${YELLOW}[Q4] Setting up: Fix Broken Pod with Wrong SA${NC}"
    
    # Create namespace
    kubectl create ns monitoring --dry-run=client -o yaml | kubectl apply -f -
    
    # Create multiple ServiceAccounts
    kubectl create sa monitor-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
    kubectl create sa wrong-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
    kubectl create sa admin-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
    
    # Create Roles
    cat <<'EOF' | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: metrics-reader
  namespace: monitoring
rules:
- apiGroups: [""]
  resources: ["pods"]
  verbs: ["get", "list", "watch"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: full-access
  namespace: monitoring
rules:
- apiGroups: ["*"]
  resources: ["*"]
  verbs: ["*"]
---
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: view-only
  namespace: monitoring
rules:
- apiGroups: [""]
  resources: ["pods"]
  verbs: ["get"]
EOF
    
    # Create RoleBindings
    kubectl create rolebinding monitor-binding --role=metrics-reader --serviceaccount=monitoring:monitor-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
    kubectl create rolebinding admin-binding --role=full-access --serviceaccount=monitoring:admin-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
    
    # Create pod with wrong SA
    cat <<'EOF' | kubectl apply -f -
apiVersion: v1
kind: Pod
metadata:
  name: metrics-pod
  namespace: monitoring
spec:
  serviceAccountName: wrong-sa
  containers:
  - name: metrics
    image: curlimages/curl:latest
    command:
    - sh
    - -c
    - |
      SA=/var/run/secrets/kubernetes.io/serviceaccount
      while true; do
        out=$(curl -s --cacert $SA/ca.crt -H "Authorization: Bearer $(cat $SA/token)" https://kubernetes.default.svc/api/v1/namespaces/monitoring/pods)
        case "$out" in
          *PodList*) echo "OK: request to /api/v1/namespaces/monitoring/pods allowed" ;;
          *) echo "$out" | grep '"message"' ;;
        esac
        sleep 10
      done
  restartPolicy: Always
EOF
    
    sleep 2
    
    echo -e "${GREEN}✓ Q4 Setup Complete${NC}"
    echo "Task: Identify correct SA and update 'metrics-pod'"
    echo ""
}

#############################################################
# QUESTION 5: Build Container Image and Save as Tarball
#############################################################

setup_q5() {
    echo -e "${YELLOW}[Q5] Setting up: Container Image Build${NC}"
    
    # Create app directory and Dockerfile
    mkdir -p /root/app-source
    
    cat > /root/app-source/Dockerfile <<'EOF'
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
EOF
    
    cat > /root/app-source/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head><title>My App v1.0</title></head>
<body><h1>Welcome to My App v1.0</h1></body>
</html>
EOF
    
    echo -e "${GREEN}✓ Q5 Setup Complete${NC}"
    echo "Task: Build image 'my-app:1.0' and save to /root/my-app.tar"
    echo ""
}

#############################################################
# QUESTION 6: Create Canary Deployment
#############################################################

setup_q6() {
    echo -e "${YELLOW}[Q6] Setting up: Canary Deployment${NC}"
    
    # Create deployment with 5 replicas
    kubectl create deploy web-app --image=nginx:1.20 --replicas=5 -n default --dry-run=client -o yaml | kubectl apply -f -
    kubectl label deploy web-app version=v1 -n default --overwrite
    
    # Expose service
    kubectl expose deploy web-app --name=web-service --port=80 --target-port=80 -n default --dry-run=client -o yaml | kubectl apply -f -
    
    sleep 2
    
    echo -e "${GREEN}✓ Q6 Setup Complete${NC}"
    echo "Task: Scale web-app to 8, create web-app-canary with 2 replicas"
    echo ""
}

#############################################################
# QUESTION 7: Fix NetworkPolicy by Updating Pod Labels
#############################################################

setup_q7() {
    echo -e "${YELLOW}[Q7] Setting up: NetworkPolicy Label Fix${NC}"
    
    # Create namespace
    kubectl create ns network-demo --dry-run=client -o yaml | kubectl apply -f -
    
    # Create pods with wrong labels
    kubectl run frontend --image=nginx --labels="role=wrong-frontend" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
    kubectl run backend --image=nginx --labels="role=wrong-backend" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
    kubectl run database --image=nginx --labels="role=wrong-db" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
    
    # Create NetworkPolicies
    cat <<'EOF' | kubectl apply -f -
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: deny-all
  namespace: network-demo
spec:
  podSelector: {}
  policyTypes:
  - Ingress
  - Egress
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-frontend-to-backend
  namespace: network-demo
spec:
  podSelector:
    matchLabels:
      role: backend
  policyTypes:
  - Ingress
  ingress:
  - from:
    - podSelector:
        matchLabels:
          role: frontend
---
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-backend-to-db
  namespace: network-demo
spec:
  podSelector:
    matchLabels:
      role: db
  policyTypes:
  - Ingress
  ingress:
  - from:
    - podSelector:
        matchLabels:
          role: backend
EOF
    
    sleep 2
    
    echo -e "${GREEN}✓ Q7 Setup Complete${NC}"
    echo "Task: Update pod labels to match NetworkPolicy selectors"
    echo ""
}

#############################################################
# QUESTION 8: Fix Broken Deployment YAML
#############################################################

setup_q8() {
    echo -e "${YELLOW}[Q8] Setting up: Broken Deployment YAML${NC}"
    
    # Create broken deployment file
    cat > /root/broken-deploy.yaml <<'EOF'
apiVersion: extensions/v1beta1
kind: Deployment
metadata:
  name: broken-app
  namespace: default
spec:
  replicas: 2
  template:
    metadata:
      labels:
        app: myapp
    spec:
      containers:
      - name: web
        image: nginx
EOF
    
    echo -e "${GREEN}✓ Q8 Setup Complete${NC}"
    echo "Task: Fix /root/broken-deploy.yaml and apply it"
    echo ""
}

#############################################################
# QUESTION 9: Rolling Update and Rollback
#############################################################

setup_q9() {
    echo -e "${YELLOW}[Q9] Setting up: Rolling Update/Rollback${NC}"
    
    # Create deployment
    kubectl create deploy app-v1 --image=nginx:1.20 -n default --dry-run=client -o yaml | kubectl apply -f -
    
    sleep 2
    
    echo -e "${GREEN}✓ Q9 Setup Complete${NC}"
    echo "Task: Update to nginx:1.25, verify, then rollback"
    echo ""
}

#############################################################
# QUESTION 10: Add Readiness Probe
#############################################################

setup_q10() {
    echo -e "${YELLOW}[Q10] Setting up: Readiness Probe${NC}"
    
    # Create deployment without probes
    kubectl create deploy api-deploy --image=nginx -n default --dry-run=client -o yaml | kubectl apply -f -
    
    sleep 2
    
    echo -e "${GREEN}✓ Q10 Setup Complete${NC}"
    echo "Task: Add readiness probe to 'api-deploy' (HTTP GET /ready:8080)"
    echo ""
}

#############################################################
# QUESTION 11: Security Context
#############################################################

setup_q11() {
    echo -e "${YELLOW}[Q11] Setting up: Security Context${NC}"
    
    # Create deployment without security context
    kubectl create deploy secure-app --image=nginx -n default --dry-run=client -o yaml | kubectl apply -f -
    
    sleep 2
    
    echo -e "${GREEN}✓ Q11 Setup Complete${NC}"
    echo "Task: Add runAsUser:1000 (pod) and capability NET_ADMIN (container)"
    echo ""
}

#############################################################
# QUESTION 12: Fix Service Selector
#############################################################

setup_q12() {
    echo -e "${YELLOW}[Q12] Setting up: Fix Service Selector${NC}"
    
    # Create deployment
    kubectl create deploy web-app --image=nginx -n default 2>/dev/null || true
    kubectl label deploy web-app tier=frontend -n default --overwrite
    
    # Create service with wrong selector
    cat <<'EOF' | kubectl apply -f -
apiVersion: v1
kind: Service
metadata:
  name: web-svc
  namespace: default
spec:
  selector:
    app: wrongapp
  ports:
  - port: 80
    targetPort: 80
EOF
    
    echo -e "${GREEN}✓ Q12 Setup Complete${NC}"
    echo "Task: Fix service selector to match deployment labels"
    echo ""
}

#############################################################
# QUESTION 13: Create NodePort Service
#############################################################

setup_q13() {
    echo -e "${YELLOW}[Q13] Setting up: NodePort Service${NC}"
    
    # Dedicated deployment: its PODS carry app=api and really listen on 9090
    # (labelling the Deployment object would not change the pod labels)
    cat <<'EOF' | kubectl apply -f -
apiVersion: apps/v1
kind: Deployment
metadata:
  name: api-backend
  namespace: default
spec:
  replicas: 2
  selector:
    matchLabels:
      app: api
  template:
    metadata:
      labels:
        app: api
    spec:
      containers:
      - name: api
        image: registry.k8s.io/e2e-test-images/agnhost:2.39
        args: ["netexec", "--http-port=9090"]
        ports:
        - containerPort: 9090
EOF
    
    sleep 2
    
    echo -e "${GREEN}✓ Q13 Setup Complete${NC}"
    echo "Task: Create NodePort service 'api-nodeport' for pods app=api (port 80 -> 9090)"
    echo ""
}

#############################################################
# QUESTION 14: Create Ingress
#############################################################

setup_q14() {
    echo -e "${YELLOW}[Q14] Setting up: Create Ingress${NC}"
    
    # Create deployment and service.
    # 'kubectl create deploy' already labels the pods app=web-deploy, so no extra
    # label is needed. The service is NOT called web-svc: Q12 already owns that name.
    kubectl create deploy web-deploy --image=nginx -n default --dry-run=client -o yaml | kubectl apply -f -
    kubectl expose deploy web-deploy --name=web-deploy-svc --port=8080 --target-port=80 -n default --dry-run=client -o yaml | kubectl apply -f -

    sleep 2

    echo -e "${GREEN}✓ Q14 Setup Complete${NC}"
    echo "Task: Create Ingress 'web-ingress' (host: web.example.com -> web-deploy-svc:8080)"
    echo ""
}

#############################################################
# QUESTION 15: Fix Ingress PathType
#############################################################

setup_q15() {
    echo -e "${YELLOW}[Q15] Setting up: Fix Ingress PathType${NC}"
    
    # Create service
    kubectl create deploy api-deploy --image=nginx -n default 2>/dev/null || true
    kubectl expose deploy api-deploy --name=api-svc --port=8080 --target-port=80 -n default 2>/dev/null || true
    
    # Create broken ingress file
    cat > /root/fix-ingress.yaml <<'EOF'
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: api-ingress
  namespace: default
spec:
  rules:
  - http:
      paths:
      - path: /api
        pathType: InvalidType
        backend:
          service:
            name: api-svc
            port:
              number: 8080
EOF
    
    echo -e "${GREEN}✓ Q15 Setup Complete${NC}"
    echo "Task: Fix /root/fix-ingress.yaml (pathType) and apply"
    echo ""
}

#############################################################
# QUESTION 16: Resource Requests and Limits
#############################################################

setup_q16() {
    echo -e "${YELLOW}[Q16] Setting up: Resource Requests/Limits${NC}"
    
    # Create namespace with ResourceQuota
    kubectl create ns prod --dry-run=client -o yaml | kubectl apply -f -
    
    cat <<'EOF' | kubectl apply -f -
apiVersion: v1
kind: ResourceQuota
metadata:
  name: prod-quota
  namespace: prod
spec:
  hard:
    requests.cpu: "4"
    requests.memory: "8Gi"
    limits.cpu: "8"
    limits.memory: "16Gi"
EOF
    
    echo -e "${GREEN}✓ Q16 Setup Complete${NC}"
    echo "Task: Create pod 'resource-pod' with limits = half of quota"
    echo ""
}

#############################################################
# MAIN EXECUTION
#############################################################

main() {
    echo "Starting lab setup for all 16 GitHub questions..."
    echo ""
    
    # Wait for Kubernetes to be ready
    echo "Waiting for Kubernetes cluster..."
    kubectl wait --for=condition=Ready nodes --all --timeout=300s
    
    echo ""
    echo "Setting up questions..."
    echo ""
    
    setup_q1
    setup_q2
    setup_q3
    setup_q4
    setup_q5
    setup_q6
    setup_q7
    setup_q8
    setup_q9
    setup_q10
    setup_q11
    setup_q12
    setup_q13
    setup_q14
    setup_q15
    setup_q16
    
    echo "=========================================="
    echo -e "${GREEN}ALL SETUPS COMPLETE!${NC}"
    echo "=========================================="
    echo ""
    echo "Available Questions:"
    echo "  Q1  - Create Secret from Hardcoded Variables"
    echo "  Q2  - Create CronJob with Schedule"
    echo "  Q3  - ServiceAccount/Role/RoleBinding from Logs"
    echo "  Q4  - Fix Pod with Wrong ServiceAccount"
    echo "  Q5  - Build Container Image and Save"
    echo "  Q6  - Create Canary Deployment"
    echo "  Q7  - Fix NetworkPolicy Labels"
    echo "  Q8  - Fix Broken Deployment YAML"
    echo "  Q9  - Rolling Update and Rollback"
    echo "  Q10 - Add Readiness Probe"
    echo "  Q11 - Configure Security Context"
    echo "  Q12 - Fix Service Selector"
    echo "  Q13 - Create NodePort Service"
    echo "  Q14 - Create Ingress Resource"
    echo "  Q15 - Fix Ingress PathType"
    echo "  Q16 - Add Resource Requests/Limits"
    echo ""
    echo "Reference: /root/questions.txt for detailed instructions"
    echo ""
}

# Create questions reference file
create_reference() {
    cat > /root/questions.txt <<'REFEOF'
CKAD PRACTICE QUESTIONS - GitHub Repository Edition
====================================================

Q1: Create Secret from Hardcoded Variables
-------------------------------------------
Task:
- Create Secret 'db-credentials' with DB_USER=admin, DB_PASS=Secret123!
- Update Deployment 'api-server' to use Secret via valueFrom.secretKeyRef
Verify: kubectl get secret db-credentials
        kubectl describe deploy api-server

Q2: Create CronJob with Schedule and History Limits
---------------------------------------------------
Task:
- Create CronJob 'backup-job'
- Schedule: */30 * * * * (every 30 minutes)
- Image: busybox:latest, command: echo "Backup completed"
- successfulJobsHistoryLimit: 3, failedJobsHistoryLimit: 2
- activeDeadlineSeconds: 300, restartPolicy: Never
Verify: kubectl get cronjob backup-job
        kubectl describe cronjob backup-job

Q3: Create ServiceAccount, Role, RoleBinding from Logs Error
-------------------------------------------------------------
Task:
- Check logs: kubectl logs -n audit log-collector
- Create SA 'log-sa' in namespace 'audit'
- Create Role 'log-role' (get, list, watch on pods)
- Create RoleBinding 'log-rb' (bind log-role to log-sa)
- Update Pod 'log-collector' to use SA 'log-sa'
Verify: kubectl logs -n audit log-collector (should work now)

Q4: Fix Broken Pod with Correct ServiceAccount
-----------------------------------------------
Task:
- Investigate: kubectl get sa,role,rolebinding -n monitoring
- Find correct SA/Role/RoleBinding combination
- Update Pod 'metrics-pod' to use correct SA
Hint: Check 'monitor-binding' and 'monitor-sa'
Verify: kubectl logs -n monitoring metrics-pod (no errors)

Q5: Build Container Image with Podman and Save as Tarball
---------------------------------------------------------
Task:
- cd /root/app-source
- Build image: podman build -t my-app:1.0 . (or use docker)
- Save tarball: podman save -o /root/my-app.tar my-app:1.0
Verify: ls -lh /root/my-app.tar

Q6: Create Canary Deployment with Manual Traffic Split
-------------------------------------------------------
Task:
- Scale 'web-app' to 8 replicas (80%)
- Create 'web-app-canary' with 2 replicas (20%)
- Canary pods (template labels, not Deployment labels!) must have
  app=web-app (so 'web-service' selects them) and version=v2
- Service 'web-service' selects both
Verify: kubectl get pods -l app=web-app --show-labels
        kubectl get endpoints web-service

Q7: Fix NetworkPolicy by Updating Pod Labels
--------------------------------------------
Task:
- Update pod labels to enable: frontend → backend → database
- kubectl label pod frontend -n network-demo role=frontend --overwrite
- kubectl label pod backend -n network-demo role=backend --overwrite
- kubectl label pod database -n network-demo role=db --overwrite
Verify: kubectl get pods -n network-demo --show-labels

Q8: Fix Broken Deployment YAML
-------------------------------
Task:
- Edit /root/broken-deploy.yaml
- Fix: apiVersion: apps/v1
- Add: selector.matchLabels.app: myapp
- Apply: kubectl apply -f /root/broken-deploy.yaml
Verify: kubectl get deploy broken-app

Q9: Perform Rolling Update and Rollback
---------------------------------------
Task:
- Update: kubectl set image deploy/app-v1 nginx=nginx:1.25
- Monitor: kubectl rollout status deploy/app-v1
- Rollback: kubectl rollout undo deploy/app-v1
Verify: kubectl rollout history deploy/app-v1

Q10: Add Readiness Probe to Deployment
--------------------------------------
Task:
- Edit: kubectl edit deploy api-deploy
- Add readinessProbe: httpGet path=/ready, port=8080
- initialDelaySeconds: 5, periodSeconds: 10
Verify: kubectl describe deploy api-deploy

Q11: Configure Pod and Container Security Context
-------------------------------------------------
Task:
- Edit: kubectl edit deploy secure-app
- Add Pod securityContext: runAsUser: 1000
- Add Container securityContext: capabilities.add: ["NET_ADMIN"]
Verify: kubectl get pod -l app=secure-app -o yaml | grep -A 10 securityContext

Q12: Fix Service Selector
-------------------------
Task:
- Edit: kubectl edit svc web-svc
- Change selector from app=wrongapp to app=web-app
Verify: kubectl get endpoints web-svc (should show IPs)

Q13: Create NodePort Service
----------------------------
Task:
- Deployment 'api-backend' runs pods labelled app=api, listening on 9090
- Create Service 'api-nodeport', type NodePort
- Selector: app=api
- Port 80 → targetPort 9090
Verify: kubectl get svc api-nodeport
        kubectl get endpointslices -l kubernetes.io/service-name=api-nodeport

Q14: Create Ingress Resource
----------------------------
Task:
- Create Ingress 'web-ingress'
- Host: web.example.com, path: /, pathType: Prefix
- Backend: web-deploy-svc:8080
Verify: kubectl get ingress web-ingress
        kubectl describe ingress web-ingress

Q15: Fix Ingress PathType
-------------------------
Task:
- Edit /root/fix-ingress.yaml
- Change pathType from "InvalidType" to "Prefix"
- Apply: kubectl apply -f /root/fix-ingress.yaml
Verify: kubectl get ingress api-ingress

Q16: Add Resource Requests and Limits to Pod
--------------------------------------------
Task:
- Check quota: kubectl describe quota -n prod
- Create pod 'resource-pod' in namespace 'prod'
- Image: nginx:latest
- Requests: cpu=100m, memory=128Mi
- Limits: cpu=4 (half of 8), memory=8Gi (half of 16Gi)
Verify: kubectl describe pod resource-pod -n prod
REFEOF
}

# Run main function
create_reference
main