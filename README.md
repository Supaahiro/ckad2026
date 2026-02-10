# CKAD Practice Labs - Killercoda Setup

Complete lab environment setup for practicing all CKAD questions on Killercoda.

## 🎯 What's Included

This repository contains everything you need to practice CKAD questions on Killercoda:

### 📁 Lab Setup Scripts
- **`setup_github_lab.sh`** - Sets up all 16 questions from the GitHub repository (PRIMARY)
- **`setup_pdf_lab.sh`** - Sets up 17 relevant questions from PDF dump (SUPPLEMENTARY)

### 📚 Study Materials
- **`KILLERCODA_GUIDE.md`** - Complete guide for using Killercoda
- **`ckad_exam_strategy_2026.md`** - Exam strategy and preparation guide
- **`pdf_relevance_analysis.md`** - Analysis of which PDF questions are relevant

---

## ⚡ Quick Start (5 Minutes)

### 1. Open Killercoda
Go to: https://killercoda.com/playgrounds/scenario/kubernetes

### 2. Run Setup Script

**For GitHub Questions (RECOMMENDED - Start Here):**

```bash
# Copy and paste this entire block
curl -o setup_github_lab.sh https://raw.githubusercontent.com/YOUR_USERNAME/ckad-labs/main/setup_github_lab.sh
chmod +x setup_github_lab.sh
./setup_github_lab.sh
```

