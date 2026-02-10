# Killercoda Lab Setup Guide - CKAD Practice

## 🚀 Quick Start Guide

### Step 1: Access Killercoda Kubernetes Playground

1. Go to: **https://killercoda.com/playgrounds/scenario/kubernetes**
2. Wait for the Kubernetes cluster to initialize (~30 seconds)
3. You'll get a browser-based terminal with a working K8s cluster

### Step 2: Upload and Run Setup Scripts

#### Option A: Copy-Paste Method (Recommended)

**For GitHub Questions:**
```bash
# Create the setup script
cat > setup_github_lab.sh << 'SCRIPT_EOF'
# [PASTE ENTIRE CONTENT OF setup_github_lab.sh HERE]
SCRIPT_EOF

# Make it executable
chmod +x setup_github_lab.sh

# Run it
./setup_github_lab.sh
```

**For PDF Questions:**
```bash
# Create the setup script
cat > setup_pdf_lab.sh << 'SCRIPT_EOF'
# [PASTE ENTIRE CONTENT OF setup_pdf_lab.sh HERE]
SCRIPT_EOF

# Make it executable
chmod +x setup_pdf_lab.sh

# Run it
./setup_pdf_lab.sh
```

#### Option B: GitHub Method (If you push to your repo)

```bash
# Clone your repository
git clone https://github.com/YOUR_USERNAME/ckad-practice-labs.git
cd ckad-practice-labs

# Run the setup
chmod +x setup_github_lab.sh
./setup_github_lab.sh
```

### Step 3: Start Practicing!

```bash
# View all questions
cat /root/questions.txt        # For GitHub questions
cat /root/pdf_questions.txt    # For PDF questions

# Start with any question
# Example: Practice Q1
kubectl get deploy api-server
kubectl get deploy api-server -o yaml
```

---

## 📋 Practice Workflow

### Recommended Practice Order

**Priority 1: GitHub Repository Questions (Do First)**
```
Quick Wins (2-3 min each):
├── Q1  - Secrets
├── Q7  - NetworkPolicy labels
├── Q10 - Readiness probe
├── Q12 - Service selector
└── Q13 - NodePort service

Medium (5-7 min each):
├── Q2  - CronJob
├── Q3  - RBAC from logs
├── Q4  - Fix ServiceAccount
├── Q6  - Canary deployment
├── Q8  - Fix broken YAML
├── Q9  - Rolling update
├── Q14 - Ingress create
├── Q15 - Ingress fix
└── Q16 - Resource limits

Complex (7-10 min):
├── Q5  - Docker build
└── Q11 - Security context
```

**Priority 2: PDF Questions (For Extra Practice)**
- Focus on questions that reinforce GitHub topics
- Skip if time is limited

---

## 🎯 Practice Tips

### 1. Time Yourself
```bash
# Start timer for each question
time {
    # Your solution here
    kubectl create secret generic...
}
```

### 2. Verify Your Solutions
```bash
# Always verify after solving
kubectl get <resource>
kubectl describe <resource>
kubectl logs <pod>  # if applicable

# Check endpoints for services
kubectl get endpoints <service-name>

# Verify labels
kubectl get pods --show-labels
```

### 3. Use Imperative Commands
```bash
# Faster than writing YAML from scratch
kubectl create secret generic db-creds --from-literal=key=value
kubectl create sa my-sa
kubectl create role my-role --verb=get,list --resource=pods
kubectl create rolebinding my-rb --role=my-role --serviceaccount=ns:sa

# Generate YAML for editing
kubectl create deploy nginx --image=nginx --dry-run=client -o yaml > deploy.yaml
```

### 4. Master kubectl Shortcuts
```bash
# Set alias
alias k=kubectl
alias kgp='kubectl get pods'
alias kgd='kubectl get deploy'

# Use short names
kubectl get po      # pods
kubectl get deploy  # deployments
kubectl get svc     # services
kubectl get ing     # ingress
kubectl get cm      # configmaps
kubectl get sa      # serviceaccounts
kubectl get rb      # rolebindings
```

### 5. Quick Reference
```bash
# Always available during practice
kubectl explain pod.spec
kubectl explain deployment.spec.strategy
kubectl explain service.spec

# Get examples
kubectl explain --recursive pod.spec.containers.readinessProbe
```

---

## 🔄 Reset Environment

### Reset Specific Question

**GitHub Questions:**
```bash
# Example: Reset Q1
kubectl delete deploy api-server
kubectl delete secret db-credentials

# Re-run setup
./setup_github_lab.sh
```

**PDF Questions:**
```bash
# Example: Reset PDF-Q5
kubectl delete ns production
kubectl create ns production
kubectl create sa restrictedservice -n production
kubectl create deploy app-a --image=nginx -n production
```

### Reset Entire Lab
```bash
# Nuclear option - delete all non-system resources
kubectl delete ns --all
kubectl delete deploy,svc,secret,sa,role,rolebinding,networkpolicy --all

# Re-run setup script
./setup_github_lab.sh
```

---

## 🎓 Study Strategy

### Week 1: Learn the Patterns
- **Day 1-2**: GitHub Q1-Q8 (basic operations)
- **Day 3-4**: GitHub Q9-Q16 (advanced operations)
- **Day 5**: PDF Questions (reinforcement)
- **Day 6-7**: Review + speed optimization

### Week 2: Speed & Mastery
- **Day 1-3**: Repeat all questions until <7 min each
- **Day 4-5**: Killer.sh mock exams
- **Day 6**: Focus on weak areas
- **Day 7**: Rest + light review

