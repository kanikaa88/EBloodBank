# Local Development Setup Guide

This guide will help you run the E-BloodBank project on your local machine.

## Prerequisites

Before starting, make sure you have the following installed:

1. **Python 3.8+** - Check with: `python3 --version` or `python --version`
2. **Node.js 16+ and npm** - Check with: `node --version` and `npm --version`
3. **Git** (optional, if cloning from repository)

## Quick Start (Recommended - Using SQLite)

This is the easiest way to get started. SQLite doesn't require any database setup.

### Step 1: Backend Setup

1. **Navigate to backend directory:**
   ```bash
   cd backend
   ```

2. **Create a virtual environment:**
   ```bash
   # On macOS/Linux:
   python3 -m venv venv
   
   # On Windows:
   python -m venv venv
   ```

3. **Activate the virtual environment:**
   ```bash
   # On macOS/Linux:
   source venv/bin/activate
   
   # On Windows:
   venv\Scripts\activate
   ```

4. **Install Python dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

5. **Create .env file:**
   ```bash
   # Run the setup script (macOS/Linux):
   bash setup_env.sh
   
   # Or create manually by copying the content below
   ```
   
   The `.env` file will be created with SQLite configuration for easy local development. You can edit it if needed.

6. **Run database migrations:**
   ```bash
   python manage.py migrate
   ```

