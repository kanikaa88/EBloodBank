#!/bin/bash
# Setup script to create .env file for frontend

if [ -f .env ]; then
    echo ".env file already exists. Skipping..."
    exit 0
fi

cat > .env << 'EOF'
# API Base URL
# Backend Django server URL
VITE_API_BASE_URL=http://127.0.0.1:8000

# Firebase Configuration (optional - only needed if using Firebase auth)
# Get these from Firebase Console: https://console.firebase.google.com/
# VITE_FIREBASE_API_KEY=your-api-key
# VITE_FIREBASE_AUTH_DOMAIN=your-project-id.firebaseapp.com
# VITE_FIREBASE_PROJECT_ID=your-project-id
# VITE_FIREBASE_STORAGE_BUCKET=your-project-id.appspot.com
# VITE_FIREBASE_MESSAGING_SENDER_ID=your-sender-id
# VITE_FIREBASE_APP_ID=your-app-id
EOF

echo "✅ Created .env file in frontend directory"
echo "📝 You can edit it if needed"

