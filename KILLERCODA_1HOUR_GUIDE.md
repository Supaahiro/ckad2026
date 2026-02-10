# CKAD Practice - 1 Hour Killercoda Sessions

## 🎯 Optimized for Free Killercoda (1 Hour Limit)

This guide helps you maximize your 1-hour free Killercoda sessions.

---

## ⚡ Quick Start (30 seconds)

### In Killercoda terminal:

```bash
git clone https://github.com/rifkhan107/ckad2026.git
cd ckad2026
chmod +x practice_selector.sh
./practice_selector.sh
```

### Select Your Questions:

**Example 1: Quick Practice (15 minutes)**
```
Enter your choice: Q
```
Sets up: Q1, Q7, Q10, Q12, Q13 (all quick wins - 2-3 min each)

**Example 2: Specific Practice (30 minutes)**
```
Enter your choice: 1 3 7
```
Sets up: Q1, Q3, Q7 only

**Example 3: Random Exam Simulation**
```
Enter your choice: E
```
Sets up: Random 10 questions (simulates real exam)

---

## 📊 Preset Options

| Preset | Questions | Total Time | Best For |
|--------|-----------|------------|----------|
| **Q** | 1, 7, 10, 12, 13 | ~15 min | Quick wins practice |
| **M** | 1-4, 6-10, 12-16 | ~75 min | Medium difficulty (skip Q5, Q11) |
| **E** | Random 10 | ~60 min | Exam simulation |
| **A** | All 16 | ~90 min | Too long for 1 hour! |

---

## 🎯 Recommended 1-Hour Sessions

### Session 1: Quick Wins Only (Week 1, Day 1)
```bash
./practice_selector.sh
# Enter: Q
# Practice: Q1, Q7, Q10, Q12, Q13
# Goal: Complete all in 15 minutes, repeat 3 times
```

**Timeline:**
- 0-2 min: Setup
- 2-20 min: First attempt (all 5 questions)
- 20-22 min: Reset
- 22-38 min: Second attempt (faster)
- 38-40 min: Reset
- 40-55 min: Third attempt (target < 10 min total)
- 55-60 min: Review mistakes

---

### Session 2: RBAC Focus (Week 1, Day 2)
```bash
./practice_selector.sh
# Enter: 3 4
# Practice: Q3, Q4 (ServiceAccount/RBAC)
# Goal: Master RBAC in 1 hour
```

**Timeline:**
- 0-2 min: Setup
- 2-12 min: Q3 first attempt
- 12-22 min: Q4 first attempt
- 22-24 min: Reset
- 24-32 min: Q3 second attempt (faster)
- 32-40 min: Q4 second attempt (faster)
- 40-42 min: Reset
- 42-48 min: Q3 third attempt (target < 5 min)
- 48-54 min: Q4 third attempt (target < 5 min)
- 54-60 min: Review

---

### Session 3: Mixed Practice (Week 1, Day 3)
```bash
./practice_selector.sh
# Enter: 1 2 7 9 10
# Mix of quick and medium
# Goal: Practice different topics
```

**Timeline:**
- 0-2 min: Setup
- 2-5 min: Q1 (Secret)
- 5-10 min: Q7 (NetworkPolicy)
- 10-13 min: Q10 (Readiness)
- 13-20 min: Q2 (CronJob)
- 20-27 min: Q9 (Rolling update)
- 27-30 min: Reset
- 30-55 min: Repeat all (faster)
- 55-60 min: Review

---

### Session 4: Complex Topics (Week 1, Day 4)
```bash
./practice_selector.sh
# Enter: 5 11
# Practice: Docker build, Security context
# Goal: Master complex questions
```

**Timeline:**
- 0-2 min: Setup
- 2-15 min: Q5 (Docker build)
- 15-28 min: Q11 (Security context)
- 28-30 min: Reset
- 30-43 min: Q5 faster
- 43-56 min: Q11 faster
- 56-60 min: Review

---

### Session 5: Exam Simulation (Week 2)
```bash
./practice_selector.sh
# Enter: E
# Random 10 questions
# Goal: Complete in 60 minutes
```

**Timeline:**
- 0-2 min: Setup
- 2-60 min: Solve all 10 questions without stopping
- Track time for each question
- Aim for < 6 min average per question

---

## 💡 Time-Saving Tips

### 1. **Pre-Session Preparation**
```bash
# Before starting Killercoda, have ready:
- This guide open in another tab
- kubernetes.io/docs bookmarked
- Your notes from previous sessions
```

### 2. **Efficient Setup**
```bash
# Use aliases immediately after cloning
cd ckad2026
alias k=kubectl
alias kgp='kubectl get pods'
alias kgd='kubectl get deploy'
source <(kubectl completion bash)
```

### 3. **Skip Complex if Time is Short**
```bash
# If < 40 minutes left, avoid:
- Q5 (Docker build - 7-10 min)
- Q11 (Security context - 7-10 min)

# Stick to quick wins instead
```

### 4. **Reset Quickly**
```bash
# Quick reset for specific namespace
kubectl delete ns <namespace>

# Quick reset for default namespace
kubectl delete deploy,svc,secret,sa --all

# Then re-run
./practice_selector.sh
```

---

## 📈 Progress Tracking

