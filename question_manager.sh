#!/bin/bash

#############################################################
# CKAD Question Manager - Practice Individual Questions
# Quick access to setup/reset specific questions
#############################################################

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

show_menu() {
    clear
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}   CKAD Practice Question Manager${NC}"
    echo -e "${BLUE}========================================${NC}"
    echo ""
    echo "Choose an option:"
    echo ""
    echo "1)  Setup ALL GitHub questions (16 questions)"
    echo "2)  Setup ALL PDF questions (17 questions)"
    echo ""
    echo "3)  Setup individual GitHub question"
    echo "4)  Setup individual PDF question"
    echo ""
    echo "5)  Reset specific namespace"
    echo "6)  Reset ALL resources (nuclear option)"
    echo ""
    echo "7)  View question list"
    echo "8)  Show progress"
    echo "9)  Start timer for practice"
    echo ""
    echo "0)  Exit"
    echo ""
    echo -n "Enter choice [0-9]: "
}

setup_all_github() {
    echo -e "${YELLOW}Setting up all GitHub questions...${NC}"
    if [ -f "./setup_github_lab.sh" ]; then
        ./setup_github_lab.sh
    else
        echo -e "${RED}Error: setup_github_lab.sh not found${NC}"
        echo "Please ensure the script is in the current directory"
    fi
}

setup_all_pdf() {
    echo -e "${YELLOW}Setting up all PDF questions...${NC}"
    if [ -f "./setup_pdf_lab.sh" ]; then
        ./setup_pdf_lab.sh
    else
        echo -e "${RED}Error: setup_pdf_lab.sh not found${NC}"
        echo "Please ensure the script is in the current directory"
    fi
}

show_github_questions() {
    echo ""
    echo "GitHub Questions:"
    echo "  1  - Create Secret from Hardcoded Variables"
    echo "  2  - Create CronJob with Schedule"
    echo "  3  - ServiceAccount/Role/RoleBinding from Logs"
    echo "  4  - Fix Pod with Wrong ServiceAccount"
    echo "  5  - Build Container Image and Save"
    echo "  6  - Create Canary Deployment"
    echo "  7  - Fix NetworkPolicy Labels"
    echo "  8  - Fix Broken Deployment YAML"
    echo "  9  - Rolling Update and Rollback"
    echo "  10 - Add Readiness Probe"
    echo "  11 - Configure Security Context"
    echo "  12 - Fix Service Selector"
    echo "  13 - Create NodePort Service"
    echo "  14 - Create Ingress Resource"
    echo "  15 - Fix Ingress PathType"
    echo "  16 - Add Resource Requests/Limits"
    echo ""
}

show_pdf_questions() {
    echo ""
    echo "PDF Questions:"
    echo "  2  - Create Secret and consume in pod"
    echo "  3  - Pod with resource requests"
    echo "  5  - Update deployment ServiceAccount"
    echo "  11 - Rolling update with strategy"
    echo "  12 - Scale + NodePort service"
    echo "  14 - Create CronJob"
    echo "  15 - Fix deployment image"
    echo "  16 - NetworkPolicy"
    echo "  21 - Update deployment SA (frontend)"
    echo "  22 - Fix RBAC errors"
    echo "  23 - Deployment + NodePort"
    echo "  24 - Resource specifications"
    echo "  26 - Fix API deprecation"
    echo "  27 - Secret in pod"
    echo "  28 - Rolling update strategy v2"
    echo "  29 - Security context"
    echo "  30 - NetworkPolicy v2"
    echo "  31 - Canary deployment"
    echo "  32 - Resource limits with quota"
    echo "  33 - Build container image"
    echo ""
}

setup_individual_github() {
    show_github_questions
    echo -n "Enter question number (1-16): "
    read qnum
    
    case $qnum in
        1)
            echo -e "${YELLOW}Setting up Q1: Secrets...${NC}"
            kubectl create deploy api-server --image=nginx:latest -n default --dry-run=client -o yaml | kubectl apply -f -
            kubectl set env deploy/api-server DB_USER=admin DB_PASS=Secret123! -n default
            ;;
        2)
            echo -e "${YELLOW}Setting up Q2: CronJob...${NC}"
            echo "No initial setup needed - create from scratch"
            ;;
        3)
            echo -e "${YELLOW}Setting up Q3: RBAC...${NC}"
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
EOF
            ;;
        7)
            echo -e "${YELLOW}Setting up Q7: NetworkPolicy...${NC}"
            kubectl create ns network-demo --dry-run=client -o yaml | kubectl apply -f -
            kubectl run frontend --image=nginx --labels="role=wrong-frontend" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
            kubectl run backend --image=nginx --labels="role=wrong-backend" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
            kubectl run database --image=nginx --labels="role=wrong-db" -n network-demo --dry-run=client -o yaml | kubectl apply -f -
            ;;
        12)
            echo -e "${YELLOW}Setting up Q12: Service Selector...${NC}"
            kubectl create deploy web-app --image=nginx --dry-run=client -o yaml | kubectl apply -f -
            kubectl label deploy web-app tier=frontend
            kubectl create svc clusterip web-svc --tcp=80:80 --dry-run=client -o yaml | kubectl apply -f -
            kubectl patch svc web-svc -p '{"spec":{"selector":{"app":"wrongapp"}}}'
            ;;
        *)
            echo -e "${RED}Question $qnum setup not implemented in quick manager${NC}"
            echo "Please run full setup script: ./setup_github_lab.sh"
            ;;
    esac
    
    echo -e "${GREEN}✓ Setup complete${NC}"
    echo ""
    echo "Start practicing:"
    echo "  kubectl get all"
    echo "  cat /root/questions.txt"
}

