# Quick Start Guide 🚀

This is a simplified guide to get you up and running quickly.

## Step 1: Setup Backend

```bash
cd backend

# Create virtual environment (macOS/Linux)
python3 -m venv venv
source venv/bin/activate

# Or on Windows:
# python -m venv venv
# venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Create .env file
bash setup_env.sh

# Run migrations
python manage.py migrate

# Create superuser (follow prompts)
python manage.py createsuperuser

# Start server
python manage.py runserver
```

✅ Backend should now be running at `http://127.0.0.1:8000`

## Step 2: Setup Frontend (New Terminal)

```bash
cd frontend

# Install dependencies
npm install

# Create .env file
bash setup_env.sh

# Start dev server
npm run dev
```

✅ Frontend should now be running at `http://localhost:5173`

## Step 3: Access the App

- Open your browser: `http://localhost:5173`
- Django Admin: `http://127.0.0.1:8000/admin`

That's it! 🎉

---

For detailed instructions, troubleshooting, and PostgreSQL setup, see [LOCAL_SETUP.md](./LOCAL_SETUP.md)