7. **Create a superuser (admin account):**
   ```bash
   python manage.py createsuperuser
   ```
   
   Follow the prompts to create an admin account (you'll need this to access Django admin panel).

8. **Start the Django development server:**
   ```bash
   python manage.py runserver
   ```
   
   The backend should now be running at `http://127.0.0.1:8000`

### Step 2: Frontend Setup

Open a **new terminal window** (keep the backend running):

1. **Navigate to frontend directory:**
   ```bash
   cd frontend
   ```

2. **Install Node.js dependencies:**
   ```bash
   npm install
   ```

3. **Create .env file:**
   ```bash
   # Run the setup script (macOS/Linux):
   bash setup_env.sh
   
   # Or create manually
   ```
   
   The `.env` file will have `VITE_API_BASE_URL=http://127.0.0.1:8000` which is correct for local development.

4. **Start the development server:**
   ```bash
   npm run dev
   ```
   
   The frontend should now be running at `http://localhost:5173` (or similar port - check the terminal output)

### Step 3: Access the Application

- **Frontend:** Open your browser and go to `http://localhost:5173`
- **Backend API:** `http://127.0.0.1:8000`
- **Django Admin:** `http://127.0.0.1:8000/admin` (use the superuser credentials you created)

## Alternative: Using PostgreSQL (Optional)

If you prefer to use PostgreSQL (closer to production setup):

### Install PostgreSQL

**macOS (using Homebrew):**
```bash
brew install postgresql@14
brew services start postgresql@14
```

**Linux (Ubuntu/Debian):**
```bash
sudo apt-get update
sudo apt-get install postgresql postgresql-contrib
sudo systemctl start postgresql
```

**Windows:**
Download and install from [PostgreSQL Downloads](https://www.postgresql.org/download/windows/)

### Setup PostgreSQL Database

1. **Create a database:**
   ```bash
   # On macOS/Linux:
   createdb ebloodbank_db
   
   # Or using psql:
   psql postgres
   CREATE DATABASE ebloodbank_db;
   \q
   ```

2. **Update backend/.env file:**
   ```env
   USE_SQLITE=False
   DATABASE_NAME=ebloodbank_db
   DATABASE_USER=postgres
   DATABASE_PASSWORD=your_postgres_password
   DATABASE_HOST=localhost
   DATABASE_PORT=5432
   ```

3. **Continue with backend setup from Step 1 (migrations, superuser, runserver)**

## Firebase Setup (Optional)

Firebase is only needed if you want to use:
- Email verification
- Phone/OTP authentication
- Google sign-in

If you don't need these features, you can skip Firebase setup and the app will work fine with username/password authentication.

To set up Firebase:

1. Follow the guide in `backend/FIREBASE_SETUP.md`
2. Add Firebase credentials to `backend/.env`:
   ```env
   FIREBASE_PROJECT_ID=your-project-id
   FIREBASE_WEB_API_KEY=your-web-api-key
   ```
3. Add Firebase credentials to `frontend/.env`:
   ```env
   VITE_FIREBASE_API_KEY=your-api-key
   VITE_FIREBASE_AUTH_DOMAIN=your-project-id.firebaseapp.com
   VITE_FIREBASE_PROJECT_ID=your-project-id
   VITE_FIREBASE_STORAGE_BUCKET=your-project-id.appspot.com
   VITE_FIREBASE_MESSAGING_SENDER_ID=your-sender-id
   VITE_FIREBASE_APP_ID=your-app-id
   ```

## Troubleshooting

### Backend Issues

**Problem: `ModuleNotFoundError` or `No module named 'django'`**
- Solution: Make sure your virtual environment is activated and you've run `pip install -r requirements.txt`

**Problem: `django.db.utils.OperationalError: could not connect to server` (PostgreSQL)**
- Solution: Make sure PostgreSQL is running and credentials in `.env` are correct
- Or switch to SQLite by setting `USE_SQLITE=True` in `.env`

**Problem: `python: command not found`**
- Solution: Try `python3` instead of `python` on macOS/Linux

**Problem: Port 8000 already in use**
- Solution: Either stop the process using port 8000, or run Django on a different port:
  ```bash
  python manage.py runserver 8001
  ```
  Then update `frontend/.env` to use `VITE_API_BASE_URL=http://127.0.0.1:8001`

### Frontend Issues

**Problem: `npm: command not found`**
- Solution: Install Node.js from [nodejs.org](https://nodejs.org/)

**Problem: `Error: connect ECONNREFUSED 127.0.0.1:8000`**
- Solution: Make sure the Django backend server is running on port 8000

**Problem: CORS errors in browser console**
- Solution: Make sure `CORS_ALLOWED_ORIGINS` in `backend/.env` includes your frontend URL (e.g., `http://localhost:5173`)

**Problem: Port 5173 already in use**
- Solution: Vite will automatically use the next available port. Check the terminal output for the actual port number.

### Database Issues

**Problem: Migration errors**
- Solution: Delete the `db.sqlite3` file (if using SQLite) and run migrations again:
  ```bash
  rm db.sqlite3
  python manage.py migrate
  ```

**Problem: Need to reset database**
- Solution: Delete the database file and recreate:
  ```bash
  # SQLite:
  rm db.sqlite3
  python manage.py migrate
  python manage.py createsuperuser
  ```

## Development Workflow

1. **Backend Development:**
   - Make changes to Django models/views
   - Create migrations: `python manage.py makemigrations`
   - Apply migrations: `python manage.py migrate`
   - Test: `python manage.py test` (if tests exist)

2. **Frontend Development:**
   - Make changes to React components
   - Vite will hot-reload automatically
   - Build for production: `npm run build`

3. **Both Running:**
   - Keep both servers running in separate terminals
   - Backend: `http://127.0.0.1:8000`
   - Frontend: `http://localhost:5173`

## Project Structure

```
E_BloodBank/
├── backend/              # Django REST API
│   ├── accounts/        # User management
│   ├── bloodbank/       # Blood bank management
│   ├── donors/          # Donor and donation management
│   ├── inventory/       # Blood inventory
│   ├── requests/        # Blood requests
│   └── .env            # Backend environment variables
├── frontend/            # React application
│   ├── src/
│   │   ├── api/        # API client
│   │   ├── components/ # React components
│   │   ├── pages/      # Page components
│   │   └── utils/      # Utility functions
│   └── .env           # Frontend environment variables
└── LOCAL_SETUP.md     # This file
```

## Next Steps

1. ✅ Backend and Frontend are running
2. ✅ Create a superuser account
3. ✅ Access the app at `http://localhost:5173`
4. 📝 Read the main `README.md` for API endpoints and features
5. 🔧 Configure email/Firebase if needed (optional)

## Getting Help

- Check the main `README.md` for API documentation
- Review `backend/FIREBASE_SETUP.md` for Firebase setup
- Check Django logs in the terminal running `runserver`
- Check browser console for frontend errors

Happy coding! 🎉

