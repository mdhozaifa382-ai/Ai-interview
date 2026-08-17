# AI Interview Practice — Native Indian Payment Platform (PhonePe, Paytm, Google Pay, UPI & Cards)

**Practice Smarter. Interview Better. Get Career Ready.**

AI Interview Practice is a full-stack SaaS platform built to help students, freshers, and job seekers in India prepare for HR, technical, behavioral, coding, resume-based, and job-description-based interviews using AI.

---

## 💳 Native Indian Payment Gateway Integration (Live & Test Modes)

The platform is integrated with a **Native Indian Payment Gateway Engine** supporting:
- **Currency**: Indian Rupee (INR / ₹)
- **Pricing Levels**:
  - Free Starter — **₹0**
  - Basic Premium — **₹49** (One-Time Top-Up)
  - Full Access — **₹99/month** (Recurring Subscription)
  - Specialized Packages — **₹499–₹999**
- **Supported Payment Methods**:
  - **PhonePe** (App Deep-Link & Intent)
  - **Google Pay** (App Deep-Link & Intent)
  - **Paytm** (App Deep-Link & Intent)
  - **Scan & Pay UPI QR Code** (Works with BHIM and all UPI banking apps)
  - **Debit & Credit Cards** (Visa, Mastercard, RuPay)
  - **Net Banking** (All major Indian banks)
- **Merchant Settlement**: Associated with Merchant UPI `mdhozaifa5961@nyes`.
- **Zero-Trust Security**:
  - **Server-Side Price Protection**: The backend fetches prices directly from the database and ignores any client-modified price values.
  - **HMAC SHA256 Verification**: Server verifies checksum signatures using `INDIAN_PAYMENT_KEY_SECRET`.
  - **Status Check & Polling**: Verifies captured status with `GET /api/payments/status/{order_id}` before activating membership.
  - **Webhook Integration**: Configurable at `/api/payments/webhook` with `X-Indian-Payment-Signature` validation and duplicate-event idempotency protection.

---

## ⚡ 1-Click Production Deployment Guide

Refer to **[DEPLOYMENT.md](DEPLOYMENT.md)** for complete step-by-step instructions:
- **1-Click Cloud Deployment**: Render, Railway, Heroku (via `Procfile`)
- **Containerized Docker Deployment**: `docker-compose up -d --build` (via `Dockerfile` & `docker-compose.yml`)
- **Linux VPS / Nginx SSL Setup**: Ubuntu + Nginx + Certbot Let's Encrypt (via `nginx.conf.example`)

---

## 🔐 Environment Setup

Copy `.env.example` to `.env` and configure your credentials:

```env
# Native Indian Payment Gateway Credentials (PhonePe, Paytm, Google Pay, UPI & Cards)
INDIAN_PAYMENT_KEY_ID=your_indian_payment_key_id
INDIAN_PAYMENT_KEY_SECRET=AQ.Ab8RN6...
INDIAN_PAYMENT_WEBHOOK_SECRET=AQ.Ab8RN6...

# Payment Gateway Mode ('LIVE' or 'TEST')
PAYMENT_MODE=LIVE

# Merchant UPI Identifier
MERCHANT_UPI_ID=mdhozaifa5961@nyes

# Database Path
DATABASE_PATH=data/app.db

# Security & AI Engine
AUTH_SECRET=your_production_auth_secret
AI_API_KEY=AQ.Ab8RN6...
```

---

## ⚡ Local Quick Start

```bash
# 1. Install dependencies
uv pip install -r pyproject.toml

# 2. Initialize / Update Database Schema
uv run python -m app.database

# 3. Start Application Server
uv run uvicorn app.main:app --host 0.0.0.0 --port 8000
```
Open `http://localhost:8000` in your web browser.

---

## 🧪 Automated Integration Test Suites

```bash
# Run Master End-to-End SaaS & Indian Payment Test Suite
uv run python tests/test_master_e2e.py

# Run Indian Payment Gateway Verification Suite
uv run python tests/test_indian_payments.py
```
