# Step-by-Step Setup Instructions

Follow these steps **exactly in order** in your terminal:

## Step 1: Navigate to Backend Directory

```bash
cd /Users/kanikasunaria/Downloads/E_BloodBank/backend
```

## Step 2: Create Virtual Environment (if not already created)

```bash
python3 -m venv venv
```

## Step 3: Activate Virtual Environment

**IMPORTANT:** You MUST activate the virtual environment before installing packages!

```bash
source venv/bin/activate
```

After activation, you should see `(venv)` at the beginning of your prompt.

## Step 4: Verify You're Using the Right Python

```bash
which python
```

This should show: `/Users/kanikasunaria/Downloads/E_BloodBank/backend/venv/bin/python`

If it shows Anaconda or a different path, the virtual environment is NOT activated. Go back to Step 3.

## Step 5: Upgrade pip (recommended)

```bash
python -m pip install --upgrade pip
```

## Step 6: Install Dependencies

```bash
pip install -r requirements.txt
```

This will take a few minutes. Wait for it to complete.

## Step 7: Create .env File

```bash
bash setup_env.sh
```

Or manually create `.env` file with:

```env
SECRET_KEY=django-insecure-change-this-in-production
DEBUG=True
ALLOWED_HOSTS=localhost,127.0.0.1
USE_SQLITE=True
CORS_ALLOWED_ORIGINS=http://localhost:5173,http://127.0.0.1:5173
EMAIL_BACKEND=django.core.mail.backends.console.EmailBackend
```

## Step 8: Run Migrations

```bash
python manage.py migrate
```

## Step 9: Create Superuser

```bash
python manage.py createsuperuser
```

Follow the prompts to create an admin account.

## Step 10: Start the Server

```bash
python manage.py runserver
```

You should see: `Starting development server at http://127.0.0.1:8000/`

## Common Issues

### Issue: "ModuleNotFoundError: No module named 'django'"
**Solution:** Make sure virtual environment is activated (you see `(venv)` in your prompt)

### Issue: "command not found: python3"
**Solution:** Try `python` instead of `python3`, or install Python 3

### Issue: Virtual environment not activating
**Solution:** Make sure you're in the backend directory and run `source venv/bin/activate`

### Issue: pip install fails
**Solution:** Make sure virtual environment is activated, then try: `python -m pip install -r requirements.txt`

