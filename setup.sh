#!/bin/bash

echo "Installing backend dependencies..."
cd backend
npm install
cd ..

echo ""
echo "Setup complete!"
echo ""
echo "To start the backend server:"
echo "  cd backend"
echo "  npm start"
echo ""
echo "To serve the frontend:"
echo "  cd frontend"
echo "  npx serve"
echo ""