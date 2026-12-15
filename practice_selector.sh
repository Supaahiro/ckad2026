#!/bin/bash

#############################################################
# CKAD Practice - Interactive Question Selector
# Choose specific questions to practice
# Perfect for Killercoda's 1-hour free sessions
#############################################################

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

clear
echo -e "${BLUE}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║     CKAD Practice - Question Selector (1 Hour Max)     ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════╝${NC}"
echo ""

# Show question menu
show_questions() {
    echo -e "${CYAN}Select questions to practice (space-separated numbers):${NC}"
    echo ""
    echo -e "${GREEN}⚡ QUICK WINS (2-3 min each):${NC}"
    echo "  1  - Create Secret from Hardcoded Variables"
    echo "  7  - Fix NetworkPolicy by Updating Pod Labels"
    echo "  10 - Add Readiness Probe to Deployment"
    echo "  12 - Fix Service Selector"
    echo "  13 - Create NodePort Service"
    echo ""
    echo -e "${YELLOW}📊 MEDIUM (5-7 min each):${NC}"
    echo "  2  - Create CronJob with Schedule and History"
    echo "  3  - Create ServiceAccount, Role, RoleBinding from Logs"
    echo "  4  - Fix Broken Pod with Wrong ServiceAccount"
    echo "  6  - Create Canary Deployment (Manual Traffic Split)"
    echo "  8  - Fix Broken Deployment YAML"
    echo "  9  - Perform Rolling Update and Rollback"
    echo "  14 - Create Ingress Resource"
    echo "  15 - Fix Ingress PathType"
    echo "  16 - Add Resource Requests and Limits"
    echo ""
    echo -e "${RED}🔥 COMPLEX (7-10 min each):${NC}"
    echo "  5  - Build Container Image and Save as Tarball"
    echo "  11 - Configure Pod and Container Security Context"
    echo ""
    echo -e "${BLUE}PRESETS:${NC}"
    echo "  A  - All questions (16 questions)"
    echo "  Q  - Quick wins only (5 questions - perfect for quick session)"
    echo "  M  - Medium + Quick (14 questions)"
    echo "  E  - Exam simulation (Random 10 questions)"
    echo ""
    echo -e "${CYAN}Examples:${NC}"
    echo "  1 7 10        - Practice Q1, Q7, Q10"
    echo "  Q             - All quick wins"
    echo "  2 3 5         - Practice Q2, Q3, Q5"
    echo ""
    echo -n "Enter your choice: "
}

# Setup functions for each question
setup_q1() {
    echo -e "${YELLOW}[Q1] Setting up: Create Secret from Hardcoded Variables${NC}"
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
    echo -e "${GREEN}✓ Q1 Ready - Time estimate: 2-3 minutes${NC}"
}

setup_q2() {
    echo -e "${YELLOW}[Q2] Setting up: Create CronJob${NC}"
    echo -e "${GREEN}✓ Q2 Ready - Time estimate: 5-7 minutes${NC}"
}

setup_q3() {
    echo -e "${YELLOW}[Q3] Setting up: ServiceAccount/Role/RoleBinding${NC}"
    kubectl create ns audit --dry-run=client -o yaml | kubectl apply -f -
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
    echo -e "${GREEN}✓ Q3 Ready - Time estimate: 5-7 minutes${NC}"
}

setup_q4() {
    echo -e "${YELLOW}[Q4] Setting up: Fix Pod with Wrong ServiceAccount${NC}"
    kubectl create ns monitoring --dry-run=client -o yaml | kubectl apply -f -
    kubectl create sa monitor-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
    kubectl create sa wrong-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
    kubectl create sa admin-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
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
EOF
    kubectl create rolebinding monitor-binding --role=metrics-reader --serviceaccount=monitoring:monitor-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
    kubectl create rolebinding admin-binding --role=full-access --serviceaccount=monitoring:admin-sa -n monitoring --dry-run=client -o yaml | kubectl apply -f -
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
    echo -e "${GREEN}✓ Q4 Ready - Time estimate: 5-7 minutes${NC}"
}