reset_namespace() {
    echo ""
    echo "Common namespaces:"
    echo "  default"
    echo "  audit"
    echo "  monitoring"
    echo "  network-demo"
    echo "  production"
    echo "  frontend"
    echo "  gorilla"
    echo "  ckad00017"
    echo "  pod-resources"
    echo "  craytisn"
    echo "  quetzal"
    echo ""
    echo -n "Enter namespace to delete (or 'cancel'): "
    read ns
    
    if [ "$ns" == "cancel" ]; then
        return
    fi
    
    echo -e "${YELLOW}Deleting namespace: $ns${NC}"
    kubectl delete ns $ns
    echo -e "${GREEN}✓ Namespace deleted${NC}"
}

reset_all() {
    echo -e "${RED}WARNING: This will delete ALL resources!${NC}"
    echo -n "Are you sure? (yes/no): "
    read confirm
    
    if [ "$confirm" == "yes" ]; then
        echo -e "${YELLOW}Deleting all resources...${NC}"
        kubectl delete ns --all 2>/dev/null
        kubectl delete deploy,svc,secret,sa,role,rolebinding,networkpolicy,ingress,cronjob --all 2>/dev/null
        echo -e "${GREEN}✓ All resources deleted${NC}"
        echo ""
        echo "Run setup script to recreate:"
        echo "  ./setup_github_lab.sh"
    else
        echo "Cancelled"
    fi
}

view_questions() {
    echo ""
    echo "Question references:"
    echo ""
    if [ -f "/root/questions.txt" ]; then
        echo -e "${GREEN}GitHub Questions:${NC}"
        echo "  cat /root/questions.txt"
    fi
    if [ -f "/root/pdf_questions.txt" ]; then
        echo -e "${GREEN}PDF Questions:${NC}"
        echo "  cat /root/pdf_questions.txt"
    fi
    echo ""
    echo -e "${BLUE}Showing GitHub questions summary:${NC}"
    show_github_questions
}

show_progress() {
    echo ""
    if [ -f "$HOME/progress.log" ]; then
        cat $HOME/progress.log
    else
        echo "No progress log found. Create one:"
        echo ""
        cat > $HOME/progress.log <<'EOF'
CKAD Practice Progress
======================

Date: $(date +%Y-%m-%d)

GitHub Questions:
[ ] Q1  - Time: ___ min - Status: ___
[ ] Q2  - Time: ___ min - Status: ___
[ ] Q3  - Time: ___ min - Status: ___
[ ] Q4  - Time: ___ min - Status: ___
[ ] Q5  - Time: ___ min - Status: ___
[ ] Q6  - Time: ___ min - Status: ___
[ ] Q7  - Time: ___ min - Status: ___
[ ] Q8  - Time: ___ min - Status: ___
[ ] Q9  - Time: ___ min - Status: ___
[ ] Q10 - Time: ___ min - Status: ___
[ ] Q11 - Time: ___ min - Status: ___
[ ] Q12 - Time: ___ min - Status: ___
[ ] Q13 - Time: ___ min - Status: ___
[ ] Q14 - Time: ___ min - Status: ___
[ ] Q15 - Time: ___ min - Status: ___
[ ] Q16 - Time: ___ min - Status: ___

Target: < 7 minutes per question
EOF
        echo "Created: $HOME/progress.log"
    fi
    echo ""
    echo "Edit with: vi $HOME/progress.log"
}

start_timer() {
    show_github_questions
    echo -n "Enter question number to practice: "
    read qnum
    
    echo ""
    echo -e "${GREEN}Starting timer for Question $qnum${NC}"
    echo "Press CTRL+C when done"
    echo ""
    
    start_time=$(date +%s)
    
    # Trap CTRL+C
    trap 'end_time=$(date +%s); elapsed=$((end_time - start_time)); minutes=$((elapsed / 60)); seconds=$((elapsed % 60)); echo ""; echo -e "${BLUE}Time taken: ${minutes}m ${seconds}s${NC}"; trap - INT; return' INT
    
    # Show timer
    while true; do
        current=$(date +%s)
        elapsed=$((current - start_time))
        minutes=$((elapsed / 60))
        seconds=$((elapsed % 60))
        printf "\rElapsed time: %02d:%02d" $minutes $seconds
        sleep 1
    done
}

# Main loop
while true; do
    show_menu
    read choice
    
    case $choice in
        1)
            setup_all_github
            ;;
        2)
            setup_all_pdf
            ;;
        3)
            setup_individual_github
            ;;
        4)
            echo "PDF individual setup - use full script"
            echo "./setup_pdf_lab.sh"
            ;;
        5)
            reset_namespace
            ;;
        6)
            reset_all
            ;;
        7)
            view_questions
            ;;
        8)
            show_progress
            ;;
        9)
            start_timer
            ;;
        0)
            echo "Exiting..."
            exit 0
            ;;
        *)
            echo -e "${RED}Invalid option${NC}"
            ;;
    esac
    
    echo ""
    echo "Press Enter to continue..."
    read
done
