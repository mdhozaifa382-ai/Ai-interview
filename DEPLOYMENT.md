# 🌐 AI INTERVIEW PRACTICE — PRODUCTION DEPLOYMENT GUIDE

This guide provides step-by-step instructions to deploy **AI Interview Practice** to production on **[Render.com](https://render.com)** (Recommended), Docker, or Linux VPS with HTTPS SSL.

---

## ⚡ Option 1: Render.com Deployment (Recommended 1-Click Cloud Platform)

Render natively supports Python Web Services, automatic free SSL certificates (`https://your-app.onrender.com`), and persistent SQLite disk storage.

### Method A: Render Blueprint (Auto-Detect via `render.yaml`) — Easiest & Fastest

1. Push your repository to **GitHub** (private or public).
2. Log in to **[Render.com Dashboard](https://dashboard.render.com)**.
3. Click **New +** → **Blueprint**.
4. Connect your GitHub repository. Render will automatically read [`render.yaml`](file:///c:/Users/mdhoz/Downloads/Ai%20Interview%20practice/render.yaml):
   - **Service Name**: `ai-interview-practice`
   - **Environment**: `Python 3`
   - **Build Command**: `pip install -r requirements.txt && python -m app.database`
   - **Start Command**: `uvicorn app.main:app --host 0.0.0.0 --port $PORT --workers 4`
   - **Persistent Disk**: `/app/data` (1 GB)
5. Fill in your environment variables in the Render Dashboard prompt:
   - `AUTH_SECRET`: Random 32+ character secret string
   - `AI_API_KEY`: Your Google Gemini API key
   - `INDIAN_PAYMENT_KEY_ID`: `pay_ind_live_key`
   - `INDIAN_PAYMENT_KEY_SECRET`: Your payment key secret
   - `INDIAN_PAYMENT_WEBHOOK_SECRET`: Your webhook secret
   - `PAYMENT_MODE`: `LIVE`
   - `MERCHANT_UPI_ID`: `mdhozaifa5961@nyes`
6. Click **Apply**. Render will automatically build, run database migrations, attach persistent storage, issue a free SSL certificate, and launch your platform live!

---

### Method B: Manual Web Service Setup on Render.com

1. Go to **[Render Dashboard](https://dashboard.render.com)** → Click **New +** → **Web Service**.
2. Connect your GitHub repository.
3. Configure the following fields:
   - **Name**: `ai-interview-practice`
   - **Region**: Singapore / Frankfurt / Oregon (Choose closest to your users)
   - **Branch**: `main`
   - **Runtime**: `Python 3`
   - **Build Command**: `pip install -r requirements.txt && python -m app.database`
   - **Start Command**: `uvicorn app.main:app --host 0.0.0.0 --port $PORT --workers 4`
4. Expand **Advanced** → Click **Add Disk**:
   - **Name**: `sqlite-data`
   - **Mount Path**: `/app/data`
   - **Size**: `1 GB`
5. Add **Environment Variables**:
   ```env
   DATABASE_PATH=data/app.db
   AUTH_SECRET=super-secret-production-key-2026
   AI_API_KEY=your_google_gemini_api_key
   INDIAN_PAYMENT_KEY_ID=pay_ind_live_key
   INDIAN_PAYMENT_KEY_SECRET=your_payment_key_secret
   INDIAN_PAYMENT_WEBHOOK_SECRET=your_payment_webhook_secret
   PAYMENT_MODE=LIVE
   MERCHANT_UPI_ID=mdhozaifa5961@nyes
   ```
6. Click **Create Web Service**.

---

## 🐳 Option 2: Docker / Docker Compose Deployment

If you are running Docker on your server or cloud VM:

```bash
# 1. Clone or copy your project files
git clone https://github.com/yourusername/ai-interview-practice.git
cd ai-interview-practice

# 2. Configure .env file
cp .env.example .env
nano .env

# 3. Build and launch with Docker Compose
docker-compose up -d --build

# 4. Check container health
docker ps
```

Your web application will be live on `http://localhost:8000` with container restart protection and persistent data volume (`./data:/app/data`).

---

## 🖥️ Option 3: Linux VPS Deployment (Ubuntu + Nginx + SSL)

If deploying on a DigitalOcean Droplet, AWS EC2 instance, or Linux VPS:

### Step 1: Install Dependencies
```bash
sudo apt update && sudo apt install -y python3-pip python3-venv nginx certbot python3-certbot-nginx git
```

### Step 2: Set Up Project & Virtual Environment
```bash
cd /var/www
git clone https://github.com/yourusername/ai-interview-practice.git
cd ai-interview-practice

python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

# Initialize SQLite database
python3 -m app.database
```

### Step 3: Create Systemd Background Service
Create file `/etc/systemd/system/aiinterview.service`:
```ini
[Unit]
Description=AI Interview Practice FastAPI Application
After=network.target

[Service]
User=www-data
Group=www-data
WorkingDirectory=/var/www/ai-interview-practice
ExecStart=/var/www/ai-interview-practice/venv/bin/uvicorn app.main:app --host 127.0.0.1 --port 8000 --workers 4
Restart=always

[Install]
WantedBy=multi-user.target
```

Enable and start the service:
```bash
sudo systemctl daemon-reload
sudo systemctl enable aiinterview
sudo systemctl start aiinterview
```

### Step 4: Configure Nginx & SSL Certificate
Copy `nginx.conf.example` to `/etc/nginx/sites-available/aiinterview`:
```bash
sudo cp nginx.conf.example /etc/nginx/sites-available/aiinterview
sudo ln -s /etc/nginx/sites-available/aiinterview /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

Obtain free SSL certificate using Let's Encrypt Certbot:
```bash
sudo certbot --nginx -d yourdomain.com -d www.yourdomain.com
```

---

## 🔒 Security Checklist Before Launch
- [x] Change `AUTH_SECRET` in `.env` or Render environment to a strong random key.
- [x] Set `PAYMENT_MODE=LIVE`.
- [x] Confirm `MERCHANT_UPI_ID` is set to `mdhozaifa5961@nyes`.
- [x] Verify `.env` is listed in `.gitignore`.
- [x] HTTPS SSL active for safe customer payments.