setup_q5() {
    echo -e "${YELLOW}[Q5] Setting up: Container Image Build${NC}"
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
    echo -e "${GREEN}✓ Q5 Ready - Time estimate: 7-10 minutes${NC}"
}

setup_q6() {
    echo -e "${YELLOW}[Q6] Setting up: Canary Deployment${NC}"
    kubectl create deploy web-app --image=nginx:1.20 --replicas=5 -n default --dry-run=client -o yaml | kubectl apply -f -
    kubectl label deploy web-app version=v1 -n default --overwrite
    kubectl expose deploy web-app --name=web-service --port=80 --target-port=80 -n default --dry-run=client -o yaml | kubectl apply -f -
    sleep 2
    echo -e "${GREEN}✓ Q6 Ready - Time estimate: 5-7 minutes${NC}"
}

setup_q7() {
    echo -e "${YELLOW}[Q7] Setting up: NetworkPolicy Labels${NC}"
    kubectl create ns network-demo --dry-run=client -o yaml | kubectl apply -f -
    kubectl run frontend --image=nginx --labels="role=wrong-frontend" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
    kubectl run backend --image=nginx --labels="role=wrong-backend" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
    kubectl run database --image=nginx --labels="role=wrong-db" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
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
    echo -e "${GREEN}✓ Q7 Ready - Time estimate: 2-3 minutes${NC}"
}

setup_q8() {
    echo -e "${YELLOW}[Q8] Setting up: Fix Broken YAML${NC}"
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
    echo -e "${GREEN}✓ Q8 Ready - Time estimate: 5-7 minutes${NC}"
}

setup_q9() {
    echo -e "${YELLOW}[Q9] Setting up: Rolling Update/Rollback${NC}"
    kubectl create deploy app-v1 --image=nginx:1.20 -n default --dry-run=client -o yaml | kubectl apply -f -
    sleep 2
    echo -e "${GREEN}✓ Q9 Ready - Time estimate: 5-7 minutes${NC}"
}

setup_q10() {
    echo -e "${YELLOW}[Q10] Setting up: Readiness Probe${NC}"
    kubectl create deploy api-deploy --image=nginx -n default --dry-run=client -o yaml | kubectl apply -f -
    sleep 2
    echo -e "${GREEN}✓ Q10 Ready - Time estimate: 2-3 minutes${NC}"
}

setup_q11() {
    echo -e "${YELLOW}[Q11] Setting up: Security Context${NC}"
    kubectl create deploy secure-app --image=nginx -n default --dry-run=client -o yaml | kubectl apply -f -
    sleep 2
    echo -e "${GREEN}✓ Q11 Ready - Time estimate: 7-10 minutes${NC}"
}

setup_q12() {
    echo -e "${YELLOW}[Q12] Setting up: Fix Service Selector${NC}"
    kubectl create deploy web-app --image=nginx -n default 2>/dev/null || true
    kubectl label deploy web-app tier=frontend -n default --overwrite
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
    echo -e "${GREEN}✓ Q12 Ready - Time estimate: 2-3 minutes${NC}"
}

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
    echo -e "${GREEN}✓ Q13 Ready - Time estimate: 2-3 minutes${NC}"
}

setup_q14() {
    echo -e "${YELLOW}[Q14] Setting up: Create Ingress${NC}"
    # 'create deploy' already sets app=web-deploy; web-svc belongs to Q12
    kubectl create deploy web-deploy --image=nginx -n default --dry-run=client -o yaml | kubectl apply -f -
    kubectl expose deploy web-deploy --name=web-deploy-svc --port=8080 --target-port=80 -n default --dry-run=client -o yaml | kubectl apply -f -
    sleep 2
    echo -e "${GREEN}✓ Q14 Ready - Time estimate: 5-7 minutes${NC}"
}

setup_q15() {
    echo -e "${YELLOW}[Q15] Setting up: Fix Ingress PathType${NC}"
    kubectl create deploy api-deploy --image=nginx -n default 2>/dev/null || true
    kubectl expose deploy api-deploy --name=api-svc --port=8080 --target-port=80 -n default 2>/dev/null || true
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
    echo -e "${GREEN}✓ Q15 Ready - Time estimate: 5-7 minutes${NC}"
}

