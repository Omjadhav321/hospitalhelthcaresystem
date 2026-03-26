# Healthcare Full-Stack Application

This is a full-stack healthcare website with both frontend and backend components.

## Folder Structure

```
health-care-fullstack/
├── frontend/
│   ├── index.html
│   ├── styles.css
│   └── script.js
└── backend/
    ├── server.js
    ├── package.json
    └── .env
```

## Setup Instructions

### Prerequisites
- Node.js installed
- MongoDB installed (for local development)

### Quick Setup (Recommended)

Windows:
```
setup.bat
```

Linux/Mac:
```
./setup.sh
```

### Manual Setup

#### Backend Setup

1. Navigate to the backend directory:
   ```
   cd backend
   ```

2. Install dependencies:
   ```
   npm install
   ```

3. Start the backend server:
   ```
   npm start
   ```

   Or for development with auto-reload:
   ```
   npm run dev
   ```

#### Frontend Setup

1. Navigate to the frontend directory:
   ```
   cd frontend
   ```

2. Serve the frontend files using any HTTP server:
   ```
   npx serve
   ```

   Or you can simply open `index.html` in your browser.

## API Endpoints

- GET `/api/services` - Retrieve list of services
- GET `/api/doctors` - Retrieve list of doctors
- POST `/api/appointments` - Book an appointment
- GET `/api/appointments` - Get all appointments (admin)

## Features

1. Responsive healthcare website
2. Dynamic loading of services and doctors from backend
3. Appointment booking functionality with MongoDB storage
4. RESTful API design
5. Database models for appointments
6. Admin endpoint to view all appointments

## Development

To extend this application, you can:
1. Add more API endpoints in `server.js`
2. Enhance the frontend with more interactive features
3. Implement user authentication
4. Add database models for services, doctors, and appointments
5. Implement admin dashboard to manage appointments
6. Add patient records management
7. Implement appointment scheduling with calendar integration