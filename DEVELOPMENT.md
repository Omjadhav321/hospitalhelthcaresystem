# Development Guide

This guide explains how to set up and develop the Healthcare Full-Stack Application.

## Project Structure

```
health-care-fullstack/
├── frontend/           # Frontend files (HTML, CSS, JS)
│   ├── index.html      # Main HTML file
│   ├── styles.css      # Stylesheet
│   └── script.js       # Client-side JavaScript
├── backend/            # Backend files (Node.js, Express)
│   ├── models/         # Database models
│   ├── server.js       # Main server file
│   ├── package.json    # Dependencies and scripts
│   └── .env            # Environment variables
├── README.md           # Project documentation
├── setup.bat           # Windows setup script
├── setup.sh            # Linux/Mac setup script
└── .gitignore          # Git ignore file
```

## Getting Started

### Prerequisites

1. Install [Node.js](https://nodejs.org/) (version 14 or higher)
2. Install [MongoDB](https://www.mongodb.com/try/download/community) or sign up for [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)

### Installation

#### Option 1: Using setup scripts (recommended)

Windows:
```
setup.bat
```

Linux/Mac:
```
./setup.sh
```

#### Option 2: Manual installation

1. Install backend dependencies:
   ```bash
   cd backend
   npm install
   ```

2. Start the backend server:
   ```bash
   npm start
   ```

3. Serve the frontend:
   ```bash
   cd ../frontend
   npx serve
   ```

## Development Workflow

### Backend Development

1. The main server file is `backend/server.js`
2. Database models are in `backend/models/`
3. Environment variables are in `backend/.env`

To start the development server with auto-reload:
```bash
cd backend
npm run dev
```

### Frontend Development

1. The main HTML file is `frontend/index.html`
2. Styles are in `frontend/styles.css`
3. Client-side JavaScript is in `frontend/script.js`

## API Documentation

### Services

GET `/api/services`
- Returns an array of healthcare services

### Doctors

GET `/api/doctors`
- Returns an array of doctors

### Appointments

POST `/api/appointments`
- Creates a new appointment
- Request body: `{ firstName, lastName, address, phone }`

GET `/api/appointments`
- Returns all appointments (sorted by creation date)

## Extending the Application

### Adding New API Endpoints

1. Add a new route in `backend/server.js`
2. If needed, create a new model in `backend/models/`

### Adding New Frontend Features

1. Modify `frontend/index.html` to add new UI elements
2. Update `frontend/script.js` to handle new functionality
3. Update `frontend/styles.css` for styling

## Database Integration

This application uses MongoDB for data storage. The connection is configured in `backend/server.js`.

To use a different database:
1. Update the connection string in `backend/.env`
2. Modify the models in `backend/models/` as needed
3. Update the routes in `backend/server.js` to use your new models

## Deployment

### Backend Deployment

1. Set environment variables in production
2. Run `npm start` in the backend directory

### Frontend Deployment

1. Serve the `frontend` directory using any web server
2. Make sure the API URL in `frontend/script.js` points to your deployed backend

## Troubleshooting

### Common Issues

1. **Port already in use**: Change the PORT in `backend/.env`
2. **MongoDB connection error**: Check your MongoDB connection string
3. **CORS errors**: Update the CORS configuration in `backend/server.js`

### Getting Help

If you encounter issues:
1. Check the console logs in both frontend and backend
2. Verify all dependencies are installed
3. Ensure MongoDB is running