setup_q16() {
    echo -e "${YELLOW}[Q16] Setting up: Resource Requests/Limits${NC}"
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
    echo -e "${GREEN}✓ Q16 Ready - Time estimate: 5-7 minutes${NC}"
}

# Create reference file for selected questions
create_reference() {
    local questions=$1
    cat > /root/selected_questions.txt <<'REFEOF'
CKAD PRACTICE - SELECTED QUESTIONS
===================================

REFEOF

    for q in $questions; do
        case $q in
            1) cat >> /root/selected_questions.txt <<'Q1'
Q1: Create Secret from Hardcoded Variables (2-3 min)
-----------------------------------------------------
Current State: Deployment 'api-server' has hardcoded env variables
Task:
  1. Create Secret 'db-credentials' with DB_USER=admin, DB_PASS=Secret123!
  2. Update Deployment 'api-server' to use Secret via valueFrom.secretKeyRef

Commands:
  kubectl get deploy api-server
  kubectl describe deploy api-server | grep -A 5 env
  kubectl create secret generic db-credentials --from-literal=DB_USER=admin --from-literal=DB_PASS=Secret123!
  kubectl edit deploy api-server
  # Change env to use secretKeyRef
  kubectl rollout status deploy api-server

Verify:
  kubectl get secret db-credentials
  kubectl describe deploy api-server | grep -A 10 env

Q1
;;
            2) cat >> /root/selected_questions.txt <<'Q2'
Q2: Create CronJob (5-7 min)
-----------------------------
Task: Create CronJob 'backup-job' in default namespace
  - Schedule: */30 * * * * (every 30 minutes)
  - Image: busybox:latest
  - Command: echo "Backup completed"
  - successfulJobsHistoryLimit: 3
  - failedJobsHistoryLimit: 2
  - activeDeadlineSeconds: 300
  - restartPolicy: Never

Commands:
  kubectl create cronjob backup-job --image=busybox --schedule="*/30 * * * *" --dry-run=client -o yaml > cronjob.yaml
  # Edit to add history limits and activeDeadlineSeconds
  kubectl apply -f cronjob.yaml

Verify:
  kubectl get cronjob backup-job
  kubectl describe cronjob backup-job

Q2
;;
            3) cat >> /root/selected_questions.txt <<'Q3'
Q3: Create ServiceAccount, Role, RoleBinding from Logs (5-7 min)
-----------------------------------------------------------------
Current State: Pod 'log-collector' in namespace 'audit' failing with RBAC errors
Task:
  1. Check logs to identify permission issue
  2. Create ServiceAccount 'log-sa'
  3. Create Role 'log-role' (get, list, watch on pods)
  4. Create RoleBinding 'log-rb'
  5. Update Pod to use new ServiceAccount

Commands:
  kubectl logs -n audit log-collector
  kubectl create sa log-sa -n audit
  kubectl create role log-role --verb=get,list,watch --resource=pods -n audit
  kubectl create rolebinding log-rb --role=log-role --serviceaccount=audit:log-sa -n audit
  # serviceAccountName is immutable on a running pod: recreate it
  kubectl get pod log-collector -n audit -o yaml | sed 's/serviceAccountName: default/serviceAccountName: log-sa/' > pod.yaml
  kubectl replace --force -f pod.yaml

Verify:
  kubectl logs -n audit log-collector (should work without errors)

Q3
;;
            4) cat >> /root/selected_questions.txt <<'Q4'
Q4: Fix Pod with Wrong ServiceAccount (5-7 min)
------------------------------------------------
Current State: Pod 'metrics-pod' in namespace 'monitoring' using wrong SA
Task:
  1. Investigate existing ServiceAccounts, Roles, and RoleBindings
  2. Identify correct SA that has proper permissions
  3. Update Pod to use correct ServiceAccount