### Create Session Log
```bash
cat > ~/session_log.txt << 'EOF'
Session 1 - $(date)
===================
Questions: Q (1, 7, 10, 12, 13)
Times:
  Q1:  ____ min
  Q7:  ____ min
  Q10: ____ min
  Q12: ____ min
  Q13: ____ min
Total: ____ min

Notes:
- What went well:
- What to improve:
- Mistakes made:

Session 2 - [Next date]
===================
[Repeat format]
EOF
```

### Update After Each Session
```bash
vi ~/session_log.txt
# Add your times and notes
```

---

## 🎯 Weekly Plan (1 Hour Sessions)

### Week 1: Learn Individual Topics

**Day 1: Quick Wins**
```bash
./practice_selector.sh
Choice: Q
Goal: All 5 questions < 15 min total
```

**Day 2: RBAC**
```bash
./practice_selector.sh
Choice: 3 4
Goal: Both questions < 12 min total
```

**Day 3: Services & Networking**
```bash
./practice_selector.sh
Choice: 7 12 13 14 15
Goal: All 5 questions < 25 min total
```

**Day 4: Deployments**
```bash
./practice_selector.sh
Choice: 6 8 9 16
Goal: All 4 questions < 30 min total
```

**Day 5: Complex**
```bash
./practice_selector.sh
Choice: 5 11
Goal: Both questions < 20 min total
```

**Day 6: Mixed Practice**
```bash
./practice_selector.sh
Choice: 1 2 7 9 10 13
Goal: All 6 questions < 30 min total
```

**Day 7: Review & Retry Weak Areas**
```bash
./practice_selector.sh
Choice: [Your weakest questions]
Goal: Master your problem areas
```

### Week 2: Speed & Exam Simulation

**Day 1-3: Timed Practice**
```bash
./practice_selector.sh
Choice: E (random 10)
Goal: Complete in 60 minutes
Repeat: 3 sessions over 3 days
```

**Day 4-5: Weak Areas**
```bash
# Focus on questions where time > 7 min
./practice_selector.sh
Choice: [Your slowest questions]
Goal: Get all under 7 minutes
```

**Day 6: Final Simulation**
```bash
./practice_selector.sh
Choice: E
Goal: 60 min, 95%+ accuracy
```

**Day 7: Rest**
```
No practice - review notes only
```

---

## 🔥 Common Time Wasters (Avoid These!)

### ❌ Don't Do This:
```bash
# Writing YAML from scratch
vi deployment.yaml
# ... 10 minutes later ...

# Debugging for too long
kubectl logs pod-xyz
kubectl describe pod pod-xyz
# ... 15 minutes later, still stuck ...
```

### ✅ Do This Instead:
```bash
# Use imperative commands + edit
kubectl create deploy nginx --image=nginx --dry-run=client -o yaml | kubectl apply -f -

# Flag and move on if stuck > 2 minutes
# Come back later if time permits
```

---

## 📊 Time Benchmarks

### Target Times (Week 2)

| Question | Target | Max |
|----------|--------|-----|
| Q1 | 2 min | 3 min |
| Q2 | 5 min | 7 min |
| Q3 | 5 min | 7 min |
| Q4 | 5 min | 7 min |
| Q5 | 8 min | 10 min |
| Q6 | 5 min | 7 min |
| Q7 | 2 min | 3 min |
| Q8 | 4 min | 6 min |
| Q9 | 4 min | 6 min |
| Q10 | 2 min | 3 min |
| Q11 | 6 min | 8 min |
| Q12 | 2 min | 3 min |
| Q13 | 2 min | 3 min |
| Q14 | 5 min | 7 min |
| Q15 | 4 min | 6 min |
| Q16 | 5 min | 7 min |

**Total Target: 66 min (can skip 1 question)**
**Total Max: 92 min (need to skip 2-3 questions)**

---

## 🚀 Success Checklist

After 1 week of 1-hour sessions:
- [ ] Can complete preset Q in < 15 minutes
- [ ] All individual questions < 10 minutes
- [ ] Know when to skip and move on
- [ ] Comfortable with kubectl imperative commands
- [ ] Can use kubectl explain effectively
- [ ] Created personal quick reference

After 2 weeks:
- [ ] Can complete random 10 questions in 60 minutes
- [ ] All questions < 7 minutes (exam pace)
- [ ] 95%+ accuracy on practice runs
- [ ] Ready for real exam!

---

## 💪 Final Tips

1. **Track Everything**: Write down your times after each session
2. **Identify Patterns**: Which question types are slowest?
3. **Focus Practice**: Spend more time on weak areas
4. **Use Presets**: Q preset is perfect for building confidence
5. **Simulate Exam**: Use E preset in final week
6. **Stay Calm**: 1 hour is enough for 10 questions at exam pace

---

## 📞 Quick Reference

**Killercoda**: https://killercoda.com/playgrounds/scenario/kubernetes
**Your Repo**: https://github.com/rifkhan107/ckad2026.git
**Kubectl Docs**: https://kubernetes.io/docs/reference/kubectl/cheatsheet/

**Clone & Start**:
```bash
git clone https://github.com/rifkhan107/ckad2026.git && \
cd ckad2026 && \
chmod +x practice_selector.sh && \
./practice_selector.sh
```

---

**You got this! 🎯**

Remember: 1 hour is MORE than enough if you practice smart!
