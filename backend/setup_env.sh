#!/bin/bash
# Setup script to create .env file for backend

if [ -f .env ]; then
    echo ".env file already exists. Skipping..."
    exit 0
fi

cat > .env << 'EOF'
# Django Settings
SECRET_KEY=django-insecure-change-this-in-production
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1

# Database Configuration
# For local development, use SQLite (easier setup)
USE_SQLITE=True

# If using PostgreSQL instead (set USE_SQLITE=False above)
# DATABASE_NAME=ebloodbank_db
# DATABASE_USER=postgres
# DATABASE_PASSWORD=your_password
# DATABASE_HOST=localhost
# DATABASE_PORT=5432

# CORS Settings (comma-separated)
CORS_ALLOWED_ORIGINS=http://localhost:5173,http://127.0.0.1:5173,http://localhost:3000

# Email Configuration (optional - for development use console backend)
EMAIL_BACKEND=django.core.mail.backends.console.EmailBackend
# For production email, uncomment and configure:
# EMAIL_BACKEND=django.core.mail.backends.smtp.EmailBackend
# EMAIL_HOST=smtp.gmail.com
# EMAIL_PORT=587
# EMAIL_USE_TLS=True
# EMAIL_HOST_USER=your_email@gmail.com
# EMAIL_HOST_PASSWORD=your_app_password
# DEFAULT_FROM_EMAIL=your_email@gmail.com

# Firebase Configuration (optional - only needed if using Firebase auth)
# FIREBASE_PROJECT_ID=your-project-id
# FIREBASE_WEB_API_KEY=your-web-api-key
EOF

echo "✅ Created .env file in backend directory"
echo "📝 You can edit it if needed"