Commands:
  kubectl get sa,role,rolebinding -n monitoring
  kubectl describe rolebinding monitor-binding -n monitoring
  kubectl logs -n monitoring metrics-pod (shows errors)
  kubectl delete pod metrics-pod -n monitoring
  kubectl get pod metrics-pod -n monitoring -o yaml > /tmp/metrics-pod.yaml
  # Edit to change serviceAccountName to monitor-sa
  kubectl apply -f /tmp/metrics-pod.yaml

Verify:
  kubectl logs -n monitoring metrics-pod (no errors)

Q4
;;
            5) cat >> /root/selected_questions.txt <<'Q5'
Q5: Build Container Image and Save as Tarball (7-10 min)
---------------------------------------------------------
Current State: Dockerfile in /root/app-source
Task:
  1. Build image 'my-app:1.0' from /root/app-source
  2. Save image as tarball to /root/my-app.tar

Commands:
  cd /root/app-source
  ls -la
  # Using Docker:
  docker build -t my-app:1.0 .
  docker save -o /root/my-app.tar my-app:1.0
  # OR using Podman:
  podman build -t my-app:1.0 .
  podman save -o /root/my-app.tar my-app:1.0

Verify:
  ls -lh /root/my-app.tar
  docker images | grep my-app

Q5
;;
            6) cat >> /root/selected_questions.txt <<'Q6'
Q6: Create Canary Deployment (5-7 min)
---------------------------------------
Current State: Deployment 'web-app' with 5 replicas, Service 'web-service'
Task:
  1. Scale 'web-app' to 8 replicas (80%)
  2. Create 'web-app-canary' with 2 replicas (20%)
  3. Both should be selected by 'web-service'

Commands:
  kubectl scale deploy web-app --replicas=8
  kubectl create deploy web-app-canary --image=nginx:1.21 --replicas=2 --dry-run=client -o yaml > canary.yaml
  # In canary.yaml set BOTH spec.selector.matchLabels and spec.template.metadata.labels to
  #   app: web-app
  #   version: v2
  # (the Service selects POD labels; the selector of an existing Deployment is immutable)
  kubectl apply -f canary.yaml

Verify:
  kubectl get pods -l app=web-app --show-labels
  kubectl get endpoints web-service

Q6
;;
            7) cat >> /root/selected_questions.txt <<'Q7'
Q7: Fix NetworkPolicy by Updating Pod Labels (2-3 min)
-------------------------------------------------------
Current State: 3 pods with wrong labels, NetworkPolicies already created
Task: Update pod labels to match NetworkPolicy selectors

Commands:
  kubectl get pods -n network-demo --show-labels
  kubectl get networkpolicy -n network-demo
  kubectl label pod frontend -n network-demo role=frontend --overwrite
  kubectl label pod backend -n network-demo role=backend --overwrite
  kubectl label pod database -n network-demo role=db --overwrite

Verify:
  kubectl get pods -n network-demo --show-labels
  kubectl describe networkpolicy -n network-demo

Q7
;;
            8) cat >> /root/selected_questions.txt <<'Q8'
Q8: Fix Broken Deployment YAML (5-7 min)
-----------------------------------------
Current State: /root/broken-deploy.yaml has errors
Task:
  1. Fix apiVersion (use apps/v1)
  2. Add selector field
  3. Apply the fixed manifest

Commands:
  cat /root/broken-deploy.yaml
  vi /root/broken-deploy.yaml
  # Change: apiVersion: apps/v1
  # Add: spec.selector.matchLabels.app: myapp
  kubectl apply -f /root/broken-deploy.yaml

Verify:
  kubectl get deploy broken-app
  kubectl get pods -l app=myapp

Q8
;;
            9) cat >> /root/selected_questions.txt <<'Q9'
Q9: Perform Rolling Update and Rollback (5-7 min)
--------------------------------------------------
Current State: Deployment 'app-v1' with nginx:1.20
Task:
  1. Update to nginx:1.25
  2. Verify rollout
  3. Rollback to previous version

Commands:
  kubectl set image deploy/app-v1 nginx=nginx:1.25
  kubectl rollout status deploy/app-v1
  kubectl rollout history deploy/app-v1
  kubectl rollout undo deploy/app-v1
  kubectl rollout status deploy/app-v1

