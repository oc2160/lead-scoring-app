# 🎯 Lead Scoring App — Salesforce Developer Project

> An enterprise-grade Lead Scoring application built on Salesforce Platform that automatically scores leads based on business signals, triggers real-time alerts, and displays a visual dashboard on every Lead record.

---

## 📌 Project Overview

Sales teams waste time chasing low-quality leads. This app solves that by **automatically scoring every Lead from 0–100** the moment it's created or updated — giving sales reps instant visibility into which leads to prioritize.

---

## 🏗️ Architecture
---

## ⚙️ Tech Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| Backend | Apex Trigger | Fires on Lead insert/update |
| Backend | Apex Handler Class | Scoring logic — OOP, bulk-safe |
| Backend | Apex Unit Tests | 4 test scenarios, 0% fail rate |
| Automation | Record-Triggered Flow | Hot Lead email alert |
| Frontend | Lightning Web Component | Visual score card on Lead record |
| Data | Custom Fields | Lead_Score__c, Score_Category__c |
| Tooling | Salesforce CLI + VS Code | Source-driven development |

---

## 🎯 Scoring Logic

| Business Signal | Points |
|----------------|--------|
| Annual Revenue > 100,000 | +30 |
| No. of Employees > 100 | +20 |
| Industry = Technology | +20 |
| Lead Source = Web | +15 |
| Rating = Hot | +15 |
| Maximum Score | 100 |

### Score Categories

| Score Range | Category | Meaning |
|-------------|----------|---------|
| 70 – 100 | 🔥 Hot | High priority — follow up immediately |
| 40 – 69 | 🌡️ Warm | Medium priority — nurture lead |
| 0 – 39 | ❄️ Cold | Low priority — long term nurture |

---

## 📁 Project Structure
---

## ✅ Unit Test Coverage

| Test Method | Scenario | Result |
|-------------|----------|--------|
| testHotLead | All signals filled → Score = 100 | ✅ Pass |
| testWarmLead | Partial signals → Score = 35 | ✅ Pass |
| testColdLead | No signals → Score = 0 | ✅ Pass |
| testBulkLeads | 200 leads bulk insert | ✅ Pass |

Fail Rate: 0%

---

## 🔑 Key Design Decisions

**1. Trigger → Handler Pattern**
Logic is kept OUT of the trigger. The trigger is only 1 line. All scoring logic lives in LeadScoringHandler.cls. This makes code reusable, testable and follows industry standards.

**2. Bulk-Safe Design**
The handler loops through Trigger.new list — never queries inside a loop. Handles 200+ records in a single transaction without hitting governor limits.

**3. Before Trigger (not After)**
Using before insert/update means the score is written directly to the record before it saves — no extra DML operation needed.

**4. LWC with Lightning Data Service**
Component uses @wire + getRecord — no custom Apex controller needed. Leverages Salesforce built-in caching for performance.

---

## 🚀 How to Deploy

```bash
git clone https://github.com/oc2160/lead-scoring-app.git
cd lead-scoring-app
sf org login web --alias LeadScoringOrg --set-default
sf project deploy start --metadata "ApexClass:LeadScoringHandler" --target-org LeadScoringOrg
sf project deploy start --metadata "ApexTrigger:LeadScoringTrigger" --target-org LeadScoringOrg
sf project deploy start --metadata "LightningComponentBundle:leadScoreCard" --target-org LeadScoringOrg
sf apex run test --class-names LeadScoringHandlerTest --target-org LeadScoringOrg --synchronous
```

---

## 👨‍💻 Author

**Omkar Choudhari**
Salesforce Certified Platform Developer I (Apr 2026)
MCA – Data Science | MIT ADT University, Pune

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect-blue)](https://linkedin.com/in/omkar-choudhari-sfdc)
[![Trailhead](https://img.shields.io/badge/Trailhead-Profile-blue)](https://trailblazer.me/id/omkarsfdc)
[![GitHub](https://img.shields.io/badge/GitHub-oc2160-black)](https://github.com/oc2160)

---

> 💡 This project was independently built as a portfolio demonstration — not a Trailhead guided project.