### Daily Practice Routine
```bash
# Morning (1 hour)
- 4-5 quick questions (Q1, Q7, Q10, Q12, Q13)
- Focus on speed

# Evening (1 hour)
- 2-3 complex questions (Q5, Q11, Q16)
- Focus on accuracy
```

---

## 📊 Track Your Progress

### Create Progress Log
```bash
cat > ~/progress.log << 'EOF'
CKAD Practice Progress
======================

Date: 2026-XX-XX

GitHub Questions:
[ ] Q1  - Time: ___ min - Notes: ___
[ ] Q2  - Time: ___ min - Notes: ___
[ ] Q3  - Time: ___ min - Notes: ___
[ ] Q4  - Time: ___ min - Notes: ___
[ ] Q5  - Time: ___ min - Notes: ___
[ ] Q6  - Time: ___ min - Notes: ___
[ ] Q7  - Time: ___ min - Notes: ___
[ ] Q8  - Time: ___ min - Notes: ___
[ ] Q9  - Time: ___ min - Notes: ___
[ ] Q10 - Time: ___ min - Notes: ___
[ ] Q11 - Time: ___ min - Notes: ___
[ ] Q12 - Time: ___ min - Notes: ___
[ ] Q13 - Time: ___ min - Notes: ___
[ ] Q14 - Time: ___ min - Notes: ___
[ ] Q15 - Time: ___ min - Notes: ___
[ ] Q16 - Time: ___ min - Notes: ___

Target: All questions < 7 minutes
Goal Date: 2026-XX-XX
EOF
```

---

## 🐛 Troubleshooting

### Common Issues

**Issue: Script fails with "command not found"**
```bash
# Install missing tools
apt-get update
apt-get install -y podman  # for Q5, Q33
```

**Issue: Pods stuck in Pending**
```bash
# Check nodes
kubectl get nodes

# Check events
kubectl get events --sort-by='.lastTimestamp'

# Describe pod
kubectl describe pod <pod-name>
```

**Issue: Service has no endpoints**
```bash
# Check if pods are running
kubectl get pods -l <selector>

# Verify service selector
kubectl get svc <svc-name> -o yaml

# Check pod labels
kubectl get pods --show-labels
```

**Issue: NetworkPolicy not working**
```bash
# Verify CNI supports NetworkPolicy (Killercoda uses Calico - supported)
kubectl get pods -n kube-system | grep calico

# Check pod labels
kubectl get pods --show-labels -n <namespace>

# Describe NetworkPolicy
kubectl describe networkpolicy <name> -n <namespace>
```

---

## 💡 Pro Tips

### 1. Use VSCodium Features (Exam Environment)
```bash
# Split terminal
Ctrl + Shift + 5

# Multiple terminals
Ctrl + Shift + `

# Search in file
Ctrl + F

# Replace in file
Ctrl + H
```

### 2. Bookmark These During Practice
- https://kubernetes.io/docs/reference/kubectl/cheatsheet/
- https://kubernetes.io/docs/concepts/workloads/controllers/deployment/
- https://kubernetes.io/docs/concepts/services-networking/service/
- https://kubernetes.io/docs/concepts/configuration/secret/

### 3. Create Your Own Cheat Sheet
```bash
cat > ~/cheatsheet.txt << 'EOF'
# Quick Commands
kubectl create secret generic NAME --from-literal=KEY=VALUE
kubectl create sa NAME
kubectl create role NAME --verb=LIST --resource=RESOURCE
kubectl create rolebinding NAME --role=ROLE --serviceaccount=NS:SA
kubectl expose deploy NAME --name=SVC --port=80 --target-port=8080
kubectl scale deploy NAME --replicas=5
kubectl set image deploy/NAME CONTAINER=IMAGE:TAG
kubectl rollout undo deploy/NAME

# Common Patterns
- Secret in env: valueFrom.secretKeyRef
- SA in pod: spec.serviceAccountName
- Resources: spec.containers[].resources.requests/limits
- Probes: spec.containers[].readinessProbe.httpGet
- Security: spec.securityContext (pod) / spec.containers[].securityContext (container)
EOF
```

### 4. Practice Tab Completion
```bash
# Enable completion
source <(kubectl completion bash)
echo "source <(kubectl completion bash)" >> ~/.bashrc

# Now you can:
kubectl get de<TAB>  # completes to deployment
kubectl get pods -n de<TAB>  # completes namespace
```

---

## 🎯 Final Checklist Before Exam

- [ ] Can solve all 16 GitHub questions in < 7 minutes each
- [ ] Practiced in Killercoda at least 20 times
- [ ] Completed Killer.sh mock exams
- [ ] Familiar with VSCodium interface
- [ ] Know all imperative commands by heart
- [ ] Can write basic YAML without reference
- [ ] Practiced verification commands
- [ ] Created personal cheat sheet
- [ ] Bookmarked kubernetes.io docs
- [ ] Comfortable with kubectl explain

---

## 📞 Additional Resources

- **Killercoda**: https://killercoda.com/playgrounds/scenario/kubernetes
- **Killer.sh**: https://killer.sh (2 free attempts with LF purchase)
- **K8s Docs**: https://kubernetes.io/docs/
- **GitHub Repo**: https://github.com/aravind4799/CKAD-Practice-Questions

---

## 🎉 Success Tips from 99% Scorer

1. **GitHub repository questions ARE the exam** - Master these first
2. **Use VSCodium** in the exam - Much easier than vim
3. **Speed is key** - Practice until muscle memory
4. **Verify everything** - One wrong answer can cost 6%
5. **Don't panic** - Flag and move on if stuck

**You got this! Good luck on your CKAD exam! 🚀**