Verify:
  kubectl get deploy app-v1 -o jsonpath='{.spec.template.spec.containers[0].image}'

Q9
;;
            10) cat >> /root/selected_questions.txt <<'Q10'
Q10: Add Readiness Probe (2-3 min)
-----------------------------------
Current State: Deployment 'api-deploy' without probes
Task: Add readiness probe (HTTP GET /ready:8080)

Commands:
  kubectl edit deploy api-deploy
  # Add under containers:
  #   readinessProbe:
  #     httpGet:
  #       path: /ready
  #       port: 8080
  #     initialDelaySeconds: 5
  #     periodSeconds: 10

Verify:
  kubectl describe deploy api-deploy | grep -A 10 readiness

Q10
;;
            11) cat >> /root/selected_questions.txt <<'Q11'
Q11: Configure Security Context (7-10 min)
-------------------------------------------
Current State: Deployment 'secure-app' without security context
Task:
  1. Add Pod-level runAsUser: 1000
  2. Add Container-level capability: NET_ADMIN

Commands:
  kubectl edit deploy secure-app
  # Add under spec:
  #   securityContext:
  #     runAsUser: 1000
  # Add under containers:
  #   securityContext:
  #     capabilities:
  #       add: ["NET_ADMIN"]

Verify:
  kubectl get pod -l app=secure-app -o yaml | grep -A 10 securityContext

Q11
;;
            12) cat >> /root/selected_questions.txt <<'Q12'
Q12: Fix Service Selector (2-3 min)
------------------------------------
Current State: Service 'web-svc' with wrong selector
Task: Update selector to match Deployment 'web-app' labels

Commands:
  kubectl get pods --show-labels
  kubectl get svc web-svc -o yaml
  kubectl edit svc web-svc
  # Change selector to: app: web-app

Verify:
  kubectl get endpoints web-svc (should show IPs)

Q12
;;
            13) cat >> /root/selected_questions.txt <<'Q13'
Q13: Create NodePort Service (2-3 min)
---------------------------------------
Current State: Deployment 'api-backend', pods labelled app=api listening on 9090
Task: Create NodePort service 'api-nodeport' selecting app=api (port 80 -> targetPort 9090)

Commands:
  kubectl expose deploy api-backend --name=api-nodeport --port=80 --target-port=9090 --type=NodePort
  # OR create YAML:
  kubectl create svc nodeport api-nodeport --tcp=80:9090 --dry-run=client -o yaml > svc.yaml
  # Edit to add selector: app: api
  kubectl apply -f svc.yaml

Verify:
  kubectl get svc api-nodeport
  kubectl describe svc api-nodeport

Q13
;;
            14) cat >> /root/selected_questions.txt <<'Q14'
Q14: Create Ingress Resource (5-7 min)
---------------------------------------
Current State: Deployment 'web-deploy', Service 'web-deploy-svc'
Task: Create Ingress 'web-ingress' (host: web.example.com -> web-deploy-svc:8080)

Commands:
  kubectl create ingress web-ingress --rule="web.example.com/*=web-deploy-svc:8080" --dry-run=client -o yaml > ingress.yaml
  # '/*' produces pathType: Prefix (plain '/' would give Exact)
  kubectl apply -f ingress.yaml

Verify:
  kubectl get ingress web-ingress
  kubectl describe ingress web-ingress

Q14
;;
            15) cat >> /root/selected_questions.txt <<'Q15'
Q15: Fix Ingress PathType (5-7 min)
------------------------------------
Current State: /root/fix-ingress.yaml with invalid pathType
Task: Fix pathType to valid value (Prefix, Exact, or ImplementationSpecific)

Commands:
  cat /root/fix-ingress.yaml
  kubectl apply -f /root/fix-ingress.yaml (will fail)
  vi /root/fix-ingress.yaml
  # Change pathType: InvalidType -> pathType: Prefix
  kubectl apply -f /root/fix-ingress.yaml

