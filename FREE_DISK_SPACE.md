# Free Up Disk Space - Quick Guide

Your disk is 100% full (only 139MB free). You need to free up space before installing packages.

## Quick Fixes (Try These First)

### 1. Clean Python/pip Cache

Run these commands to free up space from Python package caches:

```bash
# Clean pip cache
pip cache purge

# Clean Python cache in the project
find /Users/kanikasunaria/Downloads/E_BloodBank -type d -name __pycache__ -exec rm -r {} + 2>/dev/null || true
find /Users/kanikasunaria/Downloads/E_BloodBank -type f -name "*.pyc" -delete 2>/dev/null || true
```

### 2. Remove Old/Partial Virtual Environment

If the venv has issues, remove it and we'll recreate it:

```bash
cd /Users/kanikasunaria/Downloads/E_BloodBank/backend
rm -rf venv
```

### 3. Clean System Cache (macOS)

```bash
# Clean system caches (safe to run)
sudo rm -rf ~/Library/Caches/* 2>/dev/null || true

# Clean pip cache (run even if not in venv)
rm -rf ~/Library/Caches/pip 2>/dev/null || true
```

### 4. Check Large Files/Folders

Find what's taking up space:

```bash
# Check Downloads folder size
du -sh ~/Downloads/* | sort -hr | head -20

# Check other common large folders
du -sh ~/Library/Caches 2>/dev/null
du -sh ~/Library/Application\ Support 2>/dev/null
```

### 5. Use macOS Storage Management

1. Click Apple menu → About This Mac → Storage → Manage
2. Enable "Optimize Storage"
3. Empty Trash
4. Review and delete large files/videos

## Alternative: Install Minimal Dependencies

If you need to get running quickly, we can create a minimal requirements file without optional packages. However, some features might not work.

## After Freeing Space

Once you have at least 2-3GB free:

1. Recreate the virtual environment:
   ```bash
   cd /Users/kanikasunaria/Downloads/E_BloodBank/backend
   python3 -m venv venv
   source venv/bin/activate
   pip install --upgrade pip
   pip install -r requirements.txt
   ```

2. Continue with the setup steps from the guide.

## Recommended: Free Up at Least 5GB

For a smooth development experience, try to free up at least 5GB. This gives you:
- Space for packages (~500MB-1GB)
- Space for database and media files
- Buffer for future installations

