# HealthCare Full Stack Application - Setup Guide

## Prerequisites

1. **Docker Desktop** - Download and install from https://www.docker.com/products/docker-desktop
2. **Node.js** (for local development) - Download from https://nodejs.org/

## Option 1: Run with Docker (Recommended)

### Step 1: Start Docker Desktop
Make sure Docker Desktop is running on your system.

### Step 2: Run Docker Compose
Open terminal/command prompt in the project root folder:

```bash
cd "C:\Users\65eom\OneDrive\Documents\Webdevlopment\health-care-fullstack"
docker-compose up --build
```

This will start:
- **MongoDB** on port 27017
- **Backend API** on port 5000
- **Mongo Express** (Database UI) on port 8081

### Step 3: Access the Services

| Service | URL | Description |
|---------|-----|-------------|
| Backend API | http://localhost:5000/ | Main API endpoint |
| Mongo Express | http://localhost:8081/ | Database management UI |
| Frontend | Open `frontend/index.html` in browser | Website |

**Mongo Express Login:**
- Username: `admin`
- Password: `admin123`

### Step 4: View Appointment Data

**Method 1 - Using Mongo Express:**
1. Go to http://localhost:8081/
2. Login with admin/admin123
3. Click on `healthcare` database
4. Click on `appointments` collection

**Method 2 - Using API:**
- http://localhost:5000/api/appointments - View all appointments
- http://localhost:5000/api/stats - View dashboard stats

### Step 5: Stop Docker
Press `Ctrl+C` in terminal or run:
```bash
docker-compose down
```

To remove all data:
```bash
docker-compose down -v
```

---

## Option 2: Run Locally (Without Docker)

### Step 1: Install MongoDB Locally
1. Download MongoDB Community Server from https://www.mongodb.com/try/download/community
2. Install and start MongoDB service
3. Or use MongoDB Atlas (cloud) - create free cluster at https://www.mongodb.com/cloud/atlas

### Step 2: Update Environment Variables
Edit `backend/.env`:
```env
NODE_ENV=development
PORT=5000
MONGODB_URI=mongodb://localhost:27017/healthcare
JWT_SECRET=healthcaresecretkey
```

For MongoDB Atlas:
```env
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/healthcare
```

### Step 3: Start Backend
```bash
cd backend
npm install
npm start
```

### Step 4: Open Frontend
Double-click `frontend/index.html` or open in browser.

---

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/` | GET | API status |
| `/api/services` | GET | Get all services |
| `/api/service-requests` | POST | Submit service request |
| `/api/service-requests` | GET | Get all service requests |
| `/api/doctors` | GET | Get all doctors |
| `/api/appointments` | POST | Book appointment |
| `/api/appointments` | GET | Get all appointments |
| `/api/contact` | POST | Submit contact form |
| `/api/contacts` | GET | Get all contacts |
| `/api/newsletter/subscribe` | POST | Subscribe to newsletter |
| `/api/newsletter/subscribers` | GET | Get all subscribers |
| `/api/stats` | GET | Get dashboard statistics |

---

## Troubleshooting

### Issue: Port already in use
```bash
# Kill process on port 5000
npx kill-port 5000

# Or for Docker
docker-compose down
docker-compose up --build
```

### Issue: MongoDB connection failed
- Check if MongoDB is running
- Verify connection string in `.env`
- For Docker: Make sure Docker Desktop is running

### Issue: Cannot see appointment data
1. Check if data is saved: http://localhost:5000/api/appointments
2. Use Mongo Express: http://localhost:8081/
3. Check backend logs for errors

### Issue: CORS error in browser
- Make sure backend is running on port 5000
- Check browser console for exact error

---

## Project Structure

```
health-care-fullstack/
├── backend/
│   ├── models/           # Database models
│   │   ├── Appointment.js
│   │   ├── Contact.js
│   │   ├── Newsletter.js
│   │   └── ServiceRequest.js
│   ├── .env              # Environment variables
│   ├── server.js         # Main server file
│   ├── Dockerfile        # Docker configuration
│   └── package.json
├── frontend/
│   ├── index.html        # Main HTML file
│   ├── styles.css        # Styles
│   ├── script.js         # JavaScript
│   └── assets/           # Images
├── docker-compose.yml    # Docker compose configuration
└── SETUP.md             # This file
```

---

## Quick Start Commands Summary

```bash
# Docker (Recommended)
docker-compose up --build

# Stop Docker
docker-compose down

# Local Development
cd backend && npm start
```

Access URLs:
- Backend: http://localhost:5000/
- Mongo UI: http://localhost:8081/ (admin/admin123)
- Frontend: Open `frontend/index.html`