Verify:
  kubectl get ingress api-ingress

Q15
;;
            16) cat >> /root/selected_questions.txt <<'Q16'
Q16: Add Resource Requests and Limits (5-7 min)
------------------------------------------------
Current State: ResourceQuota in namespace 'prod'
Task:
  1. Check quota limits
  2. Create pod with limits = half of quota

Commands:
  kubectl describe quota -n prod
  # Shows: limits.cpu: 8, limits.memory: 16Gi
  kubectl run resource-pod --image=nginx -n prod --dry-run=client -o yaml > pod.yaml
  # Edit to add:
  #   resources:
  #     requests: {cpu: 100m, memory: 128Mi}
  #     limits: {cpu: 4, memory: 8Gi}
  kubectl apply -f pod.yaml

Verify:
  kubectl describe pod resource-pod -n prod

Q16
;;
        esac
    done

    cat >> /root/selected_questions.txt <<'FOOTER'

===================================
Time Management Tips:
- Track time for each question
- Aim for < 7 minutes average
- Verify each answer before moving on
- Use kubectl explain for quick reference
===================================
FOOTER
}

# Main execution
show_questions
read choice

# Convert presets
case $choice in
    A|a) choice="1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16" ;;
    Q|q) choice="1 7 10 12 13" ;;
    M|m) choice="1 2 3 4 6 7 8 9 10 12 13 14 15 16" ;;
    E|e) 
        # Random 10 questions
        choice=$(shuf -i 1-16 -n 10 | tr '\n' ' ')
        echo -e "${CYAN}Random exam simulation: $choice${NC}"
        ;;
esac

echo ""
echo -e "${BLUE}Waiting for Kubernetes cluster...${NC}"
kubectl wait --for=condition=Ready nodes --all --timeout=300s 2>/dev/null

echo ""
echo -e "${CYAN}Setting up selected questions...${NC}"
echo ""

total_time=0

for q in $choice; do
    case $q in
        1) setup_q1; total_time=$((total_time + 3)) ;;
        2) setup_q2; total_time=$((total_time + 7)) ;;
        3) setup_q3; total_time=$((total_time + 7)) ;;
        4) setup_q4; total_time=$((total_time + 7)) ;;
        5) setup_q5; total_time=$((total_time + 10)) ;;
        6) setup_q6; total_time=$((total_time + 7)) ;;
        7) setup_q7; total_time=$((total_time + 3)) ;;
        8) setup_q8; total_time=$((total_time + 7)) ;;
        9) setup_q9; total_time=$((total_time + 7)) ;;
        10) setup_q10; total_time=$((total_time + 3)) ;;
        11) setup_q11; total_time=$((total_time + 10)) ;;
        12) setup_q12; total_time=$((total_time + 3)) ;;
        13) setup_q13; total_time=$((total_time + 3)) ;;
        14) setup_q14; total_time=$((total_time + 7)) ;;
        15) setup_q15; total_time=$((total_time + 7)) ;;
        16) setup_q16; total_time=$((total_time + 7)) ;;
    esac
    echo ""
done

# Create reference for selected questions
create_reference "$choice"

echo ""
echo -e "${GREEN}╔════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║              SETUP COMPLETE!                           ║${NC}"
echo -e "${GREEN}╚════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${CYAN}Selected Questions: ${choice}${NC}"
echo -e "${CYAN}Estimated Total Time: ${total_time} minutes${NC}"
echo -e "${YELLOW}Killercoda Time Limit: 60 minutes${NC}"
echo ""
if [ $total_time -gt 60 ]; then
    echo -e "${RED}⚠️  WARNING: Estimated time exceeds 1 hour!${NC}"
    echo -e "${RED}    Consider reducing number of questions${NC}"
    echo ""
fi
echo -e "${BLUE}Quick Start:${NC}"
echo "  cat /root/selected_questions.txt"
echo "  kubectl get all -A"
echo ""
echo -e "${BLUE}Timer (optional):${NC}"
echo "  time [your solution commands]"
echo ""
echo -e "${GREEN}Good luck! 🚀${NC}"
