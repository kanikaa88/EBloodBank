#!/bin/bash
# Complete setup script for backend

set -e  # Exit on error

echo "🔧 Setting up E-BloodBank Backend..."
echo ""

# Check if we're in the backend directory
if [ ! -f "manage.py" ]; then
    echo "❌ Error: manage.py not found. Please run this script from the backend directory."
    exit 1
fi

# Step 1: Activate virtual environment
echo "📦 Activating virtual environment..."
source venv/bin/activate

# Step 2: Verify activation
if [[ "$VIRTUAL_ENV" != "" ]]; then
    echo "✅ Virtual environment activated: $VIRTUAL_ENV"
else
    echo "❌ Error: Virtual environment not activated properly"
    exit 1
fi

# Step 3: Upgrade pip
echo ""
echo "⬆️  Upgrading pip..."
python -m pip install --upgrade pip --quiet

# Step 4: Install requirements
echo ""
echo "📥 Installing dependencies (this may take a few minutes)..."
python -m pip install -r requirements.txt

# Step 5: Create .env file if it doesn't exist
echo ""
if [ ! -f ".env" ]; then
    echo "📝 Creating .env file..."
    bash setup_env.sh
else
    echo "✅ .env file already exists, skipping..."
fi

# Step 6: Run migrations
echo ""
echo "🗄️  Running database migrations..."
python manage.py migrate

echo ""
echo "✅ Backend setup complete!"
echo ""
echo "Next steps:"
echo "1. Create a superuser: python manage.py createsuperuser"
echo "2. Start the server: python manage.py runserver"
echo ""