**OR manually (if curl doesn't work):**

```bash
# Create file
cat > setup_github_lab.sh << 'EOF'
[PASTE ENTIRE CONTENT OF setup_github_lab.sh HERE]
EOF

# Make executable
chmod +x setup_github_lab.sh

# Run
./setup_github_lab.sh
```

### 3. Start Practicing!

```bash
# View all questions
cat /root/questions.txt

# Example: Practice Question 1
kubectl get deploy api-server
kubectl describe deploy api-server

# Your solution here...
```

---

## 📖 Documentation

### Study Order (Recommended)

1. **Read**: `KILLERCODA_GUIDE.md` - Learn how to use the lab
2. **Read**: `ckad_exam_strategy_2026.md` - Understand exam format
3. **Practice**: GitHub questions (16 questions) - Priority 1
4. **Practice**: PDF questions (17 questions) - Priority 2
5. **Review**: Take notes on mistakes

### Question Sets

#### GitHub Repository (16 Questions) ⭐⭐⭐
**Priority: HIGHEST - These ARE the actual exam**

```
Q1  - Create Secret from Hardcoded Variables
Q2  - Create CronJob with Schedule and History Limits
Q3  - Create ServiceAccount, Role, RoleBinding from Logs
Q4  - Fix Broken Pod with Correct ServiceAccount
Q5  - Build Container Image and Save as Tarball
Q6  - Create Canary Deployment with Manual Traffic Split
Q7  - Fix NetworkPolicy by Updating Pod Labels
Q8  - Fix Broken Deployment YAML
Q9  - Perform Rolling Update and Rollback
Q10 - Add Readiness Probe to Deployment
Q11 - Configure Pod and Container Security Context
Q12 - Fix Service Selector
Q13 - Create NodePort Service
Q14 - Create Ingress Resource
Q15 - Fix Ingress PathType
Q16 - Add Resource Requests and Limits to Pod
```

**Setup**: `./setup_github_lab.sh`
**Reference**: `/root/questions.txt`

#### PDF Dump (17 Relevant Questions) ⭐⭐
**Priority: MEDIUM - Extra practice for reinforcement**

Topics covered:
- Secrets (Q2, Q27)
- Resource Requests (Q3, Q24, Q32)
- ServiceAccount (Q5, Q21, Q22)
- Rolling Updates (Q11, Q28)
- NodePort Services (Q12, Q23)
- CronJob (Q14)
- Fix Deployment (Q15, Q26)
- NetworkPolicy (Q16, Q30)
- Canary (Q31)
- Security Context (Q29)
- Docker Build (Q33)

**Setup**: `./setup_pdf_lab.sh`
**Reference**: `/root/pdf_questions.txt`

---

## 🎓 Study Plan

### Week 1: Learn & Practice
```
Day 1-2: GitHub Q1-Q8   (Basic operations)
Day 3-4: GitHub Q9-Q16  (Advanced operations)
Day 5:   PDF Questions  (Reinforcement)
Day 6-7: Review & optimize speed
```

### Week 2: Speed & Mastery
```
Day 1-3: Repeat all questions (target < 7 min each)
Day 4-5: Killer.sh mock exams
Day 6:   Focus on weak areas
Day 7:   Rest + light review
```

### Daily Practice (2 hours)
```
Morning (1 hour):
- 4-5 quick questions (Q1, Q7, Q10, Q12, Q13)
- Focus on speed

Evening (1 hour):
- 2-3 complex questions (Q5, Q11, Q16)
- Focus on accuracy
```

---

## 🛠️ Features

### Automatic Environment Setup
- ✅ Creates all required namespaces
- ✅ Deploys initial resources
- ✅ Sets up broken configurations for troubleshooting
- ✅ Creates reference files with question details
- ✅ Color-coded output for easy tracking

### Complete Question Coverage
- ✅ All 16 GitHub repository questions
- ✅ 17 relevant questions from PDF dump
- ✅ Detailed instructions for each question
- ✅ Verification commands included

### Practice-Ready
- ✅ Reset individual questions
- ✅ Reset entire environment
- ✅ Time tracking
- ✅ Progress logging

---

## 📊 Success Metrics

Based on Reddit user who scored **99% in January 2026**:

- **Preparation time**: 2 weeks of focused practice
- **Primary resource**: GitHub repository questions
- **Key to success**: Speed (< 7 minutes per question)
- **Tool**: VSCodium (not vim) for editing YAML

### Target Goals
- [ ] Solve all 16 GitHub questions in < 7 minutes each
- [ ] 100% accuracy on quick wins (Q1, Q7, Q10, Q12, Q13)
- [ ] Zero YAML syntax errors
- [ ] Automatic verification habits
- [ ] Imperative commands memorized

---

## 🔧 Troubleshooting

### Script Won't Run
```bash
# Make sure it's executable
chmod +x setup_github_lab.sh

# Check if K8s is ready
kubectl get nodes

# View script errors
bash -x setup_github_lab.sh
```

### Pods Stuck in Pending
```bash
# Check events
kubectl get events --sort-by='.lastTimestamp'

# Check nodes
kubectl get nodes

# Describe pod
kubectl describe pod <pod-name>
```

### Need to Reset
```bash
# Delete specific namespace
kubectl delete ns <namespace-name>

# Nuclear option - reset everything
kubectl delete ns --all
kubectl delete deploy,svc,secret,sa,role,rolebinding,networkpolicy --all

# Re-run setup
./setup_github_lab.sh
```

---

## 🎯 Exam Day Tips

### Before the Exam
1. ✅ Practice in Killercoda 20+ times
2. ✅ Complete Killer.sh mock exams
3. ✅ Review `ckad_exam_strategy_2026.md`
4. ✅ Bookmark kubernetes.io/docs
5. ✅ Get good sleep

### During the Exam
1. 🎯 Use **VSCodium** (not vim)
2. ⚡ Do quick wins first (Q1, Q7, Q10-type questions)
3. 🚩 Flag difficult questions, come back later
4. ✅ Verify EVERY answer before moving on
5. ⏱️ Watch the clock (7 min average per question)

### Keyboard Shortcuts (Critical!)
```
Terminal:
- Copy: Shift + Ctrl + C
- Paste: Shift + Ctrl + V

Browser:
- Copy: Ctrl + C
- Paste: Ctrl + V

VSCodium:
- Split: Ctrl + \
- Terminal: Ctrl + `
- Find: Ctrl + F
- Replace: Ctrl + H
```

---

## 📚 Additional Resources

### Required
- 🌐 **Killercoda**: https://killercoda.com/playgrounds/scenario/kubernetes
- 📖 **GitHub Repo**: https://github.com/aravind4799/CKAD-Practice-Questions
- 🎯 **Killer.sh**: https://killer.sh (2 free mock exams)

### Optional
- 📘 **KodeKloud Notes**: https://notes.kodekloud.com/docs/Certified-Kubernetes-Application-Developer-CKAD/
- 📙 **K8s Docs**: https://kubernetes.io/docs/
- 📕 **Kubectl Cheatsheet**: https://kubernetes.io/docs/reference/kubectl/cheatsheet/

---

## 🤝 Contributing

If you find issues or want to add improvements:

1. Test your changes on Killercoda
2. Ensure all questions work correctly
3. Update documentation
4. Submit PR with detailed description

---

## 📄 License

This is study material for CKAD exam preparation. Use freely for your studies.

---

## ⭐ Star This Repo!

If this helped you pass the CKAD exam, please:
1. ⭐ Star this repository
2. 📣 Share with others preparing for CKAD
3. 💬 Leave feedback on what worked best for you

---

## 🎉 Good Luck!

**Remember**: The GitHub repository questions are **THE exam**. Master them, and you'll pass with a high score!

**Target Score**: 95%+ (like the 99% scorer from Reddit)

**Study Time**: 2 weeks of focused practice

**Key to Success**: Speed + Accuracy + VSCodium

---

### Questions?

Open an issue in this repository or refer to:
- `KILLERCODA_GUIDE.md` - Complete usage guide
- `ckad_exam_strategy_2026.md` - Detailed exam strategy
- `pdf_relevance_analysis.md` - Question relevance breakdown

**You've got this! 🚀**
